
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:set var="pageTitle" value="Add New Route" scope="request" />
<c:set var="breadcrumb" value="Home / Route Management / Add New Route" scope="request" />
<c:set var="activeMenu" value="route" scope="request" />

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Route | SwiftBus Admin</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin.css">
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
                    <h2>Add New Route</h2>
                    <p>Create a new travel route for your SwiftBus services.</p>
                </div>

                <a href="${pageContext.request.contextPath}/admin/route"
                   class="bus-back-btn">
                    <span>←</span> Back to Routes
                </a>

            </div>

            <!-- Route Form -->
            <form class="bus-form"
                  action="${pageContext.request.contextPath}/admin/route/create"
                  method="post">

                <!-- CSRF Token -->
                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">

                <!-- General Error -->
                <c:if test="${not empty errors}">
                    <div class="field-error">
                        ${errors}
                    </div>
                </c:if>

                <!-- Route Information -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">

                        <div class="bus-form-section-icon">⌖</div>

                        <div>
                            <h3>Route Information</h3>
                            <p>Enter the starting point, destination and travel distance.</p>
                        </div>

                    </div>

                    <div class="bus-form-grid">

                        <!-- Start Location -->
                        <div class="bus-field">

                            <label for="startLocation">
                                Start Location <span>*</span>
                            </label>

                            <input type="text"
                                   id="startLocation"
                                   name="startLocation"
                                   value="${form.startLocation}"
                                   placeholder="e.g. Yangon"
                                   maxlength="100"
                                   required>

                            <form:errors path="startLocation"
                                         cssClass="field-error" />

                        </div>

                        <!-- End Location -->
                        <div class="bus-field">

                            <label for="endLocation">
                                End Location <span>*</span>
                            </label>

                            <input type="text"
                                   id="endLocation"
                                   name="endLocation"
                                   value="${form.endLocation}"
                                   placeholder="e.g. Mandalay"
                                   maxlength="100"
                                   required>

                            <form:errors path="endLocation"
                                         cssClass="field-error" />

                        </div>

                        <!-- Distance -->
                        <div class="bus-field">

                            <label for="distance">
                                Distance (KM) <span>*</span>
                            </label>

                            <input type="number"
                                   id="distance"
                                   name="distance"
                                   value="${form.distance}"
                                   placeholder="e.g. 620.50"
                                   min="0.01"
                                   step="0.01"
                                   required>

                            <small>
                                Enter the total distance between the two locations in kilometers.
                            </small>

                            <form:errors path="distance"
                                         cssClass="field-error" />

                        </div>

                    </div>

                    <div class="bus-info-note">

                        <span>ⓘ</span>

                        Start and end locations must be different.
                        Distance must be greater than zero.

                    </div>

                </section>

                <!-- Form Actions -->
                <div class="bus-form-actions">

                    <a href="${pageContext.request.contextPath}/admin/route"
                       class="bus-cancel-btn">
                        Cancel
                    </a>

                    <button type="submit" class="bus-save-btn">
                        <span>＋</span> Save Route
                    </button>

                </div>

            </form>

        </main>

    </div>

</div>

<script>
    function toggleSidebar() {
        document.getElementById('sidebar').classList.toggle('active');
    }
</script>

</body>
</html>
