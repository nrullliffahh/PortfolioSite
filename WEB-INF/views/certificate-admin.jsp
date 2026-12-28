<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Certificate Manager</title><link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css?v=certificate-template"></head><body>
<header class="site-header"><div class="header-inner"><a class="brand" href="${pageContext.request.contextPath}/">NIA</a><a class="button button-secondary" href="${pageContext.request.contextPath}/#certificates">View portfolio</a></div></header>
<main class="certificate-admin-page"><section class="content-section page-width">
<div class="section-heading"><div><p class="section-kicker"><span>04</span><i></i> Recognition</p><h1>Certificate <span>manager.</span></h1></div></div>
<c:if test="${not empty adminError}"><p class="certificate-notice certificate-notice-error">${adminError}</p></c:if>
<c:choose>
<c:when test="${adminMode eq 'setup'}"><form class="certificate-auth-card" method="post" action="${pageContext.request.contextPath}/certificates/admin"><input type="hidden" name="action" value="setup"><h2>Create admin password</h2><label>Password<input type="password" name="password" minlength="12" required></label><label>Confirm password<input type="password" name="confirmPassword" minlength="12" required></label><button class="button button-primary">Create and sign in</button></form></c:when>
<c:when test="${adminMode eq 'login'}"><form class="certificate-auth-card" method="post" action="${pageContext.request.contextPath}/certificates/admin"><input type="hidden" name="action" value="login"><h2>Sign in</h2><label>Password<input type="password" name="password" required></label><button class="button button-primary">Sign in</button></form></c:when>
<c:otherwise>
<form class="certificate-admin-actions" method="post" action="${pageContext.request.contextPath}/certificates/admin"><input type="hidden" name="action" value="logout"><button class="button button-secondary">Sign out</button></form>
<button class="button button-primary" id="certificate-add-toggle" type="button" aria-expanded="false">Add certificate +</button>
<form id="certificate-add-form" class="certificate-add-form" method="post" enctype="multipart/form-data" action="${pageContext.request.contextPath}/certificates/admin" hidden>
<input type="hidden" name="action" value="add"><label>Title<input name="title" required></label>
<label>Category<select name="category" required><option>Curricular</option><option>Co-curricular</option><option>Award</option><option>Certificate</option></select></label>
<label>Level / scope<input name="level" placeholder="State, District, University"></label><label>Year<input name="yearLabel" required></label><label>Year for sorting<input type="number" name="sortYear" min="1900" max="2100" required></label><label>Organiser<input name="issuer" required></label><label>Description<textarea name="description" required></textarea></label><label>Original certificate<input type="file" name="file" accept=".jpg,.jpeg,.png,.webp,.pdf" required></label><button class="button button-primary">Add certificate</button>
</form>
<div class="certificate-admin-list"><c:forEach items="${certificates}" var="certificate"><article class="certificate-admin-row"><div><strong>${certificate.title}</strong><span>${certificate.category} - ${certificate.yearLabel}</span></div><form method="post" action="${pageContext.request.contextPath}/certificates/admin" onsubmit="return confirm('Delete this certificate?')"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="${certificate.id}"><button class="button button-secondary">Delete</button></form></article></c:forEach></div>
</c:otherwise></c:choose>
</section></main><script>const t=document.querySelector('#certificate-add-toggle'),f=document.querySelector('#certificate-add-form');if(t&&f)t.addEventListener('click',()=>{f.hidden=!f.hidden;t.setAttribute('aria-expanded',String(!f.hidden));});</script></body></html>
