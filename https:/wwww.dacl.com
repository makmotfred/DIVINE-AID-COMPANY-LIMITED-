<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
  <title>Divine Aid Company Limited | Excellence in Service</title>
  <!-- Google Fonts + simple reset & smoothness -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,600;14..32,700;14..32,800&display=swap" rel="stylesheet">
  <!-- Font Awesome 6 (free icons) -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', sans-serif;
      background-color: #fefcf5;
      color: #1e2a2f;
      line-height: 1.5;
      scroll-behavior: smooth;
    }

    .container {
      max-width: 1280px;
      margin: 0 auto;
      padding: 0 32px;
    }

    /* navigation */
    .navbar {
      position: sticky;
      top: 0;
      background: rgba(255, 252, 240, 0.96);
      backdrop-filter: blur(12px);
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.02);
      z-index: 100;
      border-bottom: 1px solid #f0e7d6;
    }

    .nav-container {
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      padding: 18px 0;
    }

    .logo h1 {
      font-size: 1.8rem;
      font-weight: 800;
      letter-spacing: -0.5px;
      background: linear-gradient(135deg, #b87333, #9b4e1f);
      background-clip: text;
      -webkit-background-clip: text;
      color: transparent;
    }

    .logo span {
      font-size: 0.85rem;
      font-weight: 400;
      color: #6c4a2e;
      display: block;
      letter-spacing: 1px;
    }

    .nav-links {
      display: flex;
      gap: 32px;
      list-style: none;
    }

    .nav-links a {
      text-decoration: none;
      font-weight: 600;
      color: #2c3e2f;
      transition: 0.2s;
      font-size: 1rem;
    }

    .nav-links a:hover {
      color: #b16224;
    }

    /* buttons */
    .btn-primary {
      background: #b87333;
      border: none;
      color: white;
      padding: 12px 28px;
      font-weight: 600;
      border-radius: 40px;
      cursor: pointer;
      transition: all 0.25s ease;
      font-size: 1rem;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      box-shadow: 0 2px 6px rgba(0,0,0,0.05);
    }

    .btn-primary:hover {
      background: #9b5624;
      transform: translateY(-2px);
      box-shadow: 0 10px 20px -6px rgba(185, 99, 40, 0.3);
    }

    .btn-outline {
      background: transparent;
      border: 1.5px solid #b87333;
      color: #b87333;
      padding: 10px 24px;
      border-radius: 40px;
      font-weight: 600;
      transition: 0.2s;
      cursor: pointer;
    }

    .btn-outline:hover {
      background: #b8733310;
      border-color: #9b5624;
    }

    /* hero section */
    .hero {
      padding: 80px 0 70px;
      background: linear-gradient(120deg, #fff9ef 0%, #fef4e4 100%);
    }

    .hero-grid {
      display: flex;
      align-items: center;
      gap: 48px;
      flex-wrap: wrap;
    }

    .hero-content {
      flex: 1.2;
    }

    .hero-badge {
      background: #e9dbc9;
      display: inline-block;
      padding: 6px 16px;
      border-radius: 40px;
      font-size: 0.8rem;
      font-weight: 600;
      color: #7a4c27;
      margin-bottom: 20px;
    }

    .hero-content h1 {
      font-size: 3.4rem;
      font-weight: 800;
      line-height: 1.2;
      color: #1f3b2c;
      margin-bottom: 20px;
    }

    .hero-content p {
      font-size: 1.2rem;
      color: #4a5b4e;
      margin-bottom: 32px;
      max-width: 90%;
    }

    .hero-stats {
      display: flex;
      gap: 32px;
      margin-top: 32px;
    }

    .stat h3 {
      font-size: 1.9rem;
      font-weight: 800;
      color: #b87333;
    }

    .hero-image {
      flex: 0.9;
      background: #ebdfcf;
      border-radius: 42px;
      padding: 20px;
      text-align: center;
      box-shadow: 0 25px 40px -12px rgba(0,0,0,0.1);
    }

    .hero-image i {
      font-size: 9rem;
      color: #b87333;
      opacity: 0.8;
    }

    /* sections general */
    section {
      padding: 80px 0;
    }

    .section-title {
      text-align: center;
      font-size: 2.3rem;
      font-weight: 700;
      margin-bottom: 16px;
      color: #1f3b2c;
    }

    .section-sub {
      text-align: center;
      max-width: 680px;
      margin: 0 auto 56px auto;
      color: #5b6e5f;
      font-size: 1.1rem;
    }

    /* services cards */
    .services-grid {
      display: flex;
      flex-wrap: wrap;
      gap: 32px;
      justify-content: center;
    }

    .service-card {
      background: white;
      border-radius: 32px;
      padding: 36px 28px;
      flex: 1 1 280px;
      transition: all 0.25s;
      box-shadow: 0 8px 22px rgba(0,0,0,0.02);
      border: 1px solid #f2e5d8;
      text-align: center;
    }

    .service-card:hover {
      transform: translateY(-8px);
      border-color: #e2cfb6;
      box-shadow: 0 24px 38px -14px rgba(99, 57, 34, 0.12);
    }

    .service-icon {
      font-size: 2.8rem;
      color: #b87333;
      margin-bottom: 24px;
    }

    .service-card h3 {
      font-size: 1.5rem;
      margin-bottom: 16px;
      font-weight: 700;
    }

    .service-card p {
      color: #4c5b4e;
    }

    /* about section */
    .about-wrap {
      background: #fcf8f0;
      border-radius: 48px;
      padding: 48px 56px;
      display: flex;
      gap: 48px;
      flex-wrap: wrap;
      align-items: center;
    }

    .about-text {
      flex: 1.4;
    }

    .about-text h3 {
      font-size: 1.9rem;
      margin-bottom: 20px;
      font-weight: 700;
    }

    .about-text p {
      margin-bottom: 24px;
      color: #2f4036;
    }

    .about-icon {
      flex: 0.8;
      text-align: center;
      font-size: 6rem;
      color: #b87333;
    }

    /* values list */
    .values {
      display: flex;
      gap: 16px;
      flex-wrap: wrap;
      margin-top: 24px;
    }

    .value-badge {
      background: #e9dbc9;
      padding: 6px 18px;
      border-radius: 40px;
      font-weight: 500;
    }

    /* contact section */
    .contact-grid {
      display: flex;
      flex-wrap: wrap;
      gap: 48px;
      background: #ffffffea;
      border-radius: 48px;
      padding: 48px;
      box-shadow: 0 8px 24px rgba(0,0,0,0.02);
      border: 1px solid #efe2d2;
    }

    .contact-info {
      flex: 1;
    }

    .contact-info h3 {
      font-size: 1.8rem;
      margin-bottom: 24px;
    }

    .contact-detail {
      display: flex;
      align-items: center;
      gap: 16px;
      margin-bottom: 28px;
    }

    .contact-detail i {
      width: 44px;
      height: 44px;
      background: #f5ede2;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      border-radius: 60px;
      font-size: 1.3rem;
      color: #b87333;
    }

    .contact-form {
      flex: 1;
      display: flex;
      flex-direction: column;
      gap: 20px;
    }

    .contact-form input, .contact-form textarea {
      width: 100%;
      padding: 14px 20px;
      border-radius: 28px;
      border: 1px solid #e1cfbb;
      font-family: inherit;
      background: #fffcf7;
      transition: 0.2s;
    }

    .contact-form input:focus, .contact-form textarea:focus {
      outline: none;
      border-color: #b87333;
      box-shadow: 0 0 0 2px rgba(184, 115, 51, 0.2);
    }

    footer {
      background: #1e2a24;
      color: #e6e2d4;
      padding: 48px 0 28px;
      border-top-left-radius: 32px;
      border-top-right-radius: 32px;
    }

    .footer-grid {
      display: flex;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 36px;
      margin-bottom: 40px;
    }

    .footer-logo h3 {
      font-size: 1.8rem;
      color: #f1cfaa;
    }

    .footer-links a {
      color: #cfcdb9;
      text-decoration: none;
      margin-right: 28px;
      transition: color 0.2s;
    }

    .footer-links a:hover {
      color: #b87333;
    }

    .copyright {
      text-align: center;
      border-top: 1px solid #3a4a3e;
      padding-top: 28px;
      font-size: 0.85rem;
    }

    @media (max-width: 780px) {
      .container {
        padding: 0 24px;
      }
      .nav-container {
        flex-direction: column;
        gap: 16px;
      }
      .hero-content h1 {
        font-size: 2.4rem;
      }
      .hero-content p {
        max-width: 100%;
      }
      .about-wrap, .contact-grid {
        padding: 32px;
      }
      .section-title {
        font-size: 1.9rem;
      }
    }
  </style>
</head>
<body>
  <nav class="navbar">
    <div class="container nav-container">
      <div class="logo">
        <h1>DIVINE AID</h1>
        <span>Company Limited</span>
      </div>
      <ul class="nav-links">
        <li><a href="#home">Home</a></li>
        <li><a href="#services">Services</a></li>
        <li><a href="#about">About</a></li>
        <li><a href="#contact">Contact</a></li>
      </ul>
      <div>
        <button class="btn-outline" id="inquiryBtn">Request Aid</button>
      </div>
    </div>
  </nav>

  <main>
    <!-- Hero / Home -->
    <section id="home" class="hero">
      <div class="container hero-grid">
        <div class="hero-content">
          <div class="hero-badge"><i class="fas fa-hands-helping"></i> Trusted since 2012</div>
          <h1>Compassionate solutions, <br>professional excellence.</h1>
          <p>Divine Aid Company Limited delivers strategic support, logistics, and humanitarian-driven services across East Africa and beyond.</p>
          <div style="display: flex; gap: 16px; flex-wrap: wrap;">
            <button class="btn-primary" id="heroContactBtn"><i class="fas fa-calendar-check"></i> Get in touch</button>
            <button class="btn-outline" id="learnMoreBtn">Learn more →</button>
          </div>
          <div class="hero-stats">
            <div class="stat"><h3>15+</h3><p>Years of impact</p></div>
            <div class="stat"><h3>120+</h3><p>Projects completed</p></div>
            <div class="stat"><h3>98%</h3><p>Client satisfaction</p></div>
          </div>
        </div>
        <div class="hero-image">
          <i class="fas fa-hand-holding-heart"></i>
          <p style="margin-top: 20px; font-weight: 500;">Empowering communities</p>
        </div>
      </div>
    </section>

    <!-- Services -->
    <section id="services">
      <div class="container">
        <div class="section-title">What we offer</div>
        <div class="section-sub">Tailored services to uplift businesses, NGOs, and local communities with integrity and innovation.</div>
        <div class="services-grid">
          <div class="service-card">
            <div class="service-icon"><i class="fas fa-chart-line"></i></div>
            <h3>Strategic Aid</h3>
            <p>End-to-end project management, resource allocation, and operational planning for development initiatives.</p>
          </div>
          <div class="service-card">
            <div class="service-icon"><i class="fas fa-truck-fast"></i></div>
            <h3>Logistics & Supply</h3>
            <p>Reliable distribution networks, emergency supplies, and cold chain solutions across remote regions.</p>
          </div>
          <div class="service-card">
            <div class="service-icon"><i class="fas fa-hand-sparkles"></i></div>
            <h3>Humanitarian Outreach</h3>
            <p>Community engagement, disaster response, and sustainable livelihood programs.</p>
          </div>
          <div class="service-card">
            <div class="service-icon"><i class="fas fa-building"></i></div>
            <h3>Corporate Advisory</h3>
            <p>CSR strategy, impact assessment, and partnership facilitation for ethical growth.</p>
          </div>
        </div>
      </div>
    </section>

    <!-- About + mission -->
    <section id="about">
      <div class="container">
        <div class="about-wrap">
          <div class="about-text">
            <h3><i class="fas fa-dove" style="color: #b87333; margin-right: 12px;"></i> Divine Aid Company Limited</h3>
            <p>We are a purpose-driven organization headquartered in Kampala, operating with a vision to provide reliable, transparent, and impactful aid & business support. Our name reflects our commitment to serving with grace and professionalism.</p>
            <p>From emergency relief to long-term development, our team blends local expertise with international standards, ensuring every project creates lasting value.</p>
            <div class="values">
              <span class="value-badge"><i class="fas fa-check-circle"></i> Integrity</span>
              <span class="value-badge"><i class="fas fa-heart"></i> Compassion</span>
              <span class="value-badge"><i class="fas fa-charging-station"></i> Innovation</span>
              <span class="value-badge"><i class="fas fa-globe"></i> Sustainability</span>
            </div>
          </div>
          <div class="about-icon">
            <i class="fas fa-leaf"></i>
          </div>
        </div>
      </div>
    </section>

    <!-- Contact + quick inquiry form -->
    <section id="contact">
      <div class="container">
        <div class="section-title">Reach out to us</div>
        <div class="section-sub">Ready to partner with Divine Aid? Let's discuss how we can support your mission.</div>
        <div class="contact-grid">
          <div class="contact-info">
            <h3>Let’s talk</h3>
            <div class="contact-detail">
              <i class="fas fa-map-marker-alt"></i>
              <span>Plot 24, Lumumba Avenue, Kampala, Uganda</span>
            </div>
            <div class="contact-detail">
              <i class="fas fa-phone-alt"></i>
              <span>+256 414 123 456 | +256 702 987 654</span>
            </div>
            <div class="contact-detail">
              <i class="fas fa-envelope"></i>
              <span>hello@divineaid.co.ug</span>
            </div>
            <div class="contact-detail">
              <i class="fas fa-clock"></i>
              <span>Mon - Fri: 8:00am – 5:30pm (EAT)</span>
            </div>
            <div style="margin-top: 28px;">
              <i class="fab fa-twitter" style="font-size: 1.6rem; margin-right: 20px; color:#b87333;"></i>
              <i class="fab fa-linkedin" style="font-size: 1.6rem; margin-right: 20px; color:#b87333;"></i>
              <i class="fab fa-facebook" style="font-size: 1.6rem; color:#b87333;"></i>
            </div>
          </div>
          <form id="contactForm" class="contact-form">
            <input type="text" id="nameInput" placeholder="Full name *" required>
            <input type="email" id="emailInput" placeholder="Email address *" required>
            <input type="text" id="phoneInput" placeholder="Phone number">
            <textarea rows="4" id="messageInput" placeholder="Tell us how Divine Aid can assist you..."></textarea>
            <button type="submit" class="btn-primary" style="width: fit-content;"><i class="fas fa-paper-plane"></i> Send message</button>
            <p id="formFeedback" style="font-size: 0.85rem; margin-top: 8px; color:#2f6b47;"></p>
          </form>
        </div>
      </div>
    </section>
  </main>

  <footer>
    <div class="container">
      <div class="footer-grid">
        <div class="footer-logo">
          <h3>Divine Aid Co.</h3>
          <p style="margin-top: 12px; max-width: 260px;">Excellence, empathy & reliability — your trusted partner for development and logistics.</p>
        </div>
        <div class="footer-links">
          <h4 style="margin-bottom: 16px; color:#f3e0c2;">Quick links</h4>
          <a href="#home">Home</a> <a href="#services">Services</a> <a href="#about">About</a> <a href="#contact">Contact</a>
        </div>
        <div class="footer-links">
          <h4 style="margin-bottom: 16px; color:#f3e0c2;">Legal</h4>
          <a href="#">Privacy policy</a> <a href="#">Terms of service</a> <a href="#">Cookie settings</a>
        </div>
      </div>
      <div class="copyright">
        <p>© 2025 Divine Aid Company Limited — All rights reserved. Building sustainable futures with compassion.</p>
      </div>
    </div>
  </footer>

  <!-- simple interactive JS -->
  <script>
    // Smooth scroll for all anchor links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
      anchor.addEventListener('click', function(e) {
        e.preventDefault();
        const targetId = this.getAttribute('href');
        if(targetId === "#") return;
        const targetElem = document.querySelector(targetId);
        if(targetElem) {
          targetElem.scrollIntoView({ behavior: 'smooth', block: 'start' });
        }
      });
    });

    // Buttons interaction
    const inquiryBtn = document.getElementById('inquiryBtn');
    const heroContactBtn = document.getElementById('heroContactBtn');
    const learnMoreBtn = document.getElementById('learnMoreBtn');

    if(inquiryBtn) {
      inquiryBtn.addEventListener('click', () => {
        document.getElementById('contact').scrollIntoView({ behavior: 'smooth' });
        // optional focus
        const nameField = document.getElementById('nameInput');
        if(nameField) nameField.focus();
      });
    }
    if(heroContactBtn) {
      heroContactBtn.addEventListener('click', () => {
        document.getElementById('contact').scrollIntoView({ behavior: 'smooth' });
      });
    }
    if(learnMoreBtn) {
      learnMoreBtn.addEventListener('click', () => {
        document.getElementById('about').scrollIntoView({ behavior: 'smooth' });
      });
    }

    // Contact form handling (frontend simulation + success message)
    const contactForm = document.getElementById('contactForm');
    const formFeedback = document.getElementById('formFeedback');

    contactForm.addEventListener('submit', (e) => {
      e.preventDefault();
      const name = document.getElementById('nameInput').value.trim();
      const email = document.getElementById('emailInput').value.trim();
      const message = document.getElementById('messageInput').value.trim();

      if(!name || !email) {
        formFeedback.innerHTML = '<i class="fas fa-exclamation-circle"></i> Please fill in name and email.';
        formFeedback.style.color = "#b16224";
        return;
      }
      if(!email.includes('@') || !email.includes('.')) {
        formFeedback.innerHTML = '<i class="fas fa-envelope-open-text"></i> Enter a valid email address.';
        formFeedback.style.color = "#b16224";
        return;
      }

      // simulate submission
      formFeedback.innerHTML = '<i class="fas fa-spinner fa-pulse"></i> Sending your message...';
      formFeedback.style.color = "#b87333";

      setTimeout(() => {
        // display success message
        formFeedback.innerHTML = '<i class="fas fa-check-circle"></i> Thank you, ' + name + '! Divine Aid team will get back to you within 24 hours.';
        formFeedback.style.color = "#2b6e47";
        contactForm.reset();
        // clear success after 5 sec but keep feedback
        setTimeout(() => {
          if(formFeedback.innerHTML.includes('Thank you')) {
            formFeedback.innerHTML = '';
          }
        }, 5000);
      }, 900);
    });

    // small console greeting
    console.log("Divine Aid Company Limited — website ready. Contact us for transformative solutions.");
  </script>
</body>
</html>
