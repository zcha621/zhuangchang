---
layout: archive
title: "CV"
permalink: /cv/
author_profile: true
redirect_from:
  - /resume
  - /cv-json/
  - /resume-json
---

{% assign cv = site.data.cv %}
<p class="page-intro">{{ cv.basics.summary }}</p>

## Education

{% for education in cv.education %}
### {{ education.area }}

**{{ education.institution }}** · {{ education.startDate }} – {{ education.endDate }}

{{ education.summary }}{% if education.url %} [Read doctoral thesis]({{ education.url }}).{% endif %}
{% endfor %}

## Employment and research experience

{% for work in cv.work %}
### {{ work.position }}

**{{ work.company }}** · {{ work.startDate }} – {{ work.endDate }}

{{ work.summary }}
{% endfor %}

## Project experience

{% assign cv_projects = site.projects | where: 'cv_project', true | concat: cv.projects | sort: 'start_date' | reverse %}
{% for post in cv_projects %}
### {% if post.url %}[{{ post.title }}]({{ post.url | relative_url }}){% else %}{{ post.title }}{% endif %}

**{{ post.period }}**

{{ post.cv_summary }}
{% if post.funding %}
*Funding: {{ post.funding }}.*
{% endif %}
{% endfor %}

## Publications

{% assign publications = site.publications | sort: 'date' | reverse %}
<ul>{% for post in publications %}
  {% include archive-single-cv.html %}
{% endfor %}</ul>

## Skills

{% for skill in cv.skills %}
**{{ skill.name }}:** {{ skill.keywords | join: ', ' }}.

{% endfor %}
