
package com.tst.swiftbus.expressbusbooking.service;

import java.awt.Color;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.text.DecimalFormat;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Objects;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.lowagie.text.Document;
import com.lowagie.text.DocumentException;
import com.lowagie.text.Element;
import com.lowagie.text.Font;
import com.lowagie.text.FontFactory;
import com.lowagie.text.Image;
import com.lowagie.text.PageSize;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Rectangle;
import com.lowagie.text.pdf.Barcode128;
import com.lowagie.text.pdf.PdfContentByte;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPCellEvent;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import com.tst.swiftbus.expressbusbooking.model.entity.BookedSeat;
import com.tst.swiftbus.expressbusbooking.model.entity.Booking;
import com.tst.swiftbus.expressbusbooking.model.entity.Member;
import com.tst.swiftbus.expressbusbooking.model.entity.Payment;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.BookingStatus;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.PaymentStatus;
import com.tst.swiftbus.expressbusbooking.model.repo.BookingRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.PaymentRepo;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class TicketPdfService {

	private final BookingRepo bookingRepo;
	private final PaymentRepo paymentRepo;

	private static final DateTimeFormatter DATE_TIME_FORMAT = DateTimeFormatter.ofPattern("dd MMM yyyy, hh:mm a");

	private static final DateTimeFormatter TIME_FORMAT = DateTimeFormatter.ofPattern("hh:mm a");

	private static final Color PRIMARY = new Color(15, 110, 140);
	private static final Color DARK = new Color(10, 79, 102);
	private static final Color DEEP = new Color(6, 46, 61);
	private static final Color GOLD = new Color(242, 169, 59);

	private static final Color LIGHT_BLUE = new Color(235, 245, 249);
	private static final Color PALE_BLUE = new Color(247, 250, 252);
	private static final Color TEXT = new Color(39, 57, 66);
	private static final Color MUTED = new Color(110, 126, 134);
	private static final Color BORDER = new Color(211, 225, 231);
	private static final Color GREEN = new Color(28, 132, 91);
	private static final Color WHITE = Color.WHITE;

	private static final DecimalFormat AMOUNT_FORMAT = new DecimalFormat("#,##0.00");

	private static final long CHECK_IN_MINUTES = 45;

	@Transactional(readOnly = true)
	public byte[] generateTicket(Long bookingId, Member loggedInMember) {

		// =========================
		// VALIDATION
		// =========================

		if (loggedInMember == null) {
			throw new IllegalArgumentException("Login is required.");
		}

		Booking booking = bookingRepo.findTicketDetailsById(bookingId)
				.orElseThrow(() -> new IllegalArgumentException("Booking was not found."));

		// Only the booking owner can download this ticket.
		if (booking.getMember() == null || !Objects.equals(booking.getMember().getId(), loggedInMember.getId())) {

			throw new IllegalArgumentException("You are not authorized to download this ticket.");
		}

		// Only confirmed bookings are allowed.
		if (booking.getStatus() != BookingStatus.CONFIRMED) {
			throw new IllegalStateException("This booking is not confirmed.");
		}

		// Successful payment is required.
		List<Payment> successfulPayments = paymentRepo.findAllByBooking_IdAndStatusOrderByPaidAtDesc(bookingId,
				PaymentStatus.SUCCESS);

		if (successfulPayments.isEmpty()) {
			throw new IllegalStateException("No successful payment was found for this booking.");
		}

		Payment payment = successfulPayments.get(0);

		if (booking.getPassenger() == null || booking.getSchedule() == null || booking.getSchedule().getBus() == null
				|| booking.getSchedule().getRoute() == null) {

			throw new IllegalStateException("Required ticket information is missing.");
		}

		// Collect active seat numbers.
		List<String> seatNumbers = booking.getBookedSeats().stream().filter(seat -> !seat.isCancelled())
				.map(BookedSeat::getBusSeat).filter(Objects::nonNull)
				.map(seat -> String.valueOf(seat.getId().getSeatNo())).sorted().toList();

		if (seatNumbers.isEmpty()) {
			throw new IllegalStateException("No active booked seats were found.");
		}

		// =========================
		// PDF GENERATION
		// =========================

		try (ByteArrayOutputStream output = new ByteArrayOutputStream()) {

			// A4 Landscape
			Document document = new Document(PageSize.A4.rotate(), 28f, 28f, 30f, 30f);

			PdfWriter writer = PdfWriter.getInstance(document, output);

			document.open();

			var schedule = booking.getSchedule();
			var bus = schedule.getBus();
			var route = schedule.getRoute();
			var passenger = booking.getPassenger();

			// Check-in: 45 minutes before departure.
			var departureDateTime = schedule.getDepartureTime();

			var checkInDateTime = departureDateTime.minusMinutes(CHECK_IN_MINUTES);

			// =========================
			// FONTS
			// =========================

			Font brandFont = FontFactory.getFont(FontFactory.TIMES_BOLD, 25, WHITE);

			Font subtitleFont = FontFactory.getFont(FontFactory.HELVETICA, 8, new Color(215, 237, 244));

			Font headerLabelFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 8, WHITE);

			Font sectionFont = FontFactory.getFont(FontFactory.TIMES_BOLD, 12, DARK);

			Font labelFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 7, MUTED);

			Font valueFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 10, TEXT);

			Font cityFont = FontFactory.getFont(FontFactory.TIMES_BOLD, 21, DARK);

			Font timeFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 10, PRIMARY);

			Font smallFont = FontFactory.getFont(FontFactory.HELVETICA, 8, TEXT);

			Font amountFont = FontFactory.getFont(FontFactory.TIMES_BOLD, 20, PRIMARY);

			Font statusFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 8, GREEN);

			Font stubTitleFont = FontFactory.getFont(FontFactory.TIMES_BOLD, 17, WHITE);

			Font stubReferenceFont = FontFactory.getFont(FontFactory.TIMES_BOLD, 18, DARK);

			// =================================================
			// MAIN TICKET CONTENT
			// =================================================

			PdfPTable mainContent = new PdfPTable(1);
			mainContent.setWidthPercentage(100);

			// =========================
			// MAIN HEADER
			// =========================

			PdfPTable mainHeader = new PdfPTable(2);
			mainHeader.setWidthPercentage(100);
			mainHeader.setWidths(new float[] { 65f, 35f });

			PdfPCell brandCell = cell(paragraph("SWIFTBUS EXPRESS", brandFont), DEEP, 18, 5, 18, 10);

			brandCell.addElement(paragraph("INTERCITY BUS TRAVEL", subtitleFont));

			mainHeader.addCell(brandCell);

			PdfPCell headerInfo = cell(paragraph("OFFICIAL E-TICKET", headerLabelFont), DARK, 15, 5, 12, 8);

			headerInfo.addElement(paragraph("BOOKING #" + booking.getId(), subtitleFont));

			headerInfo.addElement(paragraph("●  CONFIRMED",
					FontFactory.getFont(FontFactory.HELVETICA_BOLD, 8, new Color(157, 230, 193))));

			mainHeader.addCell(headerInfo);

			addContainer(mainContent, mainHeader, 0);

			// =========================
			// ROUTE SECTION
			// =========================

			PdfPTable routeTable = new PdfPTable(3);
			routeTable.setWidthPercentage(100);
			routeTable.setWidths(new float[] { 42f, 16f, 42f });

			PdfPCell fromCell = cell(paragraph("FROM", labelFont), LIGHT_BLUE, 17, 15, 13, 8);

			fromCell.addElement(paragraph(route.getStartLocation(), cityFont));

			fromCell.addElement(paragraph(schedule.getDepartureTime().format(DATE_TIME_FORMAT), timeFont));

			routeTable.addCell(fromCell);

			PdfPCell arrowCell = cell(paragraph("→", FontFactory.getFont(FontFactory.HELVETICA_BOLD, 22, GOLD)),
					LIGHT_BLUE, 8, 8, 3, 3);

			arrowCell.setHorizontalAlignment(Element.ALIGN_CENTER);
			arrowCell.setVerticalAlignment(Element.ALIGN_MIDDLE);

			routeTable.addCell(arrowCell);

			PdfPCell toCell = cell(paragraph("TO", labelFont), LIGHT_BLUE, 17, 15, 8, 13);

			toCell.addElement(paragraph(route.getEndLocation(), cityFont));

			toCell.addElement(paragraph(schedule.getArrivalTime().format(DATE_TIME_FORMAT), timeFont));

			routeTable.addCell(toCell);

			addContainer(mainContent, routeTable, 9);

			// =========================
			// TRIP INFORMATION
			// =========================

			PdfPTable tripDetails = new PdfPTable(4);
			tripDetails.setWidthPercentage(100);
			tripDetails.setWidths(new float[] { 27f, 23f, 25f, 25f });

			tripDetails.addCell(infoCell("BUS SERVICE", bus.getBusName(), labelFont, valueFont));

			tripDetails.addCell(infoCell("BUS NUMBER", bus.getBusNo(), labelFont, valueFont));

			tripDetails.addCell(infoCell("SEAT NUMBER(S)", String.join(", ", seatNumbers), labelFont, valueFont));

			tripDetails.addCell(infoCell("CHECK-IN TIME", checkInDateTime.format(DATE_TIME_FORMAT), labelFont,
					FontFactory.getFont(FontFactory.HELVETICA_BOLD, 9, PRIMARY)));

			addContainer(mainContent, tripDetails, 9);

			// =========================
			// PASSENGER INFORMATION
			// =========================

			PdfPCell passengerHeading = new PdfPCell(paragraph("PASSENGER INFORMATION", sectionFont));

			passengerHeading.setBorder(Rectangle.BOTTOM);
			passengerHeading.setBorderColor(BORDER);
			passengerHeading.setBorderWidth(0.8f);
			passengerHeading.setPaddingTop(9);
			passengerHeading.setPaddingBottom(6);
			passengerHeading.setPaddingLeft(10);

			mainContent.addCell(passengerHeading);

			PdfPTable passengerDetails = new PdfPTable(2);
			passengerDetails.setWidthPercentage(100);
			passengerDetails.setWidths(new float[] { 50f, 50f });

			passengerDetails.addCell(infoCell("PASSENGER NAME", passenger.getTravellerName(), labelFont, valueFont));

			passengerDetails.addCell(infoCell("NRC NUMBER", passenger.getNrc(), labelFont, valueFont));

			passengerDetails.addCell(infoCell("PHONE NUMBER", passenger.getPhone(), labelFont, valueFont));

			passengerDetails.addCell(infoCell("EMAIL ADDRESS", passenger.getEmail(), labelFont, valueFont));

			addContainer(mainContent, passengerDetails, 5);

			// =========================
			// PAYMENT INFORMATION
			// =========================

			PdfPTable paymentTable = new PdfPTable(2);
			paymentTable.setWidthPercentage(100);
			paymentTable.setWidths(new float[] { 55f, 45f });

			PdfPCell paymentInfo = cell(paragraph("PAYMENT STATUS", labelFont), WHITE, 10, 10, 12, 8);

			paymentInfo.addElement(paragraph("PAID · SUCCESS", statusFont));

			paymentInfo.addElement(paragraph("Method: " + payment.getPaymentMethod(), smallFont));

			paymentTable.addCell(paymentInfo);

			PdfPCell amountCell = cell(paragraph("TOTAL PAID", labelFont), LIGHT_BLUE, 10, 10, 12, 8);

			amountCell.addElement(paragraph("MMK " + AMOUNT_FORMAT.format(booking.getTotalPrice()), amountFont));

			paymentTable.addCell(amountCell);

			addContainer(mainContent, paymentTable, 9);

			// =========================
			// MAIN FOOTER
			// =========================

			PdfPCell mainFooter = cell(paragraph("THANK YOU FOR CHOOSING SWIFTBUS EXPRESS", headerLabelFont), DEEP, 12,
					12, 14, 10);

			mainFooter.addElement(
					paragraph("Please arrive at the station at least 45 minutes before departure.", subtitleFont));

			mainContent.addCell(mainFooter);

			// =================================================
			// PASSENGER STUB CONTENT
			// =================================================

			PdfPTable stubContent = new PdfPTable(1);
			stubContent.setWidthPercentage(100);

			// =========================
			// STUB HEADER
			// =========================

			PdfPCell stubHeader = cell(paragraph("SWIFTBUS", stubTitleFont), PRIMARY, 22, 22, 12, 12);

			stubHeader.addElement(paragraph("EXPRESS", FontFactory.getFont(FontFactory.HELVETICA_BOLD, 9, WHITE)));

			stubHeader.addElement(paragraph("PASSENGER COPY",
					FontFactory.getFont(FontFactory.HELVETICA_BOLD, 7, new Color(215, 237, 244))));

			stubContent.addCell(stubHeader);

			// =========================
			// STUB BOOKING REFERENCE
			// =========================

			PdfPCell referenceCell = cell(paragraph("BOOKING REFERENCE", labelFont), PALE_BLUE, 22, 22, 12, 12);

			referenceCell.addElement(paragraph("SWB-" + booking.getId(), stubReferenceFont));

			referenceCell.addElement(paragraph("PAYMENT SUCCESSFUL", statusFont));

			stubContent.addCell(referenceCell);

			// =========================
			// STUB BARCODE
			// =========================

			Barcode128 barcode = new Barcode128();
			barcode.setCode("SWB-" + booking.getId());
			barcode.setCodeType(Barcode128.CODE128);
			barcode.setBarHeight(38f);
			barcode.setFont(null);

			Image barcodeImage = barcode.createImageWithBarcode(writer.getDirectContent(), Color.BLACK, Color.BLACK);

			barcodeImage.scaleToFit(170f, 48f);
			barcodeImage.setAlignment(Element.ALIGN_CENTER);

			PdfPCell barcodeCell = new PdfPCell();
			barcodeCell.setBorder(Rectangle.NO_BORDER);
			barcodeCell.setBackgroundColor(WHITE);
			barcodeCell.setPadding(12);
			barcodeCell.setHorizontalAlignment(Element.ALIGN_CENTER);
			barcodeCell.setVerticalAlignment(Element.ALIGN_MIDDLE);

			barcodeCell.addElement(barcodeImage);

			Paragraph barcodeText = new Paragraph("SWB-" + booking.getId(),
					FontFactory.getFont(FontFactory.HELVETICA_BOLD, 8, DARK));

			barcodeText.setAlignment(Element.ALIGN_CENTER);
			barcodeText.setSpacingBefore(5);

			barcodeCell.addElement(barcodeText);

			stubContent.addCell(barcodeCell);

			// =========================
			// STUB FOOTER
			// =========================

			PdfPCell stubFooter = cell(paragraph("PRESENT THIS BARCODE WHEN BOARDING",
					FontFactory.getFont(FontFactory.HELVETICA_BOLD, 7, WHITE)), DARK, 15, 15, 9, 9);

			stubFooter.setHorizontalAlignment(Element.ALIGN_CENTER);

			stubContent.addCell(stubFooter);

			// =================================================
			// OUTER TICKET
			// Main ticket | Perforation | Stub
			// =================================================

			PdfPTable ticket = new PdfPTable(3);
			ticket.setWidthPercentage(100);
			ticket.setWidths(new float[] { 68f, 2f, 30f });
			ticket.setHorizontalAlignment(Element.ALIGN_CENTER);

			// Main ticket container.
			PdfPCell mainCell = new PdfPCell(mainContent);
			mainCell.setBorder(Rectangle.NO_BORDER);
			mainCell.setPadding(0);
			mainCell.setVerticalAlignment(Element.ALIGN_MIDDLE);

			ticket.addCell(mainCell);

			// Dotted perforation divider.
			ticket.addCell(separatorCell());

			// Passenger stub container.
			PdfPCell stubCell = new PdfPCell(stubContent);
			stubCell.setBorder(Rectangle.NO_BORDER);
			stubCell.setPadding(0);
			stubCell.setVerticalAlignment(Element.ALIGN_MIDDLE);

			ticket.addCell(stubCell);

			// =========================
			// OUTER FRAME
			// =========================

			PdfPTable frame = new PdfPTable(1);
			frame.setWidthPercentage(100);
			frame.setSpacingBefore(20f);

			PdfPCell frameCell = new PdfPCell(ticket);
			frameCell.setBorder(Rectangle.BOX);
			frameCell.setBorderColor(BORDER);
			frameCell.setBorderWidth(1.2f);
			frameCell.setPadding(0);

			frame.addCell(frameCell);

			document.add(frame);

			// =========================
			// BOTTOM NOTICE
			// =========================

			Paragraph notice = new Paragraph("SWIFTBUS EXPRESS  |  OFFICIAL ELECTRONIC TICKET",
					FontFactory.getFont(FontFactory.HELVETICA_BOLD, 8, MUTED));

			notice.setAlignment(Element.ALIGN_CENTER);
			notice.setSpacingBefore(12f);

			document.add(notice);

			document.close();

			return output.toByteArray();

		} catch (DocumentException e) {

			throw new IllegalStateException("Failed to generate the PDF ticket.", e);

		} catch (IOException e) {

			throw new IllegalStateException("Failed to create the PDF output.", e);
		}
	}

	// =================================================
	// HELPER METHODS
	// =================================================

	private void addContainer(PdfPTable parent, PdfPTable child, float padding) {

		PdfPCell container = new PdfPCell(child);

		container.setBorder(Rectangle.NO_BORDER);
		container.setPadding(padding);

		parent.addCell(container);
	}

	// Create the perforation cell.
	private PdfPCell separatorCell() {

		PdfPCell cell = new PdfPCell();

		cell.setBorder(Rectangle.NO_BORDER);
		cell.setPadding(0);
		cell.setCellEvent(new PerforationLine());

		return cell;
	}

	// Draw a dotted vertical perforation line.
	private static class PerforationLine implements PdfPCellEvent {

		@Override
		public void cellLayout(PdfPCell cell, Rectangle position, PdfContentByte[] canvases) {

			PdfContentByte canvas = canvases[PdfPTable.LINECANVAS];

			float x = (position.getLeft() + position.getRight()) / 2f;

			canvas.saveState();

			canvas.setColorStroke(BORDER);
			canvas.setLineWidth(1f);
			canvas.setLineDash(1f, 3f);

			canvas.moveTo(x, position.getBottom() + 5f);

			canvas.lineTo(x, position.getTop() - 5f);

			canvas.stroke();
			canvas.restoreState();
		}
	}

	// Create a paragraph with null protection.
	private Paragraph paragraph(String text, Font font) {

		return new Paragraph(text == null || text.isBlank() ? "-" : text, font);
	}

	// Create a styled PDF cell.
	private PdfPCell cell(Paragraph content, Color background, float top, float bottom, float left, float right) {

		PdfPCell cell = new PdfPCell(content);

		cell.setBackgroundColor(background);
		cell.setBorder(Rectangle.NO_BORDER);

		cell.setPaddingTop(top);
		cell.setPaddingBottom(bottom);
		cell.setPaddingLeft(left);
		cell.setPaddingRight(right);

		cell.setVerticalAlignment(Element.ALIGN_MIDDLE);

		return cell;
	}

	// Create label + value information cell.
	private PdfPCell infoCell(String label, String value, Font labelFont, Font valueFont) {

		PdfPCell cell = new PdfPCell();

		cell.setBorder(Rectangle.NO_BORDER);
		cell.setPadding(10);
		cell.setBackgroundColor(PALE_BLUE);

		cell.addElement(paragraph(label, labelFont));

		cell.addElement(paragraph(value, valueFont));

		return cell;
	}
}
