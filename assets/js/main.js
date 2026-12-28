(() => {
    const menuButton = document.querySelector(".menu-toggle");
    const navigation = document.querySelector(".navigation");

    if (menuButton && navigation) {
        menuButton.addEventListener("click", () => {
            const isOpen = navigation.classList.toggle("is-open");
            menuButton.setAttribute("aria-expanded", String(isOpen));
        });

        navigation.querySelectorAll("a").forEach((link) => {
            link.addEventListener("click", () => {
                navigation.classList.remove("is-open");
                menuButton.setAttribute("aria-expanded", "false");
            });
        });
    }

    const year = document.getElementById("current-year");
    if (year) year.textContent = String(new Date().getFullYear());

    const journeyTabs = Array.from(document.querySelectorAll(".journey-tab"));
    function selectJourneyTab(tab) {
        journeyTabs.forEach((item) => {
            const active = item === tab;
            item.classList.toggle("is-active", active);
            item.setAttribute("aria-selected", String(active));
            item.tabIndex = active ? 0 : -1;
        });
        document.querySelectorAll(".journey-panel").forEach((panel) => {
            panel.hidden = panel.id !== tab.getAttribute("aria-controls");
        });
    }
    journeyTabs.forEach((tab, index) => {
        tab.addEventListener("click", () => selectJourneyTab(tab));
        tab.addEventListener("keydown", (event) => {
            let nextIndex;
            if (event.key === "ArrowRight") nextIndex = (index + 1) % journeyTabs.length;
            else if (event.key === "ArrowLeft") nextIndex = (index - 1 + journeyTabs.length) % journeyTabs.length;
            else if (event.key === "Home") nextIndex = 0;
            else if (event.key === "End") nextIndex = journeyTabs.length - 1;
            else return;
            event.preventDefault();
            journeyTabs[nextIndex].focus();
            selectJourneyTab(journeyTabs[nextIndex]);
        });
    });
    document.querySelectorAll(".certificate-filter").forEach((filter)=>{
        filter.addEventListener("click",()=>{
            document.querySelectorAll(".certificate-filter").forEach((item)=>item.classList.remove("is-active"));
            filter.classList.add("is-active");
            document.querySelectorAll(".certificate-card").forEach((card)=>{
                card.hidden=filter.dataset.filter!=="all"&&card.dataset.category!==filter.dataset.filter;
            });
        });
    });

    const contactEmail = document.getElementById("contact-email");
    const contactCopy = document.querySelector(".contact-copy");
    const contactCopyStatus = document.querySelector(".contact-copy-status");
    if (contactEmail && contactCopy && contactCopyStatus) {
        contactCopy.addEventListener("click", async () => {
            try {
                if (!navigator.clipboard) throw new Error("Clipboard unavailable");
                await navigator.clipboard.writeText(contactEmail.textContent.trim());
                contactCopyStatus.textContent = "Email address copied.";
            } catch (error) {
                contactCopyStatus.textContent = "Could not copy. Please select the email address instead.";
            }
        });
    }

    const contactForm = document.querySelector(".contact-form");
    if (contactForm) {
        const submitButton = contactForm.querySelector(".contact-submit");
        const formStatus = contactForm.querySelector(".contact-form-note");
        contactForm.addEventListener("submit", async (event) => {
            event.preventDefault();
            submitButton.disabled = true;
            formStatus.textContent = "Sending message...";
            try {
                const response = await fetch(contactForm.action, {
                    method: "POST",
                    body: new URLSearchParams(new FormData(contactForm))
                });
                const result = await response.json();
                formStatus.textContent = result.message;
                if (response.ok) contactForm.reset();
            } catch (error) {
                console.error("Could not send contact message:", error);
                formStatus.textContent = "Message could not be sent. Please try again or email me directly.";
            } finally {
                submitButton.disabled = false;
            }
        });
    }

    const revealItems = document.querySelectorAll(".reveal");
    if ("IntersectionObserver" in window) {
        const observer = new IntersectionObserver((entries, currentObserver) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add("is-visible");
                    currentObserver.unobserve(entry.target);
                }
            });
        }, { threshold: 0.12 });
        revealItems.forEach((item) => observer.observe(item));
    } else {
        revealItems.forEach((item) => item.classList.add("is-visible"));
    }
})();
