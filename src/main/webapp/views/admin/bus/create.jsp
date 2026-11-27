
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageTitle" value="Add New Bus" scope="request" />
<c:set var="breadcrumb" value="Home / Bus Management / Add New Bus" scope="request" />
<c:set var="activeMenu" value="bus" scope="request" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Add New Bus | SwiftBus Admin</title>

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
                    <h2>Add New Bus</h2>
                    <p>Add a new bus to your SwiftBus fleet.</p>
                </div>

                <a href="${pageContext.request.contextPath}/admin/bus"
                   class="bus-back-btn">
                    <span>←</span> Back to Buses
                </a>
            </div>

            <!-- Bus Form -->
            <form class="bus-form"
			      action="${pageContext.request.contextPath}/admin/bus/create"
			      method="post">

				<input type="hidden"
				       name="${_csrf.parameterName}"
				       value="${_csrf.token}">
       
                <!-- Basic Information -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">
                        <div class="bus-form-section-icon">▣</div>
                        <div>
                            <h3>Basic Information</h3>
                            <p>Enter the basic details of your bus.</p>
                        </div>
                    </div>

                    <div class="bus-form-grid">

                        <div class="bus-field">
                            <label for="busNo">Bus Number <span>*</span></label>
                            <input type="text"
							       id="busNo"
							       name="busNo"
							       value="${form.busNo}"
							       placeholder="e.g. YGN-001"
							       required>
                        </div>

                        <div class="bus-field">
                            <label for="busName">Bus Name <span>*</span></label>
                            <input type="text"
							       id="busName"
							       name="busName"
							       value="${form.busName}"
							       placeholder="e.g. Express Star"
							       required>
                        </div>

                        <div class="bus-field">
    <label for="busType">Bus Type <span>*</span></label>

    <select id="busType" name="busTypeName" required>
        <option value="">Select bus type</option>

        <c:forEach items="${busTypes}" var="type">
            <option value="${type.typeName}"
                ${form.busTypeName eq type.typeName ? 'selected' : ''}>
                ${type.typeName} - ${type.category}
            </option>
        </c:forEach>
    </select>

    <small>
	    Selecting a bus type determines its category and price.
	</small>

    <c:if test="${not empty errors}">
        <small class="field-error">${errors}</small>
    </c:if>
</div>

                        <div class="bus-field">
    <label for="busRoute">Bus Route <span>*</span></label>

    <select id="busRoute" name="routeId" required>
        <option value="">Select bus route</option>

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

                <!-- Bus Image -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">
                        <div class="bus-form-section-icon">▧</div>
                        <div>
                            <h3>Bus Image</h3>
                            <p>Upload an image to represent this bus.</p>
                        </div>
                    </div>

                    <label for="busImage" class="bus-upload-area">
                        <div class="bus-upload-icon">↑</div>
                        <strong>Click to upload bus image</strong>
                        <span>PNG, JPG or WEBP</span>
                        <small>Recommended: clear front or side view of the bus.</small>
                    </label>

                    <input type="file"
                           id="busImage"
                           name="busImage"
                           accept="image/png,image/jpeg,image/webp"
                           hidden>

                    <div id="busImageName" class="bus-image-name"></div>

                </section>

                <!-- Seat Information -->
                <section class="bus-form-card">

                    <div class="bus-form-section-heading">
                        <div class="bus-form-section-icon">▦</div>
                        <div>
                            <h3>Seat Information</h3>
                            <p>Set the seat capacity for this individual bus.</p>
                        </div>
                    </div>

                    <div class="bus-form-grid">

                        <div class="bus-field">
						
						    <label for="capacity">
						        Seat Capacity <span>*</span>
						    </label>
						
						    <input type="number"
						           id="capacity"
						           name="capacity"
						           value="${form.capacity}"
						           placeholder="e.g. 40"
						           min="1"
						           step="1"
						           required>
						
						    <small>Enter the total number of seats in this bus.</small>
						
						</div>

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
                        Seat capacity is entered individually for each bus.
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
					    <span>＋</span> Save Bus
					</button>

                </div>

            </form>

        </main>

    </div>

</div>

<script>
    const imageInput = document.getElementById('busImage');
    const imageName = document.getElementById('busImageName');

    imageInput.addEventListener('change', function () {
        if (this.files && this.files.length > 0) {
            imageName.textContent = 'Selected file: ' + this.files[0].name;
        } else {
            imageName.textContent = '';
        }
    });

    function toggleSidebar() {
        document.getElementById('sidebar').classList.toggle('active');
    }
</script>

</body>
</html>
