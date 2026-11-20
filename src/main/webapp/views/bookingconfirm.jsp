
<%@ include file="fragments/navbar.jsp" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<style>
.confirmation-page {
    --sb-primary: #0F6E8C;
    --sb-dark: #0A4F66;
    --sb-deep: #062E3D;
    --sb-gold: #F2A93B;
    --sb-bg: #F7F9FA;
    --sb-border: #DCE6EA;
    --sb-muted: #7A8B95;

    min-height: 100vh;
    padding: 28px 18px 48px;
    background: var(--sb-bg);
    color: var(--sb-deep);
    font-family: inherit;
}

.confirmation-page *,
.confirmation-page *::before,
.confirmation-page *::after {
    box-sizing: border-box;
}

.confirmation-container {
    width: 100%;
    max-width: 920px;
    margin: 0 auto;
}

/* Booking progress */
.confirmation-progress {
    padding: 16px 20px;
    margin-bottom: 24px;
    background: #fff;
    border: 1px solid var(--sb-border);
    border-radius: 14px;
    box-shadow: 0 4px 16px rgba(6, 46, 61, 0.04);
}

.progress-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 15px;
}

.progress-eyebrow {
    margin: 0;
    color: var(--sb-primary);
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 1.2px;
    text-transform: uppercase;
}

.progress-heading h2 {
    margin: 4px 0 0;
    font-size: 17px;
    font-weight: 800;
}

.progress-count {
    padding: 6px 10px;
    border: 1px solid #CDE8D5;
    border-radius: 8px;
    background: #EFF9F1;
    color: #287344;
    font-size: 10px;
    font-weight: 800;
    white-space: nowrap;
}

.progress-track {
    display: flex;
    align-items: center;
    gap: 9px;
}

.progress-step {
    display: flex;
    align-items: center;
    gap: 7px;
    flex-shrink: 0;
}

.progress-node {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 30px;
    height: 30px;
    border: 1px solid var(--sb-primary);
    border-radius: 9px;
    background: var(--sb-primary);
    color: #fff;
    font-size: 12px;
    font-weight: 800;
}

.progress-title {
    color: var(--sb-primary);
    font-size: 11px;
    font-weight: 700;
    white-space: nowrap;
}

.progress-connector {
    flex: 1;
    min-width: 8px;
    height: 2px;
    border-radius: 5px;
    background: var(--sb-primary);
}

/* Success hero */
.success-card {
    padding: 32px 24px;
    margin-bottom: 20px;
    text-align: center;
    background: #fff;
    border: 1px solid var(--sb-border);
    border-radius: 18px;
    box-shadow: 0 5px 22px rgba(6, 46, 61, 0.045);
}

.success-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 66px;
    height: 66px;
    margin: 0 auto 17px;
    border-radius: 50%;
    background: #EAF7EE;
    color: #27834B;
}

.success-icon svg {
    width: 33px;
    height: 33px;
}

.success-eyebrow {
    margin: 0 0 8px;
    color: #27834B;
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 1.4px;
    text-transform: uppercase;
}

.success-title {
    margin: 0;
    color: var(--sb-deep);
    font-size: clamp(25px, 4vw, 32px);
    font-weight: 800;
    line-height: 1.25;
}

.success-description {
    max-width: 460px;
    margin: 11px auto 0;
    color: var(--sb-muted);
    font-size: 13px;
    line-height: 1.7;
}

.booking-id-pill {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    margin-top: 20px;
    padding: 10px 15px;
    border: 1px solid #DCECF1;
    border-radius: 10px;
    background: #F2F8FA;
    color: var(--sb-dark);
    font-size: 12px;
    font-weight: 700;
}

.booking-id-value {
    color: var(--sb-primary);
    font-weight: 800;
    overflow-wrap: anywhere;
}

/* Booking details */
.confirmation-details {
    overflow: hidden;
    background: #fff;
    border: 1px solid var(--sb-border);
    border-radius: 16px;
    box-shadow: 0 5px 20px rgba(6, 46, 61, 0.045);
}

.details-header {
    padding: 20px 23px 17px;
    border-bottom: 1px solid #EDF1F3;
}

.details-eyebrow {
    margin-bottom: 6px;
    color: var(--sb-primary);
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 1.2px;
    text-transform: uppercase;
}

.details-title {
    margin: 0;
    font-size: 20px;
    font-weight: 800;
}

.details-subtitle {
    margin: 6px 0 0;
    color: var(--sb-muted);
    font-size: 12px;
    line-height: 1.6;
}

.details-content {
    padding: 22px 23px;
}

.detail-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 20px 16px;
}

.detail-item {
    min-width: 0;
    padding: 14px;
    border: 1px solid #E8EEF0;
    border-radius: 11px;
    background: #FCFDFD;
}

.detail-label {
    margin-bottom: 7px;
    color: var(--sb-muted);
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 0.55px;
    text-transform: uppercase;
}

.detail-value {
    color: var(--sb-deep);
    font-size: 13px;
    font-weight: 700;
    line-height: 1.6;
    overflow-wrap: anywhere;
}

.transaction-value {
    color: var(--sb-primary);
}

.payment-status {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 5px 9px;
    border-radius: 7px;
    background: #EFF9F1;
    color: #287344;
    font-size: 11px;
    font-weight: 800;
}

.payment-status-dot {
    width: 7px;
    height: 7px;
    border-radius: 50%;
    background: #2E9B57;
}

/* Total */
.total-panel {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    margin-top: 21px;
    padding: 19px;
    border-radius: 12px;
    background: var(--sb-deep);
    color: #fff;
}

.total-label {
    font-size: 12px;
    font-weight: 700;
}

.total-caption {
    margin-top: 5px;
    color: #B9CDD4;
    font-size: 10px;
}

.total-amount {
    color: #FFD58B;
    font-size: clamp(20px, 4vw, 27px);
    font-weight: 800;
    text-align: right;
    overflow-wrap: anywhere;
}

.total-currency {
    margin-left: 4px;
    font-size: 12px;
    font-weight: 700;
}

/* Footer actions */
.confirmation-footer {
    display: flex;
    justify-content: center;
    margin-top: 22px;
}

.home-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    min-height: 46px;
    padding: 12px 22px;
    border: 1px solid var(--sb-gold);
    border-radius: 10px;
    background: var(--sb-gold);
    color: var(--sb-deep);
    font-size: 12px;
    font-weight: 800;
    text-decoration: none;
    transition: background 0.2s ease, transform 0.2s ease;
}

.home-button:hover {
    border-color: #D98A1A;
    background: #D98A1A;
    color: #fff;
    transform: translateY(-1px);
}

.confirmation-note {
    margin: 17px 0 0;
    color: var(--sb-muted);
    font-size: 10px;
    line-height: 1.7;
    text-align: center;
}


/* Download PDF Ticket */
.download-ticket-btn {
    display: flex;
    width: fit-content;
    align-items: center;
    justify-content: center;
    gap: 9px;
    min-height: 42px;
    padding: 10px 17px;
    
    margin: auto;
    margin-top: 20px;

    border: 1px solid #CDE0E7;
    border-radius: 9px;
    background: #FFFFFF;
    color: #0F6E8C;

    font-size: 12px;
    font-weight: 700;
    text-decoration: none;

    transition: all 0.2s ease;
}

.download-ticket-btn:hover {
    border-color: #0F6E8C;
    background: #F0F7F9;
    color: #0A4F66;
    transform: translateY(-1px);
}

.download-ticket-btn .fa-file-pdf {
    font-size: 15px;
    color: red;
}

.download-ticket-btn .download-arrow {
    margin-left: 3px;
    font-size: 11px;
}

@media (prefers-reduced-motion: reduce) {
    .download-ticket-btn {
        transition: none;
    }
}


/* Responsive */
@media (max-width: 650px) {
    .confirmation-page {
        padding: 16px 10px 32px;
    }

    .confirmation-progress {
        padding: 13px 10px;
        margin-bottom: 15px;
    }

    .progress-heading {
        margin-bottom: 12px;
    }

    .progress-track {
        gap: 5px;
    }

    .progress-step {
        gap: 5px;
    }

    .progress-node {
        width: 27px;
        height: 27px;
        border-radius: 8px;
        font-size: 11px;
    }

    .progress-title {
        font-size: 9px;
    }

    .progress-connector {
        min-width: 4px;
    }

    .success-card {
        padding: 27px 17px;
        border-radius: 14px;
    }

    .success-icon {
        width: 58px;
        height: 58px;
    }

    .details-header {
        padding: 18px 16px 15px;
    }

    .details-content {
        padding: 16px;
    }

    .detail-grid {
        gap: 11px;
    }

    .detail-item {
        padding: 11px;
    }

    .detail-label {
        font-size: 9px;
    }

    .detail-value {
        font-size: 12px;
    }

    .total-panel {
        padding: 15px;
    }
}

@media (max-width: 390px) {
    .progress-caption {
        display: none;
    }

    .progress-title {
        font-size: 8px;
    }

    .progress-step {
        gap: 4px;
    }

    .detail-grid {
        grid-template-columns: minmax(0, 1fr);
    }

    .total-panel {
        align-items: flex-start;
        flex-direction: column;
    }

    .total-amount {
        text-align: left;
    }
}

@media (prefers-reduced-motion: reduce) {
    .home-button {
        transition: none;
    }
}
</style>

<main class="confirmation-page">
    <div class="confirmation-container">

        <!-- Booking progress -->
        <section class="confirmation-progress"
                 aria-label="Booking progress">

            <div class="progress-heading">
                <div>
                    <p class="progress-eyebrow">Booking progress</p>
                    <h2>Your journey, completed</h2>
                </div>

                <span class="progress-count">4 of 4 completed</span>
            </div>

            <div class="progress-track">
                <div class="progress-step">
                    <span class="progress-node">&#10003;</span>
                    <span class="progress-title">Seats</span>
                </div>

                <span class="progress-connector"></span>

                <div class="progress-step">
                    <span class="progress-node">&#10003;</span>
                    <span class="progress-title">Traveller</span>
                </div>

                <span class="progress-connector"></span>

                <div class="progress-step">
                    <span class="progress-node">&#10003;</span>
                    <span class="progress-title">Payment</span>
                </div>

                <span class="progress-connector"></span>

                <div class="progress-step">
                    <span class="progress-node">&#10003;</span>
                    <span class="progress-title">Confirmed</span>
                </div>
            </div>
        </section>

        <!-- Success message -->
        <section class="success-card">
            <div class="success-icon" aria-hidden="true">
                <svg viewBox="0 0 24 24"
                     fill="none"
                     stroke="currentColor"
                     stroke-width="2.2"
                     stroke-linecap="round"
                     stroke-linejoin="round">
                    <path d="M5 12.5l4.5 4.5L19 7"></path>
                </svg>
            </div>

            <p class="success-eyebrow">Payment successful</p>

            <h1 class="success-title">Booking Confirmed!</h1>

            <p class="success-description">
                Your booking has been confirmed successfully.
                Keep your booking ID and transaction reference
                for future reference.
            </p>

            <div class="booking-id-pill">
                <span>Booking ID</span>
                <span class="booking-id-value">
                    <c:out value="${bookingId}" />
                </span>
            </div>
        </section>

        <!-- Confirmation details -->
        <section class="confirmation-details">

            <header class="details-header">
                <div class="details-eyebrow">Your reservation</div>
                <h2 class="details-title">Payment Summary</h2>
                <p class="details-subtitle">
                    Review the payment information for your confirmed booking.
                </p>
            </header>

            <div class="details-content">

                <div class="detail-grid">

                    <div class="detail-item">
                        <div class="detail-label">Booking ID</div>
                        <div class="detail-value">
                            <c:out value="${bookingId}" />
                        </div>
                    </div>

                    <div class="detail-item">
                        <div class="detail-label">Payment Method</div>
                        <div class="detail-value">
                            <c:out value="${paymentMethod}" />
                        </div>
                    </div>

                    <div class="detail-item">
                        <div class="detail-label">Transaction Reference</div>
                        <div class="detail-value transaction-value">
                            <c:out value="${transactionReference}" />
                        </div>
                    </div>

                    <div class="detail-item">
                        <div class="detail-label">Payment Status</div>
                        <div class="detail-value">
                            <span class="payment-status">
							    <span class="payment-status-dot"></span>
							    <c:out value="${paymentStatus}" />
							</span>
                        </div>
                    </div>

                </div>

                <div class="total-panel">
                    <div>
                        <div class="total-label">Total Amount Paid</div>
                        <div class="total-caption">
                            Amount for this booking
                        </div>
                    </div>

                    <div class="total-amount">
                        <fmt:formatNumber
                            value="${totalAmount}"
                            type="number"
                            groupingUsed="true"
                            maxFractionDigits="2" />
                        <span class="total-currency">MMK</span>
                    </div>
                </div>

            </div>
        </section>



<a href="${pageContext.request.contextPath}/booking/${bookingId}/ticket.pdf"
   class="download-ticket-btn">
    <i class="fa-solid fa-file-pdf" aria-hidden="true"></i>
    <span>Download PDF Ticket</span>
    <i class="fa-solid fa-arrow-down download-arrow" aria-hidden="true"></i>
</a>



        <!-- Actions -->
        <div class="confirmation-footer">
            <a class="home-button"
               href="${pageContext.request.contextPath}/">
                <span aria-hidden="true">&#8592;</span>
                Back to Home
            </a>
        </div>

        <p class="confirmation-note">
            Please keep your transaction reference for your records.
        </p>

    </div>
</main>
