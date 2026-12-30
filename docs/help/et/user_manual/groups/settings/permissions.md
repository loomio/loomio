---
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: ee0cc657d96b8d90
  who-can-invite-members-and-approve-requests: c58eb6b70a97f541
  members-can-invite-guests: 9ec218704ddcc44a
  members-can-notify-everyone-in-the-group: 27c8252773cb3294
  members-can-create-subgroups: 10fb3282db4f21c9
  members-can-start-new-discussions: b5615bde9724ac5c
  non-members-can-start-discussions: d4804dca05b58d10
  members-can-manage-discussions-and-comments: e1594527fd6a3f75
  members-can-create-tags: dc4a90955e3ce367
  members-can-edit-their-own-comments: 14a9c9b665ce6dc6
  members-can-delete-their-own-comments: cb3ac8a9afebb253
  members-can-start-polls: 6a341ad4909bc891
  members-can-create-templates: ae1cd93141fd7c24
  admins-can-edit-members-comments: 74dbcf71a04a53de
  parent-group-members-can-see-private-threads: e52cfdbe6d4895d7
title: Õigused
title_source: abccc78cc93c0793
title_generated: 59a0c31e197413dd
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Grupi õigused

Grupi õigused määravad, kes saavad liikmeid kutsuda, mida liikmed saavad luua või hallata ning (mittesalajastes gruppides) kas mitteliikmed saavad arutelusid alustada. Ava grupi lehel **Seaded** ja vali **Õigused**.

![Grupi õiguste seaded](group_group_settings_permissions.png)

Grupi administraatoritele jääb alati täielik haldusjuurdepääs ning moderaatoritele jääb alati arutelude juhtimise ja lõimede modereerimise juurdepääs. Vaata lehte [Grupi rollid](/en/user_manual/groups/roles), et võrrelda **grupi administraatori**, **moderaatori**, **liikme**, **lõime administraatori** ja **külalise** rolle.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Kes saab liikmeid kutsuda ja liitumistaotlusi kinnitada

Määrab, kes saavad kutsuda uusi inimesi grupiga liituma, jagada või lähtestada korduvkasutatavat grupi kutselinki ning kinnitada, tagasi lükata või eirata liitumistaotlusi:

- **Ainult grupi administraatorid:** Ainult grupi administraatorid saavad liikmeid kutsuda ja liitumistaotlusi üle vaadata.
- **Moderaatorid ja grupi administraatorid:** Moderaatorid saavad samuti liikmeid kutsuda, liitumistaotlusi üle vaadata, tavaliikmeid eemaldada ja mis tahes ootel kutse tühistada. Ainult grupi administraatorid saavad eemaldada grupi administraatoreid või teisi moderaatoreid, saata ootel kutseid uuesti või vaadata kutsete kohaletoimetamise ajalugu.
- **Kõik liikmed:** Iga liige saab kutsuda uusi inimesi, vaadata üle liitumistaotlusi ja tühistada enda saadetud ootel kutseid. Moderaatorid saavad samuti tavaliikmeid eemaldada ja mis tahes ootel kutse tühistada.

Kutsete ja liitumistaotluste töövoogude kohta vaata lehte [Liikmed](/en/user_manual/groups/member_management).

<!-- translation-section: members-can-invite-guests -->

## Liikmed saavad kutsuda külalisi

Lubab liikmetel kutsuda grupiväliseid inimesi külalistena konkreetsetesse aruteludesse või hääletustesse, kui grupi pakett toetab külaliste juurdepääsu. Külalised saavad osaleda ainult nendes lõimedes või hääletustes, kuhu nad on kutsutud, ega näe teisi privaatseid arutelusid grupis.

Grupi administraatorid ja moderaatorid saavad alati külalisi kutsuda, kui pakett seda toetab. Vaata lehti [Külaline](/en/user_manual/groups/roles#guest) ja [Inimeste kutsumine arutelusse](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Liikmed saavad teavitada kõiki grupis

Lubab liikmetel teavitada kõiki grupis arutelu alustamisel või muutmisel, lõimes nupu **Kutsu inimesi** kasutamisel või kommentaaris `@mentioning` abil gruppi mainides. Grupi administraatorid ja moderaatorid saavad alati gruppi teavitada.

See seade ei kehti hääletustele: igaüks, kes saab hääletust alustada, saab sellele hääletusele hääletajaid kutsuda ja neid teavitada.

<!-- translation-section: members-can-create-subgroups -->

## Liikmed saavad luua alamgruppe

Saadaval ainult põhigruppides. Lubab liikmetel ja moderaatoritel luua põhigrupi alla uusi alamgruppe ning saada enda loodud alamgruppide grupi administraatoriteks. Kui see on välja lülitatud, saavad alamgruppe luua ainult põhigrupi administraatorid. Vaata lehte [Alamgrupid](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Liikmed saavad alustada uusi arutelusid

Lubab liikmetel alustada grupis uusi arutelusid ja teisaldada lõimi mujalt gruppi. Kui see on välja lülitatud, saavad uusi arutelusid alustada ainult grupi administraatorid ja moderaatorid, kuid liikmed saavad endiselt olemasolevaid lõimi lugeda, neis kommenteerida ja hääletada.

<!-- translation-section: non-members-can-start-discussions -->

## Mitteliikmed saavad alustada arutelusid

Saadaval ainult avatud ja suletud gruppides (pole saadaval salajastes gruppides). Lubab grupivälistel sisseloginud Loomio kasutajatel alustada arutelu, kasutades üht grupi arutelumallidest. Esitaja liitub selle lõimega külalisena, saamata grupi liikmeks ega pääsedes ligi teistele privaatsetele aruteludele. Vaata lehte [Privaatsete esituste kogumine](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Liikmed saavad hallata arutelusid ja kommentaare

Lubab liikmetel muuta mis tahes lukustamata arutelu pealkirja ja konteksti grupis, lisada või eemaldada kategooriasilte mis tahes lõimel, kommentaaril, hääletusel või järeldusel ning jagada või muuta suletud hääletuste järeldusi.

Lõimede kinnitamine, teisaldamine, lukustamine, lukust avamine või kustutamine, lõime seadete muutmine, üksuste teisaldamine lõimede vahel ning teiste inimeste kommentaaride kõrvaldamine või kustutamine jääb ainult grupi administraatorite, moderaatorite ja [lõime administraatorite](/en/user_manual/groups/roles#thread-admin) õiguseks.

<!-- translation-section: members-can-create-tags -->

## Liikmed saavad luua silte

Lubab liikmetel luua uusi kategooriasilte lõimede, hääletuste, järelduste või kommentaaride sildistamisel. Kui see on välja lülitatud, saavad liikmed lisada ainult olemasolevaid organisatsiooni silte ja grupi mallide vaikesilte, samas kui grupi administraatorid ja moderaatorid saavad sildistamisel endiselt silte luua.

Organisatsiooni siltide ümbernimetamine, värvi muutmine, ühendamine ja kustutamine on alati piiratud põhigrupi administraatoritega. Vaata lehte [Kategooriasildid](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Liikmed saavad muuta oma kommentaare

Lubab liikmetel muuta oma kommentaare lukustamata lõimedes igal ajal, säilitades iga muudatuse versiooniajaloo. Lülita see välja, kui su grupp soovib, et kommentaarid jääksid pärast postitamist muutmata. Vaata lehte [Kommentaarid](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Liikmed saavad kustutada oma kommentaare

Lubab liikmetel jäädavalt kustutada oma kõrvaldatud kommentaare, kui keegi pole neile vastanud. Isegi kui see on välja lülitatud, saavad liikmed oma kommentaare endiselt kõrvaldada ja taastada ning grupi administraatorid, moderaatorid ja lõime administraatorid saavad jäädavalt kustutada mis tahes vastusteta kõrvaldatud kommentaari. Vaata lehte [Kommentaarid](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Liikmed saavad alustada hääletusi

Lubab liikmetel alustada ettepanekuid ja hääletusi grupi arutelude sees või otse grupis. Grupi administraatorid, moderaatorid ja lõime administraatorid (oma lõimedes) saavad alati hääletusi alustada.

<!-- translation-section: members-can-create-templates -->

## Liikmed saavad luua malle

Lubab liikmetel luua arutelu- ja hääletusmalle — sealhulgas salvestada olemasoleva arutelu või hääletuse mallina — ning muuta, peita või kustutada enda loodud malle. Grupi administraatorid ja moderaatorid saavad alati kohandatud malle luua ja hallata, kuid ainult grupi administraatorid saavad mallide järjekorda muuta või sisseehitatud vaikehääletusmalle peita. Vaata [Arutelumallid](/en/user_manual/discussions/templates) ja [Hääletusmallid](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Administraatorid saavad muuta liikmete kommentaare

Lubab grupi administraatoritel, moderaatoritel ja lõime administraatoritel muuta lukustamata lõimedes teiste inimeste kirjutatud kommentaare, kusjuures iga muudatus salvestatakse kommentaari muutmisajalukku. Lülita see välja, kui sinu grupp lepib kokku, et ainult algne autor tohib oma kommentaari teksti muuta.

Isegi kui see on välja lülitatud, saavad grupi administraatorid, moderaatorid ja lõime administraatorid kommentaare endiselt hüljata, taastada või kustutada.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Põhigrupi liikmed näevad privaatseid lõimi

Saadaval alamgruppides, mille privaatsus on **Suletud** või **Nähtav põhigrupile**. Lubab põhigrupi liikmetel lugeda alamgrupi privaatseid lõimi ja hääletusi ilma alamgrupiga liitumata. Põhigrupi lugejatest ei saa alamgrupi liikmeid ning nad ei saa kommenteerimis- ega hääletamisõigust, kui neid ei kutsuta. Vaata [Alamgrupid](/en/user_manual/groups/subgroups#permissions).
