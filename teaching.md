---
layout: page
title: "Teaching"
description: "Research principles, mentorship, and graduate admission information at Fan's Lab (NeuroDMRI), UESTC."
permalink: /teaching/
---

<section class="principles">
  {% for item in site.data.teaching.principles %}
    <article>
      <span>Principle</span>
      <h2>{{ item.title }}</h2>
      <p>{{ item.body }}</p>
    </article>
  {% endfor %}
</section>

<section class="rules">
  <h2>Lab &amp; Admission Guidelines</h2>
  <ol>
    {% for rule in site.data.teaching.rules %}
      <li>{{ rule }}</li>
    {% endfor %}
  </ol>
</section>
