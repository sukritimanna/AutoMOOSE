.. AutoMOOSE documentation master file

AutoMOOSE
=========

.. image:: _static/AutoMOOSE.png
   :width: 180px
   :align: center
   :alt: AutoMOOSE Logo

|

**An LLM-driven agentic framework for automated MOOSE phase-field simulations.**

AutoMOOSE runs a six-stage pipeline for MOOSE phase-field simulations — from a
structured request, or a free-text request that the Architect turns into one,
through input generation from a validated plugin, execution, physics-grounded
falsification, rule-based recovery, and interpretation. Three stages call a
language model; the others, including the Skeptic, are deterministic code.

.. toctree::
   :maxdepth: 2
   :caption: Getting Started

   installation
   quickstart

.. toctree::
   :maxdepth: 2
   :caption: Architecture

   architecture
   agents
   plugins
   mcp_interface

.. toctree::
   :maxdepth: 2
   :caption: Usage

   usage
   execution
   examples

.. toctree::
   :maxdepth: 2
   :caption: API Reference

   api

.. toctree::
   :maxdepth: 1
   :caption: Development

   contributing
   changelog

Indices and tables
------------------

* :ref:`genindex`
* :ref:`modindex`
* :ref:`search`
