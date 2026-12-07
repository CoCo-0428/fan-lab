---
---
window.FANLAB_SEARCH_INDEX = [
  {
    title: "Fan Zhang (张帆)",
    section: "People",
    text: "Principal Investigator Professor UESTC SICE Harvard Medical School Brigham and Women's Hospital computational diffusion MRI tractography SlicerDMRI Ant InTech Award",
    url: "{{ '/people/' | relative_url }}"
  },
  {% for item in site.data.posts_timeline %}
  {
    title: {{ item.title | jsonify }},
    section: "News",
    text: {{ item.stage | append: ' ' | append: item.setback | append: ' ' | append: item.encouragement | append: ' ' | append: item.note | jsonify }},
    url: "{{ '/news/' | relative_url }}"
  },
  {% endfor %}
  {% for item in site.data.projects %}
  {
    title: {{ item.title | jsonify }},
    section: "Project",
    text: {{ item.category | append: ' ' | append: item.summary | append: ' ' | append: item.detail | jsonify }},
    url: "{{ '/project/' | relative_url }}"
  },
  {% endfor %}
  {% for group in site.data.collaborations %}
    {% for item in group.items %}
  {
    title: {{ item.name | jsonify }},
    section: "Collaborations",
    text: {{ group.company | append: ' ' | append: item.type | append: ' ' | append: item.summary | jsonify }},
    url: "{{ '/collaborations/' | relative_url }}"
  },
    {% endfor %}
  {% endfor %}
  {% for item in site.data.publications %}
  {
    title: {{ item.title | jsonify }},
    section: "Publications",
    text: {{ item.year | append: ' ' | append: item.type | append: ' ' | append: item.summary | jsonify }},
    url: "{{ '/publications/' | relative_url }}"
  },
  {% endfor %}
  {% for item in site.data.people %}
  {
    title: {{ item.name | jsonify }},
    section: "People",
    text: {{ item.role | append: ' ' | append: item.company | append: ' ' | append: item.university | append: ' ' | append: item.contact | jsonify }},
    url: "{{ '/people/' | relative_url }}"
  }{% unless forloop.last %},{% endunless %}
  {% endfor %}
];
