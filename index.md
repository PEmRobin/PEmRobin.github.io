---
layout: default
title: Home
---

<div class="about">
<img class="about-photo" src="{{ '/assets/images/me.jpg' | relative_url }}" alt="Paul Robin">
<div class="about-text">
<p class="lede">I am a <strong>theoretical physicist</strong> working on ion transport, osmoregulation and morphogenesis.</p>
<p>My research tackles two (seemingly disjoint) topics: the molecular properties of water and tissue mechanics in
biological development. Water is one of the most bizarre liquids, in particular in terms of its electrostatic properties –
yet it is everywhere around us and in our cells. I develop analytical models of ion dynamics in water, at the molecular
scale and at interfaces like membranes. In parallel, I study how cells mechanically interact, and assemble into complex
structures during embryo development. In particular, I am interested in how they can locally decode and react to
macroscopic changes in their environment – e.g. through osmotic and electrical signals.</p>
</div>
</div>

<div class="section-label">CV</div>

<div class="cv-block">
<p>I am a CNRS researcher in the <a href="https://institut-curie.org/">Physics of Cells and Cancer</a> lab at Institut Curie, Paris.
Before that, I was a Marie Curie postdoctoral fellow at the
<a href="https://ist.ac.at/en/research/hannezo-group/">Institute of Science and Technology Austria</a> with Edouard Hannezo,
and did my PhD in the <a href="https://www.lpens.ens.psl.eu/">MicroMégas group</a> (ENS/PSL) with
<a href="https://www.phys.ens.fr/~lbocquet/">Lydéric Bocquet</a>.</p>
<p class="cv-links">
<a class="cv-button" href="{{ site.cv_path | relative_url }}">Full CV (PDF)</a>
{%- if site.scholar_url != "" %}
<a class="cv-button" href="{{ site.scholar_url }}">Google Scholar</a>
{%- endif %}
<span class="cv-email">Contact: <a href="mailto:{{ site.email }}">{{ site.email }}</a></span>
</p>
</div>

{% include research-interests.html %}
