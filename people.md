---
layout: default
title: "People"
description: "Principal Investigator Prof. Fan Zhang and members of Fan's Lab (NeuroDMRI) at UESTC."
permalink: /people/
---

<section class="team-page">
  <header class="team-heading compact-heading">
    <h1>Meet the Team</h1>
    <h2>Principal Investigator</h2>
  </header>

  <article class="principal-card principal-wide">
    <button class="principal-avatar" type="button" data-person-open="person-pi">
      <img src="{{ '/assets/img/fan-zhang.webp' | relative_url }}" alt="Prof. Fan Zhang portrait">
    </button>
    <div class="principal-summary">
      <h3>Fan Zhang (张帆)</h3>
      <p>Professor and doctoral supervisor at the School of Information and Communication Engineering, University of Electronic Science and Technology of China (UESTC), and former Instructor at Brigham and Women's Hospital &amp; Harvard Medical School. Recipient of the 2025 Ant InTech Science and Technology Award.</p>
      <div class="social-links detail-socials">
        <a href="https://scholar.google.com/citations?user=kTd978wAAAAJ" target="_blank" rel="noopener noreferrer" aria-label="Google Scholar">GS</a>
        <a href="https://github.com/NeuroDMRI" target="_blank" rel="noopener noreferrer" aria-label="GitHub NeuroDMRI">GH</a>
        <a href="https://faculty.uestc.edu.cn/zhangfan123/en/index.htm" target="_blank" rel="noopener noreferrer" aria-label="UESTC Faculty Page">UESTC</a>
        <a href="https://orcid.org/0000-0002-5032-6039" target="_blank" rel="noopener noreferrer" aria-label="ORCID">ID</a>
      </div>
    </div>
  </article>

  <h2 class="team-subtitle">Lab Members</h2>
  <div class="avatar-grid portrait-grid">
    {% for person in site.data.people %}
      <button class="avatar-card" type="button" data-person-open="person-{{ forloop.index }}" aria-label="Open {{ person.name }} profile">
        {% assign person_image = person.image %}
        <img src="{% if person_image contains '://' %}{{ person_image }}{% else %}{{ person_image | relative_url }}{% endif %}" alt="{{ person.name }} portrait">
        <span class="hover-profile">
          <strong>{{ person.name }}</strong>
          <span>{{ person.degree }}</span>
          <span>{{ person.previous_short }}</span>
          <span>{{ person.role }}</span>
        </span>
      </button>
    {% endfor %}
  </div>

  <dialog class="person-dialog" id="person-pi">
    <button class="dialog-close" type="button" data-person-close aria-label="Close profile">×</button>
    <div class="dialog-profile">
      <img src="{{ '/assets/img/fan-zhang.webp' | relative_url }}" alt="Prof. Fan Zhang portrait">
      <div>
        <p class="section-kicker">Principal Investigator</p>
        <h3>Fan Zhang (张帆)</h3>
        <p>Fan Zhang is a Professor and doctoral supervisor at the School of Information and Communication Engineering, UESTC, and a recipient of a national young talent program. From 2015 to 2023 he was a visiting scholar, postdoctoral fellow, and Instructor at Brigham and Women's Hospital and Harvard Medical School. He received his PhD in Computer Science from The University of Sydney in 2016 and has published 200+ papers in MedIA, IEEE TMI, NeuroImage, Human Brain Mapping, MICCAI, and CVPR.</p>
        <p><strong>Contact:</strong> fan.zhang@uestc.edu.cn · UESTC Qingshuihe Campus, Chengdu, China.</p>
        <div class="social-links detail-socials">
          <a href="https://scholar.google.com/citations?user=kTd978wAAAAJ" target="_blank" rel="noopener noreferrer" aria-label="Google Scholar">GS</a>
          <a href="https://github.com/NeuroDMRI" target="_blank" rel="noopener noreferrer" aria-label="GitHub NeuroDMRI">GH</a>
          <a href="https://faculty.uestc.edu.cn/zhangfan123/en/index.htm" target="_blank" rel="noopener noreferrer" aria-label="UESTC Faculty Page">UESTC</a>
          <a href="https://orcid.org/0000-0002-5032-6039" target="_blank" rel="noopener noreferrer" aria-label="ORCID">ID</a>
        </div>
      </div>
    </div>
  </dialog>

  {% for person in site.data.people %}
    <dialog class="person-dialog" id="person-{{ forloop.index }}">
      <button class="dialog-close" type="button" data-person-close aria-label="Close profile">×</button>
      <div class="dialog-profile">
        {% assign person_image = person.image %}
        <img src="{% if person_image contains '://' %}{{ person_image }}{% else %}{{ person_image | relative_url }}{% endif %}" alt="{{ person.name }} portrait">
        <div>
          <p class="section-kicker">{{ person.company }}</p>
          <h3>{{ person.name }}</h3>
          <p><strong>Current role:</strong> {{ person.role }}</p>
          <p><strong>Education:</strong> {{ person.university }}</p>
          <p><strong>Research focus:</strong> {{ person.previous }}</p>
          <p>{{ person.detail }}</p>
          <p><strong>Contact:</strong> {{ person.contact }}</p>
          <div class="social-links detail-socials">
            {% for social in person.socials %}
              <a href="{{ social.url }}" target="_blank" rel="noopener noreferrer" aria-label="{{ social.label }}">{{ social.icon }}</a>
            {% endfor %}
          </div>
        </div>
      </div>
    </dialog>
  {% endfor %}
</section>
