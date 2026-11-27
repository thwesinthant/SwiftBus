
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageTitle" value="Edit Bus" scope="request" />
<c:set var="breadcrumb" value="Home / Bus Management / Edit Bus" scope="request" />
<c:set var="activeMenu" value="bus" scope="request" />

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Bus | SwiftBus Admin</title>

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
                    <h2>Edit Bus</h2>
                    <p>Update the details of your existing bus.</p>
                </div>

                <a href="${pageContext.request.contextPath}/admin/bus"
                   class="bus-back-btn">

                    <span>←</span> Back to Buses

                </a>

            </div>

            <!-- Error Message -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger">
                    ${errorMessage}
                </div>
            </c:if>

            <!-- Bus Form -->
            <form class="bus-form"
                  action="${pageContext.request.contextPath}/admin/bus/edit/${form.busNo}"
                  method="post">

                <!-- CSRF Token -->
                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">

                <!-- Basic Information -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">

                        <div class="bus-form-section-icon">▣</div>

                        <div>
                            <h3>Basic Information</h3>
                            <p>Update the basic details of your bus.</p>
                        </div>

                    </div>

                    <div class="bus-form-grid">

                        <!-- Bus Number -->
                        <div class="bus-field">

                            <label for="busNo">
                                Bus Number
                            </label>

                            <input type="text"
                                   id="busNo"
                                   name="busNo"
                                   value="${form.busNo}"
                                   readonly>

                            <small>
                                Bus number cannot be changed.
                            </small>

                        </div>

                        <!-- Bus Name -->
                        <div class="bus-field">

                            <label for="busName">
                                Bus Name <span>*</span>
                            </label>

                            <input type="text"
                                   id="busName"
                                   name="busName"
                                   value="${form.busName}"
                                   placeholder="e.g. Express Star"
                                   maxlength="100"
                                   required>

                            <c:if test="${not empty errors}">
                                <small class="field-error">
                                    ${errors}
                                </small>
                            </c:if>

                        </div>

                        <!-- Bus Type -->
                        <div class="bus-field">

                            <label for="busType">
                                Bus Type <span>*</span>
                            </label>

                            <select id="busType" name="busTypeName" required>

							    <option value="">Select bus type</option>
							
							    <c:forEach items="${busTypes}" var="type">
							
							        <option value="${type.typeName}"
							                data-price="${type.price}"
							                ${form.busTypeName eq type.typeName ? 'selected' : ''}>
							
							            ${type.typeName} - ${type.category}
							
							        </option>
							
							    </c:forEach>
							
							</select>
                            <small>
                                Selecting a bus type determines its category and price.
                            </small>

                        </div>

                        <!-- Bus Route -->
                        <div class="bus-field">

                            <label for="busRoute">
                                Bus Route <span>*</span>
                            </label>

                            <select id="busRoute"
                                    name="routeId"
                                    required>

                                <option value="">
                                    Select bus route
                                </option>

                                <c:forEach items="${busRoutes}" var="route">

                                    <option value="${route.routeId}"
                                        ${form.routeId eq route.routeId ? 'selected' : ''}>

                                        ${route.startLocation} → ${route.endLocation}

                                    </option>

                                </c:forEach>

                            </select>

                        </div>

                    </div>

                </section>


                <!-- Seat Information -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">

                        <div class="bus-form-section-icon">▦</div>

                        <div>
                            <h3>Seat Information</h3>
                            <p>Current seat capacity of this bus.</p>
                        </div>

                    </div>

                    <div class="bus-form-grid">

                        <!-- Seat Capacity -->
                        <div class="bus-field">

                            <label for="capacity">
                                Seat Capacity
                            </label>

                            <input type="number"
                                   id="capacity"
                                   name="capacity"
                                   value="${form.capacity}"
                                   readonly>

                            <small>
                                Seat capacity cannot be changed after bus creation.
                            </small>

                        </div>

                        <!-- Price Per Seat -->
                        <div class="bus-field">
						
						    <label for="price">Price Per Seat</label>
						
						    <input type="text"
						           id="price"
						           placeholder="Select bus type first"
						           readonly>
						
						</div>
                    </div>

                    <div class="bus-info-note">

                        <span>ⓘ</span>

                        Seat capacity remains unchanged during bus editing.
                        Price per seat is determined by the selected bus type.

                    </div>

                </section>


                <!-- Form Actions -->
                <div class="bus-form-actions">

                    <a href="${pageContext.request.contextPath}/admin/bus"
                       class="bus-cancel-btn">

                        Cancel

                    </a>

                    <button type="submit" class="bus-save-btn">

                        <span>✓</span> Update Bus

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
    
    const busTypeSelect = document.getElementById('busType');
    const priceInput = document.getElementById('price');

    function updateBusPrice() {

        const selectedOption =
            busTypeSelect.options[busTypeSelect.selectedIndex];

        const price = selectedOption.dataset.price;

        if (price) {
            priceInput.value =
                Number(price).toLocaleString('en-US') + ' MMK';
        } else {
            priceInput.value = '';
        }
    }

    // Show existing bus type price when page loads
    updateBusPrice();

    // Update price when bus type changes
    busTypeSelect.addEventListener('change', updateBusPrice);

</script>

</body>
</html>
