
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="sf" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="root" value="${pageContext.request.contextPath}" scope="request" />

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Register | SwiftBus</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&family=Open+Sans:wght@400;500;600;700&display=swap"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

/* =====================================
   SWIFTBUS REGISTER PAGE
===================================== */

:root {
    --reg-primary: #0F6E8C;
    --reg-dark: #0A4F66;
    --reg-deep: #062E3D;
    --reg-orange: #F2A93B;
    --reg-orange-dark: #D98A1A;
    --reg-bg: #F7F9FA;
    --reg-text: #1E2933;
    --reg-muted: #718096;
    --reg-border: #E1E6E9;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: var(--reg-bg);
    color: var(--reg-text);
    font-family: 'Open Sans', sans-serif;
}

/* =====================================
   PAGE LAYOUT
===================================== */

.register-page {
    min-height: calc(100vh - 78px);
    padding: 32px 22px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.register-container {
    width: 100%;
    max-width: 1120px;
    display: grid;
    grid-template-columns: 0.82fr 1.18fr;
    background: white;
    border-radius: 24px;
    overflow: hidden;
    border: 1px solid rgba(225,230,233,.85);
    box-shadow: 0 18px 55px rgba(6,46,61,.09);
}

/* =====================================
   LEFT BRAND PANEL
===================================== */

.register-visual {
    position: relative;
    overflow: hidden;
    padding: 42px 36px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    color: white;

    background:
        radial-gradient(
            circle at 85% 15%,
            rgba(242,169,59,.23),
            transparent 32%
        ),
        linear-gradient(
            145deg,
            #062E3D,
            #0A4F66 58%,
            #0F6E8C
        );
}

.register-visual::before {
    content: "";
    position: absolute;
    width: 380px;
    height: 380px;
    border: 1px solid rgba(255,255,255,.10);
    border-radius: 50%;
    right: -190px;
    top: 150px;
}

.register-visual::after {
    content: "";
    position: absolute;
    width: 270px;
    height: 270px;
    border: 1px solid rgba(255,255,255,.09);
    border-radius: 50%;
    right: -120px;
    top: 205px;
}

.register-visual-content {
    position: relative;
    z-index: 2;
}

.register-tag {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 8px 13px;
    border-radius: 30px;
    background: rgba(255,255,255,.10);
    border: 1px solid rgba(255,255,255,.16);
    color: #F8D89E;
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 1px;
    text-transform: uppercase;
}

.register-tag i {
    color: var(--reg-orange);
}

.register-visual h1 {
    margin: 24px 0 14px;
    font-family: 'Poppins', sans-serif;
    font-size: clamp(28px, 3vw, 39px);
    line-height: 1.3;
    letter-spacing: -1px;
    font-weight: 800;
}

.register-visual h1 span {
    color: var(--reg-orange);
}

.register-visual-content > p {
    max-width: 350px;
    color: #C5DDE4;
    font-size: 12.5px;
    line-height: 1.8;
}

/* Illustration */

.register-illustration {
    position: relative;
    z-index: 2;
    min-height: 185px;
    margin: 22px 0;
    display: flex;
    align-items: center;
    justify-content: center;
}

.register-circle {
    position: absolute;
    width: 175px;
    height: 175px;
    border-radius: 50%;
    background: rgba(255,255,255,.06);
    border: 1px solid rgba(255,255,255,.09);
}

.register-circle::before {
    content: "";
    position: absolute;
    inset: 17px;
    border-radius: 50%;
    border: 1px dashed rgba(255,255,255,.18);
}

.register-bus {
    position: relative;
    z-index: 2;
    width: 94px;
    height: 94px;
    border-radius: 26px;
    background: linear-gradient(145deg,#F8BD59,#E99427);
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--reg-deep);
    font-size: 42px;
    box-shadow: 0 15px 35px rgba(0,0,0,.22);
    transform: rotate(-8deg);
}

.register-pin {
    position: absolute;
    z-index: 3;
    width: 38px;
    height: 38px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: rgba(255,255,255,.14);
    border: 1px solid rgba(255,255,255,.2);
    color: var(--reg-orange);
    font-size: 15px;
}

.register-pin-one {
    top: 10px;
    left: 16%;
}

.register-pin-two {
    bottom: 10px;
    right: 15%;
}

/* Benefits */

.register-benefits {
    position: relative;
    z-index: 2;
    display: flex;
    flex-direction: column;
    gap: 13px;
    padding-top: 20px;
    border-top: 1px solid rgba(255,255,255,.16);
}

.register-benefit {
    display: flex;
    align-items: center;
    gap: 11px;
    color: #D8E9ED;
    font-size: 11px;
    font-weight: 600;
}

.register-benefit i {
    color: var(--reg-orange);
    font-size: 14px;
    width: 17px;
}

/* =====================================
   RIGHT REGISTER PANEL
===================================== */

.register-form-panel {
    padding: 35px 42px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.register-heading {
    margin-bottom: 22px;
}

.register-heading .welcome-label {
    color: var(--reg-primary);
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    margin-bottom: 8px;
    display: block;
}

.register-heading h2 {
    font-family: 'Poppins', sans-serif;
    font-size: 27px;
    font-weight: 800;
    letter-spacing: -.8px;
    color: var(--reg-deep);
    margin: 0 0 6px;
}

.register-heading p {
    color: var(--reg-muted);
    font-size: 12px;
    line-height: 1.6;
    margin: 0;
}

/* Alert */

.register-alert {
    padding: 10px 12px;
    border-radius: 9px;
    margin-bottom: 17px;
    font-size: 11.5px;
    display: flex;
    align-items: center;
    gap: 9px;
    background: #FFF1F0;
    color: #C0392B;
    border: 1px solid #FADBD8;
}

/* Form sections */

.register-section {
    margin-bottom: 20px;
}

.register-section-heading {
    display: flex;
    align-items: center;
    gap: 9px;
    padding-bottom: 9px;
    margin-bottom: 13px;
    border-bottom: 1px solid var(--reg-border);
}

.register-section-number {
    width: 25px;
    height: 25px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 8px;
    background: rgba(242,169,59,.17);
    color: var(--reg-orange-dark);
    font-size: 10px;
    font-weight: 800;
}

.register-section-heading h3 {
    color: var(--reg-deep);
    font-size: 12px;
    font-weight: 800;
    margin: 0;
}

.register-section-heading p {
    color: var(--reg-muted);
    font-size: 9.5px;
    margin: 2px 0 0;
}

/* Form grid */

.register-grid {
    display: grid;
    grid-template-columns: repeat(2,minmax(0,1fr));
    gap: 12px 15px;
}

.register-field {
    min-width: 0;
}

.register-field.full-width {
    grid-column: 1 / -1;
}

.register-field label {
    display: block;
    color: #344653;
    font-size: 10.5px;
    font-weight: 700;
    margin-bottom: 5px;
}

/* Inputs */

.register-input,
.register-select {
    width: 100%;
    height: 38px;
    padding: 0 10px;
    border: 1px solid var(--reg-border);
    border-radius: 8px;
    background: #FBFCFD;
    color: var(--reg-text);
    font-family: 'Open Sans',sans-serif;
    font-size: 11px;
    outline: none;
    transition: all .2s ease;
}

.register-input::placeholder {
    color: #A8B2B9;
}

.register-input:focus,
.register-select:focus {
    border-color: var(--reg-primary);
    background: white;
    box-shadow: 0 0 0 3px rgba(15,110,140,.09);
}

.register-select {
    cursor: pointer;
}

/* NRC note */

.register-nrc-note {
    display: flex;
    align-items: center;
    gap: 7px;
    padding: 8px 10px;
    margin-bottom: 12px;
    border-radius: 7px;
    background: rgba(79,184,214,.08);
    color: var(--reg-muted);
    font-size: 10px;
    line-height: 1.5;
}

.register-nrc-note i {
    color: var(--reg-primary);
}

/* Errors */

.register-error {
    display: block;
    margin-top: 4px;
    color: #D64545;
    font-size: 9.5px;
    line-height: 1.4;
}

/* Submit */

.register-actions {
    padding-top: 16px;
    border-top: 1px solid var(--reg-border);
}

.register-submit {
    width: 100%;
    height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    border: none;
    border-radius: 9px;
    background: linear-gradient(110deg,var(--reg-orange),#F5B94F);
    color: var(--reg-deep);
    font-family: 'Open Sans',sans-serif;
    font-size: 12px;
    font-weight: 800;
    cursor: pointer;
    box-shadow: 0 6px 15px rgba(242,169,59,.20);
    transition: all .25s ease;
}

.register-submit:hover {
    background: var(--reg-orange-dark);
    color: white;
    transform: translateY(-2px);
    box-shadow: 0 9px 19px rgba(217,138,26,.25);
}

.register-login {
    margin-top: 14px;
    text-align: center;
    color: var(--reg-muted);
    font-size: 11px;
}

.register-login a {
    color: var(--reg-primary);
    font-weight: 800;
    text-decoration: none;
    margin-left: 4px;
}

.register-login a:hover {
    color: var(--reg-orange-dark);
    text-decoration: underline;
}

/* =====================================
   RESPONSIVE
===================================== */

@media(max-width: 900px) {

    .register-container {
        max-width: 580px;
        grid-template-columns: 1fr;
    }

    .register-visual {
        padding: 30px 32px 23px;
    }

    .register-visual h1 {
        font-size: 30px;
        margin: 16px 0 9px;
    }

    .register-visual-content > p {
        margin-bottom: 0;
    }

    .register-illustration {
        display: none;
    }

    .register-benefits {
        margin-top: 20px;
        padding-top: 15px;
        flex-direction: row;
        flex-wrap: wrap;
        gap: 12px 20px;
    }

    .register-form-panel {
        padding: 30px 32px;
    }
}

@media(max-width: 480px) {

    .register-page {
        padding: 20px 12px;
    }

    .register-container {
        border-radius: 17px;
    }

    .register-visual {
        padding: 25px 22px 20px;
    }

    .register-visual h1 {
        font-size: 26px;
    }

    .register-benefits {
        flex-direction: column;
        gap: 10px;
    }

    .register-form-panel {
        padding: 26px 20px;
    }

    .register-heading h2 {
        font-size: 24px;
    }

    .register-grid {
        grid-template-columns: 1fr;
        gap: 12px;
    }

    .register-field.full-width {
        grid-column: auto;
    }
}

@media(prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        transition: none !important;
        animation: none !important;
    }
}

</style>
</head>

<body>

<%@ include file="../fragments/navbar.jsp"%>

<main class="register-page">

<div class="register-container">

    <!-- LEFT BRAND PANEL -->
    <section class="register-visual">

        <div class="register-visual-content">

            <span class="register-tag">
                <i class="fa-solid fa-compass"></i>
                START YOUR JOURNEY
            </span>

            <h1>
                Your next
                adventure
                starts <span>here.</span>
            </h1>

            <p>
                Create your SwiftBus account and enjoy a simpler
                way to discover routes, reserve seats, and manage
                your journeys.
            </p>

        </div>

        <div class="register-illustration">

            <div class="register-circle"></div>

            <div class="register-pin register-pin-one">
                <i class="fa-solid fa-location-dot"></i>
            </div>

            <div class="register-bus">
                <i class="fa-solid fa-bus-simple"></i>
            </div>

            <div class="register-pin register-pin-two">
                <i class="fa-solid fa-map-location-dot"></i>
            </div>

        </div>

        <div class="register-benefits">

            <div class="register-benefit">
                <i class="fa-solid fa-ticket"></i>
                Easy online booking
            </div>

            <div class="register-benefit">
                <i class="fa-solid fa-shield-halved"></i>
                Secure account access
            </div>

            <div class="register-benefit">
                <i class="fa-solid fa-clock"></i>
                Convenient trip management
            </div>

        </div>

    </section>


    <!-- RIGHT REGISTER FORM -->
    <section class="register-form-panel">

        <div class="register-heading">

            <span class="welcome-label">JOIN SWIFTBUS</span>

            <h2>Create Account</h2>

            <p>
                Fill in your details to get started.
            </p>

        </div>

        <c:if test="${message != null}">
            <div class="register-alert">
                <i class="fa-solid fa-circle-info"></i>
                <span>${message}</span>
            </div>
        </c:if>


        <sf:form action="${root}/signup"
                 modelAttribute="form"
                 method="post">

            <input type="hidden"
                   name="${_csrf.parameterName}"
                   value="${_csrf.token}" />


            <!-- PERSONAL INFORMATION -->
            <section class="register-section">

                <div class="register-section-heading">
                    <span class="register-section-number">01</span>
                    <div>
                        <h3>Personal Information</h3>
                        <p>Your basic contact details</p>
                    </div>
                </div>

                <div class="register-grid">

                    <div class="register-field">
                        <label for="name">Full Name</label>

                        <sf:input path="name"
                                  id="name"
                                  type="text"
                                  placeholder="Enter your full name"
                                  autocomplete="name"
                                  cssClass="register-input" />

                        <sf:errors path="name"
                                   cssClass="register-error" />
                    </div>

                    <div class="register-field">
                        <label for="phone">Phone Number</label>

                        <sf:input path="phone"
                                  id="phone"
                                  type="text"
                                  placeholder="09xxxxxxxxx"
                                  autocomplete="tel"
                                  cssClass="register-input" />

                        <sf:errors path="phone"
                                   cssClass="register-error" />
                    </div>

                    <div class="register-field full-width">
                        <label for="email">Email Address</label>

                        <sf:input path="email"
                                  id="email"
                                  type="email"
                                  placeholder="you@example.com"
                                  autocomplete="email"
                                  cssClass="register-input" />

                        <sf:errors path="email"
                                   cssClass="register-error" />
                    </div>

                </div>
            </section>


            <!-- NRC INFORMATION -->
            <section class="register-section">

                <div class="register-section-heading">
                    <span class="register-section-number">02</span>
                    <div>
                        <h3>NRC Information</h3>
                        <p>Your identification details</p>
                    </div>
                </div>

                <div class="register-nrc-note">
                    <i class="fa-solid fa-circle-info"></i>
                    Please enter your NRC information accurately.
                </div>

                <div class="register-grid">

                    <div class="register-field">
                        <label for="nrcRegion">NRC Region</label>

                        <sf:select path="nrcRegion"
                                   id="nrcRegion"
                                   cssClass="register-select">

                            <sf:option value="1" label="1/" />
                            <sf:option value="2" label="2/" />
                            <sf:option value="3" label="3/" />
                            <sf:option value="4" label="4/" />
                            <sf:option value="5" label="5/" />
                            <sf:option value="6" label="6/" />
                            <sf:option value="7" label="7/" />
                            <sf:option value="8" label="8/" />
                            <sf:option value="9" label="9/" />
                            <sf:option value="10" label="10/" />
                            <sf:option value="11" label="11/" />
                            <sf:option value="12" label="12/" />
                            <sf:option value="13" label="13/" />
                            <sf:option value="14" label="14/" />

                        </sf:select>

                        <sf:errors path="nrcRegion"
                                   cssClass="register-error" />
                    </div>

                    <div class="register-field">
                        <label for="nrcTownship">NRC Township</label>

                        <sf:select path="nrcTownship"
                                   id="nrcTownship"
                                   cssClass="register-select">

                            <sf:option value="BaBaNya" label="BaBaNya" />
                            <sf:option value="BaKaNa" label="BaKaNa" />
                            <sf:option value="BaLaNa" label="BaLaNa" />
                            <sf:option value="BaMaNa" label="BaMaNa" />
                            <sf:option value="DaGaMa" label="DaGaMa" />
                            <sf:option value="DaPaNa" label="DaPaNa" />
                            <sf:option value="DaThaNa" label="DaThaNa" />
                            <sf:option value="HaPaNa" label="HaPaNa" />
                            <sf:option value="KaHtaNa" label="KaHtaNa" />
                            <sf:option value="KaKaNa" label="KaKaNa" />
                            <sf:option value="KaLaNa" label="KaLaNa" />
                            <sf:option value="KaMaNa" label="KaMaNa" />
                            <sf:option value="KaNaNa" label="KaNaNa" />
                            <sf:option value="KaPaNa" label="KaPaNa" />
                            <sf:option value="KaThaNa" label="KaThaNa" />
                            <sf:option value="KaTaNa" label="KaTaNa" />
                            <sf:option value="KhaMaNa" label="KhaMaNa" />
                            <sf:option value="KhaNaNa" label="KhaNaNa" />
                            <sf:option value="KhaPaNa" label="KhaPaNa" />
                            <sf:option value="KhaYaNa" label="KhaYaNa" />
                            <sf:option value="LaGaNa" label="LaGaNa" />
                            <sf:option value="LaKaNa" label="LaKaNa" />
                            <sf:option value="LaMaNa" label="LaMaNa" />
                            <sf:option value="LaThaNa" label="LaThaNa" />
                            <sf:option value="MaAuNa" label="MaAuNa" />
                            <sf:option value="MaBaNa" label="MaBaNa" />
                            <sf:option value="MaGaDa" label="MaGaDa" />
                            <sf:option value="MaGaNa" label="MaGaNa" />
                            <sf:option value="MaKaNa" label="MaKaNa" />
                            <sf:option value="MaLaNa" label="MaLaNa" />
                            <sf:option value="MaMaNa" label="MaMaNa" />
                            <sf:option value="MaNaNa" label="MaNaNa" />
                            <sf:option value="MaTaNa" label="MaTaNa" />
                            <sf:option value="MaThaNa" label="MaThaNa" />
                            <sf:option value="NaAhNa" label="NaAhNa" />
                            <sf:option value="NaBaNa" label="NaBaNa" />
                            <sf:option value="NaDaNa" label="NaDaNa" />
                            <sf:option value="NaHtaNa" label="NaHtaNa" />
                            <sf:option value="NaKaNa" label="NaKaNa" />
                            <sf:option value="NaMaNa" label="NaMaNa" />
                            <sf:option value="NaTaLa" label="NaTaLa" />
                            <sf:option value="NaTaNa" label="NaTaNa" />
                            <sf:option value="NaThaNa" label="NaThaNa" />
                            <sf:option value="NaYaNa" label="NaYaNa" />
                            <sf:option value="NgaPhaNa" label="NgaPhaNa" />
                            <sf:option value="NgaThaNa" label="NgaThaNa" />
                            <sf:option value="PaAhNa" label="PaAhNa" />
                            <sf:option value="PaBaNa" label="PaBaNa" />
                            <sf:option value="PaGaNa" label="PaGaNa" />
                            <sf:option value="PaKaNa" label="PaKaNa" />
                            <sf:option value="PaLaNa" label="PaLaNa" />
                            <sf:option value="PaThaNa" label="PaThaNa" />
                            <sf:option value="SaKaNa" label="SaKaNa" />
                            <sf:option value="SaLaNa" label="SaLaNa" />
                            <sf:option value="TaKaNa" label="TaKaNa" />
                            <sf:option value="TaTaNa" label="TaTaNa" />
                            <sf:option value="TaThaNa" label="TaThaNa" />
                            <sf:option value="TaYaNa" label="TaYaNa" />
                            <sf:option value="ThaGaNa" label="ThaGaNa" />
                            <sf:option value="ThaKaNa" label="ThaKaNa" />
                            <sf:option value="ThaTaNa" label="ThaTaNa" />
                            <sf:option value="ThaYaNa" label="ThaYaNa" />
                            <sf:option value="WaLaNa" label="WaLaNa" />
                            <sf:option value="YaBaNa" label="YaBaNa" />
                            <sf:option value="YaKaNa" label="YaKaNa" />
                            <sf:option value="YaMaNa" label="YaMaNa" />
                            <sf:option value="YaNaNa" label="YaNaNa" />
                            <sf:option value="YaThaNa" label="YaThaNa" />

                        </sf:select>

                        <sf:errors path="nrcTownship"
                                   cssClass="register-error" />
                    </div>

                    <div class="register-field">
                        <label for="nrcType">NRC Type</label>

                        <sf:select path="nrcType"
                                   id="nrcType"
                                   cssClass="register-select">

                            <sf:option value="N" label="(N) Myanmar citizen" />
                            <sf:option value="E" label="(E) Associate citizen" />
                            <sf:option value="P" label="(P) Naturalized citizen" />
                            <sf:option value="Y" label="(Y) Foreign registration card holder" />
                            <sf:option value="S" label="(S) Stateless" />
                            <sf:option value="T" label="(T) Temporary" />
                            <sf:option value="V" label="(V) Visa holder" />
                            <sf:option value="C" label="(C) Certificate holder" />
                            <sf:option value="AC" label="(AC) Associated citizen" />
                            <sf:option value="NA" label="(NA) Not available/other" />

                        </sf:select>

                        <sf:errors path="nrcType"
                                   cssClass="register-error" />
                    </div>

                    <div class="register-field">
                        <label for="nrcNumber">NRC Number</label>

                        <sf:input path="nrcNumber"
                                  id="nrcNumber"
                                  type="text"
                                  placeholder="Enter NRC number"
                                  cssClass="register-input" />

                        <sf:errors path="nrcNumber"
                                   cssClass="register-error" />
                    </div>

                </div>
            </section>


            <!-- ACCOUNT SECURITY -->
            <section class="register-section">

                <div class="register-section-heading">
                    <span class="register-section-number">03</span>
                    <div>
                        <h3>Account Security</h3>
                        <p>Create a password for your account</p>
                    </div>
                </div>

                <div class="register-grid">

                    <div class="register-field">
                        <label for="password">Password</label>

                        <sf:password path="password"
                                     id="password"
                                     placeholder="Enter password"
                                     autocomplete="new-password"
                                     cssClass="register-input" />

                        <sf:errors path="password"
                                   cssClass="register-error" />
                    </div>

                    <div class="register-field">
                        <label for="repeatPassword">Confirm Password</label>

                        <sf:password path="repeatPassword"
                                     id="repeatPassword"
                                     placeholder="Repeat password"
                                     autocomplete="new-password"
                                     cssClass="register-input" />

                        <sf:errors path="repeatPassword"
                                   cssClass="register-error" />
                    </div>

                </div>
            </section>


            <!-- ACTIONS -->
            <div class="register-actions">

                <button type="submit" class="register-submit">
                    Create Account
                    <i class="fa-solid fa-arrow-right"></i>
                </button>

                <p class="register-login">
                    Already have an account?
                    <a href="${root}/signin">Sign In</a>
                </p>

            </div>

        </sf:form>

    </section>

</div>
</main>

</body>
</html>
