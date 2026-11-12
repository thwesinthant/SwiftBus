<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%@ include file="./fragments/navbar.jsp" %>

<style>
:root {
    --sb-primary: #0F6E8C;
    --sb-primary-dark: #0A4F66;
    --sb-deep: #062E3D;
    --sb-orange: #F2A93B;
    --sb-bg: #F7F9FA;
    --sb-text: #263746;
    --sb-muted: #84939C;
    --sb-border: #E7EDF0;
}

.profile-page,
.profile-page * {
    box-sizing: border-box;
}

.profile-page {
    min-height: 100vh;
    padding: 42px 24px 70px;
    background: var(--sb-bg);
    font-family: 'Open Sans', sans-serif;
    color: var(--sb-text);
}

.profile-container {
    max-width: 1180px;
    margin: 0 auto;
}

/* PAGE HEADER */

.profile-heading {
    margin-bottom: 30px;
}

.profile-heading .eyebrow {
    color: var(--sb-primary);
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 1.8px;
    text-transform: uppercase;
}

.profile-heading h1 {
    margin: 8px 0;
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 29px;
    font-weight: 800;
    letter-spacing: -0.8px;
}

.profile-heading p {
    margin: 0;
    color: var(--sb-muted);
    font-size: 13px;
}

/* PROFILE HERO */

.profile-hero {
    position: relative;
    overflow: hidden;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 25px;
    padding: 30px 34px;
    margin-bottom: 25px;
    border-radius: 18px;
    background: linear-gradient(
        115deg,
        var(--sb-deep),
        var(--sb-primary)
    );
    box-shadow: 0 12px 30px rgba(6, 46, 61, 0.12);
}

.profile-hero::after {
    content: "";
    position: absolute;
    width: 230px;
    height: 230px;
    right: 8%;
    top: -145px;
    border: 35px solid rgba(255,255,255,0.06);
    border-radius: 50%;
}

.profile-identity {
    position: relative;
    z-index: 1;
    display: flex;
    align-items: center;
    gap: 20px;
    min-width: 0;
}

.profile-avatar {
    width: 82px;
    height: 82px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border: 4px solid rgba(255,255,255,0.25);
    border-radius: 50%;
    background: #EAF3F6;
    color: var(--sb-primary);
    font-family: 'Poppins', sans-serif;
    font-size: 28px;
    font-weight: 800;
}

.profile-identity h2 {
    margin: 0 0 5px;
    color: white;
    font-family: 'Poppins', sans-serif;
    font-size: 21px;
    font-weight: 700;
}

.profile-identity p {
    margin: 0 0 10px;
    color: rgba(255,255,255,0.75);
    font-size: 13px;
    overflow-wrap: anywhere;
}

.member-status {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 5px 10px;
    border-radius: 20px;
    background: rgba(255,255,255,0.13);
    color: #D7F5E7;
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 0.5px;
}

.member-status i {
    color: #68E0A4;
}

.profile-member {
    position: relative;
    z-index: 1;
    text-align: right;
}

.profile-member span {
    display: block;
    margin-bottom: 7px;
    color: rgba(255,255,255,0.65);
    font-size: 11px;
    font-weight: 600;
}

.profile-member strong {
    color: white;
    font-family: 'Poppins', sans-serif;
    font-size: 15px;
}

/* STATISTICS */

.profile-stats {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 16px;
    margin-bottom: 25px;
}

.stat-card {
    display: flex;
    align-items: center;
    gap: 15px;
    padding: 20px;
    border: 1px solid var(--sb-border);
    border-radius: 13px;
    background: white;
}

.stat-icon {
    width: 45px;
    height: 45px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    background: #EAF3F6;
    color: var(--sb-primary);
    font-size: 18px;
}

.stat-card:nth-child(2) .stat-icon {
    background: #FFF5E5;
    color: #D98A1A;
}

.stat-card:nth-child(3) .stat-icon {
    background: #EAF7F0;
    color: #269768;
}

.stat-info span {
    display: block;
    margin-bottom: 4px;
    color: var(--sb-muted);
    font-size: 11px;
    font-weight: 600;
}

.stat-info strong {
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 19px;
    font-weight: 800;
}

/* MAIN CONTENT */

.profile-layout {
    display: grid;
    grid-template-columns: 255px 1fr;
    align-items: start;
    gap: 22px;
}

/* SIDEBAR */

.profile-sidebar {
    padding: 20px 14px;
    border: 1px solid var(--sb-border);
    border-radius: 15px;
    background: white;
}

.sidebar-title {
    padding: 0 12px;
    margin: 0 0 13px;
    color: #9AA8AF;
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 1.4px;
}

.profile-menu {
    display: flex;
    flex-direction: column;
    gap: 5px;
}

.profile-menu a {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    border-radius: 9px;
    color: #64748B;
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    transition: 0.2s ease;
}

.profile-menu a i {
    width: 18px;
    text-align: center;
    font-size: 15px;
}

.profile-menu a:hover,
.profile-menu a.active {
    background: #EAF3F6;
    color: var(--sb-primary);
}

.profile-menu a.active {
    box-shadow: inset 3px 0 var(--sb-orange);
}

.sidebar-divider {
    height: 1px;
    margin: 18px 0;
    background: var(--sb-border);
}

.profile-menu a.logout {
    color: #DC6666;
}

.profile-menu a.logout:hover {
    background: #FFF1F1;
}

/* CONTENT CARD */

.profile-content {
    min-width: 0;
    padding: 27px;
    border: 1px solid var(--sb-border);
    border-radius: 15px;
    background: white;
}

.content-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    padding-bottom: 21px;
    margin-bottom: 23px;
    border-bottom: 1px solid var(--sb-border);
}

.content-header h3 {
    margin: 0 0 5px;
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 17px;
    font-weight: 800;
}

.content-header p {
    margin: 0;
    color: var(--sb-muted);
    font-size: 11px;
}

/* BUTTONS */

.btn-edit,
.btn-save,
.btn-cancel {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    min-height: 39px;
    padding: 0 15px;
    border: none;
    border-radius: 9px;
    cursor: pointer;
    font-family: 'Open Sans', sans-serif;
    font-size: 11px;
    font-weight: 800;
    transition: 0.2s ease;
}

.btn-edit {
    background: #EAF3F6;
    color: var(--sb-primary);
}

.btn-edit:hover {
    background: #DCEBF0;
}

.btn-save {
    background: var(--sb-orange);
    color: var(--sb-deep);
}

.btn-save:hover {
    background: #E59A27;
}

.btn-cancel {
    background: #F1F5F7;
    color: #64748B;
}

/* FORM */

.form-section-title {
    display: flex;
    align-items: center;
    gap: 9px;
    margin: 0 0 17px;
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 12px;
    font-weight: 700;
}

.form-section-title i {
    color: var(--sb-primary);
}

.profile-form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 19px 17px;
    margin-bottom: 28px;
}

.profile-field label {
    display: block;
    margin-bottom: 8px;
    color: #64748B;
    font-size: 11px;
    font-weight: 700;
}

.profile-field input,
.profile-field select {
    width: 100%;
    height: 43px;
    padding: 0 13px;
    border: 1px solid #E2E8EC;
    border-radius: 8px;
    outline: none;
    background: #FAFCFD;
    color: var(--sb-text);
    font-family: 'Open Sans', sans-serif;
    font-size: 12px;
    transition: 0.2s ease;
}

.profile-field input:focus,
.profile-field select:focus {
    border-color: var(--sb-primary);
    background: white;
    box-shadow: 0 0 0 3px rgba(15,110,140,0.08);
}

.profile-field input:read-only,
.profile-field select:disabled {
    color: #64748B;
    cursor: default;
}

.field-hint {
    display: block;
    margin-top: 6px;
    color: #A0ADB5;
    font-size: 10px;
}

.form-actions {
    display: none;
    justify-content: flex-end;
    gap: 9px;
    padding-top: 19px;
    border-top: 1px solid var(--sb-border);
}

.form-actions.show {
    display: flex;
}

/* SECURITY CARD */

.security-card {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    padding: 17px;
    margin-top: 22px;
    border: 1px solid var(--sb-border);
    border-radius: 11px;
    background: #FBFCFD;
}

.security-info {
    display: flex;
    align-items: center;
    gap: 13px;
}

.security-icon {
    width: 40px;
    height: 40px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 10px;
    background: #EAF3F6;
    color: var(--sb-primary);
}

.security-info strong {
    display: block;
    margin-bottom: 4px;
    color: var(--sb-deep);
    font-size: 12px;
}

.security-info span {
    color: var(--sb-muted);
    font-size: 10px;
}

.security-card a {
    color: var(--sb-primary);
    font-size: 11px;
    font-weight: 800;
    text-decoration: none;
    white-space: nowrap;
}

.security-card a:hover {
    color: #D98A1A;
}

/* RESPONSIVE */

@media(max-width: 850px) {
    .profile-layout {
        grid-template-columns: 1fr;
    }

    .profile-sidebar {
        padding: 12px;
    }

    .profile-menu {
        flex-direction: row;
        flex-wrap: wrap;
    }

    .profile-menu a {
        flex: 1 1 140px;
    }

    .sidebar-divider,
    .sidebar-title {
        display: none;
    }
}

@media(max-width: 600px) {
    .profile-page {
        padding: 28px 15px 45px;
    }

    .profile-heading h1 {
        font-size: 24px;
    }

    .profile-hero {
        align-items: flex-start;
        flex-direction: column;
        padding: 24px 20px;
    }

    .profile-identity {
        gap: 14px;
    }

    .profile-avatar {
        width: 65px;
        height: 65px;
        font-size: 22px;
    }

    .profile-identity h2 {
        font-size: 17px;
    }

    .profile-member {
        text-align: left;
    }

    .profile-stats {
        grid-template-columns: 1fr;
        gap: 10px;
    }

    .stat-card {
        padding: 14px;
    }

    .profile-content {
        padding: 19px 15px;
    }

    .profile-form-grid {
        grid-template-columns: 1fr;
        gap: 15px;
    }

    .content-header {
        align-items: flex-start;
    }

    .security-card {
        align-items: flex-start;
        flex-direction: column;
    }
    .password-panel {
    padding: 18px 14px;
}

.password-actions {
    flex-wrap: wrap;
}
}
</style>

<main class="profile-page">
    <div class="profile-container">

        <!-- PAGE HEADING -->
        <div class="profile-heading">
            <span class="eyebrow">ACCOUNT CENTER</span>
            <h1>My Profile</h1>
            <p>Manage your personal information and account settings.</p>
        </div>

        <!-- PROFILE HERO -->
        <section class="profile-hero">

            <div class="profile-identity">

                <div class="profile-avatar">
                    <c:choose>
                        <c:when test="${not empty member.name}">
                            <c:out value="${fn:toUpperCase(fn:substring(member.name, 0, 1))}" />
                        </c:when>
                        <c:otherwise>U</c:otherwise>
                    </c:choose>
                </div>

                <div>
                    <h2><c:out value="${member.name}" /></h2>

                    <p><c:out value="${member.email}" /></p>

                    <span class="member-status">
                        <i class="fa-solid fa-circle-check"></i>
                        MEMBER ACCOUNT
                    </span>
                </div>

            </div>

          <div class="profile-member">
		    <span>MEMBER SINCE</span>
		    <strong>
		        <c:out value="${memberSince}" default="Not available" />
		    </strong>
		</div>

        </section>

        <!-- STATISTICS -->
        <!-- Connect these values to booking statistics from the backend later. -->
        <section class="profile-stats">

            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-ticket"></i>
                </div>

                <div class="stat-info">
                    <span>Total bookings</span>
                    <strong>—</strong>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-circle-check"></i>
                </div>

                <div class="stat-info">
                    <span>Completed trips</span>
                    <strong>—</strong>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-calendar-days"></i>
                </div>

                <div class="stat-info">
                    <span>Upcoming trips</span>
                    <strong>—</strong>
                </div>
            </div>

        </section>

        <!-- MAIN PROFILE LAYOUT -->
        <div class="profile-layout">

            <!-- SIDEBAR -->
            <aside class="profile-sidebar">

                <p class="sidebar-title">ACCOUNT MENU</p>

                <nav class="profile-menu">

                    <a href="#personal" class="active">
                        <i class="fa-regular fa-user"></i>
                        Personal information
                    </a>

                    <a href="${root}/member/bookings">
                        <i class="fa-solid fa-ticket"></i>
                        My bookings
                    </a>

                    <a href="#security">
                        <i class="fa-solid fa-lock"></i>
                        Security
                    </a>

                </nav>

                <div class="sidebar-divider"></div>

                <p class="sidebar-title">ACCOUNT</p>

                <nav class="profile-menu">

                    <a href="${root}/home">
                        <i class="fa-solid fa-house"></i>
                        Back to home
                    </a>

                    <!-- Spring Security logout should use POST when CSRF is enabled. -->
                    <form action="${root}/logout" method="post">
                        <c:if test="${not empty _csrf}">
                            <input type="hidden"
                                   name="${_csrf.parameterName}"
                                   value="${_csrf.token}" />
                        </c:if>

                        <button type="submit"
                                class="logout-button">
                            <i class="fa-solid fa-arrow-right-from-bracket"></i>
                            Log out
                        </button>
                    </form>

                </nav>

            </aside>

<!-- PROFILE CONTENT -->
            <section class="profile-content" id="personal">

                <div class="content-header">

                    <div>
                        <h3>Personal Information</h3>
                        <p>View your personal details and contact information.</p>
                    </div>

                    <button type="button"
                            class="btn-edit"
                            id="editBtn">

                        <i class="fa-solid fa-pen"></i>
                        Edit profile

                    </button>

                </div>

				<c:if test="${not empty successMessage}">
				    <div class="toast-message success-toast" id="successToast">
				        <i class="fa-solid fa-circle-check"></i>
				        <span><c:out value="${successMessage}" /></span>
				        <button type="button" class="toast-close"
				                onclick="closeToast()" aria-label="Close">
				            <i class="fa-solid fa-xmark"></i>
				        </button>
				    </div>
				</c:if>
				
				<c:if test="${not empty profileErrors}">
				    <div class="alert alert-danger">
				        <c:forEach var="error" items="${profileErrors}">
				            <div>
				                <c:out value="${error.defaultMessage}" />
				            </div>
				        </c:forEach>
				    </div>
				</c:if>

	            <form id="profileForm"
	      method="post"
	      action="${root}/member/profile/update">
	
	    <c:if test="${not empty _csrf}">
	        <input type="hidden"
	               name="${_csrf.parameterName}"
	               value="${_csrf.token}">
	    </c:if>
	
	    <h4 class="form-section-title">
	        <i class="fa-regular fa-id-card"></i>
	        Personal Details
	    </h4>
	
	    <div class="profile-form-grid">
	
	        <!-- Full Name -->
	        <div class="profile-field">
	            <label for="fullName">Full Name</label>
	            <input type="text"
	                   id="fullName"
	                   name="name"
	                   value="<c:out value='${profileForm.name}' />"
	                   maxlength="255"
	                   required
	                   readonly>
	        </div>
	
	        <!-- Gender -->
	        <div class="profile-field">
	            <label for="gender">Gender</label>
	            <select id="gender" name="gender" disabled required>
	                <option value="">Select Gender</option>
	
	                <c:forEach var="g" items="${genders}">
	                    <option value="${g}"
	                        ${profileForm.gender eq g ? 'selected' : ''}>
	                        ${g}
	                    </option>
	                </c:forEach>
	            </select>
	        </div>
	
	        <!-- NRC Region -->
	        <div class="profile-field">
	            <label for="nrcRegion">NRC Region</label>
	            <input type="text"
	                   id="nrcRegion"
	                   name="nrcRegion"
	                   value="<c:out value='${profileForm.nrcRegion}' />"
	                   readonly>
	        </div>
	
	        <!-- NRC Township -->
	        <div class="profile-field">
	            <label for="nrcTownship">NRC Township</label>
	            <input type="text"
	                   id="nrcTownship"
	                   name="nrcTownship"
	                   value="<c:out value='${profileForm.nrcTownship}' />"
	                   readonly>
	        </div>
	
	        <!-- NRC Type -->
	        <div class="profile-field">
	            <label for="nrcType">NRC Type</label>
	            <input type="text"
	                   id="nrcType"
	                   name="nrcType"
	                   value="<c:out value='${profileForm.nrcType}' />"
	                   readonly>
	        </div>
	
	        <!-- NRC Number -->
	        <div class="profile-field">
	            <label for="nrcNumber">NRC Number</label>
	            <input type="text"
	                   id="nrcNumber"
	                   name="nrcNumber"
	                   value="<c:out value='${profileForm.nrcNumber}' />"
	                   readonly>
	        </div>
	
	        <!-- Phone -->
	        <div class="profile-field">
	            <label for="phone">Phone Number</label>
	            <input type="tel"
	                   id="phone"
	                   name="phone"
	                   value="<c:out value='${profileForm.phone}' />"
	                   maxlength="20"
	                   required
	                   readonly>
	        </div>
	
	        <!-- Email -->
	        <div class="profile-field">
	            <label for="email">Email Address</label>
	            <input type="email"
	                   id="email"
	                   value="<c:out value='${member.email}' />"
	                   readonly>
	            <span class="field-hint">
	                Email address cannot be changed here.
	            </span>
	        </div>
	
	    </div>
	
	    <div class="form-actions" id="formActions">
	
	        <button type="button"
	                class="btn-cancel"
	                id="cancelBtn">
	            Cancel
	        </button>
	
	        <button type="submit"
	                class="btn-save"
	                id="saveBtn">
	            <i class="fa-solid fa-check"></i>
	            Save changes
	        </button>
	
	    </div>
	
	</form>

                <!-- SECURITY -->
                <div class="security-card" id="security">

                    <div class="security-info">

                        <div class="security-icon">
                            <i class="fa-solid fa-shield-halved"></i>
                        </div>

                        <div>
                            <strong>Password & Security</strong>
                            <span>Keep your SwiftBus account secure.</span>
                        </div>

                    </div>

                    <a href="#changePasswordPanel" id="changePasswordLink">
					    Change password
					    <i class="fa-solid fa-arrow-right"></i>
					</a>

                </div>

				
			    <form id="changePasswordPanel"
                      class="password-panel"
                      method="post"
                      action="${root}/member/profile/change-password">

                    <div class="password-panel-header">
                        <h4>Change Password</h4>
                        <p>Update your password to keep your account secure.</p>
                    </div>

                    <c:if test="${not empty passwordErrors}">
                        <div class="password-error" role="alert">
                            <c:forEach var="error" items="${passwordErrors}">
                                <div><c:out value="${error.defaultMessage}" /></div>
                            </c:forEach>
                        </div>
                    </c:if>
			
			        <c:if test="${not empty _csrf}">
			            <input type="hidden"
			                   name="${_csrf.parameterName}"
			                   value="${_csrf.token}">
			        </c:if>
			
			        <div class="password-field">
			            <label for="currentPassword">Current Password</label>
                        <div class="password-input-wrap">
                            <input type="password"
                                   id="currentPassword"
                                   name="currentPassword"
                                   placeholder="Enter current password"
                                   autocomplete="current-password"
                                   required>
                            <button type="button" class="toggle-password"
                                    data-target="currentPassword"
                                    aria-label="Show current password"
                                    aria-pressed="false">
                                <i class="fa-regular fa-eye" aria-hidden="true"></i>
                            </button>
                        </div>
			        </div>
			
			        <div class="password-field">
			            <label for="newPassword">New Password</label>
                        <div class="password-input-wrap">
                            <input type="password"
                                   id="newPassword"
                                   name="newPassword"
                                   placeholder="Enter new password"
                                   minlength="8"
                                   autocomplete="new-password"
                                   required>
                            <button type="button" class="toggle-password"
                                    data-target="newPassword"
                                    aria-label="Show new password"
                                    aria-pressed="false">
                                <i class="fa-regular fa-eye" aria-hidden="true"></i>
                            </button>
                        </div>
			            <small>Use at least 8 characters.</small>
			        </div>
			
			        <div class="password-field">
			            <label for="confirmPassword">Confirm New Password</label>
                        <div class="password-input-wrap">
                            <input type="password"
                                   id="confirmPassword"
                                   name="confirmPassword"
                                   placeholder="Re-enter new password"
                                   minlength="8"
                                   autocomplete="new-password"
                                   required>
                            <button type="button" class="toggle-password"
                                    data-target="confirmPassword"
                                    aria-label="Show confirmed password"
                                    aria-pressed="false">
                                <i class="fa-regular fa-eye" aria-hidden="true"></i>
                            </button>
                        </div>
			        </div>
			
			        <div class="password-actions">
			            <button type="button"
			                    class="password-cancel"
			                    id="cancelPasswordBtn">
			                Cancel
			            </button>
			
			            <button type="submit" class="password-save">
			                <i class="fa-solid fa-lock"></i>
			                Update Password
			            </button>
			        </div>
			
			    </form>
					
            </section>

        </div>

    </div>
</main>

<style>
/* LOGOUT BUTTON */
.profile-menu form {
    margin: 0;
}

.profile-menu .logout-button {
    width: 100%;
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    border: none;
    border-radius: 9px;
    background: transparent;
    color: #DC6666;
    font-family: 'Open Sans', sans-serif;
    font-size: 12px;
    font-weight: 700;
    text-align: left;
    cursor: pointer;
    transition: 0.2s ease;
}

.profile-menu .logout-button i {
    width: 18px;
    text-align: center;
    font-size: 15px;
}

.profile-menu .logout-button:hover {
    background: #FFF1F1;
}

/* Floating Toast Notification */
.toast-message {
    position: fixed;
    top: 25px;
    right: 25px;
    z-index: 9999;

    display: flex;
    align-items: center;
    gap: 12px;

    min-width: 300px;
    max-width: 420px;
    padding: 16px 18px;

    background: #ffffff;
    border-radius: 12px;
    border-left: 4px solid #22c55e;

    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);

    color: #263746;
    font-size: 14px;
    font-weight: 500;

    animation: toastSlideIn 0.4s ease forwards;
}

.success-toast > i {
    color: #22c55e;
    font-size: 20px;
}

.toast-close {
    margin-left: auto;
    border: none;
    background: transparent;
    color: #84939C;
    font-size: 16px;
    cursor: pointer;
    padding: 4px;
}

.toast-close:hover {
    color: #263746;
}

.toast-message.hide {
    animation: toastSlideOut 0.35s ease forwards;
}

/* CHANGE PASSWORD PANEL */

.password-panel {
    display: none;
    width: 100%;
    padding: 22px;
    margin-top: 22px;
    border: 1px solid var(--sb-border);
    border-radius: 12px;
    background: #FBFCFD;
}

.password-panel.show {
    display: block;
}

.password-panel-header {
    margin-bottom: 22px;
}

.password-panel-header h4 {
    margin: 0 0 6px;
    color: var(--sb-deep);
    font-family: 'Poppins', sans-serif;
    font-size: 15px;
    font-weight: 700;
}

.password-panel-header p {
    margin: 0;
    color: var(--sb-muted);
    font-size: 11px;
}

.password-field {
    margin-bottom: 17px;
}

.password-field label {
    display: block;
    margin-bottom: 8px;
    color: #64748B;
    font-size: 11px;
    font-weight: 700;
}

.password-field input {
    display: block;
    width: 100%;
    height: 43px;
    padding: 0 13px;
    border: 1px solid #E2E8EC;
    border-radius: 8px;
    outline: none;
    background: #FFFFFF;
    color: var(--sb-text);
    font-family: 'Open Sans', sans-serif;
    font-size: 12px;
}

/* Password visibility toggle */
.password-input-wrap {
    position: relative;
    width: 100%;
}

.password-input-wrap input {
    padding-right: 46px;
}

.toggle-password {
    position: absolute;
    top: 50%;
    right: 12px;
    transform: translateY(-50%);
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 28px;
    height: 28px;
    padding: 0;
    border: 0;
    border-radius: 6px;
    background: transparent;
    color: #84939C;
    cursor: pointer;
    font-size: 14px;
}

.toggle-password:hover,
.toggle-password:focus-visible {
    color: var(--sb-primary);
    outline: none;
}

.toggle-password:focus-visible {
    box-shadow: 0 0 0 3px rgba(15,110,140,0.12);
}

.password-field input:focus {
    border-color: var(--sb-primary);
    box-shadow: 0 0 0 3px rgba(15,110,140,0.08);
}

.password-field small {
    display: block;
    margin-top: 6px;
    color: var(--sb-muted);
    font-size: 10px;
}

.password-actions {
    display: flex;
    justify-content: flex-end;
    gap: 9px;
    padding-top: 18px;
    border-top: 1px solid var(--sb-border);
}

.password-cancel,
.password-save {
    min-height: 39px;
    padding: 0 15px;
    border: none;
    border-radius: 9px;
    cursor: pointer;
    font-family: 'Open Sans', sans-serif;
    font-size: 11px;
    font-weight: 800;
}

.password-cancel {
    background: #F1F5F7;
    color: #64748B;
}

.password-save {
    background: var(--sb-orange);
    color: var(--sb-deep);
}

.password-error {
    padding: 12px 14px;
    margin-bottom: 18px;
    border: 1px solid #FECACA;
    border-radius: 8px;
    background: #FEF2F2;
    color: #B91C1C;
    font-size: 11px;
    line-height: 1.8;
}


@keyframes toastSlideIn {
    from {
        opacity: 0;
        transform: translateX(30px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@keyframes toastSlideOut {
    from {
        opacity: 1;
        transform: translateX(0);
    }
    to {
        opacity: 0;
        transform: translateX(30px);
    }
}

@media (max-width: 480px) {
    .toast-message {
        top: 15px;
        right: 15px;
        left: 15px;
        min-width: auto;
        max-width: none;
    }
}
</style>

<script>
(function () {

    const profileForm = document.getElementById("profileForm");
    const editBtn = document.getElementById("editBtn");
    const cancelBtn = document.getElementById("cancelBtn");
    const formActions = document.getElementById("formActions");

    const editableFields = profileForm.querySelectorAll(
        "input:not([type='hidden']):not(#email), select"
    );

    const originalValues = new Map();

    editableFields.forEach(field => {
        originalValues.set(field.id, field.value);
    });

    function setEditing(editing) {

        editableFields.forEach(field => {

            if (field.tagName === "SELECT") {
                field.disabled = !editing;
            } else {
                field.readOnly = !editing;
            }

        });

        editBtn.style.display = editing ? "none" : "inline-flex";

        formActions.classList.toggle("show", editing);
    }

    editBtn.addEventListener("click", function () {
        setEditing(true);
    });

    cancelBtn.addEventListener("click", function () {

        editableFields.forEach(field => {
            field.value = originalValues.get(field.id);
        });

        setEditing(false);
    });

    const editMode = ${editMode eq true ? 'true' : 'false'};

    setEditing(editMode);
    
    const successToast = document.getElementById("successToast");

    function closeToast() {
        if (successToast) {
            successToast.classList.add("hide");

            setTimeout(() => {
                successToast.remove();
            }, 350);
        }
    }

    if (successToast) {
        setTimeout(closeToast, 4000);
    }

    // Change Password Panel
    const changePasswordLink = document.getElementById("changePasswordLink");
    const changePasswordPanel = document.getElementById("changePasswordPanel");
    const cancelPasswordBtn = document.getElementById("cancelPasswordBtn");
    const changePasswordForm = changePasswordPanel;

    function showPasswordPanel(show) {
        if (!changePasswordPanel) return;

        changePasswordPanel.classList.toggle("show", show);

        if (show) {
            changePasswordPanel.scrollIntoView({
                behavior: "smooth",
                block: "nearest"
            });

            const currentPasswordInput =
                changePasswordPanel.querySelector("#currentPassword");

            if (currentPasswordInput) {
                currentPasswordInput.focus({ preventScroll: true });
            }
        }
    }

    if (changePasswordLink) {
        changePasswordLink.addEventListener("click", function (event) {
            event.preventDefault();
            showPasswordPanel(true);
        });
    }

    if (cancelPasswordBtn && changePasswordForm) {
        cancelPasswordBtn.addEventListener("click", function () {
            changePasswordForm.reset();
            showPasswordPanel(false);
        });
    }

    // Keep the password form open if server-side validation fails.
    const passwordEditMode =
        ${passwordEditMode eq true ? 'true' : 'false'};

    showPasswordPanel(passwordEditMode);

    // Show / hide password text for all three password fields.
    changePasswordPanel.querySelectorAll(".toggle-password").forEach(button => {
        button.addEventListener("click", function () {
            const targetId = this.getAttribute("data-target");
            const passwordInput = document.getElementById(targetId);
            const eyeIcon = this.querySelector("i");

            if (!passwordInput || !eyeIcon) return;

            const isHidden = passwordInput.type === "password";
            passwordInput.type = isHidden ? "text" : "password";

            eyeIcon.classList.toggle("fa-eye", !isHidden);
            eyeIcon.classList.toggle("fa-eye-slash", isHidden);

            this.setAttribute(
                "aria-label",
                (isHidden ? "Hide " : "Show ") + targetId.replace(/([A-Z])/g, " $1").toLowerCase()
            );
            this.setAttribute("aria-pressed", String(isHidden));
        });
    });

    })();
</script>