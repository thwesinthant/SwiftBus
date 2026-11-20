
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="activeMenu" value="dashboard" scope="request" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SwiftBus | Admin Dashboard</title>

	<link rel="stylesheet"
	      href="${pageContext.request.contextPath}/css/admin.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;500;600;700;800&family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">

</head>

<body>

<!-- ================= SIDEBAR ================= -->
<jsp:include page="fragments/sidebar.jsp" />

<!-- ================= MAIN WRAPPER ================= -->

<div class="main-wrapper">

    <!-- TOP NAVBAR -->
	<jsp:include page="fragments/navbar.jsp" />

    <!-- DASHBOARD CONTENT -->

    <main class="content">

        <!-- WELCOME -->

        <section class="welcome-section">

            <div>
                <h1 class="welcome-title">Welcome back, Admin!</h1>
                <p class="welcome-description">
                    Here's what's happening with your bus operations today.
                </p>
            </div>

            <div class="date-label">
                ◷ &nbsp; Dashboard Overview
            </div>

        </section>


        <!-- STATISTICS CARDS -->

        <section class="stats-grid">

            <div class="stat-card">

                <div class="stat-top">
                    <span class="stat-label">Total Bookings</span>
                    <div class="stat-icon icon-blue">▤</div>
                </div>

                <div class="stat-value">1,248</div>

                <div class="stat-footer">
                    <span class="trend-up">↑ 12.8%</span>
                    <span>Compared to last month</span>
                </div>

            </div>


            <div class="stat-card">

                <div class="stat-top">
                    <span class="stat-label">Total Revenue</span>
                    <div class="stat-icon icon-gold">◈</div>
                </div>

                <div class="stat-value">24.8M</div>

                <div class="stat-footer">
                    <span class="trend-up">↑ 8.4%</span>
                    <span>Compared to last month</span>
                </div>

            </div>


            <div class="stat-card">

                <div class="stat-top">
                    <span class="stat-label">Registered Members</span>
                    <div class="stat-icon icon-green">♙</div>
                </div>

                <div class="stat-value">856</div>

                <div class="stat-footer">
                    <span class="trend-up">↑ 6.2%</span>
                    <span>Compared to last month</span>
                </div>

            </div>


            <div class="stat-card">

                <div class="stat-top">
                    <span class="stat-label">Active Buses</span>
                    <div class="stat-icon icon-purple">▣</div>
                </div>

                <div class="stat-value">32</div>

                <div class="stat-footer">
                    <span>Across all routes</span>
                </div>

            </div>

        </section>


        <!-- CHART AND FLEET -->

        <section class="dashboard-grid">

            <!-- BOOKING ACTIVITY -->

            <div class="panel">

                <div class="panel-header">

                    <div>
                        <h2 class="panel-title">Booking Activity</h2>
                        <p class="panel-subtitle">
                            Overview of booking performance
                        </p>
                    </div>

                    <select class="period-select" aria-label="Select period">
                        <option>This Week</option>
                        <option>This Month</option>
                        <option>This Year</option>
                    </select>

                </div>


                <div class="chart-summary">

                    <div>
                        <strong>248</strong>
                        <span>Total bookings this week</span>
                    </div>

                    <div class="chart-legend">
                        <div class="legend-item">
                            <span class="legend-dot"></span>
                            Bookings
                        </div>

                        <div class="legend-item">
                            <span class="legend-dot gold"></span>
                            Cancelled
                        </div>
                    </div>

                </div>


                <div class="chart-area">

                    <div class="chart-column">
                        <div class="bar-group">
                            <div class="bar" style="height: 48%;"></div>
                            <div class="bar gold" style="height: 12%;"></div>
                        </div>
                        <span class="chart-day">Mon</span>
                    </div>

                    <div class="chart-column">
                        <div class="bar-group">
                            <div class="bar" style="height: 70%;"></div>
                            <div class="bar gold" style="height: 18%;"></div>
                        </div>
                        <span class="chart-day">Tue</span>
                    </div>

                    <div class="chart-column">
                        <div class="bar-group">
                            <div class="bar" style="height: 57%;"></div>
                            <div class="bar gold" style="height: 10%;"></div>
                        </div>
                        <span class="chart-day">Wed</span>
                    </div>

                    <div class="chart-column">
                        <div class="bar-group">
                            <div class="bar" style="height: 85%;"></div>
                            <div class="bar gold" style="height: 15%;"></div>
                        </div>
                        <span class="chart-day">Thu</span>
                    </div>

                    <div class="chart-column">
                        <div class="bar-group">
                            <div class="bar" style="height: 66%;"></div>
                            <div class="bar gold" style="height: 9%;"></div>
                        </div>
                        <span class="chart-day">Fri</span>
                    </div>

                    <div class="chart-column">
                        <div class="bar-group">
                            <div class="bar" style="height: 95%;"></div>
                            <div class="bar gold" style="height: 20%;"></div>
                        </div>
                        <span class="chart-day">Sat</span>
                    </div>

                    <div class="chart-column">
                        <div class="bar-group">
                            <div class="bar" style="height: 76%;"></div>
                            <div class="bar gold" style="height: 13%;"></div>
                        </div>
                        <span class="chart-day">Sun</span>
                    </div>

                </div>

            </div>


            <!-- FLEET OVERVIEW -->

            <div class="panel">

                <div class="panel-header">
                    <div>
                        <h2 class="panel-title">Bus Fleet Overview</h2>
                        <p class="panel-subtitle">Buses by category</p>
                    </div>
                </div>


                <div class="fleet-list">

                    <div class="fleet-item">
                        <div class="fleet-info">
                            <span class="fleet-name">VIP</span>
                            <span class="fleet-count">12 Buses</span>
                        </div>
                        <div class="progress-track">
                            <div class="progress-fill" style="width: 75%;"></div>
                        </div>
                    </div>


                    <div class="fleet-item">
                        <div class="fleet-info">
                            <span class="fleet-name">AC</span>
                            <span class="fleet-count">10 Buses</span>
                        </div>
                        <div class="progress-track">
                            <div class="progress-fill gold" style="width: 63%;"></div>
                        </div>
                    </div>


                    <div class="fleet-item">
                        <div class="fleet-info">
                            <span class="fleet-name">Sleeper</span>
                            <span class="fleet-count">10 Buses</span>
                        </div>
                        <div class="progress-track">
                            <div class="progress-fill green" style="width: 63%;"></div>
                        </div>
                    </div>

                </div>


                <div class="fleet-total">
                    <span>Total registered buses</span>
                    <strong>32 Buses</strong>
                </div>

            </div>

        </section>


        <!-- RECENT BOOKINGS -->

        <section class="table-panel">

            <div class="table-panel-header">

                <div>
                    <h2 class="panel-title">Recent Bookings</h2>
                    <p class="panel-subtitle">
                        Latest booking activities across your system
                    </p>
                </div>

                <a href="#" class="view-all">
                    View all bookings →
                </a>

            </div>


            <div class="table-responsive">

                <table class="booking-table">

                    <thead>
                        <tr>
                            <th>BOOKING ID</th>
                            <th>PASSENGER</th>
                            <th>ROUTE</th>
                            <th>TRAVEL DATE</th>
                            <th>AMOUNT</th>
                            <th>STATUS</th>
                        </tr>
                    </thead>

                    <tbody>

                        <tr>
                            <td class="booking-id">#BK-1024</td>
                            <td class="passenger-name">Aung Aung</td>
                            <td>Yangon → Mandalay</td>
                            <td>Nov 18, 2026</td>
                            <td class="amount">45,000 MMK</td>
                            <td><span class="status confirmed">Confirmed</span></td>
                        </tr>

                        <tr>
                            <td class="booking-id">#BK-1023</td>
                            <td class="passenger-name">Su Su</td>
                            <td>Mandalay → Yangon</td>
                            <td>Nov 19, 2026</td>
                            <td class="amount">60,000 MMK</td>
                            <td><span class="status pending">Pending</span></td>
                        </tr>

                        <tr>
                            <td class="booking-id">#BK-1022</td>
                            <td class="passenger-name">Mg Mg</td>
                            <td>Yangon → Naypyidaw</td>
                            <td>Nov 20, 2026</td>
                            <td class="amount">35,000 MMK</td>
                            <td><span class="status confirmed">Confirmed</span></td>
                        </tr>

                        <tr>
                            <td class="booking-id">#BK-1021</td>
                            <td class="passenger-name">Hnin Hnin</td>
                            <td>Yangon → Mandalay</td>
                            <td>Nov 21, 2026</td>
                            <td class="amount">45,000 MMK</td>
                            <td><span class="status cancelled">Cancelled</span></td>
                        </tr>

                    </tbody>

                </table>

            </div>

        </section>


        <!-- FOOTER -->

        <footer class="page-footer">
            <span>© 2026 SwiftBus Express. All rights reserved.</span>
            <span>Admin Dashboard</span>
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
c