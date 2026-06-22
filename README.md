# win11-taskbar-top

Move the **Windows 11 taskbar to the top** of the screen — for free, no paid apps.

> 🇵🇱 Polska wersja poniżej · 🇬🇧 English first.

---

## 🇬🇧 English

### Why this exists

Windows 10 let you drag the taskbar to any screen edge. **Windows 11 removed
this.** On modern builds (22H2 – 24H2) the taskbar is a rewritten XAML
component that only renders at the bottom. The old registry trick
(`StuckRects3`, byte at offset `0x0C`) **no longer works on 24H2** — it just
breaks the taskbar's layout.

Paid tools (Start11, StartAllBack) and free ones achieve a top taskbar by
**injecting a DLL and hooking the shell**, not by editing the registry. This
repo does **not** reinvent that. Instead it wraps the free, open-source
[**Windhawk**](https://windhawk.net) engine and its
[**Taskbar on top for Windows 11**](https://windhawk.net/mods/taskbar-on-top)
mod, which is the only reliable free way to do this on 24H2.

### Requirements

- Windows 11, version **22H2 or newer** (22621+; tested target: 24H2 / 26100)
- [winget](https://learn.microsoft.com/windows/package-manager/winget/) (App Installer)
- Administrator rights (the script self-elevates)

### Usage

```powershell
git clone https://github.com/mnl187/win11-taskbar-top.git
cd win11-taskbar-top
.\Install-TaskbarTop.ps1
```

The script silently installs Windhawk via winget and opens it on the mod page.
**Click _Install_ once** on the "Taskbar on top for Windows 11" mod — the
taskbar jumps to the top within seconds. No reboot needed.

> ℹ️ One manual click is required because Windhawk has no command-line mod
> installer ([issue #154](https://github.com/ramensoftware/windhawk/issues/154))
> and compiles mods locally.

### Revert

```powershell
.\Uninstall-TaskbarTop.ps1                 # opens Windhawk to disable the mod
.\Uninstall-TaskbarTop.ps1 -RemoveWindhawk # also uninstalls Windhawk
```

Disabling the mod returns the taskbar to the bottom instantly.

### Known limitations

- The mod does **not** support taskbar auto-hide.
- Mods are compiled by Windhawk, so the first install needs the one click above.
- A future Windows or Windhawk update could temporarily break the mod until the
  mod author updates it.

### Credits & license

Built on the work of [Windhawk / Ramen Software](https://ramensoftware.com).
This repo is just an installer wrapper. Licensed under the [MIT License](LICENSE).

---

## 🇵🇱 Polski

### Po co to jest

Windows 10 pozwalał przeciągnąć pasek zadań na dowolną krawędź ekranu.
**Windows 11 to usunął.** Na nowych buildach (22H2 – 24H2) pasek to przepisany
komponent XAML, który renderuje się tylko na dole. Stary trik z rejestrem
(`StuckRects3`, bajt na offsecie `0x0C`) **nie działa na 24H2** — psuje tylko
układ paska.

Płatne narzędzia (Start11, StartAllBack) i darmowe osiągają pasek na górze przez
**wstrzykiwanie DLL i hookowanie powłoki**, a nie edycję rejestru. To repo tego
**nie** wymyśla od nowa — opakowuje darmowy, open-source silnik
[**Windhawk**](https://windhawk.net) i jego mod
[**Taskbar on top for Windows 11**](https://windhawk.net/mods/taskbar-on-top),
który jest jedynym pewnym darmowym sposobem na 24H2.

### Wymagania

- Windows 11, wersja **22H2 lub nowsza** (22621+; cel testowy: 24H2 / 26100)
- [winget](https://learn.microsoft.com/windows/package-manager/winget/) (App Installer)
- Uprawnienia administratora (skrypt sam prosi o elewację)

### Użycie

```powershell
git clone https://github.com/mnl187/win11-taskbar-top.git
cd win11-taskbar-top
.\Install-TaskbarTop.ps1
```

Skrypt cicho instaluje Windhawk przez winget i otwiera go na stronie moda.
**Kliknij raz _Install_** przy modzie „Taskbar on top for Windows 11" — pasek
przeskoczy na górę w kilka sekund. Bez restartu.

> ℹ️ Jedno ręczne kliknięcie jest konieczne, bo Windhawk nie ma instalatora
> modów z linii poleceń
> ([issue #154](https://github.com/ramensoftware/windhawk/issues/154)) i
> kompiluje mody lokalnie.

### Cofnięcie

```powershell
.\Uninstall-TaskbarTop.ps1                 # otwiera Windhawk, by wyłączyć mod
.\Uninstall-TaskbarTop.ps1 -RemoveWindhawk # dodatkowo odinstalowuje Windhawk
```

Wyłączenie moda natychmiast przywraca pasek na dół.

### Znane ograniczenia

- Mod **nie** obsługuje auto-ukrywania paska.
- Mody są kompilowane przez Windhawk, więc pierwsza instalacja wymaga jednego
  kliknięcia powyżej.
- Aktualizacja Windows lub Windhawk może chwilowo zepsuć mod, dopóki autor go
  nie zaktualizuje.

### Podziękowania i licencja

Zbudowane na pracy [Windhawk / Ramen Software](https://ramensoftware.com).
To repo jest tylko nakładką-instalatorem. Licencja: [MIT](LICENSE).
