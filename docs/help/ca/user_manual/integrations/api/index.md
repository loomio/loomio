---
sections:
  introduction: 99e59473b33baba1
  user-api: 8424224e38edf17f
  server-api: 42859c6715b7a994
generated:
  introduction: b75b78f89f2c0f89
  user-api: 18db01aeab6811f9
  server-api: df2a4ad49d8ac2f1
title: API
title_source: c8e5998f6a3955c2
title_generated: c8e5998f6a3955c2
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/integrations/api/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# API de Loomio

Fes servir l'API de Loomio per connectar Loomio amb altres programes i fluxos de treball automatitzats.

El [contracte OpenAPI 3.1](openapi.yaml) descriu totes les operacions públiques de l'API d'usuari i de l'API de servidor en un format llegible per màquina. Importa'l en un client d'API o fes-lo servir per generar codi de client amb tipus. Les guies següents expliquen els fluxos de treball, els permisos i els comportaments que el contracte no recull del tot.

<!-- translation-section: user-api -->

## API d'usuari

L'[API d'usuari](/en/user_manual/integrations/api/user-api) executa accions com a usuari de Loomio. Pot llistar grups i crear o gestionar fils, comentaris, enquestes i pertinences a grups segons els permisos d'aquest usuari.

Per a les integracions basades en l'enviament d'esdeveniments, els [webhooks de grup](/en/user_manual/integrations/api/user-api#webhooks) envien els esdeveniments seleccionats de Loomio a un punt d'accés web en format JSON. Fes servir els punts d'accés REST per llegir o modificar dades de Loomio, i un webhook quan una integració hagi de rebre esdeveniments sense fer consultes periòdiques.

<!-- translation-section: server-api -->

## API de servidor

L'[API de servidor](/en/user_manual/integrations/api/server-api) permet als operadors d'instal·lacions de Loomio en servidors propis crear i gestionar comptes d'usuari, trobar grups i gestionar les pertinences i els rols als grups. Fa servir un secret compartit per tot el servidor i no requereix cap compte de bot ni pertànyer a cada grup.
