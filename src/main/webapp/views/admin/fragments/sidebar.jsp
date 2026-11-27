<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<aside class="sidebar" id="sidebar">

    <div class="brand">
        <div class="brand-icon">S</div>
        <div>
            <div class="brand-name">SWIFTBUS</div>
            <span class="brand-subtitle">EXPRESS ADMIN</span>
        </div>
    </div>

    <div class="sidebar-label">MAIN MENU</div>
  

        
    <nav class="nav-menu">

        <a href="${pageContext.request.contextPath}/admin/home"
   class="nav-link ${activeMenu eq 'dashboard' ? 'active' : ''}">
            <span class="nav-icon">⌂</span>
            Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/admin/bus"
   class="nav-link ${activeMenu eq 'bus' ? 'active' : ''}">
            <span class="nav-icon">▣</span>
            Bus Management
        </a>

        <a href="${pageContext.request.contextPath}/admin/route"
   class="nav-link ${activeMenu eq 'route' ? 'active' : ''}">
            <span class="nav-icon">⇄</span>
            Route Management
        </a>

        <a href="${pageContext.request.contextPath}/admin/schedule"
   class="nav-link ${activeMenu eq 'schedule' ? 'active' : ''}">
            <span class="nav-icon">▦</span>
            Schedule Management
        </a>

        <a href="#" class="nav-link">
            <span class="nav-icon">▤</span>
            Booking Management
            <span class="nav-badge">12</span>
        </a>

        <a href="#" class="nav-link">
            <span class="nav-icon">♙</span>
            Member Management
        </a>

        <a href="#" class="nav-link">
            <span class="nav-icon">◈</span>
            Payment Management
        </a>

        <a href="#" class="nav-link">
            <span class="nav-icon">☆</span>
            Review Management
        </a>

    </nav>

    <div class="sidebar-bottom">

        <div class="sidebar-help">
            <strong>SwiftBus Admin</strong>
            <p>
                Manage your bus operations and booking activities
                from one place.
            </p>
        </div>

        <div class="sidebar-version">
            SwiftBus Express · Admin Panel
        </div>

    </div>

</aside>
