
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="pageTitle" value="Edit Route" scope="request" />
<c:set var="breadcrumb" value="Home / Route Management / Edit Route" scope="request" />
<c:set var="activeMenu" value="route" scope="request" />

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Route | SwiftBus Admin</title>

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
                    <h2>Edit Route</h2>
                    <p>Update the route information for your SwiftBus network.</p>
                </div>

                <a href="${pageContext.request.contextPath}/admin/route"
                   class="bus-back-btn">
                    <span>←</span> Back to Routes
                </a>

            </div>

            <!-- Route Form -->
            <form class="bus-form"
                  action="${pageContext.request.contextPath}/admin/route/edit/${routeId}"
                  method="post">

                <!-- CSRF Token -->
                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">

                <!-- Route Information -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">

                        <div class="bus-form-section-icon">▣</div>

                        <div>
                            <h3>Route Information</h3>
                            <p>Update the starting point, destination and distance.</p>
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

                            <small class="field-error">
                                <form:errors path="startLocation" />
                            </small>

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

                            <small class="field-error">
                                <form:errors path="endLocation" />
                            </small>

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

                            <small class="field-error">
                                <form:errors path="distance" />
                            </small>

                        </div>

                    </div>

                    <!-- General Error -->
                    <c:if test="${not empty errors}">
                        <div class="field-error">
                            ${errors}
                        </div>
                    </c:if>

                    <div class="bus-info-note">
                        <span>ⓘ</span>
                        Updating this route will not change the route information
                        already saved in existing bus schedules.
                    </div>

                </section>

                <!-- Form Actions -->
                <div class="bus-form-actions">

                    <a href="${pageContext.request.contextPath}/admin/route"
                       class="bus-cancel-btn">
                        Cancel
                    </a>

                    <button type="submit" class="bus-save-btn">
                        <span>✓</span> Update Route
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
