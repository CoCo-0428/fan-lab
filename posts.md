---
layout: page
title: "News"
description: "Recent awards, invited talks, flagship publications, and milestones from Fan's Lab (NeuroDMRI)."
permalink: /news/
---

<div class="timeline">
  {% for item in site.data.posts_timeline %}
    <article class="timeline-item">
      <div class="timeline-year">{{ item.year }}</div>
      <div class="timeline-card">
        {% assign post_image = item.image %}
        <img src="{% if post_image contains '://' %}{{ post_image }}{% else %}{{ post_image | relative_url }}{% endif %}" alt="{{ item.title }}">
        <div class="timeline-body">
          <p class="eyebrow">{{ item.stage }}</p>
          <h2>{{ item.title }}</h2>
          <p><strong>Highlight: </strong>{{ item.setback }}</p>
          <blockquote>{{ item.encouragement }}</blockquote>
          <p class="muted">{{ item.note }}</p>
        </div>
      </div>
    </article>
  {% endfor %}
</div>
