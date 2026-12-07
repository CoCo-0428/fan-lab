---
layout: page
title: "Publications"
description: "Reverse chronological list of 220 publications from Fan's Lab (NeuroDMRI), 2013–2026."
permalink: /publications/
---

<div class="archive-list">
  {% for item in site.data.publications %}
    <article class="archive-row">
      <time>{{ item.year }}</time>
      <div>
        <p class="tag">{{ item.type }}</p>
        <h2>{% if item.url %}<a href="{{ item.url }}" target="_blank" rel="noopener noreferrer">{{ item.title }}</a>{% else %}{{ item.title }}{% endif %}</h2>
        <p>{{ item.summary }}</p>
      </div>
    </article>
  {% endfor %}
</div>
