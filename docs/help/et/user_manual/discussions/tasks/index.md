---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: afe963386c19d17f
  add-a-checklist: 0cb0291d53b26231
  checklists-views: 6682110e7544a75c
  working-with-items: c74e128982c6f4d8
  intended-limits: 8f8a9842aaeecd0d
title: Kontrollnimekirjad
title_source: 4d03ed9d62c879a9
title_generated: 96c9c3806cd281ad
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Kontrollnimekirjad

Kontrollnimekirjad võimaldavad sul lisada aruteludesse, kommentaaridesse, hääletustesse ja järeldustesse interaktiivseid märkeruute ning vaadata seejärel avatud punkte kogu grupis või sulle määratuna.

Kontrollnimekirjad asuvad sinu postituste sees, mitte eraldi ülesannete halduris. Nende parim kasutuskoht on hoida kokkulepitud jätkutegevused selle konteksti kõrval, kus need otsustati — näiteks koosoleku protokollid, järgmised sammud hääletuse järelduses, ürituse ettevalmistamise nimekirjad või kirjapanek selle kohta, kes vabatahtlikult mõne tegevuse enda peale võttis.

<!-- translation-section: add-a-checklist -->

## Kontrollnimekirja lisamine

Arutelu, hääletuse, järelduse või kommentaari kirjutamisel ava vormindustööriistariba ja vali **Kontrollnimekiri**, seejärel kirjuta iga punkt selle märkeruudu kõrvale.

![](tasklist1.png)

Kui kirjutad Markdownis, saad kontrollnimekirju luua otse tavalise märkeruudu süntaksiga:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Maini kontrollnimekirja punktis grupi liiget tähisega **@**, et punkt talle määrata. Kellegi mainimine saadab talle tavapärase teavituse ja lisab punkti tema isiklikku vaatesse **Kontrollnimekirjad**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Kontrollnimekirjade vaated

Loomio kogub lukustamata lõimede kontrollnimekirja punktid kahte vaatesse, rühmitatuna lõime, hääletuse või kommentaari järgi, millele need kuuluvad:

- **Kõik grupid → Kontrollnimekirjad** kuvab kontrollnimekirja punktid kõigist sinu gruppidest, kus sind on **@mainitud**.
- **Grupi leht → Kontrollnimekirjad** kuvab kontrollnimekirja punktid kogu grupis (ja soovi korral alamgruppides), koos filtritega oleku (**Teha**, **Tehtud**, **Kõrvale jäetud** või **Kõik**), inimese, alamgrupi, kategooriasildi ja otsingu järgi.

Iga punkt viib otse tagasi algse postituse juurde, et saaksid lugeda ümbritsevat konteksti. Kui lõim lukustatakse, kaovad selle kontrollnimekirja punktid aktiivsetest kontrollnimekirjade vaadetest automaatselt, jäädes samas lõimes alles.

Grupi administraatorid saavad vahekaardi Kontrollnimekirjad sisse või välja lülitada jaotises **Seaded → Funktsioonid**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Punktide täitmine, kõrvale jätmine ja muutmine

![](taskdone.png)

Kontrollnimekirja punktidel on kolm olekut, mis kõik salvestatakse otse postituse sisusse:

- **Avatud (`[ ]`):** kuvatakse jaotises **Teha** ja läheb arvesse avatud punktide loenduris.
- **Tehtud (`[x]`):** märgi punkti kõrval olev märkeruut muutmisel, postituse lugemisel või vaates **Kontrollnimekirjad**. Vali see uuesti, et punkt uuesti avada.
- **Kõrvale jäetud (`[-]`):** vali vaates **Kontrollnimekirjad** avatud punkti juures **Jäta kõrvale**, kui punkti enam ei vajata. Punkt jääb postituses läbikriipsutatuna nähtavaks, et koosoleku märkmeid mitte kustutada, ega lähe enam avatuna arvesse. Vali vaates **Kontrollnimekirjad** **Taasta** (või vali postituses selle kõrvale jäetud ruut), et punkt uuesti avada.

### Õigused ja ajalugu

- **Märkimine või kõrvale jätmine:** igaüks, kes saab postitust muuta — või igaüks, keda selles kontrollnimekirja punktis **@mainiti** — saab selle tehtuks märkida, uuesti avada või kõrvale jätta. See tähendab, et inimene, kellele määrati punkt teise liikme kommentaaris, saab selle tehtuks märkida või kõrvale jätta ilma selle kommentaari muutmisõiguseta.
- **Muutmine või kustutamine:** vali vaates **Kontrollnimekirjad** kaardil **Muuda**, et muuta või kustutada kontrollnimekirja punkte algses arutelus, hääletuses või kommentaaris. Nupp **Muuda** kuvatakse ainult siis, kui sul on õigus seda postitust muuta.
- **Muudatuste ajalugu:** kuna kontrollnimekirja olekud asuvad postituse sisus, salvestatakse punkti märkimine, kõrvale jätmine, muutmine või kustutamine postituse muudatuste ajalukku.

Kontrollnimekirjad kanduvad edasi ka e-posti teavitustesse (`☐`, `☑`, `⊘`), vestlusintegratsioonidesse ja Markdowni eksportidesse.

<!-- translation-section: intended-limits -->

## Kavandatud piirangud

Kontrollnimekirjad on meelega kerged, et Loomio jääks keskendunuks arutelule ja otsustamisele, mitte ei muutuks projektijuhtimissüsteemiks.

- Puuduvad tähtajad, automaatsed meeldetuletuskirjad, prioriteedid, sõltuvused, Kanbani tahvlid ja korduvate ülesannete töövood.
- Kontrollnimekirjad sobivad kõige paremini lühikeste konkreetsete jätkutegevuste loendite jaoks, mis on seotud lõime või otsusega.
- Kui sinu meeskond vajab projekti või sprindi jälgimist, hoia otsus ja üldine järeldus Loomios ning lisa link oma spetsiaalsele projektijuhtimistööriistale. Vaata lehelt [Integratsioonid](/en/user_manual/integrations), kuidas Loomio teiste tööriistadega kokku sobib.
