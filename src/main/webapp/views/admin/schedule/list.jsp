
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:set var="pageTitle" value="Schedule Management" scope="request" />
<c:set var="breadcrumb" value="Home / Schedule Management" scope="request" />
<c:set var="activeMenu" value="schedule" scope="request" />

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Schedule Management | SwiftBus Admin</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin.css">

    <style>
        .schedule-number {
            font-weight: 600;
            color: #0F6E8C;
        }

        .schedule-route {
            font-weight: 500;
        }

        .schedule-time {
            white-space: nowrap;
        }

        .schedule-duration {
            white-space: nowrap;
		    display: block;
		    text-align: center;
		}
        .schedule-seats {
            font-weight: 600;
        }

        .schedule-status {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            background: #e8f5ee;
            color: #198754;
        }

        .schedule-empty {
            text-align: center;
            padding: 35px 15px;
            color: #777;
        }

        .schedule-table th,
        .schedule-table td {
            white-space: nowrap;
        }
        
        .schedule-filter-form {
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 12px;
    padding: 18px 20px;
    border-bottom: 1px solid #eee;
}

.schedule-filter-form input,
.schedule-filter-form select {
    min-height: 40px;
    padding: 8px 12px;
    border: 1px solid #ddd;
    border-radius: 8px;
    font-family: inherit;
    font-size: 13px;
}

.schedule-filter-form input[name="keyword"] {
    min-width: 220px;
    flex: 1;
}

.schedule-filter-form button,
.schedule-reset-btn {
    min-height: 40px;
    padding: 8px 16px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-family: inherit;
    font-size: 13px;
    text-decoration: none;
}

.schedule-filter-form button {
    background: #0F6E8C;
    color: white;
}

.schedule-reset-btn {
    background: #f1f3f5;
    color: #555;
    display: inline-flex;
    align-items: center;
}

.schedule-pagination {
    display: flex;
    align-items: center;
    justify-content: center;
    flex-wrap: wrap;
    gap: 6px;
    padding: 15px;
}

.schedule-pagination .page-link.active {
    background: #0F6E8C;
    color: white;
    border-color: #0F6E8C;
}

#schedule-table {
    scroll-margin-top: 90px;
}

.schedule-actions {
    display: flex;
    align-items: center;
    gap: 7px;
}

.schedule-action-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 7px 12px;
    border-radius: 6px;
    font-size: 12px;
    font-weight: 600;
    text-decoration: none;
    cursor: pointer;
    border: none;
    font-family: inherit;
    white-space: nowrap;
}

.schedule-edit-btn {
    background: #e8f4f8;
    color: #0F6E8C;
}

.schedule-edit-btn:hover {
    background: #d5ebf2;
}

.schedule-delete-btn {
    background: #fff0f0;
    color: #dc3545;
}

.schedule-delete-btn:hover {
    background: #ffe0e0;
}

.schedule-actions form {
    margin: 0;
}

/* Delete Modal */

.delete-modal-overlay {
    display: none;
    position: fixed;
    inset: 0;
    background: rgba(0, 0, 0, 0.48);
    z-index: 9999;
    align-items: center;
    justify-content: center;
    padding: 20px;
}

.delete-modal-overlay.show {
    display: flex;
}

.delete-modal {
    background: #fff;
    width: 100%;
    max-width: 440px;
    padding: 30px;
    border-radius: 14px;
    text-align: center;
    box-shadow: 0 15px 45px rgba(0, 0, 0, 0.18);
    animation: modalAppear 0.2s ease;
}

@keyframes modalAppear {
    from {
        opacity: 0;
        transform: translateY(10px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.delete-modal-icon {
    width: 48px;
    height: 48px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 16px;
    border-radius: 50%;
    background: #fff0f0;
    color: #dc3545;
    font-size: 25px;
    font-weight: 700;
}

.delete-modal h2 {
    margin: 0 0 10px;
    font-size: 21px;
    color: #263238;
}

.delete-modal-description {
    color: #777;
    font-size: 13px;
    margin-bottom: 20px;
}

.delete-schedule-details {
    background: #f7f9fa;
    border: 1px solid #e9eef0;
    border-radius: 9px;
    padding: 14px 16px;
    text-align: left;
}

.delete-schedule-details div {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    padding: 7px 0;
    font-size: 13px;
}

.delete-schedule-details div + div {
    border-top: 1px solid #e9eef0;
}

.delete-schedule-details span {
    color: #777;
}

.delete-schedule-details strong {
    color: #263238;
    text-align: right;
}

.delete-modal-warning {
    color: #a66b12;
    background: #fff8e8;
    padding: 11px;
    border-radius: 7px;
    font-size: 12px;
    line-height: 1.5;
    margin: 16px 0 20px;
}

.delete-modal-actions {
    display: flex;
    justify-content: center;
    gap: 10px;
}

.delete-modal-actions button {
    min-height: 40px;
    padding: 9px 17px;
    border: none;
    border-radius: 7px;
    font-family: inherit;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
}

.delete-cancel-btn {
    background: #f1f3f5;
    color: #555;
}

.delete-confirm-btn {
    background: #dc3545;
    color: #fff;
}

.delete-confirm-btn:hover {
    background: #bd2534;
}

/* Toast */

.schedule-toast {
    position: fixed;
    top: 25px;
    right: 25px;
    z-index: 10000;
    padding: 14px 20px;
    border-radius: 8px;
    color: #fff;
    font-size: 13px;
    font-weight: 500;
    opacity: 0;
    visibility: hidden;
    transform: translateY(-10px);
    transition: 0.25s ease;
    max-width: calc(100% - 40px);
}

.schedule-toast.show {
    opacity: 1;
    visibility: visible;
    transform: translateY(0);
}

.schedule-toast.success {
    background: #198754;
}

.schedule-toast.error {
    background: #dc3545;
}

@media (max-width: 480px) {
    .delete-modal {
        padding: 22px 18px;
    }

    .delete-modal-actions button {
        flex: 1;
        padding: 9px 10px;
    }

    .schedule-toast {
        right: 15px;
        left: 15px;
        top: 15px;
        text-align: center;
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

                    <h1 class="welcome-title">Schedule Management</h1>

                    <p class="welcome-description">
                        Manage bus trips, departure times and seat availability.
                    </p>

                </div>

                <a href="${pageContext.request.contextPath}/admin/schedule/create"
                   class="bus-add-btn">

                    <span>＋</span>
                    Create New Schedule

                </a>

            </section>

            <!-- Summary -->
            <section class="bus-summary-card">

                <div class="bus-summary-icon">◷</div>

                <div class="bus-summary-content">

                    <p class="bus-summary-label">Total Schedules</p>

                    <div class="bus-summary-info">

                        <h2 class="bus-summary-value">
                            ${totalSchedules}
                        </h2>

                        <span class="bus-summary-note">
                            Registered schedules
                        </span>

                    </div>

                </div>

            </section>

            <!-- Schedule Toast -->
			<div id="scheduleToast"
			     class="schedule-toast
			     ${not empty successMessage ? 'success show' : ''}
			     ${not empty errorMessage ? 'error show' : ''}">
			
			    <span id="scheduleToastMessage">
			        <c:choose>
			            <c:when test="${not empty successMessage}">
			                <c:out value="${successMessage}" />
			            </c:when>
			
			            <c:when test="${not empty errorMessage}">
			                <c:out value="${errorMessage}" />
			            </c:when>
			        </c:choose>
			    </span>
			
			</div>

            <!-- Schedule List -->
            <section class="table-panel bus-list-panel"
                     id="schedule-table">

                <div class="table-panel-header bus-list-header">

                    <div>

                        <h2 class="panel-title">All Schedules</h2>

                        <p class="panel-subtitle">
                            View all registered bus schedules.
                        </p>

                    </div>

                </div>

				<!-- Search and Filter -->
				<form method="get"
				      action="${pageContext.request.contextPath}/admin/schedule"
				      class="schedule-filter-form">
				
				<input type="hidden" name="scrollToResults" value="true">
				
				    <!-- Search -->
				    <input type="search"
				           name="keyword"
				           placeholder="Search bus number or route..."
				           value="<c:out value='${keyword}'/>" />
				
				    <!-- Route Filter -->
				    <select name="routeId">
				        <option value="">All Routes</option>
				
				        <c:forEach items="${busRoutes}" var="route">
				            <option value="${route.routeId}"
				                ${route.routeId eq selectedRouteId ? 'selected' : ''}>
				
				                ${route.startLocation} → ${route.endLocation}
				
				            </option>
				        </c:forEach>
				    </select>
				
				    <!-- Departure Date Filter -->
				    <input type="date"
				           name="travelDate"
				           value="${travelDate}" />
				
				    <button type="submit">
				        Search
				    </button>
				
				    <a href="${pageContext.request.contextPath}/admin/schedule?scrollToResults=true"
					   class="schedule-reset-btn">
					    Reset
					</a>
				
				</form>

                <!-- Table -->
                <div class="table-responsive">

                    <table class="booking-table bus-table schedule-table">

                        <thead>

                            <tr>

                                <th>ID</th>
                                <th>BUS NO.</th>
                                <th>ROUTE</th>
                                <th>DEPARTURE</th>
                                <th>ARRIVAL</th>
                                <th>DURATION</th>
                                <th>PRICE</th>
                                <th>SEATS</th>
                                <th>ACTIONS</th>

                            </tr>

                        </thead>

                        <tbody>

                            <c:choose>

                                <c:when test="${not empty schedules}">

                                    <c:forEach items="${schedules}" var="schedule">

                                        <tr>

                                            <!-- Schedule ID -->
                                            <td>

                                                <span class="schedule-number">
                                                    #${schedule.scheduleId}
                                                </span>

                                            </td>

                                            <!-- Bus Number -->
                                            <td>

                                                <span class="bus-number">
                                                    <c:out value="${schedule.busNo}" />
                                                </span>

                                            </td>

                                            <!-- Route -->
                                            <td>

                                                <span class="schedule-route">

                                                    <c:out value="${schedule.routeStartLocation}" />
													→
													<c:out value="${schedule.routeEndLocation}" />

                                                </span>

                                            </td>

                                            <!-- Departure -->
                                            <td class="schedule-time">
											    <c:out value="${departureTimes[schedule.scheduleId]}" />
											</td>

                                            <!-- Arrival -->
                                            <td class="schedule-time">
											    <c:out value="${arrivalTimes[schedule.scheduleId]}" />
											</td>
											
                                            <!-- Duration -->
			                               <td>
											    <span class="schedule-duration">
											        <fmt:formatNumber
											            value="${schedule.estimatedDuration div 60}"
											            maxFractionDigits="0"
											        />h<c:if test="${schedule.estimatedDuration mod 60 ne 0}">
											            <fmt:formatNumber
											                value="${schedule.estimatedDuration mod 60}"
											                maxFractionDigits="0"
											            />m
											        </c:if>
											    </span>
											</td>

                                            <!-- Price -->
                                            <td>

                                                <span class="amount">

                                                    <fmt:formatNumber
                                                        value="${schedule.price}"
                                                        pattern="#,##0.##" />

                                                    MMK

                                                </span>

                                            </td>

                                            <!-- Available Seats -->
                                            <td>

                                                <span class="schedule-seats">

                                                    ${schedule.availableSeats}
                                                    /
                                                    ${schedule.capacity}

                                                </span>

                                                <div class="bus-summary-note">
                                                    Available / Total
                                                </div>

                                            </td>
                                            
                                            <!-- Actions -->
											<td>
											    <div class="schedule-actions">
											
											        <!-- Edit Button -->
											        <a href="${pageContext.request.contextPath}/admin/schedule/edit/${schedule.scheduleId}"
											           class="schedule-action-btn schedule-edit-btn">
											            Edit
											        </a>
											
											        <!-- Delete Button -->
											        <button type="button"
													        class="schedule-action-btn schedule-delete-btn js-delete-schedule"
													        data-delete-url="${pageContext.request.contextPath}/admin/schedule/delete/${schedule.scheduleId}"
													        data-bus-no="<c:out value='${schedule.busNo}'/>"
													        data-start="<c:out value='${schedule.routeStartLocation}'/>"
													        data-end="<c:out value='${schedule.routeEndLocation}'/>"
													        data-departure="<c:out value='${departureTimes[schedule.scheduleId]}'/>">
													    Delete
													</button>
											    </div>
											</td>

                                        </tr>

                                    </c:forEach>

                                </c:when>

                                <c:otherwise>

                                    <tr>

                                        <td colspan="9" class="schedule-empty">

                                            No schedules registered yet.

                                            <br><br>

                                            <a href="${pageContext.request.contextPath}/admin/schedule/create"
                                               class="bus-add-btn">

                                                ＋ Create Your First Schedule

                                            </a>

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
        Showing ${empty schedules ? 0 : schedules.size()}
        of ${totalResults} schedules
    </span>

</div>

			<!-- Pagination -->
			<c:if test="${totalPages > 1}">
			
			    <div class="schedule-pagination">
			
			        <!-- Previous -->
			        <c:if test="${currentPage > 0}">
			
			            <c:url var="previousUrl" value="/admin/schedule">
			                <c:param name="page" value="${currentPage - 1}" />
			                <c:param name="size" value="${pageSize}" />
			                <c:param name="keyword" value="${keyword}" />
			                <c:param name="routeId" value="${selectedRouteId}" />
			                <c:param name="travelDate" value="${travelDate}" />
			                <c:param name="scrollToResults" value="true" />
			            </c:url>
			
			            <a href="${previousUrl}" class="page-link">
			                Previous
			            </a>
			
			        </c:if>
			
			        <!-- Page Numbers -->
			        <c:forEach begin="0" end="${totalPages - 1}" var="p">
			
			            <c:url var="pageUrl" value="/admin/schedule">
			                <c:param name="page" value="${p}" />
			                <c:param name="size" value="${pageSize}" />
			                <c:param name="keyword" value="${keyword}" />
			                <c:param name="routeId" value="${selectedRouteId}" />
			                <c:param name="travelDate" value="${travelDate}" />
			                <c:param name="scrollToResults" value="true" />
			            </c:url>
			
			            <a href="${pageUrl}"
			               class="page-link ${p eq currentPage ? 'active' : ''}">
			
			                ${p + 1}
			
			            </a>
			
			        </c:forEach>
			
			        <!-- Next -->
			        <c:if test="${currentPage < totalPages - 1}">
			
			            <c:url var="nextUrl" value="/admin/schedule">
			                <c:param name="page" value="${currentPage + 1}" />
			                <c:param name="size" value="${pageSize}" />
			                <c:param name="keyword" value="${keyword}" />
			                <c:param name="routeId" value="${selectedRouteId}" />
			                <c:param name="travelDate" value="${travelDate}" />
			            </c:url>
			
			            <a href="${nextUrl}" class="page-link">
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
            
			<!-- Delete Schedule Modal -->
			<div class="delete-modal-overlay" id="deleteScheduleModal">
			
			    <div class="delete-modal">
			
			        <div class="delete-modal-icon">
			            !
			        </div>
			
			        <h2>Delete Schedule?</h2>
			
			        <p class="delete-modal-description">
			            Are you sure you want to delete this schedule?
			        </p>
			
			        <div class="delete-schedule-details">
			
			            <div>
			                <span>Bus Number</span>
			                <strong id="deleteScheduleBus"></strong>
			            </div>
			
			            <div>
			                <span>Route</span>
			                <strong id="deleteScheduleRoute"></strong>
			            </div>
			
			            <div>
			                <span>Departure</span>
			                <strong id="deleteScheduleDeparture"></strong>
			            </div>
			
			        </div>
			
			        <p class="delete-modal-warning">
			            Schedules with existing bookings or active seat holds cannot be deleted.
			        </p>
			
			        <form method="post" id="deleteScheduleForm">
			
			            <input type="hidden"
			                   name="${_csrf.parameterName}"
			                   value="${_csrf.token}">
			
			            <div class="delete-modal-actions">
			
			                <button type="button"
			                        class="delete-cancel-btn"
			                        id="cancelDeleteSchedule">
			                    Cancel
			                </button>
			
			                <button type="submit"
			                        class="delete-confirm-btn">
			                    Delete Schedule
			                </button>
			
			            </div>
			
			        </form>
			
			    </div>
			
			</div>
			
			<!-- Schedule Toast -->
			<div id="scheduleToast" class="schedule-toast">
			    <span id="scheduleToastMessage"></span>
			</div>

        </main>

    </div>

</div>

<script>
function toggleSidebar() {
    document.getElementById("sidebar").classList.toggle("open");
}

document.addEventListener("DOMContentLoaded", function () {

    // Existing scroll behavior
    const params = new URLSearchParams(window.location.search);

    if (params.get("scrollToResults") === "true") {
        const resultBox = document.getElementById("schedule-table");

        if (resultBox) {
            resultBox.scrollIntoView({
                behavior: "smooth",
                block: "start"
            });
        }
    }

    // Delete Modal
    const modal = document.getElementById("deleteScheduleModal");
    const deleteForm = document.getElementById("deleteScheduleForm");

    const busElement = document.getElementById("deleteScheduleBus");
    const routeElement = document.getElementById("deleteScheduleRoute");
    const departureElement = document.getElementById("deleteScheduleDeparture");

    const cancelButton = document.getElementById("cancelDeleteSchedule");

    // Open modal
    document.querySelectorAll(".js-delete-schedule").forEach(function (button) {

        button.addEventListener("click", function () {

            const deleteUrl = this.dataset.deleteUrl;
            const busNo = this.dataset.busNo;
            const start = this.dataset.start;
            const end = this.dataset.end;
            const departure = this.dataset.departure;

            deleteForm.action = deleteUrl;

            busElement.textContent = busNo;
            routeElement.textContent = start + " → " + end;
            departureElement.textContent = departure;

            modal.classList.add("show");
        });

    });

    // Close modal
    function closeDeleteModal() {
        modal.classList.remove("show");
    }

    cancelButton.addEventListener("click", closeDeleteModal);

    // Close when clicking outside
    modal.addEventListener("click", function (event) {
        if (event.target === modal) {
            closeDeleteModal();
        }
    });

    // Close with Escape
    document.addEventListener("keydown", function (event) {
        if (event.key === "Escape") {
            closeDeleteModal();
        }
    });

    // Show server response toast
    const toast = document.getElementById("scheduleToast");

    if (toast && toast.classList.contains("show")) {
        setTimeout(function () {
            toast.classList.remove("show");
        }, 5000);
    }

});

document.addEventListener("DOMContentLoaded", function () {

    const params = new URLSearchParams(window.location.search);

    if (params.get("scrollToResults") === "true") {

        const resultBox = document.getElementById("schedule-table");

        if (resultBox) {
            resultBox.scrollIntoView({
                behavior: "smooth",
                block: "start"
            });
        }
    }
});
</script>


</body>
</html>
