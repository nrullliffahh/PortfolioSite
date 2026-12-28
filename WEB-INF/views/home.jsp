<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="${portfolio.title}">
    <title>${portfolio.fullName} | Portfolio</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<header class="site-header">
    <div class="header-inner">
        <a class="brand" href="#home" aria-label="${portfolio.fullName} home">NIA</a>
        <button class="menu-toggle" type="button" aria-expanded="false" aria-controls="primary-navigation">
            <span></span><span></span><span class="sr-only">Toggle navigation</span>
        </button>
        <nav class="navigation" id="primary-navigation" aria-label="Main navigation">
            <a href="#projects">Projects</a>
            <a href="#journey">Journey</a>
            <a href="#toolkit">Toolkit</a>
            <a href="#certificates">Recognition</a>
            <a href="#contact">Contact</a>
        </nav>
        <c:if test="${portfolio.cvAvailable}">
            <a class="button button-primary header-download" href="${pageContext.request.contextPath}${portfolio.cvPath}" download>
                <span aria-hidden="true">↓</span> Download CV
            </a>
        </c:if>
    </div>
</header>

<main>
    <section class="hero section-grid" id="home">
        <div class="hero-inner page-width">
            <div class="hero-copy">
                <p class="eyebrow"><span class="status-dot"></span> Available for opportunities</p>
                <h1>Nurul <span class="name-highlight">Iffah</span><br><span class="name-highlight">${portfolio.highlightedName}</span> binti<br>${portfolio.surname}</h1>
                <p class="hero-title">${portfolio.title}</p>
                <p class="hero-summary">${portfolio.summary}</p>
                <div class="hero-actions">
                    <a class="button button-primary" href="#projects">Explore Projects <span aria-hidden="true">↗</span></a>
                    <a class="button button-secondary" href="#contact">Contact Me</a>
                </div>
                <div class="social-row">
                    <c:choose>
                        <c:when test="${portfolio.githubAvailable}">
                            <a class="social-link" href="${portfolio.githubUrl}" target="_blank" rel="noopener noreferrer" aria-label="GitHub">
                                <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 .5C5.65.5.5 5.65.5 12c0 5.09 3.3 9.41 7.87 10.94.58.1.79-.25.79-.56v-2.02c-3.2.7-3.87-1.36-3.87-1.36-.53-1.34-1.28-1.7-1.28-1.7-1.05-.72.08-.71.08-.71 1.16.08 1.77 1.19 1.77 1.19 1.03 1.76 2.7 1.25 3.36.96.1-.75.4-1.25.73-1.54-2.56-.29-5.26-1.28-5.26-5.7 0-1.26.45-2.29 1.19-3.1-.12-.29-.52-1.47.11-3.06 0 0 .97-.31 3.17 1.18a11 11 0 0 1 5.77 0c2.2-1.49 3.17-1.18 3.17-1.18.63 1.59.23 2.77.11 3.06.74.81 1.19 1.84 1.19 3.1 0 4.43-2.7 5.41-5.27 5.7.42.36.78 1.06.78 2.14v3.18c0 .31.21.67.8.56A11.51 11.51 0 0 0 23.5 12C23.5 5.65 18.35.5 12 .5Z"/></svg>
                            </a>
                        </c:when>
                        <c:otherwise>
                            <span class="social-link is-unconfigured" role="img" aria-label="GitHub link not configured" title="Add your GitHub URL in PortfolioController.java">
                                <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 .5C5.65.5.5 5.65.5 12c0 5.09 3.3 9.41 7.87 10.94.58.1.79-.25.79-.56v-2.02c-3.2.7-3.87-1.36-3.87-1.36-.53-1.34-1.28-1.7-1.28-1.7-1.05-.72.08-.71.08-.71 1.16.08 1.77 1.19 1.77 1.19 1.03 1.76 2.7 1.25 3.36.96.1-.75.4-1.25.73-1.54-2.56-.29-5.26-1.28-5.26-5.7 0-1.26.45-2.29 1.19-3.1-.12-.29-.52-1.47.11-3.06 0 0 .97-.31 3.17 1.18a11 11 0 0 1 5.77 0c2.2-1.49 3.17-1.18 3.17-1.18.63 1.59.23 2.77.11 3.06.74.81 1.19 1.84 1.19 3.1 0 4.43-2.7 5.41-5.27 5.7.42.36.78 1.06.78 2.14v3.18c0 .31.21.67.8.56A11.51 11.51 0 0 0 23.5 12C23.5 5.65 18.35.5 12 .5Z"/></svg>
                            </span>
                        </c:otherwise>
                    </c:choose>
                    <c:choose>
                        <c:when test="${portfolio.linkedinAvailable}">
                            <a class="social-link social-linkedin" href="${portfolio.linkedinUrl}" target="_blank" rel="noopener noreferrer" aria-label="LinkedIn">in</a>
                        </c:when>
                        <c:otherwise>
                            <span class="social-link social-linkedin is-unconfigured" role="img" aria-label="LinkedIn link not configured" title="Add your LinkedIn URL in PortfolioController.java">in</span>
                        </c:otherwise>
                    </c:choose>
                    <c:choose>
                        <c:when test="${portfolio.emailAvailable}">
                            <a class="social-link" href="mailto:${portfolio.email}" aria-label="Email">
                                <svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="5" width="18" height="14" rx="2" fill="none" stroke="currentColor" stroke-width="2"/><path d="m4 7 8 6 8-6" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2"/></svg>
                            </a>
                        </c:when>
                        <c:otherwise>
                            <span class="social-link is-unconfigured" role="img" aria-label="Email address not configured" title="Add your email in PortfolioController.java">
                                <svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="5" width="18" height="14" rx="2" fill="none" stroke="currentColor" stroke-width="2"/><path d="m4 7 8 6 8-6" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2"/></svg>
                            </span>
                        </c:otherwise>
                    </c:choose>
                    <span class="location-rule"></span>
                    <span class="location">${portfolio.location}</span>
                </div>
            </div>
            <div class="hero-visual">
                <div class="portrait-frame">
                    <img class="portrait-image" src="${pageContext.request.contextPath}/assets/images/gambar-iffah.png" alt="Portrait of ${portfolio.fullName}">
                </div>
                <div class="visual-caption"><span>01</span> Building thoughtful digital experiences</div>
            </div>
        </div>
        <a class="scroll-cue" href="#projects" aria-label="Scroll to projects"><span></span></a>
    </section>

    <section class="content-section page-width" id="projects">
        <div class="section-heading">
            <div>
                <p class="section-kicker"><span>01</span><i></i> Selected work</p>
                <h2>Projects that <span>ship</span> and solve.</h2>
            </div>
            <p class="section-note">Academic and personal builds across LMS platforms, IoT dashboards, reservation systems and API-driven products.</p>
        </div>
        <div class="project-grid">
            <c:forEach items="${portfolio.projects}" var="project" varStatus="status">
                <article class="project-card reveal">
                    <div class="project-preview project-preview-${project.accent}">
                        <span class="project-number">0${status.count}</span>
                        <c:if test="${not empty project.award}">
                            <span class="project-award"><span aria-hidden="true">♙</span> ${project.award}</span>
                        </c:if>
                        <c:choose>
                            <c:when test="${project.accent eq 'violet'}">
                                <div class="lms-preview" aria-hidden="true">
                                    <div class="lms-lesson">
                                        <div class="lms-video"></div>
                                        <span class="mock-line mock-line-wide"></span>
                                        <span class="mock-line mock-line-short"></span>
                                    </div>
                                    <div class="lms-chat">
                                        <div class="mock-chat-user">Apa itu idgham bighunnah?</div>
                                        <div class="mock-chat-answer">Tajwid AI: Idgham dengan dengung...</div>
                                    </div>
                                </div>
                            </c:when>
                            <c:when test="${project.accent eq 'blue'}">
                                <div class="water-preview" aria-hidden="true">
                                    <div class="water-metrics">
                                        <div><span>Water</span><strong>42 cm</strong></div>
                                        <div><span>Temp</span><strong>29°C</strong></div>
                                        <div><span>Gas</span><strong>180 ppm</strong></div>
                                    </div>
                                    <div class="water-chart">
                                        <c:forEach begin="1" end="12" varStatus="bar">
                                            <span style="--bar-height: ${20 + ((bar.index * 17) % 46)}%"></span>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:when>
                            <c:when test="${project.accent eq 'peach'}">
                                <div class="rental-preview" aria-hidden="true">
                                    <div class="rental-row"><span><strong>Perodua Myvi</strong><small>RM 120 / day</small></span><b>Reserve</b></div>
                                    <div class="rental-row"><span><strong>Toyota Vios</strong><small>RM 160 / day</small></span><i>Booked</i></div>
                                </div>
                            </c:when>
                            <c:when test="${project.accent eq 'underwater'}">
                                <div class="underwater-comparison" aria-hidden="true">
                                    <div class="underwater-frame underwater-frame-before">
                                        <span class="underwater-frame-label">Turbid input</span>
                                        <span class="sea-debris debris-bottle"></span>
                                        <span class="sea-debris debris-bag"></span>
                                        <span class="sea-debris debris-fragment"></span>
                                    </div>
                                    <span class="underwater-process">2D FFT <b>→</b> GLPF</span>
                                    <div class="underwater-frame underwater-frame-after">
                                        <span class="underwater-frame-label">Enhanced output</span>
                                        <span class="sea-debris debris-bottle"></span>
                                        <span class="sea-debris debris-bag"></span>
                                        <span class="sea-debris debris-fragment"></span>
                                        <span class="debris-edge"></span>
                                    </div>
                                </div>
                            </c:when>
                            <c:when test="${project.accent eq 'student'}">
                                <div class="student-preview" aria-hidden="true">
                                    <div class="student-summary"><span>Weekly progress</span><strong>78%</strong><i></i></div>
                                    <div class="student-tasks">
                                        <div><i></i><span><b>Submit assignment</b><small>Mathematics · Today</small></span><em>Done</em></div>
                                        <div><i></i><span><b>Review attendance</b><small>Semester overview</small></span><em>Updated</em></div>
                                    </div>
                                </div>
                            </c:when>
                            <c:when test="${project.accent eq 'library'}">
                                <div class="library-preview" aria-hidden="true">
                                    <div class="library-title"><span>Library catalogue</span><i>⌕</i></div>
                                    <div class="library-book"><b>01</b><span><strong>Data Structures</strong><small>Available · Shelf A3</small></span><em>Borrow</em></div>
                                    <div class="library-book"><b>02</b><span><strong>Algorithms in Practice</strong><small>Due date · 14 days</small></span><em>Borrowed</em></div>
                                </div>
                            </c:when>
                            <c:when test="${project.accent eq 'restaurant'}">
                                <div class="restaurant-preview" aria-hidden="true">
                                    <div class="restaurant-order"><span><small>ORDER #104</small><strong>Grilled chicken bowl</strong><i>Table 04 · 12:35 PM</i></span><b>Preparing</b></div>
                                    <div class="restaurant-order"><span><small>ORDER #105</small><strong>Vegetable pasta</strong><i>Takeaway · 12:38 PM</i></span><em>New order</em></div>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="meal-preview" aria-hidden="true">
                                    <div class="meal-photo"><span></span><strong>Grilled Salmon Bowl</strong><small>420 kcal</small></div>
                                    <div class="meal-options"><span>Diet</span><b>Low sugar</b><i>High protein</i><i>Low sodium</i></div>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="project-content">
                        <h3>${project.name}</h3>
                        <p>${project.description}</p>
                        <div class="project-tags">
                            <c:forEach items="${project.tags}" var="tag">
                                <span>${tag}</span>
                            </c:forEach>
                        </div>
                        <c:if test="${not empty project.links}">
                            <div class="project-links">
                                <c:forEach items="${project.links}" var="projectLink">
                                    <a class="project-link" href="${projectLink.url}" target="_blank" rel="noopener noreferrer">${projectLink.label} <span aria-hidden="true">↗</span></a>
                                </c:forEach>
                            </div>
                        </c:if>
                    </div>
                </article>
            </c:forEach>
        </div>
    </section>

    <section class="content-section page-width journey-section" id="journey">
        <div class="section-heading"><div><p class="section-kicker"><span>02</span><i></i> Journey</p><h2>The path that <span>shaped</span> me.</h2></div><p class="section-note">From primary school to a software engineering degree, through academic excellence, activities beyond the classroom and real work experience.</p></div>
        <div class="journey-tabs" role="tablist" aria-label="Journey sections">
            <button class="journey-tab is-active" id="tab-academic" type="button" role="tab" aria-selected="true" aria-controls="panel-academic" data-panel="academic"><span class="journey-tab-number">01</span><span class="journey-tab-label"><strong>Academic Journey</strong></span></button>
            <button class="journey-tab" id="tab-curricular" type="button" role="tab" aria-selected="false" aria-controls="panel-curricular" tabindex="-1" data-panel="curricular"><span class="journey-tab-number">02</span><span class="journey-tab-label"><strong>Curricular</strong></span></button>
            <button class="journey-tab" id="tab-cocurricular" type="button" role="tab" aria-selected="false" aria-controls="panel-cocurricular" tabindex="-1" data-panel="cocurricular"><span class="journey-tab-number">03</span><span class="journey-tab-label"><strong>Co-curricular</strong></span></button>
            <button class="journey-tab" id="tab-work" type="button" role="tab" aria-selected="false" aria-controls="panel-work" tabindex="-1" data-panel="work"><span class="journey-tab-number">04</span><span class="journey-tab-label"><strong>Work Experience</strong></span></button>
        </div>
        <div class="journey-panels">
            <div class="journey-panel" id="panel-academic" role="tabpanel" aria-labelledby="tab-academic">
                <div class="journey-summary"><p class="journey-summary-heading">Academic Journey</p><p class="journey-stat">5</p><p class="journey-stat-label">Stages of learning</p><p class="journey-summary-copy">A journey from primary school to a software engineering degree.</p><span class="journey-watermark" aria-hidden="true">01</span></div>
                <div class="journey-timeline">
                <article class="journey-item"><span class="journey-year">2011 - 2016</span><div><h3>Primary School</h3><p>SK LKTP Nitar 1</p></div></article>
                <article class="journey-item"><span class="journey-year">2011 - 2016</span><div><h3>Primary Religious School</h3><p>Sekolah Agama Nitar 1</p></div></article>
                <article class="journey-item"><span class="journey-year">2017 - 2021</span><div><h3>Secondary School</h3><p>SMK Nitar</p></div></article>
                <article class="journey-item"><span class="journey-year">2022 - 2023</span><div><h3>Foundation in STEM</h3><p>Universiti Malaysia Terengganu</p></div></article>
                <article class="journey-item"><span class="journey-year">2023 - 2027</span><div><h3>Bachelor of Computer Science (Software Engineering)</h3><p>Universiti Malaysia Terengganu</p></div></article>
            </div></div>
            <div class="journey-panel" id="panel-curricular" role="tabpanel" aria-labelledby="tab-curricular" hidden>
                <div class="journey-summary"><p class="journey-summary-heading">Curricular</p><p class="journey-stat">3x</p><p class="journey-stat-label">Dean's List</p><p class="journey-summary-copy">Academic achievements and milestones throughout the journey.</p><span class="journey-watermark" aria-hidden="true">02</span></div>
                <div class="journey-timeline">
                <article class="journey-item"><span class="journey-year">2026</span><div><h3>Silver Medal Award</h3><p>Recognised for TalaqqiHub at the International Innovation Carnival UMT.</p></div></article>
                <article class="journey-item"><span class="journey-year">2026</span><div><h3>PAMERKOM</h3><p>Participated in the final year project showcase at UMT.</p></div></article>
                <article class="journey-item"><span class="journey-year">2026</span><div><h3>Microsoft Power Apps Workshop</h3><p>Participated in a workshop on Microsoft Power Apps.</p></div></article>
                <article class="journey-item"><span class="journey-year">2024 - 2026</span><div><h3>Dean's List</h3><p>Recognised for academic performance across three semesters at UMT.</p></div></article>
                <article class="journey-item"><span class="journey-year">2022 - 2023</span><div><h3>Foundation in STEM</h3><p>Achieved a CGPA of 3.47 at Universiti Malaysia Terengganu.</p></div></article>
                <article class="journey-item"><span class="journey-year">2021</span><div><h3>SPM: 5As</h3><p>Received the Best Student Award as a 5A achiever at SMK Nitar.</p></div></article>
                <article class="journey-item"><span class="journey-year">2021</span><div><h3>Best Student in Computer Science</h3><p>Recognised for achievement in Computer Science at SMK Nitar.</p></div></article>
                <article class="journey-item"><span class="journey-year">2021</span><div><h3>Best Student in Science &amp; Mathematics</h3><p>Recognised for achievement in the Science and Mathematics field at SMK Nitar.</p></div></article>
                <article class="journey-item"><span class="journey-year">2021</span><div><h3>Special Student Affairs Award</h3><p>Received the Anugerah Khas Hal Ehwal Murid at SMK Nitar.</p></div></article>
                <article class="journey-item"><span class="journey-year">2019</span><div><h3>PT3: 7As, 1B, 1C</h3><p>Achieved these results in the PT3 examination at SMK Nitar.</p></div></article>
                <article class="journey-item"><span class="journey-year">2018 - 2019</span><div><h3>Full Attendance Awards</h3><p>Recognised for full attendance at SMK Nitar in both academic years.</p></div></article>
                <article class="journey-item"><span class="journey-year">2017</span><div><h3>Academic Excellence</h3><p>Achieved first place in class and first place in batch ranking at SMK Nitar.</p></div></article>
                <article class="journey-item"><span class="journey-year">2017</span><div><h3>Darjah Khas (SDKA) - Rank 1</h3><p>Achieved Rank 1 in the religious examination administered by Jabatan Agama Islam Negeri Johor.</p></div></article>
                <article class="journey-item"><span class="journey-year">2016</span><div><h3>Academic Excellence Role Model Award</h3><p>Received the Tokoh Pelajar Harapan Akademik award at SK LKTP Nitar 1.</p></div></article>
                <article class="journey-item"><span class="journey-year">2016</span><div><h3>i-NILAM Bronze Award</h3><p>Received Bronze recognition in the i-NILAM reading programme at SK LKTP Nitar 1.</p></div></article>
                <article class="journey-item"><span class="journey-year">2015</span><div><h3>UPKK - 6As, 2Bs</h3><p>Achieved these results in the Ujian Penilaian Kelas KAFA examination.</p></div></article>
                <article class="journey-item"><span class="journey-year">2010</span><div><h3>Academic Excellence</h3><p>Recognised for year-end examination performance at Tadika Agama Johor.</p></div></article>
            </div></div>
            <div class="journey-panel" id="panel-cocurricular" role="tabpanel" aria-labelledby="tab-cocurricular" hidden>
                <div class="journey-summary"><p class="journey-summary-heading">Co-curricular</p><p class="journey-stat">3</p><p class="journey-stat-label">Areas of involvement</p><p class="journey-summary-copy">Experiences in sport, leadership and activities beyond the classroom.</p><span class="journey-watermark" aria-hidden="true">03</span></div>
                <div class="journey-timeline">
                <article class="journey-item"><span class="journey-year">2025</span><div><h3>SAF Lawn Bowls</h3><p>Participated in lawn bowls at Sukan Antara Fakulti, UMT.</p></div></article>
                <article class="journey-item"><span class="journey-year">2025</span><div><h3>MASUM Lawn Bowls Athlete</h3><p>Participated in the MASUM Sports Championship as a lawn bowls athlete.</p></div></article>
                <article class="journey-item"><span class="journey-year">2024 - 2025</span><div><h3>Exco of Entrepreneurship</h3><p>Served in the entrepreneurship portfolio of the COMTECH Club at UMT.</p></div></article>
                <article class="journey-item"><span class="journey-year">2024 - 2025</span><div><h3>GEMERSIK Cultural Club</h3><p>Active member of the cultural club at UMT.</p></div></article>
                <article class="journey-item"><span class="journey-year">2024</span><div><h3>SAF Lawn Bowls</h3><p>Participated in lawn bowls at Sukan Antara Fakulti, UMT.</p></div></article>
                <article class="journey-item"><span class="journey-year">2023 - 2024</span><div><h3>Secretariat of Entrepreneurship</h3><p>Served as an entrepreneurship secretariat member in the COMTECH Club.</p></div></article>
                <article class="journey-item"><span class="journey-year">2023</span><div><h3>Festival Pantun Antara Asasi (FANTASI)</h3><p>Participated in the inter-foundation pantun festival at UMT.</p></div></article>
                <article class="journey-item"><span class="journey-year">2022</span><div><h3>Sukan Antara Asasi</h3><p>Participated in netball and badminton at UMT's inter-foundation sports event.</p></div></article>
                <article class="journey-item"><span class="journey-year">2021</span><div><h3>Assistant Head Prefect</h3><p>Served as Assistant Head Prefect at SMK Nitar.</p></div></article>
                <article class="journey-item"><span class="journey-year">2021</span><div><h3>National Cyber Security Challenge (CAKNA)</h3><p>Participated at state level while studying at SMK Nitar.</p></div></article>
                <article class="journey-item"><span class="journey-year">2021</span><div><h3>Public Speaking &amp; Storytelling</h3><p>Participated in state-level public speaking and storytelling competitions.</p></div></article>
                <article class="journey-item"><span class="journey-year">2021</span><div><h3>Pesta Mencipta Pantun KLWBC</h3><p>Participated in the pantun composition event.</p></div></article>
                <article class="journey-item"><span class="journey-year">2018 - 2021</span><div><h3>School Prefect</h3><p>Served as a school prefect at SMK Nitar.</p></div></article>
                <article class="journey-item"><span class="journey-year">2020</span><div><h3>Tokoh Maulidur Rasul Award</h3><p>Received the school-level recognition at SMK Nitar.</p></div></article>
                <article class="journey-item"><span class="journey-year">2020</span><div><h3>Pesta Pantun - 2nd Place</h3><p>Achieved second place in the district-level pantun competition.</p></div></article>
                <article class="journey-item"><span class="journey-year">2020</span><div><h3>Johor Youth Petanque Circuit - 4th Place</h3><p>Placed fourth in the singles category at state level.</p></div></article>
                <article class="journey-item"><span class="journey-year">2017</span><div><h3>Hafazan Al-Quran Competition</h3><p>Participated in the district-level secondary school competition.</p></div></article>
                <article class="journey-item"><span class="journey-year">2016</span><div><h3>Assistant Head Prefect</h3><p>Served as Assistant Head Prefect at SK LKTP Nitar 1.</p></div></article>
                <article class="journey-item"><span class="journey-year">2016</span><div><h3>School Cooperative Committee</h3><p>Served as a committee member of the cooperative at SK LKTP Nitar 1.</p></div></article>
                <article class="journey-item"><span class="journey-year">2015 - 2016</span><div><h3>Nasyid Puteri Competition</h3><p>Participated in district-level competitions representing Sekolah Agama Kerajaan Johor.</p></div></article>
                <article class="journey-item"><span class="journey-year">2014 - 2016</span><div><h3>School Prefect</h3><p>Served as a school prefect at SK LKTP Nitar 1.</p></div></article>
                <article class="journey-item"><span class="journey-year">2015</span><div><h3>Silat Jurus Puteri - 3rd Place</h3><p>Achieved third place in the silat competition.</p></div></article>
                <article class="journey-item"><span class="journey-year">2014</span><div><h3>Silat Jurus Puteri - 4th Place</h3><p>Achieved fourth place in the silat competition.</p></div></article>
                <article class="journey-item"><span class="journey-year">2014</span><div><h3>Arabic Oratory Competition</h3><p>Participated in the district-level syarahan competition.</p></div></article>
                <article class="journey-item"><span class="journey-year">2014</span><div><h3>Uniformed Body Marching</h3><p>Participated in the Johor state-level marching competition.</p></div></article>
                <article class="journey-item"><span class="journey-year">2013</span><div><h3>Uniformed Body Marching - 1st Place</h3><p>Won first place at district level representing SK LKTP Nitar 1.</p></div></article>
                <article class="journey-item"><span class="journey-year">2013</span><div><h3>Uniformed Body Marching</h3><p>Represented SK LKTP Nitar 1 at the Johor state-level competition in Pasir Gudang.</p></div></article>
                <article class="journey-item"><span class="journey-year">2013</span><div><h3>Tilawah Al-Quran Competition</h3><p>Participated in the district-level Tilawah Al-Quran competition.</p></div></article>
            </div></div>
            <div class="journey-panel" id="panel-work" role="tabpanel" aria-labelledby="tab-work" hidden>
                <div class="journey-summary"><p class="journey-summary-heading">Work Experience</p><p class="journey-stat">4</p><p class="journey-stat-label">Roles</p><p class="journey-summary-copy">Experience across software development, administration and entrepreneurship.</p><span class="journey-watermark" aria-hidden="true">04</span></div>
                <div class="journey-timeline">
                <article class="journey-item"><span class="journey-year">Aug 2026 - Jan 2027</span><div><h3>Software Engineering Intern</h3><p class="journey-organisation">Pejabat Pengurusan Kualiti, UTHM</p><p>Built responsive interfaces and revamped the Joomla corporate website; integrated MVC views with MySQL and reviewed usability and SEO. Also supported the Mini KIK UTHM 2026 secretariat with competition documents and judging schedules.</p></div></article>
                <article class="journey-item"><span class="journey-year">Jul 2025 - May 2026</span><div><h3>Mobile App Developer</h3><p class="journey-organisation">Universiti Malaysia Terengganu</p><p>Collaborated with a lecturer to design and develop a Volunteer Management System for a university club using Microsoft Power Apps.</p></div></article>
                <article class="journey-item"><span class="journey-year">Jul - Sep 2023</span><div><h3>Clerical Assistant</h3><p class="journey-organisation">FELCRA Berhad</p><p>Managed administrative documents, data entry and filing; assisted staff and clients with enquiries, correspondence and document processing.</p></div></article>
                <article class="journey-item"><span class="journey-year">2022</span><div><h3>Small Business Owner</h3><p class="journey-organisation">Self-employed - Food &amp; Beverage</p><p>Ran a pancake business, handling preparation, cooking, packaging and orders alongside promotions and daily sales.</p></div></article>
            </div></div>
        </div>
    </section>

    <section class="content-section section-tint" id="toolkit">
        <div class="page-width"><div class="section-heading"><div><p class="section-kicker"><span>03</span><i></i> Toolkit</p><h2>The stack behind <span>the work.</span></h2></div><p class="section-note">Technologies and concepts used across my projects.</p></div>
        <div class="toolkit-grid">
            <article class="toolkit-card toolkit-featured"><h3>Frontend &amp; Web</h3><div class="toolkit-tags"><span>HTML5</span><span>CSS3</span><span>JavaScript</span><span>JSP</span><span>Java Servlets</span><span>REST APIs</span><span>Bootstrap</span></div></article>
            <article class="toolkit-card"><h3>Backend &amp; Languages</h3><div class="toolkit-tags"><span>Java</span><span>Python</span><span>C++</span><span>MATLAB</span><span>MVC</span><span>OOP</span></div></article>
            <article class="toolkit-card"><h3>Java UI &amp; Time APIs</h3><div class="toolkit-tags"><span>Java Swing</span><span>Java AWT</span><span>CardLayout</span><span>JButton</span><span>JLabel</span><span>LocalDateTime</span></div></article>
            <article class="toolkit-card"><h3>Data Structures &amp; Algorithms</h3><div class="toolkit-tags"><span>Java Collections</span><span>HashMap</span><span>Binary Search Tree</span><span>FIFO Queue</span><span>Graph</span><span>BFS</span><span>Quick Sort</span></div></article>
            <article class="toolkit-card"><h3>Database &amp; Platforms</h3><div class="toolkit-tags"><span>MySQL</span><span>SQL</span><span>Power Apps</span><span>Joomla</span><span>Tomcat</span><span>ThingSpeak API</span></div></article>
            <article class="toolkit-card"><h3>Design &amp; Dev Tools</h3><div class="toolkit-tags"><span>Figma</span><span>Git</span><span>VS Code</span><span>IntelliJ IDEA</span><span>NetBeans</span></div></article>
            <article class="toolkit-card"><h3>Applied Technology</h3><div class="toolkit-tags"><span>IoT Sensors</span><span>Digital Image Processing</span><span>2D FFT</span><span>Gaussian Low-Pass Filter</span></div></article>
        </div></div>
    </section>

    <c:import url="/certificates" context="${pageContext.request.contextPath}" />

    <c:set var="contactEmail" value="${initParam.contactEmail}" />
    <section class="contact-section page-width" id="contact">
        <div class="contact-info">
            <p class="section-kicker"><span>05</span><i></i> Contact</p>
            <h2>Let's build<br><span>something good.</span></h2>
            <p class="contact-intro">Available from mid-March 2027.</p>
            <div class="contact-email-row">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="5" width="18" height="14" rx="2"></rect><path d="m4 7 8 6 8-6"></path></svg>
                <a id="contact-email" href="mailto:<c:out value='${contactEmail}'/>"><c:out value="${contactEmail}" /></a>
                <button class="contact-copy" type="button">Copy <span aria-hidden="true">▢</span></button>
            </div>
            <p class="contact-copy-status" role="status" aria-live="polite"></p>
            <p class="contact-location"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20 10c0 5-8 11-8 11s-8-6-8-11a8 8 0 1 1 16 0Z"></path><circle cx="12" cy="10" r="2.5"></circle></svg><c:out value="${portfolio.location}" /></p>
        </div>
        <form class="contact-form" action="${pageContext.request.contextPath}/contact" method="post">
            <div class="contact-form-row">
                <label for="contact-name">Name<input id="contact-name" name="name" type="text" placeholder="Your name" autocomplete="name" maxlength="100" required></label>
                <label for="contact-sender-email">Email<input id="contact-sender-email" name="email" type="email" placeholder="you@example.com" autocomplete="email" maxlength="254" required></label>
            </div>
            <label for="contact-message">Message<textarea id="contact-message" name="message" rows="5" maxlength="5000" placeholder="Tell me about your project or role..." required></textarea></label>
            <button class="button button-primary contact-submit" type="submit">Send Message <span aria-hidden="true">↗</span></button>
            <p class="contact-form-note" role="status" aria-live="polite"></p>
        </form>
    </section>
</main>

<footer class="site-footer">
    <div class="page-width footer-inner">
        <a class="brand footer-brand" href="#home">NIA</a>
        <span>Designed with care · <span id="current-year"></span> ${portfolio.fullName}</span>
        <a href="#home" class="back-top">Back to top ↑</a>
    </div>
</footer>
<script src="${pageContext.request.contextPath}/assets/js/main.js" defer></script>
</body>
</html>
