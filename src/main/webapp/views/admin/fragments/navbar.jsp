<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<header class="topbar">

    <div class="topbar-left">

        <button class="mobile-menu-btn"
                type="button"
                onclick="toggleSidebar()"
                aria-label="Toggle navigation">
            ☰
        </button>

        <div>
            <div class="page-heading">
			    ${empty pageTitle ? 'Dashboard' : pageTitle}
			</div>
			
			<div class="breadcrumb">
			    ${empty breadcrumb ? 'Home / Dashboard' : breadcrumb}
			</div>
        </div>

    </div>

    <div class="topbar-right">

        <button class="topbar-icon"
                type="button"
                aria-label="Notifications">
            ♧
            <span class="notification-dot"></span>
        </button>

        <div class="admin-profile">

            <div class="avatar">AD</div>

            <div class="admin-info">
                <div class="admin-name">Administrator</div>
                <div class="admin-role">System Admin</div>
            </div>

        </div>

    </div>

</header>
