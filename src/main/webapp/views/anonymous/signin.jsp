<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="sf" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="app" tagdir="/WEB-INF/tags"%>


<c:set var="root" value="${pageContext.request.contextPath}" scope="request" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Login | SwiftBus</title>

    <!-- Tailwind -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&family=Open+Sans:wght@400;500;600;700&display=swap"
        rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
    :root {
        --login-primary: #0F6E8C;
        --login-dark: #0A4F66;
        --login-deep: #062E3D;
        --login-orange: #F2A93B;
        --login-orange-dark: #D98A1A;
        --login-bg: #F7F9FA;
        --login-text: #1E2933;
        --login-muted: #718096;
        --login-border: #E1E6E9;
    }

    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        background: var(--login-bg);
        color: var(--login-text);
        font-family: 'Open Sans', sans-serif;
    }

    .login-page {
        min-height: calc(100vh - 78px);
        padding: 45px 24px;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .login-container {
        width: 100%;
        max-width: 1080px;
        min-height: 590px;
        display: grid;
        grid-template-columns: 1fr 0.92fr;
        background: white;
        border-radius: 24px;
        overflow: hidden;
        box-shadow: 0 18px 55px rgba(6,46,61,0.09);
        border: 1px solid rgba(225,230,233,0.8);
    }


    /* =====================================
       LEFT BRAND PANEL
    ===================================== */

    .login-visual {
        position: relative;
        overflow: hidden;
        padding: 55px 48px;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        color: white;

        background:
            radial-gradient(
                circle at 85% 15%,
                rgba(242,169,59,0.23),
                transparent 32%
            ),
            linear-gradient(
                145deg,
                #062E3D,
                #0A4F66 58%,
                #0F6E8C
            );
    }

    .login-visual::before {
        content: "";
        position: absolute;
        width: 380px;
        height: 380px;
        border: 1px solid rgba(255,255,255,0.10);
        border-radius: 50%;
        right: -180px;
        top: 120px;
    }

    .login-visual::after {
        content: "";
        position: absolute;
        width: 270px;
        height: 270px;
        border: 1px solid rgba(255,255,255,0.09);
        border-radius: 50%;
        right: -100px;
        top: 175px;
    }

    .visual-content {
        position: relative;
        z-index: 2;
    }

    .visual-tag {
        display: inline-flex;
        align-items: center;
        gap: 9px;
        padding: 9px 15px;
        border-radius: 30px;
        background: rgba(255,255,255,0.10);
        border: 1px solid rgba(255,255,255,0.16);
        color: #F8D89E;
        font-size: 11px;
        font-weight: 700;
        letter-spacing: 1.2px;
        text-transform: uppercase;
    }

    .visual-tag i {
        color: var(--login-orange);
    }

    .visual-content h1 {
        margin: 28px 0 18px;
        font-family: 'Poppins', sans-serif;
        font-size: clamp(30px, 3.4vw, 43px);
        line-height: 1.25;
        letter-spacing: -1.3px;
        font-weight: 800;
        max-width: 420px;
    }

    .visual-content h1 span {
        color: var(--login-orange);
    }

    .visual-content > p {
        max-width: 365px;
        color: #C5DDE4;
        font-size: 14px;
        line-height: 1.8;
    }


    /* Travel illustration */

    .travel-illustration {
        position: relative;
        z-index: 2;
        margin: 30px 0;
        min-height: 155px;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .illustration-circle {
        position: absolute;
        width: 190px;
        height: 190px;
        border-radius: 50%;
        background: rgba(255,255,255,0.06);
        border: 1px solid rgba(255,255,255,0.09);
    }

    .illustration-circle::before {
        content: "";
        position: absolute;
        inset: 18px;
        border-radius: 50%;
        border: 1px dashed rgba(255,255,255,0.18);
    }

    .illustration-bus {
        position: relative;
        z-index: 2;
        width: 104px;
        height: 104px;
        border-radius: 28px;
        background: linear-gradient(145deg, #F8BD59, #E99427);
        display: flex;
        align-items: center;
        justify-content: center;
        color: var(--login-deep);
        font-size: 47px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.22);
        transform: rotate(-8deg);
    }

    .floating-pin {
        position: absolute;
        z-index: 3;
        width: 42px;
        height: 42px;
        border-radius: 13px;
        display: flex;
        align-items: center;
        justify-content: center;
        background: rgba(255,255,255,0.14);
        border: 1px solid rgba(255,255,255,0.2);
        backdrop-filter: blur(8px);
        color: var(--login-orange);
        font-size: 17px;
    }

    .pin-one {
        top: 8px;
        left: 19%;
    }

    .pin-two {
        bottom: 5px;
        right: 18%;
    }


    /* Bottom benefits */

    .visual-benefits {
        position: relative;
        z-index: 2;
        display: flex;
        gap: 22px;
        flex-wrap: wrap;
        padding-top: 25px;
        border-top: 1px solid rgba(255,255,255,0.16);
    }

    .visual-benefit {
        display: flex;
        align-items: center;
        gap: 9px;
        color: #D8E9ED;
        font-size: 11.5px;
        font-weight: 600;
    }

    .visual-benefit i {
        color: var(--login-orange);
        font-size: 14px;
    }


    /* =====================================
       RIGHT LOGIN FORM
    ===================================== */

    .login-form-panel {
        padding: 55px 52px;
        display: flex;
        flex-direction: column;
        justify-content: center;
    }

    .form-heading {
        margin-bottom: 32px;
    }

    .form-heading .welcome-label {
        color: var(--login-primary);
        font-size: 11px;
        font-weight: 800;
        letter-spacing: 1.5px;
        text-transform: uppercase;
        margin-bottom: 12px;
        display: block;
    }

    .form-heading h2 {
        font-family: 'Poppins', sans-serif;
        font-size: 29px;
        font-weight: 800;
        letter-spacing: -0.8px;
        color: var(--login-deep);
        margin: 0 0 9px;
    }

    .form-heading p {
        color: var(--login-muted);
        font-size: 13.5px;
        line-height: 1.6;
        margin: 0;
    }


    /* Alerts */

    .login-alert {
        padding: 12px 14px;
        border-radius: 9px;
        margin-bottom: 20px;
        font-size: 12.5px;
        display: flex;
        align-items: center;
        gap: 9px;
    }

    .login-alert.error {
        background: #FFF1F0;
        color: #C0392B;
        border: 1px solid #FADBD8;
    }

    .login-alert.success {
        background: #ECFDF5;
        color: #16835D;
        border: 1px solid #C7F0DD;
    }


    /* Input fields */

    .login-field {
        margin-bottom: 21px;
    }

    .login-field label {
        display: block;
        color: #344653;
        font-size: 12.5px;
        font-weight: 700;
        margin-bottom: 9px;
    }

    .login-input-wrap {
        position: relative;
    }

    .login-input-wrap > i {
        position: absolute;
        left: 16px;
        top: 50%;
        transform: translateY(-50%);
        color: #91A0A9;
        font-size: 15px;
        pointer-events: none;
    }

    .login-input {
        width: 100%;
        height: 51px;
        padding: 0 46px;
        border: 1.5px solid var(--login-border);
        border-radius: 10px;
        background: #FBFCFD;
        color: var(--login-text);
        font-family: 'Open Sans', sans-serif;
        font-size: 13px;
        outline: none;
        transition: all .25s ease;
    }

    .login-input::placeholder {
        color: #A8B2B9;
    }

    .login-input:focus {
        border-color: var(--login-primary);
        background: white;
        box-shadow: 0 0 0 4px rgba(15,110,140,0.09);
    }

    .login-input-wrap:focus-within > i {
        color: var(--login-primary);
    }

    .password-toggle {
        position: absolute;
        right: 14px;
        top: 50%;
        transform: translateY(-50%);
        color: #94A3B8;
        cursor: pointer;
        padding: 5px;
        background: transparent;
        border: none;
    }

    .password-toggle:hover {
        color: var(--login-primary);
    }


    /* Form options */

    .login-options {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 10px;
        margin: 3px 0 25px;
    }

    .remember-label {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        color: #64748B;
        font-size: 12px;
        cursor: pointer;
    }

    .remember-label input {
        width: 15px;
        height: 15px;
        accent-color: var(--login-primary);
        cursor: pointer;
    }

    .forgot-link {
        color: var(--login-primary);
        font-size: 12px;
        font-weight: 700;
        text-decoration: none;
    }

    .forgot-link:hover {
        color: var(--login-orange-dark);
        text-decoration: underline;
    }


    /* Login button */

    .login-submit {
        width: 100%;
        height: 51px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 11px;

        border: none;
        border-radius: 10px;

        background: linear-gradient(
            110deg,
            var(--login-orange),
            #F5B94F
        );

        color: var(--login-deep);
        font-family: 'Open Sans', sans-serif;
        font-size: 14px;
        font-weight: 800;

        cursor: pointer;
        box-shadow: 0 7px 17px rgba(242,169,59,0.23);
        transition: all .25s ease;
    }

    .login-submit:hover {
        background: var(--login-orange-dark);
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 10px 22px rgba(217,138,26,0.27);
    }

    .login-submit:active {
        transform: translateY(0);
    }


    /* Signup */

    .signup-prompt {
        margin-top: 26px;
        text-align: center;
        font-size: 12.5px;
        color: var(--login-muted);
    }

    .signup-prompt a {
        color: var(--login-primary);
        font-weight: 800;
        text-decoration: none;
        margin-left: 4px;
    }

    .signup-prompt a:hover {
        color: var(--login-orange-dark);
        text-decoration: underline;
    }

    .login-security {
        margin-top: 32px;
        padding-top: 20px;
        border-top: 1px solid #EDF1F3;
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 8px;
        color: #94A3B8;
        font-size: 10.5px;
    }

    .login-security i {
        color: #3BA776;
    }


    /* =====================================
       RESPONSIVE
    ===================================== */

    @media (max-width: 900px) {

        .login-container {
            max-width: 520px;
            grid-template-columns: 1fr;
        }

        .login-visual {
            padding: 35px 35px 25px;
            min-height: 280px;
        }

        .visual-content h1 {
            font-size: 30px;
            margin: 18px 0 10px;
        }

        .visual-content > p {
            font-size: 12.5px;
            margin-bottom: 0;
        }

        .travel-illustration {
            display: none;
        }

        .visual-benefits {
            margin-top: 25px;
            padding-top: 18px;
        }

        .login-form-panel {
            padding: 38px 35px;
        }

    }

    @media (max-width: 480px) {

        .login-page {
            padding: 22px 14px;
        }

        .login-container {
            border-radius: 17px;
        }

        .login-visual {
            padding: 27px 24px 22px;
            min-height: 250px;
        }

        .visual-content h1 {
            font-size: 27px;
        }

        .visual-benefits {
            gap: 12px;
        }

        .visual-benefit {
            font-size: 10px;
        }

        .login-form-panel {
            padding: 32px 23px;
        }

        .form-heading h2 {
            font-size: 25px;
        }

        .login-options {
            flex-wrap: wrap;
        }

    }

    @media (prefers-reduced-motion: reduce) {
        *, *::before, *::after {
            animation: none !important;
            transition: none !important;
        }
    }

    </style>
</head>

<body>

    <!-- NAVBAR -->
    <%@ include file="../fragments/navbar.jsp" %>


    <!-- LOGIN PAGE -->
    <main class="login-page">

        <div class="login-container">


            <!-- LEFT VISUAL PANEL -->
            <section class="login-visual">

                <div class="visual-content">

                    <span class="visual-tag">
                        <i class="fa-solid fa-compass"></i>
                        YOUR JOURNEY STARTS HERE
                    </span>

                    <h1>
                        Every journey
                        begins with
                        <span>one step.</span>
                    </h1>

                    <p>
                        Sign in to manage your bookings, explore destinations,
                        and make your next journey more convenient with SwiftBus.
                    </p>

                </div>


                <!-- Travel illustration -->
                <div class="travel-illustration">

                    <div class="illustration-circle"></div>

                    <div class="floating-pin pin-one">
                        <i class="fa-solid fa-location-dot"></i>
                    </div>

                    <div class="illustration-bus">
                        <i class="fa-solid fa-bus-simple"></i>
                    </div>

                    <div class="floating-pin pin-two">
                        <i class="fa-solid fa-map-location-dot"></i>
                    </div>

                </div>


                <!-- Benefits -->
                <div class="visual-benefits">

                    <div class="visual-benefit">
                        <i class="fa-solid fa-ticket"></i>
                        Easy Booking
                    </div>

                    <div class="visual-benefit">
                        <i class="fa-solid fa-shield-halved"></i>
                        Secure Access
                    </div>

                    <div class="visual-benefit">
                        <i class="fa-solid fa-clock"></i>
                        Save Time
                    </div>

                </div>

            </section>



            <!-- RIGHT FORM PANEL -->
            <section class="login-form-panel">

                <div class="form-heading">

                    <span class="welcome-label">
                        WELCOME BACK
                    </span>

                    <h2>Sign in</h2>

                    <p>
                        Enter your account details to continue your journey.
                    </p>

                </div>


                <!-- Login error -->
                <c:if test="${param.error != null}">
                    <div class="login-alert error">
                        <i class="fa-solid fa-circle-exclamation"></i>
                        Invalid email or password. Please try again.
                    </div>
                </c:if>


                <!-- Logout success -->
                <c:if test="${param.logout != null}">
                    <div class="login-alert success">
                        <i class="fa-solid fa-circle-check"></i>
                        You have successfully logged out.
                    </div>
                </c:if>


                <!-- LOGIN FORM -->
                <form action="${root}/postLogin" method="post">

                    <!-- CSRF TOKEN -->
                    <input type="hidden"
                        name="${_csrf.parameterName}"
                        value="${_csrf.token}" />


                    <!-- EMAIL -->
                    <div class="login-field">

                        <label for="email">Email Address</label>

                        <div class="login-input-wrap">

                            <i class="fa-regular fa-envelope"></i>

                            <input
                                type="email"
                                id="email"
                                name="email"
                                class="login-input"
                                placeholder="Enter your email address"
                                autocomplete="username"
                                required>

                        </div>

                    </div>


                    <!-- PASSWORD -->
                    <div class="login-field">

                        <label for="password">Password</label>

                        <div class="login-input-wrap">

                            <i class="fa-solid fa-lock"></i>

                            <input
                                type="password"
                                id="password"
                                name="password"
                                class="login-input"
                                placeholder="Enter your password"
                                autocomplete="current-password"
                                required>

                            <button
                                type="button"
                                class="password-toggle"
                                id="passwordToggle"
                                aria-label="Show password"
                                aria-pressed="false">

                                <i class="fa-regular fa-eye"></i>

                            </button>

                        </div>

                    </div>


                    <!-- FORM OPTIONS -->
                    <div class="login-options">

                        <label class="remember-label">
                            <input type="checkbox">
                            Remember me
                        </label>

                        <a href="#" class="forgot-link">
                            Forgot password?
                        </a>

                    </div>


                    <!-- SUBMIT -->
                    <button type="submit" class="login-submit">

                        Sign In

                        <i class="fa-solid fa-arrow-right"></i>

                    </button>

                </form>


                <!-- SIGNUP -->
                <div class="signup-prompt">

                    Don't have an account?

                    <a href="${root}/signup">
                        Create an account
                    </a>

                </div>


                <!-- SECURITY -->
                <div class="login-security">

                    <i class="fa-solid fa-shield-halved"></i>

                    Your information is protected and secure.

                </div>

            </section>

        </div>

    </main>


    <!-- PASSWORD VISIBILITY -->
    <script>

        (function () {

            const toggle = document.getElementById('passwordToggle');
            const password = document.getElementById('password');

            if (!toggle || !password) return;

            toggle.addEventListener('click', function () {

                const isPassword = password.type === 'password';

                password.type = isPassword ? 'text' : 'password';

                toggle.innerHTML = isPassword
                    ? '<i class="fa-regular fa-eye-slash"></i>'
                    : '<i class="fa-regular fa-eye"></i>';

                toggle.setAttribute('aria-pressed', String(isPassword));

                toggle.setAttribute(
                    'aria-label',
                    isPassword ? 'Hide password' : 'Show password'
                );

            });

        })();

    </script>

</body>
</html>
