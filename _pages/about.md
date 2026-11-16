---
permalink: /
title: "Human-centred AI in mixed reality"
author_profile: true
redirect_from:
  - /about/
  - /about.html
---

<p class="eyebrow">Zhuang Chang · University of Auckland</p>
<p class="page-intro">I study how intelligent agents can understand and respond to people in immersive environments.</p>

My research brings together **mixed reality**, **empathic computing**, and **physiological sensing** to investigate human-agent interaction. I design and develop interactive systems, then evaluate how agents' communication and behaviour shape social perception, engagement, and collaboration.

<div class="profile-links">
  <a class="academic-button" href="{{ '/publications/' | relative_url }}">Explore publications</a>
  <a href="{{ '/projects/' | relative_url }}">Research projects ↗</a>
  <a href="mailto:{{ site.author.email }}">Get in touch ↗</a>
</div>

## Research interests

<div class="research-grid">
  <section><span class="research-number">01</span><h3>Empathic agents</h3><p>Social perception, non-verbal communication, and context-aware interaction with virtual agents.</p></section>
  <section><span class="research-number">02</span><h3>Mixed reality</h3><p>Immersive interfaces that connect people, virtual characters, and the physical world.</p></section>
  <section><span class="research-number">03</span><h3>Physiological sensing</h3><p>EEG and biosignals as tools for understanding and supporting human-agent interaction.</p></section>
</div>

## Featured publication

{% assign featured_papers = site.publications | where: 'featured', true %}
{% for post in featured_papers %}
  {% include publication-entry.html %}
{% endfor %}

## Background

Based in New Zealand, I work at the intersection of research, design, and software development. My interests include conversational AI, large language models, and human-agent collaboration. See my [curriculum vitae]({{ '/cv/' | relative_url }}) for education, experience, and technical skills.
