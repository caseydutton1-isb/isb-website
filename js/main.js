/* ============================================
   ISB - Main JavaScript
   ============================================ */

document.addEventListener('DOMContentLoaded', () => {

  /* --- Mobile Navigation Toggle --- */
  const navToggle = document.querySelector('.nav-toggle');
  const navLinks = document.querySelector('.nav-links');

  if (navToggle && navLinks) {
    navToggle.addEventListener('click', () => {
      navLinks.classList.toggle('open');
      navToggle.classList.toggle('active');
    });

    // Close menu when clicking a link
    navLinks.querySelectorAll('a').forEach(link => {
      link.addEventListener('click', () => {
        navLinks.classList.remove('open');
        navToggle.classList.remove('active');
      });
    });
  }

  /* --- Scroll-based fade-in animations --- */
  const observerOptions = {
    root: null,
    rootMargin: '0px 0px -60px 0px',
    threshold: 0.15
  };

  const fadeObserver = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('visible');
        fadeObserver.unobserve(entry.target);
      }
    });
  }, observerOptions);

  document.querySelectorAll('.fade-in, .fade-in-left, .fade-in-right').forEach(el => {
    fadeObserver.observe(el);
  });

  /* --- Active nav link highlight --- */
  const currentPath = window.location.pathname.replace(/\/$/, '') || '/';
  const navItems = document.querySelectorAll('.nav-links a:not(.nav-cta)');

  navItems.forEach(link => {
    const href = link.getAttribute('href').replace(/\/$/, '') || '/';
    if (href === currentPath || 
        (currentPath === '' && (href === '/' || href === 'index.html')) ||
        (currentPath === '/index.html' && href === '/')) {
      link.classList.add('active');
    } else if (currentPath.includes(href) && href !== '/' && href !== 'index.html') {
      link.classList.add('active');
    }
  });

  /* --- Navbar shadow on scroll --- */
  const navbar = document.querySelector('.navbar');
  if (navbar) {
    window.addEventListener('scroll', () => {
      if (window.scrollY > 10) {
        navbar.style.boxShadow = '0 2px 20px rgba(0,0,0,0.1)';
      } else {
        navbar.style.boxShadow = '0 2px 12px rgba(0,0,0,0.06)';
      }
    });
  }

  /* --- Contact Form Handler --- */
  const contactForm = document.getElementById('contactForm');
  if (contactForm) {
    contactForm.addEventListener('submit', async (e) => {
      e.preventDefault();
      
      const formData = new FormData(contactForm);
      const submitBtn = contactForm.querySelector('.btn');
      const successMsg = document.querySelector('.form-success');
      
      submitBtn.textContent = 'Sending...';
      submitBtn.disabled = true;

      try {
        // Using Formspree - replace YOUR_FORM_ID with actual Formspree endpoint
        const response = await fetch(contactForm.action, {
          method: 'POST',
          body: formData,
          headers: { 'Accept': 'application/json' }
        });

        if (response.ok) {
          contactForm.reset();
          if (successMsg) successMsg.classList.add('show');
          submitBtn.textContent = 'Sent!';
          setTimeout(() => {
            submitBtn.textContent = 'Send';
            submitBtn.disabled = false;
            if (successMsg) successMsg.classList.remove('show');
          }, 4000);
        } else {
          throw new Error('Form submission failed');
        }
      } catch (err) {
        submitBtn.textContent = 'Send';
        submitBtn.disabled = false;
        alert('There was an error sending your message. Please email us directly at info@isb.eco');
      }
    });
  }

});
