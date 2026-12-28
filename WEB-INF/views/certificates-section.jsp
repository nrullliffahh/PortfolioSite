<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<section class="content-section page-width recognition-section" id="certificates">
<div class="section-heading"><div><p class="section-kicker"><span>04</span><i></i> Recognition</p><h2>Certifications &amp;<br><span>achievements.</span></h2></div><p class="section-note">Awards, academic honours and co-curricular milestones, with credentials to preview.</p></div>
<div class="certificate-toolbar"><div class="certificate-filters"><button type="button" class="certificate-filter is-active" data-filter="all">All</button><button type="button" class="certificate-filter" data-filter="Award">Awards</button><button type="button" class="certificate-filter" data-filter="Curricular">Academic</button><button type="button" class="certificate-filter" data-filter="Co-curricular">Courses &amp; Co-curricular</button></div><a class="button button-secondary" href="${pageContext.request.contextPath}/certificates/admin">Manage certificates</a></div>
<c:choose><c:when test="${not empty certificates}"><div class="certificate-grid"><c:forEach items="${certificates}" var="certificate"><article class="certificate-card reveal" data-category="${certificate.category}">
<div class="certificate-cover">
    <div class="certificate-cover-frame">
        <span class="certificate-cover-corner" aria-hidden="true"></span>
        <p class="certificate-cover-category"><c:choose><c:when test="${certificate.category eq 'Award'}">CERTIFICATE OF ACHIEVEMENT</c:when><c:when test="${certificate.category eq 'Curricular'}">CERTIFICATE OF EXCELLENCE</c:when><c:when test="${certificate.category eq 'Co-curricular'}">CERTIFICATE OF PARTICIPATION</c:when><c:otherwise>CERTIFICATE</c:otherwise></c:choose></p>
        <span class="certificate-cover-medal" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="15" r="4.5"></circle><path d="M9 11.6 7.5 4h3l1.5 4 1.5-4h3L15 11.6"></path><path d="m12 13.3.5 1h1.1l-.8.8.3 1.1-1.1-.6-1.1.6.3-1.1-.8-.8h1.1z"></path></svg></span>
        <h3>${certificate.title}</h3>
        <p class="certificate-cover-presented">Presented to</p>
        <p class="certificate-cover-name">Nurul Iffah Afiqah</p>
        <div class="certificate-cover-footer"><span class="certificate-cover-issuer">${certificate.issuer}<c:if test="${not empty certificate.level}"><span>${certificate.level}</span></c:if></span><span class="certificate-cover-year">${certificate.yearLabel}</span></div>
    </div>
</div>
<div class="certificate-card-body"><p>${certificate.description}</p><a class="project-link" href="${pageContext.request.contextPath}/certificates/file/${certificate.storageName}" target="_blank" rel="noopener noreferrer">View Credential <span aria-hidden="true">↗</span></a></div></article></c:forEach></div></c:when><c:otherwise><p class="empty-note">No certificates have been added yet.</p></c:otherwise></c:choose>
</section>
