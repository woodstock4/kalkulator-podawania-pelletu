# 🔥 Kalkulator Podawania Pelletu (Estyma / Plum / Tech)

Interaktywny kalkulator online do precyzyjnego doboru czasów podawania i przerwy dla palników pelletowych, obsługujący zarówno sterowniki ze **stałym okresem cyklu** (np. Kostrzewa / Estyma Platinum Bio — cykl 20 s), jak i regulatory ze **stałym czasem przerwy** (np. Plum ecoMAX, Tech, Pello).

---

## ✨ Główne funkcje

- **Dwa tryby pracy sterownika:**
  - **Stały okres cyklu $T_{\text{cykl}} = 20\text{ s}$ (3 cykle/min):** dedykowany dla sterowników Kostrzewa / Estyma / Platinum Bio — rozbija pełny okres cyklu na czas podawania oraz wynikowy czas przerwy.
  - **Zadany czas przerwy ($t_{\text{przerwy}}$):** dedykowany dla sterowników ze stałym postojem podajnika (Plum, Tech, Pello) — wylicza wymagany czas podawania oraz wynikowy całkowity okres cyklu.
- **Obsługa ograniczenia modulacji mocy ($20\% - 100\%$):** wylicza jednocześnie nastawę bazową `MAX (100%)` do wpisania w menu serwisowym oraz rzeczywiste czasy pracy i dawkę paliwa po zmodulowaniu mocy.
- **Moduł przeważania podajnika:** przelicza masę próbki ($\text{g}$) i czas testu ($\text{min}$) bezpośrednio na wydajność podajnika ($\text{kg/h}$) z dokładnością do $0{,}001\text{ kg/h}$.
- **Diagnostyka dawki:** pokazuje wypełnienie cyklu ($%$), masę pojedynczej dawki na cykl ($\text{g}$), zużycie godzinowe ($\text{kg/h}$), dobowe ($\text{kg/24 h}$) oraz moc maksymalną podajnika ($\text{kW}$).
- **Ciemny i jasny motyw (Dark / Light Mode)** oraz automatyczne zapamiętywanie ostatnich ustawień w pamięci przeglądarki (`localStorage`).

---
## Szybki start

### 1. Kalkulator w przeglądarce (`index.html`)
Wystarczy otworzyć plik `index.html` dwuklikiem w dowolnej przeglądarce (działa też offline na telefonie i komputerze).

lub link https://woodstock4.github.io/kalkulator-podawania-pelletu/

---

## 📐 Model matematyczny i wzory

### 1. Wydajność podajnika z próby ważania
$$\dot{m}_{\text{pod}} = \frac{m_{\text{próbki}}}{1000} \cdot \frac{60}{t_{\text{testu}}} \quad [\text{kg/h}]$$

### 2. Wymagany strumień masy paliwa dla mocy nominalnej ($100\%$)
$$\dot{m}_{\text{wym}} = \frac{P_{\text{nom}}}{W_u \cdot \eta} \quad [\text{kg/h}]$$
gdzie:
- $P_{\text{nom}}$ — moc nominalna kotła $[\text{kW}]$,
- $W_u$ — wartość opałowa (kaloryczność) pelletu $[\text{kWh/kg}]$,
- $\eta$ — sprawność cieplna kotła $[-]$.

### 3. Współczynnik wypełnienia cyklu ($D$)
Dla mocy nominalnej ($100\%$):
$$D_{\text{max}} = \frac{\dot{m}_{\text{wym}}}{\dot{m}_{\text{pod}}}$$

Po uwzględnieniu ograniczenia modulacji $M \in [0{,}20;\, 1{,}00]$:
$$D_{\text{mod}} = D_{\text{max}} \cdot M$$

### 4. Wyznaczanie czasu podawania ($t_{\text{pod}}$) i przerwy ($t_{\text{przerwa}}$)

* **Tryb A — Stały okres cyklu ($T_{\text{cykl}} = 20\text{ s}$):**
  $$t_{\text{pod}} = D \cdot T_{\text{cykl}}, \qquad t_{\text{przerwa}} = T_{\text{cykl}} - t_{\text{pod}}$$

* **Tryb B — Stały czas przerwy ($t_{\text{przerwa}}$):**
  $$t_{\text{pod}} = t_{\text{przerwa}} \cdot \frac{D}{1 - D}, \qquad T_{\text{cykl}} = t_{\text{pod}} + t_{\text{przerwa}}$$

### 5. Masa pojedynczej dawki na cykl
$$m_{\text{dawka}} = t_{\text{pod}} \cdot \frac{\dot{m}_{\text{pod}} \cdot 1000}{3600} \quad [\text{g}]$$

---

## 🚀 Uruchomienie na GitHub Pages

Projekt składa się z pojedynczego, samodzielnego pliku `index.html` bez zewnętrznych bibliotek:
1. Wgraj zawartość repozytorium na GitHub.
2. Przejdź do **Settings → Pages**.
3. W sekcji **Branch** wybierz `main` i kliknij **Save**.

---

## 📄 Licencja

Projekt udostępniany na warunkach licencji **MIT** — szczegóły w pliku [`LICENSE`](./LICENSE).
