<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:set var="pageTitle" value="Bus Management" scope="request" />
<c:set var="breadcrumb" value="Home / Bus Management" scope="request" />
<c:set var="activeMenu" value="bus" scope="request" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Bus Management | SwiftBus Admin</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>

    <jsp:include page="../fragments/sidebar.jsp" />

    <div class="main-wrapper">

        <jsp:include page="../fragments/navbar.jsp" />

        <main class="content">

            <!-- Page Header -->
            <section class="bus-page-header">
                <div>
                    <h1 class="welcome-title">Bus Management</h1>
                    <p class="welcome-description">
                        Manage your bus fleet, bus types and seating capacity.
                    </p>
                </div>

                <a href="${pageContext.request.contextPath}/admin/bus/create"
                   class="bus-add-btn">
                    <span>＋</span>
                    Add New Bus
                </a>
            </section>

            <!-- Summary -->
			<section class="bus-summary-card">
			    <div class="bus-summary-icon">▣</div>
			
			    <div class="bus-summary-content">
			        <p class="bus-summary-label">Total Buses</p>
			        <div class="bus-summary-info">
			            <h2 class="bus-summary-value">${totalBuses}</h2>
			            <span class="bus-summary-note">Registered buses</span>
			        </div>
			    </div>
			</section>

			<c:if test="${not empty successMessage}">
			    <div class="alert-success">
			        ${successMessage}
			    </div>
			</c:if>
			
			<c:if test="${not empty errorMessage}">
			    <div class="alert-error">
			        ${errorMessage}
			    </div>
			</c:if>

            <!-- Bus List -->
            <section class="table-panel bus-list-panel" id="bus-table">

                <div class="table-panel-header bus-list-header">
                    <div>
                        <h2 class="panel-title">All Buses</h2>
                        <p class="panel-subtitle">
                            View and manage your registered buses.
                        </p>
                    </div>
                </div>

                <!-- Search and Filter -->
                <div class="bus-toolbar">

    <form class="bus-search"
          action="${pageContext.request.contextPath}/admin/bus#bus-table"
          method="get">

        <span>⌕</span>

        <input type="text"
               name="keyword"
               value="${keyword}"
               placeholder="Search by bus number or name...">

        <input type="hidden" name="size" value="${pageSize}">

        <button type="submit">Search</button>

    </form>

    <form action="${pageContext.request.contextPath}/admin/bus#bus-table"
          method="get">

        <input type="hidden" name="keyword" value="${keyword}">
        <input type="hidden" name="size" value="${pageSize}">

        <select name="category"
                class="bus-filter"
                onchange="this.form.submit()">

            <option value="">All Categories</option>

            <option value="VIP"
                ${selectedCategory eq 'VIP' ? 'selected' : ''}>
                VIP
            </option>

            <option value="STANDARD"
                ${selectedCategory eq 'STANDARD' ? 'selected' : ''}>
                Standard
            </option>

        </select>

    </form>

</div>

                <!-- Table -->
                <div class="table-responsive">

                    <table class="booking-table bus-table" id="busTable">

                        <thead>
                            <tr>
                                <th>BUS NO.</th>
                                <th>BUS NAME</th>
                                <th>BUS TYPE</th>
                                <th>CATEGORY</th>
                                <th>CAPACITY</th>
                                <th>PRICE / SEAT</th>
                                <th>ACTIONS</th>
                            </tr>
                        </thead>

                        <tbody>

    <c:choose>
        <c:when test="${not empty buses}">

            <c:forEach items="${buses}" var="bus">

                <tr data-bus-row="true">

                    <td>
                        <span class="bus-number">
                            <c:out value="${bus.busNo}" />
                        </span>
                    </td>

                    <td>
                        <span class="passenger-name">
                            <c:out value="${bus.busName}" />
                        </span>
                    </td>

                    <td>
                        <c:out value="${bus.busType.typeName}" />
                    </td>

                    <td>
                        <span class="bus-category">
                            <c:out value="${bus.busType.category}" />
                        </span>
                    </td>

                    <td>
                        ${bus.capacity} Seats
                    </td>

                    <td>
                        <span class="amount">
                            <fmt:formatNumber
                                value="${bus.busType.price}"
                                pattern="#,##0.##" />
                            MMK
                        </span>
                    </td>

                    <td>
                        <div class="bus-actions">

                            <a href="${pageContext.request.contextPath}/admin/bus/edit/${bus.busNo}"
							   class="bus-action edit">
							    Edit
							</a>

                            <c:choose>

						    <c:when test="${bus.active}">
						
						        <form action="${pageContext.request.contextPath}/admin/bus/deactivate/${bus.busNo}"
						              method="post"
						              onsubmit="return confirm('Are you sure you want to deactivate this bus?');">
						
						            <input type="hidden"
						                   name="${_csrf.parameterName}"
						                   value="${_csrf.token}">
						
						            <button type="submit" class="bus-action delete">
						                Deactivate
						            </button>
						
						        </form>
						
						    </c:when>
						
						    <c:otherwise>
						
						        <form action="${pageContext.request.contextPath}/admin/bus/activate/${bus.busNo}"
						              method="post"
						              onsubmit="return confirm('Do you want to activate this bus again?');">
						
						            <input type="hidden"
						                   name="${_csrf.parameterName}"
						                   value="${_csrf.token}">
						
						            <button type="submit" class="bus-action edit">
						                Activate
						            </button>
						
						        </form>
						
						    </c:otherwise>
						
						</c:choose>

                        </div>
                    </td>

                </tr>

            </c:forEach>

        </c:when>

        <c:otherwise>

            <tr>
                <td colspan="7" class="bus-empty">
                    No buses registered yet.
                </td>
            </tr>

        </c:otherwise>
    </c:choose>

    <tr id="noBusResult" style="display:none;">
        <td colspan="7" class="bus-empty">
            No buses found.
        </td>
    </tr>

</tbody>

                    </table>

                </div>

				<c:if test="${totalPages > 1}">

			    <div class="bus-pagination">
			
			        <c:if test="${currentPage > 0}">
			
			            <c:url var="previousUrl" value="/admin/bus#bus-table">
			                <c:param name="page" value="${currentPage - 1}"/>
			                <c:param name="size" value="${pageSize}"/>
			                <c:param name="keyword" value="${keyword}"/>
			                <c:param name="category" value="${selectedCategory}"/>
			            </c:url>
			
			            <a class="page-link" href="${previousUrl}">
			                Previous
			            </a>
			
			        </c:if>
			
			        <c:forEach items="${pageLinks}" var="pageNumber">
			
			            <c:url var="pageUrl" value="/admin/bus#bus-table">
			                <c:param name="page" value="${pageNumber}"/>
			                <c:param name="size" value="${pageSize}"/>
			                <c:param name="keyword" value="${keyword}"/>
			                <c:param name="category" value="${selectedCategory}"/>
			            </c:url>
			
			            <a class="page-link ${pageNumber == currentPage ? 'active' : ''}"
			               href="${pageUrl}">
			                ${pageNumber + 1}
			            </a>
			
			        </c:forEach>
			
			        <c:if test="${currentPage < totalPages - 1}">
			
			            <c:url var="nextUrl" value="/admin/bus">
			                <c:param name="page" value="${currentPage + 1}"/>
			                <c:param name="size" value="${pageSize}"/>
			                <c:param name="keyword" value="${keyword}"/>
			                <c:param name="category" value="${selectedCategory}"/>
			            </c:url>
			
			            <a class="page-link" href="${nextUrl}">
			                Next
			            </a>
			
			        </c:if>
			
			    </div>

</c:if>

                <div class="bus-table-footer">
			    <span>
			        Showing ${empty buses ? 0 : (currentPage * pageSize) + 1}
			        -
			        ${currentPage * pageSize + buses.size()}
			        of ${totalBuses} buses
			    </span>
			</div>

            </section>

            <footer class="page-footer">
                <span>© 2026 SwiftBus Express. All rights reserved.</span>
                <span>Admin Panel</span>
            </footer>

        </main>
    </div>

    <script>
        function toggleSidebar() {
            document.getElementById("sidebar").classList.toggle("open");
        }
  
    </script>

</body>
</html>