# Blok9

Jogo de encaixar blocos num tabuleiro 9×9. Complete linhas, colunas ou quadrados 3×3 para limpar e somar pontos. Corações (ganhos com pontos) pagam Desfazer e Dica. Disponível em 9 idiomas: pt, en, es, fr, de, it, ja, ko, zh.

## Estrutura
- `index.html` — o jogo inteiro (HTML/CSS/JS), também usado como PWA.
- `ios/` — projeto iOS (Capacitor 8) com plugin nativo de Game Center em `ios/App/App/AppDelegate.swift`.
- `capacitor.config.json` — app id `com.itowers.blok9`, nome Blok9.

## Rodar no iPhone (Mac com Xcode)
```bash
npm install
npm run ios        # copia o jogo para www/, sincroniza e abre o Xcode
```
No Xcode: selecione o time em **Signing & Capabilities** e rode no aparelho.
A capability **Game Center** já vem configurada (`App/App.entitlements`).

## Game Center
- Ranking (leaderboard) com ID **`blok9_best`**, tipo *Classic*, *High score*, formato inteiro.
- O jogo faz login ao abrir, envia o recorde no fim de cada partida e mostra o ranking pelo botão de pódio no topo (só aparece no app nativo).

## Publicar na App Store
1. App Store Connect → **Apps → +** → bundle ID `com.itowers.blok9`, nome **Blok9**.
2. Em **Services → Game Center → Leaderboards**, crie o ranking `blok9_best`.
3. No Xcode: **Product → Archive → Distribute App → App Store Connect**.
4. Teste pelo TestFlight, preencha descrição, capturas e privacidade, e envie para revisão.
