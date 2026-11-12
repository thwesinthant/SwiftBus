<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="sec"
    uri="http://www.springframework.org/security/tags" %>
    
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<c:set var="root" value="${pageContext.request.contextPath}"
	scope="request" />
	
<c:set var="originalPath"
    value="${requestScope['jakarta.servlet.forward.servlet_path']}" />

<c:if test="${empty originalPath}">
    <c:set var="originalPath"
        value="${pageContext.request.servletPath}" />
</c:if>

<c:set var="authPage"
    value="${originalPath eq '/signin'
        or originalPath eq '/signup'}" />	
	
<title>SwiftBus</title>

<!-- Tailwind (CDN) -->
<script src="https://cdn.tailwindcss.com"></script>

<!-- Project fonts -->

<link rel="preconnect" href="https://fonts.gstatic.com" >

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700;800&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<link href="https://fonts.googleapis.com/css2?family=Oswald:wght@400;500;600;700&family=Cabin:wght@400;500;600;700&family=Poppins:wght@400;500;600;700;800&family=Open+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">

<!-- Icons used across pages (route/clock glyphs etc.) -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<link href="/css/home.css" rel="stylesheet">



<style>
:root {
    --sb-primary: #0F6E8C;
    --sb-primary-dark: #0A4F66;
    --sb-primary-deep: #062E3D;
    --sb-orange: #F2A93B;
    --sb-orange-dark: #D98A1A;
    --sb-nav-text: #334155;
    --sb-nav-muted: #64748B;
}


/* HEADER */

.sb-header {
    position: sticky;
    top: 0;
    z-index: 100;
    width: 100%;
    background: rgba(255,255,255,0.94);
    backdrop-filter: blur(16px);
    -webkit-backdrop-filter: blur(16px);
    border-bottom: 1px solid rgba(226,232,240,0.8);
    transition: box-shadow .3s ease,
                background .3s ease;
}

.sb-header.scrolled {
    background: rgba(255,255,255,0.98);
    box-shadow: 0 8px 30px rgba(6,46,61,0.08);
}

.sb-navbar {
    max-width: 1320px;
    height: 78px;
    padding: 0 32px;
    margin: 0 auto;

    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 28px;
}


/* BRAND */

.sb-brand {
    display: inline-flex;
    align-items: center;
    gap: 11px;
    flex-shrink: 0;
    text-decoration: none;
}

.sb-logo {
    width: 43px;
    height: 43px;
    border-radius: 13px;

    display: flex;
    align-items: center;
    justify-content: center;

    color: #fff;
    font-size: 19px;

    background: linear-gradient(
        135deg,
        var(--sb-primary-deep),
        var(--sb-primary)
    );

    box-shadow: 0 5px 13px rgba(15,110,140,0.22);
    position: relative;
}

.sb-logo::after {
    content: "";
    position: absolute;
    width: 9px;
    height: 9px;
    border-radius: 50%;
    background: var(--sb-orange);
    right: -3px;
    top: -3px;
    border: 2px solid white;
}

.sb-brand-text {
    font-family: 'Poppins', sans-serif;
    font-size: 23px;
    line-height: 1.1;
    font-weight: 800;
    letter-spacing: -1px;
    color: var(--sb-primary-deep);
}

.sb-brand-text > span {
    color: var(--sb-orange-dark);
}

.sb-brand-text small {
    display: block;
    margin-top: 4px;
    font-family: 'Open Sans', sans-serif;
    font-size: 8px;
    font-weight: 700;
    letter-spacing: 1.5px;
    color: var(--sb-nav-muted);
}


/* DESKTOP NAV */

.sb-nav-links {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 5px;
    padding: 5px;
    border-radius: 14px;
    background: #F5F8FA;
}

.sb-nav-link {
    position: relative;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;

    padding: 11px 15px;
    border-radius: 10px;

    color: var(--sb-nav-text);
    text-decoration: none;

    font-family: 'Open Sans', sans-serif;
    font-size: 13.5px;
    font-weight: 700;

    transition: all .25s ease;
}

.sb-nav-link i {
    font-size: 14px;
    color: #84939C;
    transition: color .25s ease;
}

.sb-nav-link:hover {
    background: white;
    color: var(--sb-primary);
    box-shadow: 0 2px 8px rgba(6,46,61,0.06);
}

.sb-nav-link:hover i {
    color: var(--sb-orange-dark);
}


/* NAV ACTIONS */

.sb-nav-actions {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    gap: 17px;
    flex-shrink: 0;
}

.sb-login-link {
    color: var(--sb-primary-deep);
    font-size: 13.5px;
    font-weight: 700;
    text-decoration: none;
    transition: color .2s;
}

.sb-login-link:hover {
    color: var(--sb-orange-dark);
}

.sb-auth-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 10px;

    min-height: 44px;
    padding: 0 20px;

    background: var(--sb-orange);
    color: var(--sb-primary-deep);

    border-radius: 11px;
    text-decoration: none;

    font-size: 13px;
    font-weight: 800;

    box-shadow: 0 5px 13px rgba(242,169,59,0.2);

    transition: all .25s ease;
}

.sb-auth-btn:hover {
    background: var(--sb-orange-dark);
    color: white;
    transform: translateY(-2px);
    box-shadow: 0 8px 18px rgba(217,138,26,0.25);
}

.sb-auth-btn i {
    font-size: 12px;
}

.sb-account {
    display: flex;
    align-items: center;
    gap: 8px;
    color: var(--sb-primary-deep);
    text-decoration: none;
    font-size: 13px;
    font-weight: 700;
}

.sb-account-icon {
    width: 34px;
    height: 34px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #EAF3F6;
    color: var(--sb-primary);
    border-radius: 50%;
}


/* MOBILE TOGGLE */

.sb-menu-toggle {
    display: none;
    width: 43px;
    height: 43px;
    padding: 10px;
    border: 1px solid #E2E8F0;
    border-radius: 11px;
    background: #F8FAFC;
    cursor: pointer;

    flex-direction: column;
    justify-content: center;
    align-items: center;
    gap: 5px;
}

.sb-menu-toggle span {
    display: block;
    width: 19px;
    height: 2px;
    border-radius: 5px;
    background: var(--sb-primary-deep);
    transition: all .25s ease;
}

.sb-menu-toggle:hover {
    background: #EAF3F6;
    border-color: #C8DFE7;
}


/* =====================================
   MOBILE DRAWER
===================================== */

.sb-overlay {
    position: fixed;
    inset: 0;
    z-index: 110;
    background: rgba(3,20,27,0.48);
    backdrop-filter: blur(3px);

    opacity: 0;
    visibility: hidden;
    transition: all .3s ease;
}

.sb-overlay.active {
    opacity: 1;
    visibility: visible;
}

.sb-drawer {
    position: fixed;
    top: 0;
    right: 0;
    bottom: 0;
    z-index: 120;

    width: min(340px, 86vw);
    height: 100%;
    height: 100dvh;

    padding: 25px 23px;

    display: flex;
    flex-direction: column;

    background: #fff;
    box-shadow: -15px 0 40px rgba(0,0,0,0.12);

    transform: translateX(105%);
    transition: transform .35s cubic-bezier(.22,1,.36,1);
}

.sb-drawer.open {
    transform: translateX(0);
}

.sb-drawer-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding-bottom: 23px;
    border-bottom: 1px solid #EDF1F3;
}

.sb-close {
    width: 37px;
    height: 37px;
    border-radius: 10px;
    background: #F1F5F7;
    color: var(--sb-primary-deep);
    font-size: 17px;
    cursor: pointer;
}

.sb-drawer-content {
    padding-top: 28px;
    flex: 1;
}

.sb-drawer-label {
    display: block;
    margin-bottom: 13px;
    color: #94A3B8;
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 1.5px;
}

.sb-drawer-link {
    display: flex;
    align-items: center;
    gap: 14px;
    padding: 15px 13px;
    margin-bottom: 5px;

    border-radius: 11px;
    text-decoration: none;

    color: var(--sb-nav-text);
    font-size: 14px;
    font-weight: 700;

    transition: all .2s ease;
}

.sb-drawer-link > i:first-child {
    width: 21px;
    color: var(--sb-primary);
    font-size: 16px;
    text-align: center;
}

.sb-drawer-link .arrow {
    margin-left: auto;
    font-size: 11px;
    color: #B0BBC3;
}

.sb-drawer-link:hover {
    background: #EFF6F8;
    color: var(--sb-primary);
}

.sb-drawer-divider {
    height: 1px;
    background: #EDF1F3;
    margin: 22px 0;
}

.sb-drawer-auth,
.sb-drawer-cta {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;

    width: 100%;
    min-height: 47px;
    border-radius: 11px;
    margin-top: 12px;

    font-size: 13px;
    font-weight: 800;
    text-decoration: none;
}

.sb-drawer-auth {
    background: #EDF5F7;
    color: var(--sb-primary);
}

.sb-drawer-cta {
    background: var(--sb-orange);
    color: var(--sb-primary-deep);
}

.sb-drawer-footer {
    padding-top: 18px;
    border-top: 1px solid #EDF1F3;
    color: var(--sb-nav-muted);
    font-size: 12px;
    font-weight: 600;
}

.sb-drawer-footer i {
    color: var(--sb-primary);
    margin-right: 7px;
}

/* LOGOUT FORM */

.sb-nav-actions form {
    margin: 0;
}

.sb-nav-actions form button {
    border: none;
    cursor: pointer;
    font-family: inherit;
}

.sb-drawer-content form {
    margin: 0;
}

.sb-drawer-content form button {
    border: none;
    cursor: pointer;
    font-family: inherit;
}


/* =====================================
   RESPONSIVE
===================================== */

@media (max-width: 1050px) {

    .sb-navbar {
        padding: 0 22px;
        gap: 16px;
    }

    .sb-nav-link {
        padding: 10px 11px;
        font-size: 12.5px;
    }

    .sb-nav-actions {
        gap: 11px;
    }

}

@media (max-width: 850px) {

    .sb-navbar {
        height: 70px;
        padding: 0 20px;
    }

    .sb-nav-links,
    .sb-nav-actions {
        display: none;
    }

    .sb-menu-toggle {
        display: flex;
    }

}

@media (max-width: 480px) {

    .sb-navbar {
        height: 66px;
        padding: 0 16px;
    }

    .sb-logo {
        width: 39px;
        height: 39px;
        font-size: 17px;
    }

    .sb-brand-text {
        font-size: 21px;
    }

}

</style>


</head>
<body>

<header class="sb-header" id="siteHeader">

    <div class="sb-navbar">

        <!-- BRAND -->
        <a href="${root}/home" class="sb-brand">
            <span class="sb-logo">
                <i class="fa-solid fa-bus-simple"></i>
            </span>

            <span class="sb-brand-text">
                Swift<span>Bus</span>
                <small>TRAVEL WITH CONFIDENCE</small>
            </span>
        </a>

        <c:choose>

            <c:when test="${authPage}">

                <div class="sb-nav-actions">
                    <a href="${root}/home" class="sb-login-link">
                        <i class="fa-solid fa-arrow-left"></i>
                        Back to Home
                    </a>
                </div>

            </c:when>

            <c:otherwise>

                <!-- DESKTOP NAVIGATION -->
                <nav class="sb-nav-links">

                    <a href="${root}/home" class="sb-nav-link">
                        <i class="fa-solid fa-house"></i>
                        <span>Home</span>
                    </a>

                    <a href="${root}/bus" class="sb-nav-link">
                        <i class="fa-solid fa-ticket"></i>
                        <span>Booking</span>
                    </a>

                    <sec:authorize access="hasRole('USER')">

                        <a href="${root}/tickets" class="sb-nav-link">
                            <i class="fa-solid fa-receipt"></i>
                            <span>My Tickets</span>
                        </a>

                        <a href="${root}/member/profile" class="sb-nav-link">
                            <i class="fa-regular fa-user"></i>
                            <span>Profile</span>
                        </a>

                    </sec:authorize>

                    <sec:authorize access="hasRole('ADMIN')">

                        <a href="${root}/admin/home" class="sb-nav-link">
                            <i class="fa-solid fa-gauge-high"></i>
                            <span>Admin Dashboard</span>
                        </a>

                    </sec:authorize>

                </nav>

                <!-- RIGHT ACTIONS -->
                <div class="sb-nav-actions">

                    <sec:authorize access="isAuthenticated()">

                        <sec:authorize access="hasRole('USER')">
                            <a href="${root}/profile" class="sb-account">
                                <span class="sb-account-icon">
                                    <i class="fa-regular fa-user"></i>
                                </span>
                                <span>My Account</span>
                            </a>
                        </sec:authorize>

                        <sec:authorize access="hasRole('ADMIN')">
                            <a href="${root}/admin/home" class="sb-account">
                                <span class="sb-account-icon">
                                    <i class="fa-solid fa-user-shield"></i>
                                </span>
                                <span>Admin Account</span>
                            </a>
                        </sec:authorize>

                        <form action="${root}/signout" method="post">
                            <sec:csrfInput />
                            <button type="submit" class="sb-auth-btn">
                                Log out
                                <i class="fa-solid fa-arrow-right-from-bracket"></i>
                            </button>
                        </form>

                    </sec:authorize>

                    <sec:authorize access="isAnonymous()">

                        <a href="${root}/signin" class="sb-login-link">
                            Log in
                        </a>

                        <a href="${root}/signup" class="sb-auth-btn">
                            Get Started
                            <i class="fa-solid fa-arrow-right"></i>
                        </a>

                    </sec:authorize>

                </div>

                <!-- MOBILE MENU BUTTON -->
                <button class="sb-menu-toggle"
                        id="hamburgerBtn"
                        aria-label="Open navigation menu"
                        aria-expanded="false"
                        aria-controls="mobileDrawer">

                    <span></span>
                    <span></span>
                    <span></span>

                </button>

            </c:otherwise>

        </c:choose>

    </div>

</header>


<!-- MOBILE NAVIGATION: NORMAL PAGES ONLY -->
<c:if test="${not authPage}">

    <!-- MOBILE OVERLAY -->
    <div class="sb-overlay" id="drawerOverlay"></div>

    <!-- MOBILE DRAWER -->
    <nav class="sb-drawer" id="mobileDrawer"
         aria-label="Mobile navigation">

        <div class="sb-drawer-header">

            <a href="${root}/home" class="sb-brand">
                <span class="sb-logo">
                    <i class="fa-solid fa-bus-simple"></i>
                </span>

                <span class="sb-brand-text">
                    Swift<span>Bus</span>
                    <small>TRAVEL WITH CONFIDENCE</small>
                </span>
            </a>

            <button type="button" class="sb-close"
                    id="closeDrawer"
                    aria-label="Close navigation menu">
                <i class="fa-solid fa-xmark"></i>
            </button>

        </div>

        <div class="sb-drawer-content">

            <span class="sb-drawer-label">MENU</span>

            <a href="${root}/home" class="sb-drawer-link">
                <i class="fa-solid fa-house"></i>
                <span>Home</span>
                <i class="fa-solid fa-chevron-right arrow"></i>
            </a>

            <a href="${root}/bus" class="sb-drawer-link">
                <i class="fa-solid fa-ticket"></i>
                <span>Booking</span>
                <i class="fa-solid fa-chevron-right arrow"></i>
            </a>

            <sec:authorize access="hasRole('USER')">

                <a href="${root}/tickets" class="sb-drawer-link">
                    <i class="fa-solid fa-receipt"></i>
                    <span>My Tickets</span>
                    <i class="fa-solid fa-chevron-right arrow"></i>
                </a>

                <a href="${root}/profile" class="sb-drawer-link">
                    <i class="fa-regular fa-user"></i>
                    <span>Profile</span>
                    <i class="fa-solid fa-chevron-right arrow"></i>
                </a>

            </sec:authorize>

            <sec:authorize access="hasRole('ADMIN')">

                <a href="${root}/admin/home" class="sb-drawer-link">
                    <i class="fa-solid fa-gauge-high"></i>
                    <span>Admin Dashboard</span>
                    <i class="fa-solid fa-chevron-right arrow"></i>
                </a>

            </sec:authorize>

            <div class="sb-drawer-divider"></div>

            <span class="sb-drawer-label">ACCOUNT</span>

            <sec:authorize access="isAuthenticated()">

                <sec:authorize access="hasRole('USER')">
                    <a href="${root}/profile" class="sb-drawer-auth">
                        <i class="fa-regular fa-user"></i>
                        My Account
                    </a>
                </sec:authorize>

                <sec:authorize access="hasRole('ADMIN')">
                    <a href="${root}/admin/home" class="sb-drawer-auth">
                        <i class="fa-solid fa-user-shield"></i>
                        Admin Account
                    </a>
                </sec:authorize>

                <form action="${root}/signout" method="post">
                    <sec:csrfInput />
                    <button type="submit" class="sb-drawer-auth">
                        <i class="fa-solid fa-arrow-right-from-bracket"></i>
                        Log out
                    </button>
                </form>

            </sec:authorize>

            <sec:authorize access="isAnonymous()">

                <a href="${root}/signin" class="sb-drawer-auth">
                    <i class="fa-solid fa-right-to-bracket"></i>
                    Log in
                </a>

                <a href="${root}/signup" class="sb-drawer-cta">
                    Create Account
                    <i class="fa-solid fa-arrow-right"></i>
                </a>

            </sec:authorize>

        </div>

        <div class="sb-drawer-footer">
            <i class="fa-solid fa-shield-halved"></i>
            Your journey, our priority.
        </div>

    </nav>

</c:if>

<script>

(function () {

    const header = document.getElementById('siteHeader');
    const menuBtn = document.getElementById('hamburgerBtn');
    const drawer = document.getElementById('mobileDrawer');
    const overlay = document.getElementById('drawerOverlay');
    const closeBtn = document.getElementById('closeDrawer');

    if (!header || !menuBtn || !drawer || !overlay) return;


    // Header shadow on scroll
    function updateHeader() {
        header.classList.toggle('scrolled', window.scrollY > 15);
    }

    window.addEventListener('scroll', updateHeader, {
        passive: true
    });

    updateHeader();


    // Open mobile drawer
    function openDrawer() {

        drawer.classList.add('open');
        overlay.classList.add('active');

        menuBtn.setAttribute('aria-expanded', 'true');

        document.body.style.overflow = 'hidden';
    }


    // Close mobile drawer
    function closeDrawer() {

        drawer.classList.remove('open');
        overlay.classList.remove('active');

        menuBtn.setAttribute('aria-expanded', 'false');

        document.body.style.overflow = '';
    }


    // Toggle drawer
    menuBtn.addEventListener('click', function () {

        if (drawer.classList.contains('open')) {
            closeDrawer();
        } else {
            openDrawer();
        }

    });


    // Close button
    if (closeBtn) {
        closeBtn.addEventListener('click', closeDrawer);
    }


    // Overlay click
    overlay.addEventListener('click', closeDrawer);


    // Close when selecting a link
    drawer.querySelectorAll('a').forEach(function (link) {

        link.addEventListener('click', closeDrawer);

    });


    // Close with Escape
    document.addEventListener('keydown', function (event) {

        if (event.key === 'Escape') {
            closeDrawer();
        }

    });


    // Close when switching to desktop
    window.addEventListener('resize', function () {

        if (window.innerWidth > 850) {
            closeDrawer();
        }

    });

})();

</script>