
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mock Payment Gateway | SwiftBus</title>

    <style>
        :root {
            --primary: #0F6E8C;
            --primary-dark: #0A4F66;
            --deep: #062E3D;
            --orange: #F2A93B;
            --background: #F7F9FA;
            --border: #DCE5E9;
            --text: #18323D;
            --muted: #637780;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 32px 16px;
            font-family: Arial, Helvetica, sans-serif;
            background: var(--background);
            color: var(--text);
        }

        .gateway {
            width: 100%;
            max-width: 540px;
            margin: 0 auto;
        }

        .brand {
            text-align: center;
            margin-bottom: 22px;
        }

        .brand h1 {
            margin: 0 0 7px;
            color: var(--deep);
            font-size: 25px;
        }

        .brand p {
            margin: 0;
            color: var(--muted);
            font-size: 14px;
        }

        .demo-notice {
            padding: 13px 15px;
            margin-bottom: 18px;
            border: 1px solid #F0D49B;
            border-radius: 10px;
            background: #FFF7E5;
            color: #77520D;
            font-size: 13px;
            line-height: 1.6;
        }

        .card {
            padding: 24px;
            background: white;
            border: 1px solid var(--border);
            border-radius: 16px;
            box-shadow: 0 8px 28px rgba(6, 46, 61, 0.06);
        }

        .card h2 {
            margin: 0 0 6px;
            font-size: 19px;
        }

        .subtitle {
            margin: 0 0 22px;
            color: var(--muted);
            font-size: 13px;
            line-height: 1.5;
        }

        .amount-label {
            margin-bottom: 8px;
            color: var(--muted);
            font-size: 13px;
        }

        .amount {
            margin-bottom: 22px;
            color: var(--primary-dark);
            font-size: 32px;
            font-weight: 700;
            overflow-wrap: anywhere;
        }

        .details {
            padding: 15px;
            margin-bottom: 22px;
            background: #F7FAFB;
            border: 1px solid var(--border);
            border-radius: 10px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            gap: 14px;
            padding: 8px 0;
            font-size: 13px;
        }

        .detail-row + .detail-row {
            border-top: 1px solid #E7EEF1;
        }

        .detail-label {
            color: var(--muted);
        }

        .detail-value {
            text-align: right;
            font-weight: 600;
            overflow-wrap: anywhere;
        }

        .section-label {
            display: block;
            margin-bottom: 10px;
            font-size: 14px;
            font-weight: 700;
        }

        .result-button {
            display: block;
            width: 100%;
            padding: 13px 16px;
            margin-top: 10px;
            border: 0;
            border-radius: 9px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s, transform 0.2s;
        }

        .result-button:hover {
            transform: translateY(-1px);
        }

        .success-button {
            color: white;
            background: var(--primary);
        }

        .success-button:hover {
            background: var(--primary-dark);
        }

        .failure-button {
            color: #A12A2A;
            background: #FFF0F0;
            border: 1px solid #F1C7C7;
        }

        .failure-button:hover {
            background: #FFE2E2;
        }

        .footer-note {
            margin: 18px 0 0;
            text-align: center;
            color: var(--muted);
            font-size: 12px;
            line-height: 1.6;
        }

        @media (max-width: 480px) {
            body {
                padding: 20px 12px;
            }

            .card {
                padding: 19px;
            }

            .amount {
                font-size: 27px;
            }
        }
    </style>
</head>

<body>
<div class="gateway">

    <header class="brand">
        <h1>SwiftBus Mock Gateway</h1>
        <p>Development payment simulator</p>
    </header>

    <div class="demo-notice">
        <strong>Demo mode only.</strong>
        This page does not connect to Wave Pay or any bank.
        Do not enter real banking details, passwords, or OTP codes.
    </div>

    <main class="card">
        <h2>Complete your test payment</h2>
        <p class="subtitle">
            Select an outcome below to test the booking payment flow.
        </p>

        <div class="amount-label">Amount to simulate</div>

        <div class="amount">
            <fmt:formatNumber value="${payment.amount}"
                              groupingUsed="true"
                              minFractionDigits="0"
                              maxFractionDigits="2" /> MMK
        </div>

        <div class="details">
            <div class="detail-row">
                <span class="detail-label">Booking ID</span>
                <span class="detail-value">
                    <c:out value="${payment.booking.id}" />
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Bus number</span>
                <span class="detail-value">
                    <c:out value="${mockBusNo}" />
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Schedule ID</span>
                <span class="detail-value">
                    <c:out value="${mockScheduleId}" />
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Payment method</span>
                <span class="detail-value">
                    <c:out value="${payment.paymentMethod}" />
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Payment status</span>
                <span class="detail-value">PENDING</span>
            </div>
        </div>

        <span class="section-label">Choose a simulated result</span>

        <form action="${pageContext.request.contextPath}/booking/mock-payment/result"
              method="post">

            <input type="hidden"
                   name="${_csrf.parameterName}"
                   value="${_csrf.token}" />

            <button type="submit"
                    name="result"
                    value="SUCCESS"
                    class="result-button success-button">
                Simulate Successful Payment
            </button>

            <button type="submit"
                    name="result"
                    value="FAILURE"
                    class="result-button failure-button">
                Simulate Failed Payment
            </button>
        </form>
    </main>

    <p class="footer-note">
        This simulator is for local development and testing only.
        A real payment integration requires verified provider-side payment confirmation.
    </p>

</div>
</body>
</html>
