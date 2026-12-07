---
layout: default
title: "Fan Lab"
description: "Fan's Lab (NeuroDMRI), led by Prof. Fan Zhang at UESTC, develops AI methods and open-source software for computational diffusion MRI, tractography, and brain white matter analysis."
permalink: /
---

<section class="home-hero">
  <h1>Fan Lab</h1>

  <div class="photo-carousel hero-carousel hero-carousel-compact" data-carousel>
    <div class="carousel-frame">
      {% for photo in site.data.home.group_photos %}
        <figure class="carousel-slide{% if forloop.first %} is-active{% endif %}" data-carousel-slide>
          {% assign photo_image = photo.image %}
          <img src="{% if photo_image contains '://' %}{{ photo_image }}{% else %}{{ photo_image | relative_url }}{% endif %}" alt="{{ photo.title }}">
          <figcaption>
            <strong>{{ photo.title }}</strong>
            <span>{{ photo.caption }}</span>
          </figcaption>
        </figure>
      {% endfor %}
    </div>
    <div class="carousel-controls">
      <button type="button" data-carousel-prev aria-label="Previous group photo">&lsaquo;</button>
      <button type="button" data-carousel-next aria-label="Next group photo">&rsaquo;</button>
    </div>
  </div>

  <div class="home-intro intro-single">
    <p>Fan's Lab (NeuroDMRI), led by Prof. Fan Zhang at the School of Information and Communication Engineering, University of Electronic Science and Technology of China (UESTC), focuses on artificial intelligence methods and open-source software for computational diffusion MRI, tractography, and brain white matter analysis. Our work spans tissue microstructure modeling, T1-free brain anatomy reconstruction, cross-population white matter atlases, and clinical applications in brain development, brain disorders, and neurosurgery.</p>
  </div>
</section>

<section class="news-section">
  <p class="section-kicker">Latest News</p>
  <h2>Recent highlights from Fan's Lab</h2>
  <div class="news-grid">
    {% for item in site.data.home.latest_news %}
      <article class="news-card">
        {% assign news_image = item.image %}
        <img src="{% if news_image contains '://' %}{{ news_image }}{% else %}{{ news_image | relative_url }}{% endif %}" alt="{{ item.title }}">
        <div>
          <h3>{{ item.title }}</h3>
          <p>{{ item.summary }}</p>
        </div>
      </article>
    {% endfor %}
  </div>
</section>
