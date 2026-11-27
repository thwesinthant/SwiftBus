<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="pageTitle" value="Route Management" scope="request" />
<c:set var="breadcrumb" value="Home / Route Management" scope="request" />
<c:set var="activeMenu" value="route" scope="request" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Route Management | SwiftBus Admin</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin.css">

	
<style>
    /* ==============================
       ROUTE LIST
    ============================== */

    .route-number {
        font-weight: 600;
        color: #0F6E8C;
    }

    .route-location {
        font-weight: 500;
    }

    .route-distance {
        white-space: nowrap;
        font-weight: 600;
    }

    .route-empty {
        text-align: center;
        padding: 35px 15px;
        color: #777;
    }

    .route-table th,
    .route-table td {
        white-space: nowrap;
    }

    /* ==============================
       ROUTE FILTER
    ============================== */

    .route-filter-form {
        display: flex;
        align-items: center;
        flex-wrap: wrap;
        gap: 12px;
        padding: 18px 20px;
        border-bottom: 1px solid #eee;
    }

    .route-filter-form input {
        min-height: 40px;
        padding: 8px 12px;
        border: 1px solid #ddd;
        border-radius: 8px;
        font-family: inherit;
        font-size: 13px;
    }

    .route-filter-form input[name="keyword"] {
        min-width: 220px;
        flex: 1;
    }

    .route-filter-form button,
    .route-reset-btn {
        min-height: 40px;
        padding: 8px 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-family: inherit;
        font-size: 13px;
        text-decoration: none;
    }

    .route-filter-form button {
        background: #0F6E8C;
        color: #fff;
    }

    .route-reset-btn {
        background: #f1f3f5;
        color: #555;
        display: inline-flex;
        align-items: center;
    }

    /* ==============================
       ROUTE PAGINATION
    ============================== */

    .route-pagination {
        display: flex;
        align-items: center;
        justify-content: center;
        flex-wrap: wrap;
        gap: 6px;
        padding: 15px;
    }

    .route-pagination .page-link.active {
        background: #0F6E8C;
        color: #fff;
        border-color: #0F6E8C;
    }

    #route-table {
        scroll-margin-top: 90px;
    }

    /* ==============================
       ROUTE DELETE MODAL
    ============================== */

    .route-modal-overlay {
        position: fixed;
        inset: 0;
        z-index: 9999;
        display: none;
        align-items: center;
        justify-content: center;
        padding: 16px;
        background: rgba(6, 46, 61, 0.50);
        backdrop-filter: blur(3px);
    }

    .route-modal-overlay.show {
        display: flex;
        animation: routeFadeIn 0.2s ease;
    }

    .route-modal {
        width: 100%;
        max-width: 360px;
        padding: 24px;
        background: #fff;
        border-radius: 14px;
        text-align: center;
        box-shadow: 0 18px 45px rgba(6, 46, 61, 0.18);
        animation: routeModalIn 0.25s ease;
    }

    .route-modal-icon {
        width: 52px;
        height: 52px;
        margin: 0 auto 14px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        background: #FFF4E5;
        border: 1px solid #F9D9A7;
    }

    .route-modal-icon span {
        width: 28px;
        height: 28px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        background: #F2A93B;
        color: #fff;
        font-size: 17px;
        font-weight: 700;
    }

    .route-modal h2 {
        margin: 0 0 8px;
        color: #062E3D;
        font-size: 18px;
        font-weight: 700;
    }

    .route-modal-description {
        margin: 0 0 14px;
        color: #64748B;
        font-size: 12px;
        line-height: 1.5;
    }

    .route-modal-route {
        padding: 10px 12px;
        margin-bottom: 12px;
        border: 1px solid #D8EAF0;
        border-radius: 8px;
        background: #F2F9FB;
        color: #0A4F66;
        font-size: 13px;
        font-weight: 600;
        overflow-wrap: anywhere;
    }

    .route-modal-warning {
        margin: 0 0 18px;
        color: #A66A18;
        font-size: 11px;
        line-height: 1.5;
    }

    .route-modal-actions {
        display: flex;
        gap: 10px;
    }

    .route-modal-actions button {
        flex: 1;
        min-height: 38px;
        border: none;
        border-radius: 7px;
        font-family: inherit;
        font-size: 12px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.2s ease;
    }

    .route-modal-cancel {
        background: #F1F5F7;
        color: #475569;
    }

    .route-modal-cancel:hover {
        background: #E2E8F0;
    }

    .route-modal-confirm {
        background: #C94B45;
        color: #fff;
    }

    .route-modal-confirm:hover {
        background: #AE3833;
        box-shadow: 0 4px 10px rgba(201, 75, 69, 0.18);
    }

    /* Modal Animations */

    @keyframes routeFadeIn {
        from {
            opacity: 0;
        }
        to {
            opacity: 1;
        }
    }

    @keyframes routeModalIn {
        from {
            opacity: 0;
            transform: translateY(10px) scale(0.98);
        }
        to {
            opacity: 1;
            transform: translateY(0) scale(1);
        }
    }

    /* ==============================
       SUCCESS / ERROR TOAST
    ============================== */

    .route-toast {
        position: fixed;
        top: 85px;
        right: 20px;
        z-index: 10000;
        width: min(320px, calc(100% - 32px));
        display: flex;
        align-items: flex-start;
        gap: 10px;
        padding: 12px 13px;
        border-radius: 9px;
        background: #fff;
        box-shadow: 0 8px 25px rgba(6, 46, 61, 0.12);
        border: 1px solid #E2E8F0;
        animation: routeToastIn 0.3s ease;
    }

    .route-toast.success {
        border-left: 3px solid #16A36A;
    }

    .route-toast.error {
        border-left: 3px solid #D9534F;
    }

    .toast-icon {
        flex-shrink: 0;
        width: 25px;
        height: 25px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        font-weight: 700;
        font-size: 12px;
    }

    .route-toast.success .toast-icon {
        color: #138653;
        background: #E8F7EF;
    }

    .route-toast.error .toast-icon {
        color: #C43F3A;
        background: #FDECEC;
    }

    .toast-content {
        flex: 1;
        display: flex;
        flex-direction: column;
        gap: 3px;
        min-width: 0;
    }

    .toast-content strong {
        color: #062E3D;
        font-size: 12px;
    }

    .toast-content span {
        color: #64748B;
        font-size: 11px;
        line-height: 1.5;
        overflow-wrap: anywhere;
    }

    .toast-close {
        border: none;
        background: transparent;
        color: #94A3B8;
        font-size: 18px;
        line-height: 1;
        cursor: pointer;
    }

    .toast-close:hover {
        color: #062E3D;
    }

    /* Toast Animation */

    @keyframes routeToastIn {
        from {
            opacity: 0;
            transform: translateX(15px);
        }
        to {
            opacity: 1;
            transform: translateX(0);
        }
    }

    /* ==============================
       RESPONSIVE
    ============================== */

    @media (max-width: 480px) {
        .route-modal {
            max-width: 340px;
            padding: 22px 18px;
        }

        .route-modal-actions {
            flex-direction: row;
        }

        .route-toast {
            top: 75px;
            right: 12px;
            width: calc(100% - 24px);
        }
    }
</style>

	
   </head>

<body>
    <div class="admin-layout">

        <jsp:include page="../fragments/sidebar.jsp" />

        <div class="main-wrapper">

            <jsp:include page="../fragments/navbar.jsp" />

            <main class="content">

                <!-- Page Header -->
                <section class="bus-page-header">
                    <div>
                        <h1 class="welcome-title">Route Management</h1>
                        <p class="welcome-description">
                            Manage bus routes, locations and travel distances.
                        </p>
                    </div>

                    <a href="${pageContext.request.contextPath}/admin/route/create"
                       class="bus-add-btn">
                        <span>＋</span>
                        Add New Route
                    </a>
                </section>

                <!-- Summary -->
                <section class="bus-summary-card">
                    <div class="bus-summary-icon">↔</div>

                    <div class="bus-summary-content">
                        <p class="bus-summary-label">Total Routes</p>

                        <div class="bus-summary-info">
                            <h2 class="bus-summary-value">${totalRoutes}</h2>
                            <span class="bus-summary-note">Registered routes</span>
                        </div>
                    </div>
                </section>

                <!-- Success Toast -->
                <c:if test="${not empty successMessage}">
                    <div class="route-toast success" role="status">
                        <div class="toast-icon">✓</div>

                        <div class="toast-content">
                            <strong>Success</strong>
                            <span><c:out value="${successMessage}" /></span>
                        </div>

                        <button type="button"
                                class="toast-close"
                                aria-label="Close notification"
                                onclick="this.parentElement.remove()">×</button>
                    </div>
                </c:if>

                <!-- Error Toast -->
                <c:if test="${not empty errorMessage}">
                    <div class="route-toast error" role="alert">
                        <div class="toast-icon">!</div>

                        <div class="toast-content">
                            <strong>Unable to Delete</strong>
                            <span><c:out value="${errorMessage}" /></span>
                        </div>

                        <button type="button"
                                class="toast-close"
                                aria-label="Close notification"
                                onclick="this.parentElement.remove()">×</button>
                    </div>
                </c:if>

                <!-- Route List -->
                <section class="table-panel bus-list-panel" id="route-table">

                    <div class="table-panel-header bus-list-header">
                        <div>
                            <h2 class="panel-title">All Routes</h2>
                            <p class="panel-subtitle">
                                View and manage your registered bus routes.
                            </p>
                        </div>
                    </div>

                    <!-- Search and Filter -->
                    <form method="get"
                          action="${pageContext.request.contextPath}/admin/route"
                          class="route-filter-form">

                        <input type="hidden"
                               name="scrollToResults"
                               value="true">

                        <input type="search"
                               name="keyword"
                               placeholder="Search start or end location..."
                               value="${fn:escapeXml(keyword)}">

                        <input type="hidden"
                               name="size"
                               value="${pageSize}">

                        <button type="submit">Search</button>

                        <a href="${pageContext.request.contextPath}/admin/route?scrollToResults=true"
                           class="route-reset-btn">
                            Reset
                        </a>
                    </form>

                    <!-- Table -->
                    <div class="table-responsive">
                        <table class="booking-table bus-table route-table"
                               id="routeTable">

                            <thead>
                                <tr>
                                    <th>ROUTE ID</th>
                                    <th>START LOCATION</th>
                                    <th>END LOCATION</th>
                                    <th>DISTANCE</th>
                                    <th>ACTIONS</th>
                                </tr>
                            </thead>

                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty routes}">
                                        <c:forEach items="${routes}" var="route">
                                            <tr data-route-row="true">

                                                <!-- Route ID -->
                                                <td>
                                                    <span class="route-number">
                                                        #<c:out value="${route.routeId}" />
                                                    </span>
                                                </td>

                                                <!-- Start Location -->
                                                <td>
                                                    <span class="route-location">
                                                        <c:out value="${route.startLocation}" />
                                                    </span>
                                                </td>

                                                <!-- End Location -->
                                                <td>
                                                    <span class="route-location">
                                                        <c:out value="${route.endLocation}" />
                                                    </span>
                                                </td>

                                                <!-- Distance -->
                                                <td>
                                                    <span class="route-distance">
                                                        <fmt:formatNumber
                                                            value="${route.distance}"
                                                            pattern="#,##0.##" />
                                                        km
                                                    </span>
                                                </td>

                                                <!-- Actions -->
                                                <td>
                                                    <div class="bus-actions">

                                                        <a href="${pageContext.request.contextPath}/admin/route/edit/${route.routeId}"
                                                           class="bus-action edit">
                                                            Edit
                                                        </a>

                                                        <button type="button"
                                                                class="bus-action delete js-delete-route"
                                                                data-delete-url="${pageContext.request.contextPath}/admin/route/delete/${route.routeId}"
                                                                data-start="${fn:escapeXml(route.startLocation)}"
                                                                data-end="${fn:escapeXml(route.endLocation)}"
                                                                aria-label="Delete route ${route.routeId}">
                                                            Delete
                                                        </button>

                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>

                                    <c:otherwise>
                                        <tr>
                                            <td colspan="5" class="route-empty">
                                                <c:choose>
                                                    <c:when test="${not empty keyword}">
                                                        No routes found matching your search.
                                                    </c:when>
                                                    <c:otherwise>
                                                        No routes registered yet.
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>

                    <!-- Table Footer -->
                    <div class="bus-table-footer">
                        <span>
                            Showing
                            ${empty routes ? 0 : (currentPage * pageSize) + 1}
                            -
                            ${(currentPage * pageSize) + routes.size()}
                            of ${totalResults} routes
                        </span>
                    </div>

                    <!-- Pagination -->
                    <c:if test="${totalPages > 1}">
                        <div class="route-pagination">

                            <!-- Previous -->
                            <c:if test="${currentPage > 0}">
                                <c:url var="previousUrl" value="/admin/route">
                                    <c:param name="page" value="${currentPage - 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="scrollToResults" value="true" />
                                </c:url>

                                <a class="page-link" href="${previousUrl}">
                                    Previous
                                </a>
                            </c:if>

                            <!-- Page Numbers -->
                            <c:forEach items="${pageLinks}" var="pageNumber">
                                <c:url var="pageUrl" value="/admin/route">
                                    <c:param name="page" value="${pageNumber}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="scrollToResults" value="true" />
                                </c:url>

                                <a class="page-link ${pageNumber == currentPage ? 'active' : ''}"
                                   href="${pageUrl}">
                                    ${pageNumber + 1}
                                </a>
                            </c:forEach>

                            <!-- Next -->
                            <c:if test="${currentPage < totalPages - 1}">
                                <c:url var="nextUrl" value="/admin/route">
                                    <c:param name="page" value="${currentPage + 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="scrollToResults" value="true" />
                                </c:url>

                                <a class="page-link" href="${nextUrl}">
                                    Next
                                </a>
                            </c:if>

                        </div>
                    </c:if>
                </section>

                <!-- Footer -->
                <footer class="page-footer">
                    <span>© 2026 SwiftBus Express. All rights reserved.</span>
                    <span>Admin Panel</span>
                </footer>

            </main>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div class="route-modal-overlay"
         id="deleteRouteModal"
         aria-hidden="true">

        <div class="route-modal"
             role="dialog"
             aria-modal="true"
             aria-labelledby="deleteRouteTitle"
             aria-describedby="deleteRouteDescription">

            <div class="route-modal-icon">
                <span>!</span>
            </div>

            <h2 id="deleteRouteTitle">Delete Route?</h2>

            <p class="route-modal-description" id="deleteRouteDescription">
                Are you sure you want to delete this route?
            </p>

            <div class="route-modal-route" id="deleteRouteName">
                Route name
            </div>

            <p class="route-modal-warning">
                This action cannot be undone. Routes currently assigned
                to buses or schedules cannot be deleted.
            </p>

            <form id="deleteRouteForm" method="post">

                <!-- Spring Security CSRF Token -->
                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">

                <div class="route-modal-actions">
                    <button type="button"
                            class="route-modal-cancel"
                            id="cancelDeleteRoute">
                        Cancel
                    </button>

                    <button type="submit" class="route-modal-confirm">
                        Delete Route
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function toggleSidebar() {
            document.getElementById("sidebar").classList.toggle("open");
        }

        document.addEventListener("DOMContentLoaded", function () {

            // Scroll to Route List after Search or Pagination
            const params = new URLSearchParams(window.location.search);

            if (params.get("scrollToResults") === "true") {
                const resultBox = document.getElementById("route-table");

                if (resultBox) {
                    resultBox.scrollIntoView({
                        behavior: "smooth",
                        block: "start"
                    });
                }
            }

            // Delete Route Modal elements
            const modal = document.getElementById("deleteRouteModal");
            const deleteForm = document.getElementById("deleteRouteForm");
            const routeName = document.getElementById("deleteRouteName");
            const cancelButton = document.getElementById("cancelDeleteRoute");

            if (modal && deleteForm && routeName && cancelButton) {

                // Open modal for the selected route
                document.querySelectorAll(".js-delete-route").forEach(button => {
                    button.addEventListener("click", function () {
                        const deleteUrl = this.dataset.deleteUrl;
                        const startLocation = this.dataset.start || "";
                        const endLocation = this.dataset.end || "";

                        deleteForm.action = deleteUrl;
                        routeName.textContent =
                            startLocation + " \u2192 " + endLocation;

                        modal.classList.add("show");
                        modal.setAttribute("aria-hidden", "false");
                        document.body.style.overflow = "hidden";

                        cancelButton.focus();
                    });
                });

                // Close modal
                function closeDeleteModal() {
                    modal.classList.remove("show");
                    modal.setAttribute("aria-hidden", "true");
                    document.body.style.overflow = "";
                }

                cancelButton.addEventListener("click", closeDeleteModal);

                // Close when clicking outside the dialog
                modal.addEventListener("click", function (event) {
                    if (event.target === modal) {
                        closeDeleteModal();
                    }
                });

                // Close with Escape key
                document.addEventListener("keydown", function (event) {
                    if (event.key === "Escape" && modal.classList.contains("show")) {
                        closeDeleteModal();
                    }
                });
            }

            // Automatically hide success/error toast
            document.querySelectorAll(".route-toast").forEach(toast => {
                window.setTimeout(() => {
                    toast.style.transition =
                        "opacity 0.3s ease, transform 0.3s ease";
                    toast.style.opacity = "0";
                    toast.style.transform = "translateX(20px)";

                    window.setTimeout(() => toast.remove(), 300);
                }, 5000);
            });
        });
    </script>
</body>
</html>
