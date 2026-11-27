
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:set var="pageTitle" value="Create Schedule" scope="request" />
<c:set var="breadcrumb" value="Home / Schedule Management / Create Schedule" scope="request" />
<c:set var="activeMenu" value="schedule" scope="request" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Create Schedule | SwiftBus Admin</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin.css">

    <style>
        .field-error {
            display: block;
            color: #dc3545;
            font-size: 12px;
            margin-top: 5px;
        }

        .field-invalid {
            border-color: #dc3545 !important;
        }
    </style>
</head>

<body>

<div class="admin-layout">

    <jsp:include page="../fragments/sidebar.jsp" />

    <div class="main-wrapper">

        <jsp:include page="../fragments/navbar.jsp" />

        <main class="content bus-form-page">

            <!-- Page Header -->
            <div class="bus-form-heading">

                <div>
                    <h2>Create New Schedule</h2>
                    <p>Add a new trip to your SwiftBus schedule.</p>
                </div>

                <a href="${pageContext.request.contextPath}/admin/bus"
                   class="bus-back-btn">
                    <span>←</span> Back to Buses
                </a>

            </div>

            <!-- Success Message -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success">
                    <span>✓</span>
                    <c:out value="${successMessage}" />
                </div>
            </c:if>

            <!-- General Error Message -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger">
                    <span>!</span>
                    <c:out value="${errorMessage}" />
                </div>
            </c:if>

            <!-- Schedule Form -->
            <form:form modelAttribute="form"
                       cssClass="bus-form"
                       action="${pageContext.request.contextPath}/admin/schedule/create"
                       method="post">

                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">

                <!-- Trip Information -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">

                        <div class="bus-form-section-icon">▣</div>

                        <div>
                            <h3>Trip Information</h3>
                            <p>Select the bus, route and travel time.</p>
                        </div>

                    </div>

                    <div class="bus-form-grid">

                        <!-- Bus -->
                        <div class="bus-field">

                            <label for="busNo">
                                Bus <span>*</span>
                            </label>

                            <form:select path="busNo"
                                         id="busNo"
                                         cssErrorClass="field-invalid"
                                         required="required">

                                <option value="">Select bus</option>

                                <c:forEach items="${buses}" var="bus">

                                    <form:option value="${bus.busNo}">
                                        ${bus.busNo} - ${bus.busName}
                                        (${bus.busType.typeName})
                                    </form:option>

                                </c:forEach>

                            </form:select>

                            <form:errors path="busNo"
                                         cssClass="field-error" />

                            <small>Select the physical bus for this trip.</small>

                        </div>

                        <!-- Route -->
                        <div class="bus-field">

                            <label for="routeId">
                                Route <span>*</span>
                            </label>

                            <form:select path="routeId"
                                         id="routeId"
                                         cssErrorClass="field-invalid"
                                         required="required">

                                <option value="">Select route</option>

                                <c:forEach items="${busRoutes}" var="route">

                                    <form:option value="${route.routeId}">
                                        ${route.startLocation} → ${route.endLocation}
                                    </form:option>

                                </c:forEach>

                            </form:select>

                            <form:errors path="routeId"
                                         cssClass="field-error" />

                            <small>Select the route for this schedule.</small>

                        </div>

                    </div>

                </section>

                <!-- Travel Time -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">

                        <div class="bus-form-section-icon">◷</div>

                        <div>
                            <h3>Travel Time</h3>
                            <p>Set departure and arrival date and time.</p>
                        </div>

                    </div>

                    <div class="bus-form-grid">

                        <!-- Departure -->
                        <div class="bus-field">

                            <label for="departureTime">
                                Departure Date & Time <span>*</span>
                            </label>

                            <form:input type="datetime-local"
                                        path="departureTime"
                                        id="departureTime"
                                        cssErrorClass="field-invalid"
                                        required="required" />

                            <form:errors path="departureTime"
                                         cssClass="field-error" />

                        </div>

                        <!-- Arrival -->
                        <div class="bus-field">

                            <label for="arrivalTime">
                                Arrival Date & Time <span>*</span>
                            </label>

                            <form:input type="datetime-local"
                                        path="arrivalTime"
                                        id="arrivalTime"
                                        cssErrorClass="field-invalid"
                                        required="required" />

                            <form:errors path="arrivalTime"
                                         cssClass="field-error" />

                        </div>

                    </div>

                    <div class="bus-info-note">

                        <span>ⓘ</span>

                        Estimated duration will be calculated automatically.
                        Overnight trips are supported.

                    </div>

                </section>

                <!-- Additional Information -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">

                        <div class="bus-form-section-icon">▤</div>

                        <div>
                            <h3>Additional Information</h3>
                            <p>Configure optional promotion details.</p>
                        </div>

                    </div>

                    <div class="bus-form-grid">

                        <div class="bus-field">

                            <label for="promoCode">
                                Promo Code
                            </label>

                            <form:input path="promoCode"
                                        id="promoCode"
                                        placeholder="e.g. SWIFT10"
                                        cssErrorClass="field-invalid" />

                            <form:errors path="promoCode"
                                         cssClass="field-error" />

                            <small>Optional promotion code for this schedule.</small>

                        </div>

                    </div>

                </section>

                <!-- Schedule Information -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">

                        <div class="bus-form-section-icon">ⓘ</div>

                        <div>
                            <h3>Automatic Schedule Information</h3>
                            <p>These values are managed by the system.</p>
                        </div>

                    </div>

                    <div class="bus-info-note">
                        <span>ⓘ</span>

                        Capacity is copied from the selected bus.
                        Price is copied from its bus type.
                        Estimated duration is calculated from the travel time.

                    </div>

                </section>

                <!-- Form Actions -->
                <div class="bus-form-actions">

                    <a href="${pageContext.request.contextPath}/admin/bus"
                       class="bus-cancel-btn">
                        Cancel
                    </a>

                    <button type="submit" class="bus-save-btn">
                        <span>＋</span> Save Schedule
                    </button>

                </div>

            </form:form>

        </main>

    </div>

</div>

<script>

    function toggleSidebar() {
        document.getElementById('sidebar').classList.toggle('active');
    }

    const departureInput = document.getElementById('departureTime');
    const arrivalInput = document.getElementById('arrivalTime');

    // Set arrival minimum based on departure time
    function updateArrivalMinimum() {
        if (departureInput.value) {
            arrivalInput.min = departureInput.value;
        } else {
            arrivalInput.removeAttribute('min');
        }
    }

    departureInput.addEventListener('change', function () {

        updateArrivalMinimum();

        if (arrivalInput.value &&
            arrivalInput.value <= departureInput.value) {

            arrivalInput.value = '';
        }

    });

    arrivalInput.addEventListener('change', function () {

        if (departureInput.value &&
            this.value <= departureInput.value) {

            alert('Arrival time must be after departure time.');

            this.value = '';
        }

    });

    // Run on page load, including when validation returns the form
    updateArrivalMinimum();

</script>

</body>
</html>
