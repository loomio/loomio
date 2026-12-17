---
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: 7ba8731db8af40ef
  group-admin: 25cac28ac17ab82c
  moderator: 0114415171e649be
  member: f8811de376af24e5
  comparing-roles: 6e3f57a13cedc7f0
  group-permissions: f71eeee302589848
  changing-roles: c9f1468febf4ebbe
title: Rols i permisos
title_source: 17060310ffb1e91b
title_generated: 3b345e57900ff954
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Rols i permisos

Els grups tenen tres rols de pertinença: **admin del grup**, **moderador** i **membre**. Els rols i els permisos treballen junts perquè puguis compartir les tasques de facilitació i moderació sense donar a tothom el control administratiu complet.

<!-- translation-section: group-admin -->

## Admin del grup

Els admins del grup tenen el control complet sobre el grup, inclosos el perfil, la privadesa, els permisos, les subscripcions, els rols dels membres, l'eliminació d'admins o moderadors, les adreces de correu electrònic del directori de membres, els pesos dels vots, els chatbots, l'exportació de dades i la supressió del grup. Els admins del grup també poden dur a terme totes les accions disponibles per als moderadors i els membres.

Recomanem tenir almenys dos admins del grup perquè sempre hi hagi algú que pugui gestionar el grup.

<!-- translation-section: moderator -->

## Moderador

Els moderadors faciliten les discussions i la presa de decisions del dia a dia a tot el grup. Un moderador té permisos d'**admin del fil** a tots els fils i enquestes del grup, i sempre pot iniciar fils, iniciar enquestes, enviar anuncis, convidar convidats, crear etiquetes i crear plantilles, fins i tot quan aquests permisos estan desactivats per als membres habituals.

Els moderadors no poden canviar la configuració ni els permisos del grup, canviar els rols d'altres persones, eliminar admins del grup o altres moderadors, veure les adreces de correu electrònic dels membres al directori, establir els pesos dels vots del grup, gestionar la facturació ni exportar o suprimir el grup. La majoria de les accions d'eliminació de contingut en fils i enquestes descarten els elements en lloc d'esborrar-los permanentment, cosa que manté la moderació amb un risc baix.

Per defecte, només els admins del grup poden convidar nous membres, aprovar sol·licituds d'accés i eliminar membres. Els admins del grup poden permetre que els moderadors (o tots els membres) gestionin les invitacions i les sol·licituds d'accés a la configuració de permisos que hi ha a continuació; quan els moderadors tenen aquest permís, també poden eliminar membres habituals i cancel·lar invitacions pendents.

Si només vols que algú gestioni una única discussió o enquesta en lloc de tot el grup, fes-lo **admin del fil** en aquell fil en lloc de moderador del grup.

<!-- translation-section: member -->

## Membre

Els membres participen en discussions, comentaris i enquestes. El que els membres poden crear o gestionar —com ara iniciar fils, iniciar enquestes, editar discussions o enviar anuncis— es controla mitjançant la configuració de permisos que hi ha a continuació.

<!-- translation-section: comparing-roles -->

## Comparació de rols

| Capacitat | Admin del grup | Moderador | Membre |
| --- | --- | --- | --- |
| Gestionar la configuració del grup, la privadesa, els permisos, els rols, la facturació, els chatbots, els pesos dels vots, o exportar i suprimir el grup | Sempre | No | No |
| Eliminar admins del grup o moderadors | Sempre | No | No |
| Eliminar membres habituals i cancel·lar invitacions pendents | Sempre | Quan té permís per convidar membres | Només les pròpies invitacions |
| Convidar membres i aprovar sol·licituds d'accés | Sempre | Configurable a continuació | Configurable a continuació |
| Moderar qualsevol fil, comentari o enquesta del grup (admin del fil a tot arreu) | Sempre | Sempre | Només als propis fils |
| Iniciar fils i enquestes, enviar anuncis, afegir convidats, crear etiquetes i plantilles | Sempre | Sempre | Configurable a continuació |
| Llegir, comentar i votar als fils i enquestes del grup | Sí | Sí | Sí |

<!-- translation-section: group-permissions -->

## Permisos del grup

A la pàgina del grup, obre **Configuració** i tria **Permisos** per controlar qui pot convidar membres, què poden fer els membres habituals i (en els grups que no són secrets) si les persones que no en són membres poden iniciar discussions.

![Configuració dels permisos del grup](group_group_settings_permissions.png)

Utilitza **Qui pot convidar membres i aprovar sol·licituds** per triar si les invitacions i les sol·licituds d'accés les gestionen **Tots els membres**, **Moderadors i admins del grup** o **Només admins del grup**. Quan els moderadors tenen permís per convidar membres, també poden eliminar membres habituals i cancel·lar invitacions pendents (només els admins del grup poden eliminar admins del grup o moderadors).

Altres permisos controlen si els membres habituals poden:

- Convidar convidats
- Enviar anuncis
- Crear subgrups
- Iniciar i gestionar discussions
- Crear i gestionar etiquetes
- Editar o suprimir comentaris quan la configuració ho permet
- Iniciar propostes i enquestes
- Crear plantilles de discussió i d'enquesta

En els grups que no són secrets, els admins del grup també poden permetre que les persones que no en són membres iniciïn discussions. Una persona que no és membre i inicia una discussió es converteix en convidada d'aquell fil, però no es converteix en membre del grup ni obté accés a altres discussions privades.

L'opció **Els administradors poden editar els comentaris dels membres** permet als admins del grup editar contingut escrit pels membres. Activa-la només si el teu grup ha acordat que els admins del grup han de poder modificar els comentaris dels membres.

<!-- translation-section: changing-roles -->

## Canviar el rol d'un membre

Per canviar el rol d'algú, obre la pestanya **Membres** a la pàgina del grup, obre el menú d'accions al costat del seu nom i tria **Admin**, **Moderador** o **Membre** a **Rol**.

Els admins del grup i els moderadors també poden obrir el seu propi menú d'accions per baixar a un rol inferior. En un subgrup que no és secret, un admin del grup principal que s'uneix al subgrup pot obrir el seu propi menú d'accions i seleccionar **Admin** per convertir-se en admin del subgrup.
