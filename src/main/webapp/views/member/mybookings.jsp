<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@ include file="../fragments/navbar.jsp" %>

<style>
:root {
    --sb-primary: #0F6E8C;
    --sb-primary-dark: #0A4F66;
    --sb-deep: #062E3D;
    --sb-orange: #F2A93B;
    --sb-bg: #F7F9FA;
    --sb-text: #263746;
    --sb-muted: #84939C;
    --sb-border: #E7EDF0;
}

.bookings-page,
.bookings-page * {
    box-sizing: border-box;
}

.bookings-page {
    min-height: 100vh;
    padding: 42px 24px 70px;
    background: var(--sb-bg);
    color: var(--sb-text);
    font-family: 'Open Sans', sans-serif;
}

.bookings-container {
    max-width: 1180px;
    margin: 0 auto;
}

/* PAGE HEADER */

.bookings-heading {
    margin-bottom: 30px;
}

.bookings-heading .eyebrow {
    color: var(--sb-primary);
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 1.8px;
    text-transform: uppercase;
}

.bookings-heading h1 {
    margin: 8px 0;
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 29px;
    font-weight: 800;
    letter-spacing: -0.8px;
}

.bookings-heading p {
    margin: 0;
    color: var(--sb-muted);
    font-size: 13px;
}

/* MAIN LAYOUT */

.bookings-layout {
    display: grid;
    grid-template-columns: 255px minmax(0, 1fr);
    align-items: start;
    gap: 22px;
}

/* SIDEBAR */

.bookings-sidebar {
    padding: 20px 14px;
    border: 1px solid var(--sb-border);
    border-radius: 15px;
    background: white;
}

.sidebar-title {
    padding: 0 12px;
    margin: 0 0 13px;
    color: #9AA8AF;
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 1.4px;
}

.account-menu {
    display: flex;
    flex-direction: column;
    gap: 5px;
}

.account-menu a {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    border-radius: 9px;
    color: #64748B;
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    transition: 0.2s ease;
}

.account-menu a i {
    width: 18px;
    text-align: center;
    font-size: 15px;
}

.account-menu a:hover,
.account-menu a.active {
    background: #EAF3F6;
    color: var(--sb-primary);
}

.account-menu a.active {
    box-shadow: inset 3px 0 var(--sb-orange);
}

.sidebar-divider {
    height: 1px;
    margin: 18px 0;
    background: var(--sb-border);
}

.account-menu a.logout {
    color: #DC6666;
}

.account-menu a.logout:hover {
    background: #FFF1F1;
}

/* BOOKING CONTENT */

.bookings-content {
    min-width: 0;
    padding: 27px;
    border: 1px solid var(--sb-border);
    border-radius: 15px;
    background: white;
}

.content-header {
    padding-bottom: 21px;
    margin-bottom: 22px;
    border-bottom: 1px solid var(--sb-border);
}

.content-header h3 {
    margin: 0 0 5px;
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 17px;
    font-weight: 800;
}

.content-header p {
    margin: 0;
    color: var(--sb-muted);
    font-size: 11px;
}

/* FILTER TABS */

.booking-filters {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
    padding-bottom: 21px;
    margin-bottom: 20px;
    border-bottom: 1px solid var(--sb-border);
}

.filter-tab {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-height: 36px;
    padding: 0 15px;
    border: 1px solid var(--sb-border);
    border-radius: 8px;
    background: white;
    color: #64748B;
    font-size: 11px;
    font-weight: 700;
    text-decoration: none;
    transition: 0.2s ease;
}

.filter-tab:hover {
    border-color: #B8D4DE;
    background: #F4F9FA;
    color: var(--sb-primary);
}

.filter-tab.active {
    border-color: var(--sb-primary);
    background: var(--sb-primary);
    color: white;
}

/* BOOKING CARD */

.booking-list {
    display: flex;
    flex-direction: column;
    gap: 15px;
}

.booking-card {
    overflow: hidden;
    border: 1px solid var(--sb-border);
    border-radius: 12px;
    background: white;
    transition: 0.2s ease;
}

.booking-card:hover {
    border-color: #C9DDE4;
    box-shadow: 0 7px 20px rgba(6, 46, 61, 0.05);
}

.booking-card-top {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    padding: 15px 18px;
    border-bottom: 1px solid var(--sb-border);
    background: #FCFDFD;
}

.booking-reference {
    color: var(--sb-muted);
    font-size: 10px;
    font-weight: 700;
}

.booking-reference strong {
    margin-left: 5px;
    color: var(--sb-deep);
    font-size: 11px;
}

/* STATUS */

.booking-status {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 5px 10px;
    border-radius: 20px;
    font-size: 9px;
    font-weight: 800;
    letter-spacing: 0.4px;
    text-transform: uppercase;
    white-space: nowrap;
}

.status-pending {
    background: #FFF5E5;
    color: #B8750D;
}

.status-confirmed {
    background: #EAF7F0;
    color: #23865C;
}

.status-completed {
    background: #EAF3F6;
    color: var(--sb-primary);
}

.status-cancelled {
    background: #FFF0F0;
    color: #CF5555;
}

/* ROUTE */

.booking-card-body {
    padding: 19px 18px;
}

.route-section {
    display: grid;
    grid-template-columns: minmax(0, 1fr) 90px minmax(0, 1fr);
    align-items: center;
    gap: 12px;
}

.route-location {
    min-width: 0;
}

.route-location.end {
    text-align: right;
}

.route-label {
    display: block;
    margin-bottom: 7px;
    color: var(--sb-muted);
    font-size: 9px;
    font-weight: 800;
    letter-spacing: 0.8px;
    text-transform: uppercase;
}

.route-location strong {
    display: block;
    overflow-wrap: anywhere;
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 14px;
    font-weight: 800;
}

.route-line {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 5px;
    color: var(--sb-primary);
}

.route-line::before,
.route-line::after {
    content: "";
    flex: 1;
    height: 1px;
    background: #C9DDE4;
}

.route-line i {
    font-size: 15px;
}

/* BOOKING DETAILS */

.booking-details {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 15px;
    padding-top: 18px;
    margin-top: 18px;
    border-top: 1px dashed var(--sb-border);
}

.detail-item span {
    display: block;
    margin-bottom: 5px;
    color: var(--sb-muted);
    font-size: 9px;
    font-weight: 700;
    text-transform: uppercase;
}

.detail-item strong {
    display: block;
    overflow-wrap: anywhere;
    color: var(--sb-text);
    font-size: 11px;
    font-weight: 700;
}

/* CARD FOOTER */

.booking-card-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    padding: 13px 18px;
    border-top: 1px solid var(--sb-border);
    background: #FCFDFD;
}

.seat-info {
    color: var(--sb-muted);
    font-size: 10px;
}

.seat-info strong {
    color: var(--sb-deep);
}

.booking-total {
    text-align: right;
}

.booking-total span {
    display: block;
    margin-bottom: 3px;
    color: var(--sb-muted);
    font-size: 9px;
    font-weight: 700;
    text-transform: uppercase;
}

.booking-total strong {
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 15px;
    font-weight: 800;
}

/* TICKET LINK */

.ticket-link {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    margin-top: 12px;
    color: var(--sb-primary);
    font-size: 10px;
    font-weight: 800;
    text-decoration: none;
}

.ticket-link:hover {
    color: #D98A1A;
}

/* EMPTY STATE */

.empty-bookings {
    padding: 55px 20px;
    text-align: center;
}

.empty-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 65px;
    height: 65px;
    margin: 0 auto 17px;
    border-radius: 50%;
    background: #EAF3F6;
    color: var(--sb-primary);
    font-size: 25px;
}

.empty-bookings h4 {
    margin: 0 0 8px;
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 15px;
}

.empty-bookings p {
    margin: 0 0 18px;
    color: var(--sb-muted);
    font-size: 11px;
}

.browse-buses {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 10px 16px;
    border-radius: 8px;
    background: var(--sb-orange);
    color: var(--sb-deep);
    font-size: 11px;
    font-weight: 800;
    text-decoration: none;
}

.browse-buses:hover {
    background: #E59A27;
}


.logout-button {
    width: 100%;
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    border: none;
    border-radius: 9px;
    background: transparent;
    color: #DC6666;
    font-family: 'Open Sans', sans-serif;
    font-size: 12px;
    font-weight: 700;
    text-align: left;
    cursor: pointer;
    transition: 0.2s ease;
}

 .logout-button i {
    width: 18px;
    text-align: center;
    font-size: 15px;
}

 .logout-button:hover {
    background: #FFF1F1;
}

/* TESTIMONIAL SECTION */

.testimonial-section {
    padding: 18px;
    border-top: 1px solid var(--sb-border);
    background: #FAFCFD;
}

.testimonial-heading {
    margin-bottom: 12px;
}

.testimonial-heading h4 {
    margin: 0 0 5px;
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 13px;
    font-weight: 800;
}

.testimonial-heading p {
    margin: 0;
    color: var(--sb-muted);
    font-size: 10px;
}

/* EXISTING TESTIMONIAL PREVIEW */

.testimonial-preview {
    display: flex;
    flex-direction: column;
    gap: 10px;
}

.testimonial-preview-top {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
}

.testimonial-stars {
    display: flex;
    gap: 3px;
    color: #F2A93B;
    font-size: 19px;
    letter-spacing: 1px;
}

.testimonial-comment {
    margin: 0;
    color: #52636D;
    font-size: 11px;
    line-height: 1.7;
    overflow-wrap: anywhere;
}

.testimonial-preview-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
}

.testimonial-preview[hidden],
.testimonial-form[hidden] {
    display: none !important;
}

/* TESTIMONIAL STATUS */

.testimonial-status {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    padding: 5px 9px;
    border-radius: 20px;
    font-size: 9px;
    font-weight: 800;
    text-transform: uppercase;
}

.testimonial-status.pending {
    background: #FFF5E5;
    color: #B8750D;
}

.testimonial-status.approved {
    background: #EAF7F0;
    color: #23865C;
}

.testimonial-status.rejected {
    background: #FFF0F0;
    color: #CF5555;
}



/* EDIT BUTTON */

.testimonial-edit {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 7px 11px;
    border: 1px solid #D8E7EC;
    border-radius: 7px;
    background: white;
    color: var(--sb-primary);
    font-family: 'Open Sans', sans-serif;
    font-size: 10px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.2s ease;
}

.testimonial-edit:hover {
    border-color: var(--sb-primary);
    background: #EAF3F6;
}

/* TESTIMONIAL FORM */

.testimonial-form {
    display: flex;
    flex-direction: column;
    gap: 12px;
    margin-top: 14px;
}

.testimonial-form[hidden] {
    display: none !important;
}

.testimonial-form label.form-label {
    display: block;
    margin-bottom: 6px;
    color: var(--sb-text);
    font-size: 10px;
    font-weight: 700;
}

.testimonial-form textarea {
    width: 100%;
    min-height: 85px;
    padding: 10px 12px;
    border: 1px solid var(--sb-border);
    border-radius: 8px;
    background: white;
    color: var(--sb-text);
    font-family: 'Open Sans', sans-serif;
    font-size: 11px;
    outline: none;
    resize: vertical;
}

.testimonial-form textarea:focus {
    border-color: var(--sb-primary);
}

/* INTERACTIVE STAR RATING */

.star-rating {
    display: flex;
    align-items: center;
    gap: 5px;
}

.star-input {
    position: absolute;
    width: 1px;
    height: 1px;
    opacity: 0;
}

.star-label {
    margin: 0;
    color: #D1D5DB;
    font-size: 20px;
    line-height: 1;
    cursor: pointer;
    transition: color 0.2s ease, transform 0.2s ease;
}

.star-label.is-active {
    color: #F2A93B;
}

.star-label:hover {
    transform: scale(1.12);
}

.star-input:focus-visible + .star-label {
    outline: 2px solid var(--sb-primary);
    outline-offset: 3px;
    border-radius: 3px;
}

/* FORM ACTIONS */

.testimonial-form-actions {
    display: flex;
    align-items: center;
    gap: 8px;
    flex-wrap: wrap;
}

.testimonial-submit {
    display: inline-flex;
    width: fit-content;
    align-items: center;
    gap: 7px;
    padding: 10px 16px;
    border: none;
    border-radius: 8px;
    background: var(--sb-primary);
    color: white;
    font-size: 10px;
    font-weight: 800;
    cursor: pointer;
    transition: 0.2s ease;
}

.testimonial-submit:hover {
    background: var(--sb-primary-dark);
}

.testimonial-cancel {
    padding: 10px 14px;
    border: 1px solid var(--sb-border);
    border-radius: 8px;
    background: white;
    color: #64748B;
    font-size: 10px;
    font-weight: 700;
    cursor: pointer;
}

.testimonial-cancel:hover {
    background: #F1F5F9;
}

.testimonial-form small {
    color: var(--sb-muted);
    font-size: 9px;
    line-height: 1.5;
}

.testimonial-alert {
    padding: 11px 14px;
    margin-bottom: 16px;
    border-radius: 8px;
    font-size: 11px;
}

.testimonial-alert.success {
    background: #EAF7F0;
    color: #23865C;
}

.testimonial-alert.error {
    background: #FFF0F0;
    color: #CF5555;
}
/* RESPONSIVE */

@media(max-width: 850px) {
    .bookings-layout {
        grid-template-columns: 1fr;
    }

    .bookings-sidebar {
        padding: 12px;
    }

    .account-menu {
        flex-direction: row;
        flex-wrap: wrap;
    }

    .account-menu a {
        flex: 1 1 140px;
    }

    .sidebar-title,
    .sidebar-divider {
        display: none;
    }
}

@media(max-width: 600px) {
    .bookings-page {
        padding: 28px 15px 45px;
    }

    .bookings-heading h1 {
        font-size: 24px;
    }

    .bookings-content {
        padding: 19px 14px;
    }

    .booking-filters {
        gap: 6px;
    }

    .filter-tab {
        padding: 0 10px;
        font-size: 10px;
    }

    .booking-card-top,
    .booking-card-footer {
        align-items: flex-start;
    }

    .route-section {
        grid-template-columns: minmax(0, 1fr) 45px minmax(0, 1fr);
        gap: 7px;
    }

    .route-location strong {
        font-size: 12px;
    }

    .booking-details {
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 13px;
    }

    .booking-card-footer {
        flex-direction: column;
    }

    .booking-total {
        text-align: left;
    }
}
</style>

<main class="bookings-page">
    <div class="bookings-container">

        <!-- PAGE HEADING -->
        <div class="bookings-heading">
            <span class="eyebrow">ACCOUNT CENTER</span>
            <h1>My Bookings</h1>
            <p>View and manage all your SwiftBus journeys in one place.</p>
        </div>

        <div class="bookings-layout">

            <!-- SIDEBAR -->
            <aside class="bookings-sidebar">

                <p class="sidebar-title">ACCOUNT MENU</p>

                <nav class="account-menu">

                    <a href="${root}/member/profile">
                        <i class="fa-regular fa-user"></i>
                        Personal information
                    </a>

                    <a href="${root}/member/bookings" class="active">
                        <i class="fa-solid fa-ticket"></i>
                        My bookings
                    </a>

                    <a href="${root}/member/profile#security">
                        <i class="fa-solid fa-lock"></i>
                        Security
                    </a>

                </nav>

                <div class="sidebar-divider"></div>

                <p class="sidebar-title">ACCOUNT</p>

                <nav class="account-menu">

                    <a href="${root}/home">
                        <i class="fa-solid fa-house"></i>
                        Back to home
                    </a>

                        <form action="${root}/signout" method="post">
                        <c:if test="${not empty _csrf}">
                            <input type="hidden"
                                   name="${_csrf.parameterName}"
                                   value="${_csrf.token}" />
                        </c:if>

                        <button type="submit"
                                class="logout-button">
                            <i class="fa-solid fa-arrow-right-from-bracket"></i>
                            Log out
                        </button>
                    </form>
                </nav>

            </aside>

            <!-- BOOKING CONTENT -->
            <section class="bookings-content">

				<c:if test="${not empty successMessage}">
				    <div class="testimonial-alert success">
				        <i class="fa-solid fa-circle-check"></i>
				        <c:out value="${successMessage}" />
				    </div>
				</c:if>
				
				<c:if test="${not empty errorMessage}">
				    <div class="testimonial-alert error">
				        <i class="fa-solid fa-circle-exclamation"></i>
				        <c:out value="${errorMessage}" />
				    </div>
				</c:if>

                <div class="content-header">
                    <h3>Your Booking History</h3>
                    <p>Check your trip details and booking status.</p>
                </div>

                <!-- FILTER TABS -->
                <nav class="booking-filters">

                    <a href="${root}/member/bookings?filter=all"
                       class="filter-tab ${activeFilter eq 'all' ? 'active' : ''}">
                        All
                    </a>

                    <a href="${root}/member/bookings?filter=upcoming"
                       class="filter-tab ${activeFilter eq 'upcoming' ? 'active' : ''}">
                        Upcoming
                    </a>

                    <a href="${root}/member/bookings?filter=pending"
                       class="filter-tab ${activeFilter eq 'pending' ? 'active' : ''}">
                        Pending
                    </a>

                    <a href="${root}/member/bookings?filter=past"
                       class="filter-tab ${activeFilter eq 'past' ? 'active' : ''}">
                        Past
                    </a>

                    <a href="${root}/member/bookings?filter=cancelled"
                       class="filter-tab ${activeFilter eq 'cancelled' ? 'active' : ''}">
                        Cancelled
                    </a>

                </nav>

                <!-- BOOKING LIST -->
                <c:choose>

                    <c:when test="${not empty bookings}">

                        <div class="booking-list">

                            <c:forEach var="booking" items="${bookings}">

                                <article class="booking-card">

                                    <div class="booking-card-top">

                                        <div class="booking-reference">
                                            BOOKING ID
                                            <strong>#${booking.id}</strong>
                                        </div>

                                        <c:choose>
                                            <c:when test="${booking.status eq 'PENDING'}">
                                                <span class="booking-status status-pending">
                                                    <i class="fa-solid fa-clock"></i>
                                                    Pending
                                                </span>
                                            </c:when>

                                            <c:when test="${booking.status eq 'CONFIRMED'}">
                                                <span class="booking-status status-confirmed">
                                                    <i class="fa-solid fa-circle-check"></i>
                                                    Confirmed
                                                </span>
                                            </c:when>

                                            <c:when test="${booking.status eq 'COMPLETED'}">
                                                <span class="booking-status status-completed">
                                                    <i class="fa-solid fa-check-double"></i>
                                                    Completed
                                                </span>
                                            </c:when>

                                            <c:when test="${booking.status eq 'CANCELLED'}">
                                                <span class="booking-status status-cancelled">
                                                    <i class="fa-solid fa-xmark-circle"></i>
                                                    Cancelled
                                                </span>
                                            </c:when>

                                            <c:otherwise>
                                                <span class="booking-status">
                                                    ${booking.status}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>

                                    </div>

                                    <!-- ROUTE -->
                                    <div class="booking-card-body">

                                        <div class="route-section">

                                            <div class="route-location">
                                                <span class="route-label">From</span>
                                                <strong>
                                                    <c:out value="${booking.schedule.route.startLocation}" />
                                                </strong>
                                            </div>

                                            <div class="route-line">
                                                <i class="fa-solid fa-bus"></i>
                                            </div>

                                            <div class="route-location end">
                                                <span class="route-label">To</span>
                                                <strong>
                                                    <c:out value="${booking.schedule.route.endLocation}" />
                                                </strong>
                                            </div>

                                        </div>

                                        <!-- DETAILS -->
                                        <div class="booking-details">

                                            <div class="detail-item">
                                                <span>Bus</span>
                                                <strong>
                                                    <c:out value="${booking.schedule.bus.busName}" />
                                                </strong>
                                            </div>

                                            <div class="detail-item">
                                                <span>Departure</span>
                                                <strong>
                                                    <c:out value="${booking.schedule.departureTime}" />
                                                </strong>
                                            </div>

                                            <div class="detail-item">
                                                <span>Booked on</span>
                                                <strong>
                                                    <c:out value="${booking.bookingTime}" />
                                                </strong>
                                            </div>

                                        </div>

                                        <!-- SEAT DETAILS -->
                                        <c:if test="${not empty booking.bookedSeats}">
                                            <a href="${root}/booking/${booking.id}/ticket.pdf"
                                               class="ticket-link">
                                                <i class="fa-solid fa-file-pdf"></i>
                                                Download ticket
                                            </a>
                                        </c:if>

                                    </div>

                                    <!-- FOOTER -->
                                    <div class="booking-card-footer">

                                        <div class="seat-info">
                                            <i class="fa-solid fa-chair"></i>
                                            <strong>${fn:length(booking.bookedSeats)}</strong>
                                            seat(s) booked
                                        </div>

                                        <div class="booking-total">
                                            <span>Total amount</span>
                                            <strong>
                                                <fmt:formatNumber
                                                    value="${booking.totalPrice}"
                                                    pattern="#,##0.##" />
                                                MMK
                                            </strong>
                                        </div>

                                    </div>


									<!-- TESTIMONIAL SECTION -->
									<c:if test="${booking.status eq 'COMPLETED'}">
										
										    <c:set var="existingTestimonial"
										           value="${testimonialByBookingId[booking.id]}" />
										
										    <c:choose>
										
										        
										        <c:when test="${not empty existingTestimonial}">
										
										            <div class="testimonial-section">
										
										              
										
										                <!-- REVIEW PREVIEW -->
										                <div class="testimonial-preview"
										                     id="testimonial-preview-${booking.id}">
										
															  <div class="testimonial-heading">
															                    <h4>Your testimonial</h4>
															                    <p>Thank you for sharing your journey with us.</p>
															                </div>
										                
										                    <div class="testimonial-preview-top">
										
										                        <!-- DISPLAY RATING STARS -->
										                        <div class="testimonial-stars">
										                            <c:forEach var="star" begin="1" end="5">
										                                <c:choose>
										                                    <c:when test="${star le existingTestimonial.rating}">
										                                        <span>&#9733;</span>
										                                    </c:when>
										                                    <c:otherwise>
										                                        <span style="color: #D1D5DB;">&#9733;</span>
										                                    </c:otherwise>
										                                </c:choose>
										                            </c:forEach>
										                        </div>
										
										                        <!-- TESTIMONIAL STATUS -->
										                        <c:choose>
										
										                            <c:when test="${existingTestimonial.status eq 'PENDING'}">
										                                <span class="testimonial-status pending">
										                                    <i class="fa-solid fa-clock"></i>
										                                    Pending review
										                                </span>
										                            </c:when>
										
										                            <c:when test="${existingTestimonial.status eq 'APPROVED'}">
										                                <span class="testimonial-status approved">
										                                    <i class="fa-solid fa-circle-check"></i>
										                                    Approved
										                                </span>
										                            </c:when>
										
										                            <c:when test="${existingTestimonial.status eq 'REJECTED'}">
										                                <span class="testimonial-status rejected">
										                                    <i class="fa-solid fa-circle-xmark"></i>
										                                    Rejected
										                                </span>
										                            </c:when>
										
										                        </c:choose>
										
										                    </div>
										
										                    <!-- COMMENT -->
										                    <p class="testimonial-comment">
										                        <c:out value="${existingTestimonial.comment}" />
										                    </p>
										
										                    <!-- EDIT BUTTON -->
										                    <div class="testimonial-preview-footer">
										
										                        <c:if test="${existingTestimonial.status eq 'PENDING'}">
										                            <small style="color: var(--sb-muted);">
										                                Waiting for admin approval.
										                            </small>
										                        </c:if>
										
										                        <c:if test="${existingTestimonial.status eq 'REJECTED'}">
										                            <small style="color: #CF5555;">
										                                You can edit and resubmit your testimonial.
										                            </small>
										                        </c:if>
										
										                        <button type="button"
										                                class="testimonial-edit"
										                                data-booking-id="${booking.id}"
										                                aria-expanded="false">
										
										                            <i class="fa-solid fa-pen-to-square"></i>
										                            Edit
										
										                        </button>
										
										                    </div>
										
										                </div>
										
										                <!-- EDIT FORM: HIDDEN INITIALLY -->
										                <form class="testimonial-form"
														      id="testimonial-form-${booking.id}"
														      action="${root}/member/testimonial/update"
														      method="post"
														      hidden>
														
														    <div class="testimonial-heading">
														        <h4>Edit your testimonial</h4>
														        <p>Update your rating and share your experience.</p>
														    </div>
														
														    <!-- CSRF -->
														    <c:if test="${not empty _csrf}">
														        <input type="hidden"
														               name="${_csrf.parameterName}"
														               value="${_csrf.token}" />
														    </c:if>
										
										                    <input type="hidden"
										                           name="bookingId"
										                           value="${booking.id}" />
										
										                    <!-- RATING -->
										                    <div>
										
										                        
										
										                       <div>
										    <label class="form-label">Your Rating</label>
										
										    <div class="star-rating">
										
										        <c:forEach var="star" begin="1" end="5">
										
										            <input type="radio"
										                   id="edit-rating-${booking.id}-${star}"
										                   name="rating"
										                   value="${star}"
										                   class="star-input"
										                   ${existingTestimonial.rating eq star ? 'checked' : ''}
										                   required />
										
										            <label for="edit-rating-${booking.id}-${star}"
										                   class="star-label"
										                   data-value="${star}">&#9733;</label>
										
										        </c:forEach>
										
										    </div>
										</div>
										                    </div>
										
										                    <!-- COMMENT -->
										                   	<div>
															    <label class="form-label"
															           for="edit-comment-${booking.id}">
															        Your Experience
															    </label>
															
															    <textarea id="edit-comment-${booking.id}"
															              name="comment"
															              maxlength="500"
															              placeholder="Tell us about your journey..."
															              required><c:out value="${existingTestimonial.comment}" /></textarea>
															</div>
										                   
										                    <!-- ACTIONS -->
										                    <div class="testimonial-form-actions">
										
										                        <button type="submit"
										                                class="testimonial-submit">
										
										                            <i class="fa-solid fa-floppy-disk"></i>
										                            Save Changes
										
										                        </button>
										
										                        <button type="button"
										                                class="testimonial-cancel"
										                                data-booking-id="${booking.id}">
										                            Cancel
										                        </button>
										
										                    </div>
										
										                    <small>
										                        Your updated testimonial will be reviewed by our admin
										                        before appearing on the homepage again.
										                    </small>
										
										                </form>
										
										            </div>
										
										        </c:when>
										
										        
										        <c:otherwise>
										
										            <div class="testimonial-section">
										
										                <div class="testimonial-heading">
										                    <h4>How was your journey?</h4>
										                    <p>Share your experience and help other passengers.</p>
										                </div>
										
										                <form class="testimonial-form"
										                      action="${root}/member/testimonial/submit"
										                      method="post">
										
										                    <c:if test="${not empty _csrf}">
										                        <input type="hidden"
										                               name="${_csrf.parameterName}"
										                               value="${_csrf.token}" />
										                    </c:if>
										
										                    <input type="hidden"
										                           name="bookingId"
										                           value="${booking.id}" />
										
										                    <!-- RATING -->
										                    <div>
										
										                        <label class="form-label">
										                            Your Rating
										                        </label>
										
										                        <div class="star-rating">
										
										                            <c:forEach var="star" begin="1" end="5">
										
										                                <input type="radio"
										                                       id="new-rating-${booking.id}-${star}"
										                                       name="rating"
										                                       value="${star}"
										                                       class="star-input"
										                                       required />
										
										                                <label for="new-rating-${booking.id}-${star}"
										                                       class="star-label"
										                                       data-value="${star}">&#9733;</label>
										
										                            </c:forEach>
										
										                        </div>
										
										                    </div>
										
										                    <!-- COMMENT -->
										                    <div>
										
										                        <label class="form-label"
										                               for="new-comment-${booking.id}">
										                            Your Experience
										                        </label>
										
										                        <textarea id="new-comment-${booking.id}"
										                                  name="comment"
										                                  maxlength="500"
										                                  placeholder="Tell us about your journey..."
										                                  required></textarea>
										
										                    </div>
										
										                    <button type="submit"
										                            class="testimonial-submit">
										
										                        <i class="fa-solid fa-paper-plane"></i>
										                        Submit Testimonial
										
										                    </button>
										
										                    <small>
										                        Your testimonial will appear on our homepage
										                        after admin approval.
										                    </small>
										
										                </form>
										
										            </div>
										
										        </c:otherwise>
										
										    </c:choose>
										
										</c:if>
										                             
                                </article>

                            </c:forEach>

                        </div>

                    </c:when>

                    
                    <c:otherwise>

                        <div class="empty-bookings">

                            <div class="empty-icon">
                                <i class="fa-solid fa-ticket"></i>
                            </div>

                            <h4>No bookings found</h4>

                            <p>
                                You don't have any bookings in this category yet.
                            </p>

                            <a href="${root}/bus" class="browse-buses">
                                <i class="fa-solid fa-magnifying-glass"></i>
                                Find a bus
                            </a>

                        </div>

                    </c:otherwise>

                </c:choose>

            </section>

        </div>
    </div>
    
    </main>
    
<script>
document.addEventListener('DOMContentLoaded', function () {


	document.querySelectorAll('.testimonial-edit').forEach(button => {

	    button.addEventListener('click', function () {

	        const section = this.closest('.testimonial-section');
	        const preview = section?.querySelector('.testimonial-preview');
	        const form = section?.querySelector('.testimonial-form');

	        if (!preview || !form) {
	            console.error('Testimonial elements not found:', {
	                section,
	                preview,
	                form
	            });
	            return;
	        }

	        
	        const ratingGroup = form.querySelector('.star-rating');

	        if (ratingGroup) {
	            const selected = ratingGroup.querySelector('.star-input:checked');

	            updateStars(
	                ratingGroup,
	                selected ? Number(selected.value) : 0
	            );
	        }

	        preview.hidden = true;
	        form.hidden = false;
	        

	        this.setAttribute('aria-expanded', 'true');
	    });

	});

	document.querySelectorAll('.testimonial-cancel').forEach(button => {

	    button.addEventListener('click', function () {

	        const section = this.closest('.testimonial-section');
	        const preview = section?.querySelector('.testimonial-preview');
	        const form = section?.querySelector('.testimonial-form');

	        if (!preview || !form) {
	            console.error('Testimonial elements not found:', {
	                section,
	                preview,
	                form
	            });
	            return;
	        }

	        form.reset();

	        const ratingGroup = form.querySelector('.star-rating');

	        if (ratingGroup) {
	            updateStars(ratingGroup);
	        }

	        form.hidden = true;
	        preview.hidden = false;

	        const editButton = preview.querySelector('.testimonial-edit');

	        if (editButton) {
	            editButton.setAttribute('aria-expanded', 'false');
	        }
	    });

	});



    // STAR RATING
    function updateStars(group, rating) {

        const stars = group.querySelectorAll('.star-label');

        stars.forEach(star => {

            const value = Number(star.dataset.value);

            star.classList.toggle(
                'is-active',
                value <= rating
            );

        });

    }


    document.querySelectorAll('.star-rating').forEach(group => {

        const labels = group.querySelectorAll('.star-label');
        const inputs = group.querySelectorAll('.star-input');

        // Restore selected rating on page load
        const selected = group.querySelector('.star-input:checked');

        updateStars(group, selected ? Number(selected.value) : 0);


        // Hover preview
        labels.forEach(label => {

            label.addEventListener('mouseenter', function () {

                updateStars(group, Number(this.dataset.value));

            });

        });


        // Save selected rating
        inputs.forEach(input => {

            input.addEventListener('change', function () {

                updateStars(group, Number(this.value));

            });

        });


        // Restore selected rating after mouse leaves
        group.addEventListener('mouseleave', function () {

            const checked = group.querySelector('.star-input:checked');

            updateStars(group, checked ? Number(checked.value) : 0);

        });

    });

});
</script>
</body>    
