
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

            <!-- Success Message -->
            <c:if test="${not empty successMessage}">

                <div class="alert-success">
                    <c:out value="${successMessage}" />
                </div>

            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty errorMessage}">

                <div class="alert-error">
                    <c:out value="${errorMessage}" />
                </div>

            </c:if>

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
                                                    <c:out value="${schedule.bus.busNo}" />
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

                                        </tr>

                                    </c:forEach>

                                </c:when>

                                <c:otherwise>

                                    <tr>

                                        <td colspan="8" class="schedule-empty">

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

        </main>

    </div>

</div>

<script>
function toggleSidebar() {
    document.getElementById("sidebar").classList.toggle("open");
}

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
