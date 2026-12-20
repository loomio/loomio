---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: b3ea07f64e435a21
  add-a-checklist: 9bd77669b247f375
  checklists-views: 4600b56318809a6d
  working-with-items: 68f4722b83423e0d
  intended-limits: 67d72501331066b5
title: Kontrollnimekirjad
title_source: 4d03ed9d62c879a9
title_generated: 96c9c3806cd281ad
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# Kontrollnimekirjad

Kontrollnimekirjad võimaldavad sul lisada aruteludesse, kommentaaridesse, hääletustesse ja järeldustesse interaktiivseid märkeruute ning vaadata seejärel avatud punkte kogu grupi lõikes või sulle määratuna.

Kontrollnimekirjad asuvad sinu postituste sees, mitte eraldi ülesannete halduris. Nende suurim väärtus on kokku lepitud järeltegevuste hoidmine selle konteksti kõrval, kus need otsustati — näiteks koosoleku protokollid, järgmised sammud hääletuse järelduses, ürituste ettevalmistusnimekirjad või märkmed selle kohta, kes mõne tegevuse enda peale võttis.

<!-- translation-section: add-a-checklist -->

## Kontrollnimekirja lisamine

Arutelu, hääletust, järeldust või kommentaari kirjutades ava vormindustööriistariba ja vali **Kontrollnimekiri**, seejärel kirjuta iga punkt selle märkeruudu kõrvale.

Kui kirjutad Markdownis, saad luua kontrollnimekirju otse tavalise märkeruudu süntaksiga:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Maini kontrollnimekirja punktis grupi liiget märgiga **@**, et punkt talle määrata. Kellegi mainimine saadab talle tavapärase teavituse ja lisab punkti tema isiklikku vaatesse **Kontrollnimekirjad**.

Lisa määratud kontrollnimekirja punkti üks või mitu kuupäeva vormingus `YYYY-MM-DD` (näiteks `2026-12-18` või nii meeldetuletuse kuupäev kui ka tähtaeg), et ajastada igaks kuupäevaks kell 7.00 määratud kasutaja ajavööndis teavitus, kui punkt ei ole märgitud tehtuks ega kõrvale jäetuks. Teavitused järgivad kasutaja lõime, grupi ja konto teavituseelistusi; muus vormingus kirjutatud kuupäevad (näiteks `Dec 18`) ei ajasta meeldetuletusi ning grupid, kus Kontrollnimekirjad on välja lülitatud, eiravad kuupäevapõhiseid meeldetuletusi.

![Redaktori tööriistariba, kus on esile tõstetud Kontrollnimekiri koos määratud regati kontrollnimekirja punktiga](tasklist2.png)

<!-- translation-section: checklists-views -->

## Kontrollnimekirjade vaated

Loomio koondab lukustamata lõimede kontrollnimekirja punktid kahte vaatesse, rühmitatuna lõime, hääletuse või kommentaari järgi, kuhu need kuuluvad:

- **Kõik grupid → Kontrollnimekirjad** näitab vaikimisi sinu gruppide kontrollnimekirja punkte, kus sind on **@mainitud**, ning filtriga saad lülituda vaatele **Minu postitustest** või **Määratud või minu postitustest**.
- **Grupi leht → Kontrollnimekirjad** näitab kontrollnimekirja punkte kogu grupis (ja soovi korral alamgruppides), koos filtritega oleku (**Teha**, **Tehtud**, **Kõrvale jäetud** või **Kõik**), inimese, alamgrupi, kategooria sildi ja otsingu jaoks.

Iga punkt viib otse tagasi algse postituse juurde, et saaksid lugeda ümbritsevat konteksti. Kontrollnimekirjadega lõimed ja postitused kuvavad lõime eelvaadetes, punktide päistes ja Kontrollnimekirjade kaartidel ka kompaktset täitmise loendurit (näiteks **2/5**), mis loeb kokku avatud ja tehtud punktid, jättes kõrvale jäetud punktid välja. Kui lõim lukustatakse, kaovad selle kontrollnimekirja punktid automaatselt aktiivsetest kontrollnimekirjade vaadetest, kuid jäävad lõimes alles.

Grupi administraatorid saavad vahekaardi Kontrollnimekirjad sisse või välja lülitada jaotises **Seaded → Funktsioonid**.

![Töölaua Kontrollnimekirjade leht, mis näitab avatud ja tehtud regati punkte koos filtritega](task_list.png)

<!-- translation-section: working-with-items -->

## Punktide märkimine tehtuks, kõrvale jätmine ja muutmine

![Kuvatud lõime kontekst, mis näitab tehtuks märgitud kontrollnimekirja punkti](taskdone.png)

Kontrollnimekirja punktidel on kolm olekut, mis kõik salvestatakse otse postituse sisusse:

- **Avatud (`[ ]`):** kuvatakse jaotises **Teha** ja arvestatakse avatud punktide loenduris.
- **Tehtud (`[x]`):** märgi punkti kõrval olev märkeruut postitust muutes, seda lugedes või vaates **Kontrollnimekirjad**. Vali see uuesti, et punkt uuesti avada.
- **Kõrvale jäetud (`[-]`):** vali vaates **Kontrollnimekirjad** avatud punkti juures **Jäta kõrvale**, kui punkti pole enam vaja. Punkt jääb postituses läbikriipsutatuna nähtavaks, et koosoleku märkmed ei kaoks, ega lähe enam arvesse avatud punktina. Vali vaates **Kontrollnimekirjad** **Taasta** (või vali postituses selle kõrvale jäetud kast), et punkt uuesti avada.

### Õigused ja ajalugu

- **Tehtuks märkimine või kõrvale jätmine:** igaüks, kes saab postitust muuta — või kes on selles kontrollnimekirja punktis **@mainitud** — saab selle tehtuks märkida, uuesti avada või kõrvale jätta. See tähendab, et inimene, kellele on punkt määratud teise liikme kommentaaris, saab selle tehtuks märkida või kõrvale jätta ilma selle kommentaari muutmisõiguseta.
- **Muutmine või kustutamine:** vali vaates **Kontrollnimekirjad** kaardil **Muuda**, et muuta või kustutada kontrollnimekirja punkte algses arutelus, hääletuses või kommentaaris. Nupp **Muuda** kuvatakse ainult siis, kui sul on õigus seda postitust muuta.
- **Muudatuste ajalugu:** kuna kontrollnimekirja olekud asuvad postituse sisus, salvestatakse punkti tehtuks märkimine, kõrvale jätmine, muutmine või kustutamine postituse muudatuste ajalukku.

Kontrollnimekirjad kanduvad edasi ka e-posti teavitustesse (`☐`, `☑`, `⊘`), vestlusintegratsioonidesse ja Markdown-eksportidesse.

<!-- translation-section: intended-limits -->

## Kavandatud piirangud

Kontrollnimekirjad on taotluslikult lihtsad, et Loomio keskenduks arutelule ja otsustamisele ega muutuks projektijuhtimissüsteemiks.

- Puuduvad kuupäevavalijad, kohandatud meeldetuletuste ajakavad, prioriteedid, sõltuvused, Kanbani tahvlid ja korduvate ülesannete töövood.
- Kontrollnimekirjad sobivad kõige paremini lühikeste konkreetsete järeltegevuste loendite jaoks, mis on seotud mõne lõime või otsusega.
- Kui sinu meeskond vajab projektide või sprintide jälgimist, hoia otsus ja üldine järeldus Loomios ning lisa link oma eraldiseisvale projektijuhtimistööriistale. Vaata jaotist [Integratsioonid](/en/user_manual/integrations), et näha, kuidas Loomio teiste tööriistadega koos töötab.
