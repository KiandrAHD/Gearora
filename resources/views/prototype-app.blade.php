<!DOCTYPE html>
<html lang="id" class="scroll-smooth">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta name="csrf-token" content="{{ csrf_token() }}" />
  @if(config('session.secure'))
  <script>if (location.protocol === 'http:' && location.hostname !== '127.0.0.1' && location.hostname !== 'localhost') { location.replace('https:' + location.href.substring(5)); }</script>
  @endif
  <title>GEARORA — Gear Up. Explore More.</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Manrope:wght@500;600;700;800&family=Newsreader:opsz,wght@6..72,400;6..72,450;6..72,500&family=Plus+Jakarta+Sans:wght@600;700;800&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: {
            display: ['"Plus Jakarta Sans"', 'sans-serif'],
            serif: ['"Newsreader"', 'Georgia', 'serif'],
            sans: ['"Inter"', 'sans-serif'],
            mono: ['"JetBrains Mono"', 'monospace'],
          },
          colors: {
            canvas: '#F8F6EE',
            forest: {
              DEFAULT: '#2E3A2F',
              deep: '#222B23',
              soft: '#ECEFE9',
            },
            sage: {
              DEFAULT: '#6B7F5B',
              soft: '#EEF2EB',
            },
            ink: '#2E3A2F',
            trail: {
              DEFAULT: '#C96F4F',
              soft: '#F9ECE7',
            },
            sand: {
              DEFAULT: '#EFECE1',
              line: '#D9C9B2',
            }
          }
        }
      }
    }
  </script>
  <style>
    body {
      background-color: #F8F6EE;
      color: #2E3A2F;
      font-family: 'Manrope', 'Inter', sans-serif;
      overflow-x: hidden;
      font-variant-numeric: tabular-nums;
    }

    /* GEARORA Topographic Pattern Overlay (Subtle Earthy Minimal) */
    .topo-bg {
      background-color: #F4EFE4;
      background-image:
        radial-gradient(46rem 34rem at 12% 18%, rgba(107, 127, 91, 0.22), transparent 70%),
        radial-gradient(42rem 32rem at 88% 26%, rgba(201, 111, 79, 0.16), transparent 70%),
        radial-gradient(48rem 36rem at 22% 62%, rgba(217, 201, 178, 0.55), transparent 72%),
        radial-gradient(44rem 34rem at 82% 78%, rgba(46, 58, 47, 0.14), transparent 72%),
        url("data:image/svg+xml,%3Csvg width='420' height='420' viewBox='0 0 420 420' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M0 95 Q 105 55 210 105 T 420 85 M0 195 Q 125 145 250 205 T 420 180 M0 295 Q 95 250 220 295 T 420 275 M0 385 Q 130 345 260 390 T 420 370 M75 0 Q 125 145 65 290 T 105 420 M300 0 Q 245 135 325 275 T 285 420' fill='none' stroke='%236B7F5B' stroke-width='1.15' stroke-opacity='0.13'/%3E%3C/svg%3E");
      background-attachment: scroll;
    }
    .topo-bg-light {
      background-image: url("data:image/svg+xml,%3Csvg width='400' height='400' viewBox='0 0 400 400' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M0 120 Q 100 80 200 130 T 400 110 M0 220 Q 120 170 240 230 T 400 200 M0 320 Q 90 270 210 310 T 400 290 M60 0 Q 110 140 50 280 T 90 400 M280 0 Q 230 130 310 260 T 270 400' fill='none' stroke='%23F8F6EE' stroke-width='1.1' stroke-opacity='0.07'/%3E%3C/svg%3E");
    }

    /* Unslop Quiet Surfaces */
    .apple-glass-hero {
      background: rgba(248, 246, 238, 0.94);
      backdrop-filter: blur(16px);
      -webkit-backdrop-filter: blur(16px);
      border: 1px solid #D9C9B2;
      box-shadow: 0 2px 8px rgba(46, 58, 47, 0.06);
    }
    .apple-glass-scrolled {
      background: rgba(248, 246, 238, 0.96);
      backdrop-filter: blur(16px);
      -webkit-backdrop-filter: blur(16px);
      border: 1px solid #D9C9B2;
      box-shadow: 0 2px 10px rgba(46, 58, 47, 0.06);
    }
    .apple-glass-dark {
      background: rgba(34, 43, 35, 0.92);
      backdrop-filter: blur(16px);
      -webkit-backdrop-filter: blur(16px);
      border: 1px solid rgba(217, 201, 178, 0.25);
      box-shadow: 0 12px 32px rgba(20, 26, 21, 0.35);
    }
    .apple-pill-active-hero,
    .apple-pill-active-light {
      background: #2E3A2F;
      color: #F8F6EE;
      transition: background-color 150ms cubic-bezier(0.22, 1, 0.36, 1), color 150ms cubic-bezier(0.22, 1, 0.36, 1);
    }

    /* Earthy Minimal Unslop Card (16px outer radius, 1px hairline border, no hover lift/scale) */
    .gear-crate-card {
      position: relative;
      border-radius: 24px;
    }
    .gear-crate-card:hover {
      border-color: #6B7F5B;
    }
    .corner-marks {
      position: relative;
    }

    /* Expedition Boarding Pass Perforation Notches */
    .pass-notch-left, .pass-notch-right {
      position: absolute;
      width: 24px;
      height: 24px;
      background-color: #F8F6EE;
      border-radius: 9999px;
      border: 1px solid #D9C9B2;
      top: 50%;
      transform: translateY(-50%);
    }
    .pass-notch-left { left: -13px; }
    .pass-notch-right { right: -13px; }

    .tabular-nums { font-variant-numeric: tabular-nums; }
    ::-webkit-scrollbar { width: 8px; height: 8px; }
    ::-webkit-scrollbar-track { background: #F8F6EE; }
    ::-webkit-scrollbar-thumb { background: #D9C9B2; border-radius: 999px; }

    /* =================================================================== */
    /* GLASSY DASHBOARD SPATIAL WORKSPACE (EARTHY MINIMAL HARMONIZED)      */
    /* =================================================================== */
    .gd-app {
      --gd-ink: #2E3A2F;
      --gd-muted: #566654;
      --gd-line: rgb(46 58 47 / 14%);
      --gd-grid: rgb(46 58 47 / 16%);
      --gd-rim: rgb(217 201 178 / 68%);
      --gd-edge-light: rgb(255 255 252 / 86%);
      --gd-edge-shade: rgb(46 58 47 / 16%);
      --gd-gloss: rgb(255 254 248 / 48%);
      --gd-frame: rgb(248 246 238 / 38%);
      --gd-rail: rgb(242 238 225 / 62%);
      --gd-card: rgb(252 251 246 / 62%);
      --gd-card-light: rgb(255 255 252 / 44%);
      --gd-raised: rgb(255 255 252 / 88%);
      --gd-inner: rgb(248 246 238 / 55%);
      --gd-surface: #F8F6EE;
      --gd-track: rgb(46 58 47 / 13%);
      --gd-primary: #2E3A2F;
      --gd-primary-ink: #F8F6EE;
      --gd-pick: #FFFFFF;
      --gd-pick-ink: #2E3A2F;
      --gd-coral: #C96F4F;
      --gd-teal: #6B7F5B;
      --gd-ochre: #9A6B2F;
      --gd-graph-ink: #2E3A2F;
      --gd-focus: #6B7F5B;
      --gd-dark-shadow: 30 38 31;
      inline-size: 100%;
      min-inline-size: 0;
      flex: 1 1 100%;
      position: relative;
      isolation: isolate;
      min-block-size: 100svh;
      background: #8B947E;
      color: var(--gd-ink);
      color-scheme: light;
      font-family: "Manrope", system-ui, sans-serif;
      font-size: 13px;
      font-weight: 550;
      font-variant-numeric: tabular-nums;
      padding-bottom: 68px;
    }
    .gd-app[data-theme="dark"] {
      --gd-ink: #F8F6EE;
      --gd-muted: #D9C9B2;
      --gd-line: rgb(217 201 178 / 18%);
      --gd-grid: rgb(217 201 178 / 18%);
      --gd-rim: rgb(217 201 178 / 30%);
      --gd-edge-light: rgb(248 246 238 / 42%);
      --gd-edge-shade: rgb(12 16 13 / 34%);
      --gd-gloss: rgb(248 246 238 / 12%);
      --gd-frame: rgb(32 41 33 / 58%);
      --gd-rail: rgb(35 45 36 / 65%);
      --gd-card: rgb(39 50 40 / 60%);
      --gd-card-light: rgb(107 127 91 / 24%);
      --gd-raised: rgb(56 70 57 / 84%);
      --gd-inner: rgb(46 58 47 / 54%);
      --gd-surface: #232C24;
      --gd-track: rgb(217 201 178 / 16%);
      --gd-primary: #D9C9B2;
      --gd-primary-ink: #222B23;
      --gd-pick: #F8F6EE;
      --gd-pick-ink: #222B23;
      --gd-coral: #E08868;
      --gd-teal: #93AA82;
      --gd-ochre: #E4B869;
      --gd-graph-ink: #F8F6EE;
      --gd-focus: #D9C9B2;
      --gd-dark-shadow: 10 14 11;
      background: #1E261F;
      color-scheme: dark;
    }
    .gd-app *, .gd-app *::before, .gd-app *::after { box-sizing: border-box; }
    .gd-app :where(button, input, select, textarea) { color: inherit; font: inherit; }
    .gd-app :where(button, a, input, select, textarea):focus-visible { outline: 2px solid var(--gd-focus); outline-offset: 3px; }
    .gd-app a { color: inherit; text-decoration: none; }
    .gd-app button { cursor: pointer; }
    .gd-app :where(h1, h2, h3, p, figure) { margin: 0; }
    .gd-app svg { flex: none; }
    .gd-sr { position: absolute; inline-size: 1px; block-size: 1px; overflow: hidden; clip-path: inset(50%); white-space: nowrap; }
    .gd-background, .gd-app::before {
      position: fixed;
      z-index: -2;
      inset: 0;
      inline-size: 100%;
      block-size: 100%;
      pointer-events: none;
    }
    .gd-background {
      object-fit: cover;
      object-position: center 60%;
      filter: sepia(.22) saturate(.78) brightness(.86);
    }
    .gd-app::before {
      content: "";
      z-index: -1;
      background: linear-gradient(116deg, rgb(73 48 37 / 35%), transparent 43%, rgb(162 101 63 / 24%) 76%, transparent 100%),
        linear-gradient(0deg, rgb(53 33 25 / 34%), transparent 58%);
    }
    .gd-app[data-theme="dark"] .gd-background { filter: sepia(.15) saturate(.75) brightness(.61); }
    .gd-surround {
      inline-size: min(calc(100% - 88px), 1440px);
      margin-inline: auto;
      padding-block: 18px 16px;
    }
    .gd-top, .gd-dock {
      border: 1px solid var(--gd-rim);
      background: linear-gradient(165deg, var(--gd-gloss), transparent 32% 73%, var(--gd-gloss)), var(--gd-rail);
      box-shadow: inset 1px 1px 1px var(--gd-edge-light), inset -1px -1px 1px var(--gd-edge-shade),
        inset 0 -2px 5px var(--gd-gloss), 0 7px 20px rgb(var(--gd-dark-shadow) / 17%);
      backdrop-filter: blur(15px) saturate(1.35);
      -webkit-backdrop-filter: blur(15px) saturate(1.35);
    }
    .gd-top {
      display: grid;
      grid-template-columns: minmax(0, 1fr) minmax(260px, 460px) minmax(0, 1fr);
      align-items: center;
      gap: 12px;
      min-block-size: 62px;
      border-radius: 999px;
      padding: 6px 10px 6px 14px;
    }
    .gd-brand { display: flex; align-items: center; gap: 10px; min-inline-size: 0; padding-inline-start: 3px; }
    .gd-logo {
      inline-size: 36px; block-size: 36px; display: grid; place-items: center;
      border-radius: 50%; background: var(--gd-pick); color: var(--gd-pick-ink);
      box-shadow: inset 0 0 0 1px var(--gd-gloss), 0 2px 7px rgb(var(--gd-dark-shadow) / 12%);
      overflow: hidden;
    }
    .gd-logo svg { width: 22px; height: 22px; }
    .gd-brand strong { display: block; font-size: 12.5px; letter-spacing: .16em; line-height: 1.1; font-weight: 850; }
    .gd-brand small { display: block; margin-block-start: 3px; font-size: 11px; color: var(--gd-muted); }
    .gd-ask {
      position: relative;
      display: flex;
      align-items: center;
      gap: 10px;
      min-block-size: 44px;
      max-inline-size: 100%;
      border: 1px solid var(--gd-line);
      border-radius: 999px;
      background: var(--gd-inner);
      box-shadow: inset 0 1px 0 var(--gd-gloss);
      padding: 4px 14px 4px 10px;
      text-align: start;
    }
    .gd-ask:hover, .gd-icon-button:hover { background: var(--gd-raised); }
    .gd-orb {
      flex: none;
      inline-size: 25px;
      block-size: 25px;
      border-radius: 50%;
      background:
        radial-gradient(ellipse at 32% 24%, #faf7fe 5%, #72ecf1 25%, transparent 58%),
        radial-gradient(ellipse at 67% 54%, #e1b7f9, #815add 55%, #353467 79%);
      box-shadow: inset 0 0 0 .75px rgb(246 245 255 / 75%), inset 0 -2px 5px #604db4, 0 0 0 3px rgb(91 70 115 / 13%), 0 2px 8px rgb(71 46 113 / 35%);
    }
    .gd-prompt {
      overflow: hidden; white-space: nowrap; text-overflow: ellipsis;
      font-size: 12.5px; font-weight: 750;
      animation: gd-prompt-in .54s steps(28, end) both;
    }
    @keyframes gd-prompt-in { from { clip-path: inset(0 100% 0 0); } }
    .gd-ask-search { margin-inline-start: auto; width: 15px; height: 15px; color: var(--gd-muted); }
    .gd-top-actions { display: flex; justify-content: flex-end; align-items: center; gap: 6px; }
    .gd-icon-button {
      position: relative; min-inline-size: 44px; min-block-size: 44px; display: inline-grid; place-items: center;
      border-radius: 999px; border: 1px solid var(--gd-line); padding: 0; background: var(--gd-inner);
    }
    .gd-icon-button svg { width: 17px; height: 17px; stroke-width: 1.75; }
    .gd-notices { background: var(--gd-raised); }
    .gd-notices i {
      position: absolute; block-size: 7px; inline-size: 7px; inset: 9px 9px auto auto; border-radius: 50%;
      background: var(--gd-coral); box-shadow: 0 0 0 2px var(--gd-surface);
    }

    .gd-stage-wrap { position: relative; margin-block: 12px 0; }
    .gd-stage {
      color: var(--gd-ink);
      border: 1px solid var(--gd-rim);
      border-radius: 34px;
      background:
        linear-gradient(148deg, var(--gd-gloss), transparent 19% 77%, color-mix(in srgb, var(--gd-gloss) 48%, transparent)),
        var(--gd-frame);
      box-shadow: inset 1px 1px 1px var(--gd-edge-light), inset -1px -1px 1px var(--gd-edge-shade),
        inset 0 0 7px var(--gd-gloss),
        0 1px 3px rgb(var(--gd-dark-shadow) / 17%), 0 22px 72px rgb(var(--gd-dark-shadow) / 22%);
      backdrop-filter: blur(var(--gd-panel-frost, 14px)) saturate(1.24);
      -webkit-backdrop-filter: blur(var(--gd-panel-frost, 14px)) saturate(1.24);
    }
    .gd-stage-scroll {
      min-block-size: 640px;
      block-size: auto;
      overflow: visible;
      border-radius: inherit;
      padding: clamp(20px, 2.2vw, 32px) clamp(24px, 2.8vw, 40px) 34px;
    }
    .gd-menu-strip {
      display: flex;
      align-items: center;
      gap: 5px;
      overflow-x: auto;
      padding: 5px;
      margin-bottom: 18px;
      border-radius: 999px;
      border: 1px solid var(--gd-rim);
      background: var(--gd-inner);
      box-shadow: inset 0 1px 0 var(--gd-gloss);
      scrollbar-width: none;
    }
    .gd-menu-strip::-webkit-scrollbar { display: none; }
    .gd-menu-strip button {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      min-block-size: 35px;
      padding: 0 13px;
      border-radius: 999px;
      border: 0;
      background: transparent;
      font-size: 11.5px;
      font-weight: 780;
      white-space: nowrap;
      transition: background .18s ease, color .18s ease;
    }
    .gd-menu-strip button[aria-current="page"] {
      background: var(--gd-pick);
      color: var(--gd-pick-ink);
      box-shadow: inset 0 1px 0 white, 0 2px 7px rgb(var(--gd-dark-shadow) / 16%);
    }
    .gd-menu-strip button:not([aria-current="page"]):hover {
      background: var(--gd-raised);
    }
    .gd-menu-strip button svg { width: 14px; height: 14px; stroke-width: 1.9; }

    .gd-view-head {
      display: flex; align-items: flex-end; justify-content: space-between; gap: 12px 22px;
      margin-block-end: 18px;
    }
    .gd-view-head h1 {
      font-size: clamp(26px, 2.75vw, 38px);
      font-weight: 800;
      line-height: 1.06;
      letter-spacing: -.048em;
    }
    .gd-view-head p { color: var(--gd-muted); font-size: 13px; margin-block-start: 6px; }
    .gd-view-actions { display: flex; align-items: center; flex-wrap: wrap; justify-content: flex-end; gap: 7px; }
    .gd-period {
      display: inline-flex; align-items: center; padding: 3px; border-radius: 999px;
      border: 1px solid var(--gd-rim); background: var(--gd-inner);
      box-shadow: inset 0 1px 0 var(--gd-gloss);
    }
    .gd-period button {
      min-block-size: 36px; min-inline-size: 62px; border: 0; border-radius: 999px; background: transparent;
      padding: 0 12px; font-size: 11.5px; font-weight: 760; white-space: nowrap;
    }
    .gd-period button[aria-pressed="true"] { background: var(--gd-primary); color: var(--gd-primary-ink); }
    .gd-period button[aria-pressed="false"]:hover { background: var(--gd-inner); }

    .gd-primary, .gd-secondary {
      display: inline-flex; justify-content: center; align-items: center; gap: 7px;
      min-block-size: 39px; padding: 7px 14px;
      font-size: 12px; font-weight: 790; line-height: 1.2; border-radius: 999px;
      border: 1px solid transparent;
    }
    .gd-primary { background: var(--gd-primary); color: var(--gd-primary-ink); }
    .gd-secondary { background: var(--gd-raised); border-color: var(--gd-rim); color: var(--gd-ink); }
    .gd-primary:hover { filter: brightness(1.17); }
    .gd-secondary:hover { background: var(--gd-surface); }
    .gd-primary svg, .gd-secondary svg { width: 14px; height: 14px; }
    .gd-export { white-space: nowrap; }
    .gd-content { min-inline-size: 0; }
    .gd-analytics, .gd-command-grid, .gd-command-side, .gd-summary, .gd-metric-grid, .gd-analytics-grid { display: grid; gap: 14px; }
    .gd-command-grid { grid-template-columns: minmax(0, 1.08fr) minmax(0, 1.02fr) minmax(0, 1fr); align-items: stretch; }
    .gd-command-side { grid-column: 1; align-content: start; }
    .gd-command-grid > .gd-activity { grid-column: 2 / -1; }
    .gd-summary { grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 8px; padding: 7px; }
    .gd-analytics-grid { grid-template-columns: minmax(0, 1.6fr) minmax(0, 1fr); }
    .gd-metric-grid { grid-template-columns: repeat(4, minmax(0, 1fr)); }

    .gd-panel, .gd-metric, .gd-summary {
      min-inline-size: 0;
      border: 1px solid var(--gd-rim);
      border-radius: 22px;
      background: linear-gradient(144deg, var(--gd-card-light), transparent 66%), var(--gd-card);
      box-shadow: inset 0 1px 1px var(--gd-edge-light), inset 0 -1px 1px var(--gd-edge-shade), 0 6px 18px rgb(var(--gd-dark-shadow) / 9%);
    }
    .gd-summary { border-radius: 22px; background: var(--gd-inner); }
    .gd-summary .gd-metric { border-radius: 16px; }
    .gd-panel { padding: 18px 20px; }
    .gd-panel-head {
      display: flex; flex-wrap: wrap; justify-content: space-between; align-items: flex-start;
      gap: 8px 14px; margin-block-end: 14px;
    }
    .gd-panel-head h2 { font-size: 15.5px; font-weight: 820; letter-spacing: -.024em; }
    .gd-panel-head p { font-size: 12px; color: var(--gd-muted); margin-block-start: 3px; }
    .gd-metric { display: flex; flex-direction: column; justify-content: space-between; min-block-size: 118px; padding: 13px 14px; }
    .gd-metric[data-tone="teal"] {
      --gd-coral: #ffc8b8;
      --gd-teal: #b8f1dd;
      --gd-muted: #e4f5ef;
      color: #fff;
      border-color: rgb(196 248 231 / 55%);
      background: radial-gradient(ellipse at 5% -20%, #3a9381, transparent 68%), linear-gradient(145deg, #1e7461, #08443a);
      box-shadow: inset 0 1px 2px rgb(214 252 240 / 45%), 0 6px 14px rgb(19 78 64 / 17%);
    }
    .gd-metric-head { display: flex; justify-content: space-between; align-items: center; gap: 6px; min-inline-size: 0; font-size: 12px; font-weight: 760; }
    .gd-metric-icon, .gd-list-icon {
      display: grid; place-items: center; flex: none; color: inherit;
      inline-size: 30px; block-size: 30px; border-radius: 10px;
      background: var(--gd-inner); box-shadow: inset 0 1px 0 var(--gd-gloss);
    }
    .gd-metric-icon svg, .gd-list-icon svg { width: 15px; height: 15px; }
    .gd-metric[data-tone="teal"] .gd-metric-icon { background: rgb(235 255 247 / 16%); }
    .gd-metric-value { display: block; font-size: clamp(18px, 1.75vw, 25px); line-height: 1.1; margin-block: 5px 7px; letter-spacing: -.042em; font-weight: 820; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .gd-summary .gd-metric-value { font-size: clamp(17px, 1.55vw, 22px); }
    .gd-metric-caption, .gd-balance-change { display: flex; flex-wrap: wrap; align-items: center; gap: 5px; color: var(--gd-muted); font-size: 11px; font-weight: 680; }
    .gd-delta {
      display: inline-flex; align-items: center; gap: 2px; color: var(--gd-teal); font-weight: 850;
      border-radius: 6px; padding: 2px 6px;
      background: color-mix(in srgb, var(--gd-teal) 12%, transparent);
    }
    .gd-delta[data-attention="true"] { color: var(--gd-coral); background: color-mix(in srgb, var(--gd-coral) 11%, transparent); }
    .gd-delta svg { width: 11px; height: 11px; stroke-width: 2.4; }

    .gd-balance .gd-panel-head { align-items: center; margin-block-end: 10px; }
    .gd-unit { border-radius: 6px; padding: 4px 7px; background: var(--gd-raised); font-size: 10.5px; font-weight: 820; }
    .gd-balance-number { font-size: clamp(23px, 2.35vw, 35px); font-weight: 830; letter-spacing: -.052em; line-height: 1.06; white-space: nowrap; }
    .gd-balance-change { margin-block-start: 7px; }
    .gd-balance-actions { display: grid; grid-template-columns: 1fr 1fr; gap: 7px; margin-block: 14px 13px; }
    .gd-streams { display: flex; border-radius: 13px; background: var(--gd-inner); padding: 10px 4px; }
    .gd-streams div { flex: 1; min-inline-size: 0; padding: 0 9px; }
    .gd-streams div + div { border-inline-start: 1px solid var(--gd-line); }
    .gd-streams span, .gd-streams strong { display: block; }
    .gd-streams span { font-size: 10.5px; color: var(--gd-muted); }
    .gd-streams strong { font-size: 12px; font-weight: 820; margin-block-start: 4px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .gd-capacity .gd-panel-head, .gd-approvals .gd-panel-head { margin-block-end: 10px; }
    .gd-capacity-track, .gd-mix-track { display: block; height: 8px; border-radius: 999px; overflow: hidden; background: var(--gd-track); }
    .gd-capacity-track .gd-fill { display: block; block-size: 100%; border-radius: inherit; background: var(--gd-teal); transform-origin: left center; }
    .gd-capacity-label { display: flex; justify-content: space-between; flex-wrap: wrap; gap: 4px; color: var(--gd-muted); font-size: 11px; margin-top: 8px; }
    .gd-capacity-label strong { color: var(--gd-ink); }
    .gd-approval-content { display: flex; align-items: center; gap: 10px; min-inline-size: 0; }
    .gd-approval-content .gd-list-icon { inline-size: 38px; block-size: 38px; color: var(--gd-teal); background: color-mix(in srgb, var(--gd-teal) 12%, var(--gd-inner)); }
    .gd-approval-content div { flex: 1; min-inline-size: 0; }
    .gd-approval-content strong, .gd-approval-content small { display: block; }
    .gd-approval-content strong { font-size: 12.5px; font-weight: 810; }
    .gd-approval-content small { margin-top: 4px; font-size: 11px; color: var(--gd-muted); }
    .gd-statement .gd-panel-head { margin-block-end: 8px; }

    .gd-table-tools { display: flex; flex-wrap: wrap; align-items: center; gap: 7px; max-inline-size: 100%; }
    .gd-search, .gd-filter {
      display: inline-flex; align-items: center; gap: 6px; border: 1px solid var(--gd-line); border-radius: 10px;
      background: var(--gd-inner); min-block-size: 36px; padding: 0 10px;
    }
    .gd-search svg, .gd-filter svg { width: 13.5px; height: 13.5px; color: var(--gd-muted); }
    .gd-search input { width: 165px; flex: 1; min-inline-size: 0; border: 0; background: transparent; min-block-size: 34px; }
    .gd-search input::placeholder { color: var(--gd-muted); opacity: 1; }
    .gd-search input, .gd-filter select { font-size: 11.5px; }
    .gd-filter select { border: 0; background: transparent; padding: 5px 0; min-inline-size: 0; }
    .gd-filter select option { color: var(--gd-ink); background: var(--gd-surface); }
    .gd-search:focus-within, .gd-filter:focus-within { outline: 2px solid var(--gd-focus); }
    .gd-app .gd-search input:focus-visible, .gd-app .gd-filter select:focus-visible { outline: none; }
    .gd-table-scroll { max-inline-size: 100%; overflow: auto; scrollbar-width: thin; }
    .gd-table-scroll table { inline-size: 100%; border-spacing: 0; text-align: start; }
    .gd-table-scroll th, .gd-table-scroll td { padding: 10px 11px; text-align: start; }
    .gd-table-scroll th { background: var(--gd-inner); font-size: 11px; color: var(--gd-muted); font-weight: 800; }
    .gd-table-scroll th:first-child { border-radius: 8px 0 0 8px; }
    .gd-table-scroll th:last-child { border-radius: 0 8px 8px 0; }
    .gd-table-scroll td { white-space: nowrap; font-size: 12px; }
    .gd-table-scroll td:first-child { font-weight: 750; }
    .gd-table-scroll tr + tr td { border-top: 1px solid var(--gd-line); }
    .gd-status {
      --gd-status-color: var(--gd-graph-ink);
      display: inline-flex; align-items: center; gap: 5px;
      padding: 4px 8px; border-radius: 999px; font-size: 11px; font-weight: 790;
      background: color-mix(in srgb, var(--gd-status-color) 11%, var(--gd-inner));
      color: var(--gd-status-color); white-space: nowrap;
    }
    .gd-status[data-state="teal"] { --gd-status-color: var(--gd-teal); }
    .gd-status[data-state="coral"] { --gd-status-color: var(--gd-coral); }
    .gd-status[data-state="ochre"] { --gd-status-color: var(--gd-ochre); }
    .gd-status i { inline-size: 5px; block-size: 5px; border-radius: 50%; background: currentColor; }
    .gd-empty { padding: 12px 3px; color: var(--gd-muted); font-size: 12.5px; }

    .gd-app [data-tone="ink"] { --gd-series: var(--gd-graph-ink); }
    .gd-app [data-tone="coral"] { --gd-series: var(--gd-coral); }
    .gd-app [data-tone="teal"] { --gd-series: var(--gd-teal); }
    .gd-app [data-tone="ochre"] { --gd-series: var(--gd-ochre); }
    .gd-legend { display: inline-flex; flex-wrap: wrap; align-items: center; gap: 6px 12px; color: var(--gd-muted); }
    .gd-legend span, .gd-device-list button span:first-child { display: inline-flex; align-items: center; gap: 5px; font-size: 11px; font-weight: 740; }
    .gd-legend i, .gd-device-list button span:first-child i { inline-size: 7px; block-size: 7px; border-radius: 50%; background: var(--gd-series); }
    .gd-stack-meta { display: flex; justify-content: space-between; align-items: center; height: 22px; gap: 4px; }
    .gd-chart-readout { font-size: 11px; font-weight: 830; white-space: nowrap; }
    .gd-stack-plot { display: grid; grid-template-columns: repeat(var(--gd-series-count, 7), minmax(0, 1fr)); gap: 5px; block-size: 194px; margin-top: 6px; }
    .gd-command-chart .gd-stack-plot { block-size: 148px; }
    .gd-stack-column { display: flex; flex-direction: column; align-items: center; min-inline-size: 0; border: 0; border-radius: 8px; background: transparent; padding: 3px 0 0; }
    .gd-stack-column:is(:focus-visible, :hover, [aria-pressed="true"]) { background: var(--gd-inner); }
    .gd-stack-track { display: flex; justify-content: center; align-items: end; flex: 1; inline-size: 100%; border-bottom: 1px solid var(--gd-line); }
    .gd-stack-bar {
      display: flex; flex-direction: column; transform-origin: center bottom;
      inline-size: min(65%, 40px); min-inline-size: 6px; border-radius: 6px 6px 3px 3px; overflow: hidden;
    }
    .gd-stack-bar i { display: block; flex-basis: 0; background: var(--gd-series); min-block-size: 2px; }
    .gd-stack-bar i:first-child { background: repeating-linear-gradient(138deg, var(--gd-series) 0 4px, color-mix(in srgb, var(--gd-series) 76%, white) 4px 6px); }
    .gd-stack-label { font-size: 10px; color: var(--gd-muted); margin-top: 7px; white-space: nowrap; }
    .gd-revenue-main { display: grid; grid-template-columns: 52px minmax(0, 1fr); }
    .gd-chart-y { display: flex; flex-direction: column; justify-content: space-between; padding-block: 0; font-size: 10.5px; color: var(--gd-muted); }
    .gd-line-plot { position: relative; min-inline-size: 0; block-size: 212px; }
    .gd-line-plot svg { display: block; width: 100%; height: 100%; overflow: visible; }
    .gd-grid-line { stroke: var(--gd-grid); stroke-dasharray: 3 4; vector-effect: non-scaling-stroke; }
    .gd-chart-path { fill: none; stroke: var(--gd-series); stroke-width: 2.5; stroke-linecap: round; vector-effect: non-scaling-stroke; }
    .gd-line-cursor { stroke: var(--gd-muted); stroke-dasharray: 2 4; vector-effect: non-scaling-stroke; }
    .gd-chart-zones { position: absolute; inset: 0; display: flex; align-items: stretch; }
    .gd-chart-zones button { flex: 1; min-inline-size: 0; border: 0; background: transparent; padding: 0; border-radius: 2px; }
    .gd-line-tooltip {
      pointer-events: none; position: absolute; top: 6px; left: clamp(80px, var(--gd-tooltip-x, 50%), calc(100% - 80px)); translate: -50% 0;
      display: grid; gap: 2px; min-inline-size: 158px; padding: 8px 10px; background: var(--gd-surface);
      border: 1px solid var(--gd-line); border-radius: 9px; font-size: 11px; box-shadow: 0 4px 10px rgb(var(--gd-dark-shadow) / 15%);
    }
    .gd-line-tooltip span { display: flex; justify-content: space-between; gap: 10px; }
    .gd-chart-axis { display: flex; justify-content: space-between; margin: 9px 0 0 52px; font-size: 10px; color: var(--gd-muted); }
    .gd-device { display: grid; gap: 8px; justify-items: stretch; }
    .gd-device-ring { position: relative; inline-size: min(100%, 154px); aspect-ratio: 1; justify-self: center; }
    .gd-device-ring svg { display: block; inline-size: 100%; block-size: 100%; }
    .gd-device-segment { stroke: var(--gd-series); transition: opacity .2s ease; }
    .gd-device-segment[data-muted="true"] { opacity: .29; }
    .gd-device-total { position: absolute; inset: 0; display: flex; flex-direction: column; justify-content: center; align-items: center; pointer-events: none; }
    .gd-device-total strong { font-size: 22px; line-height: 1.05; letter-spacing: -.05em; font-weight: 850; }
    .gd-device-total > span { font-size: 11px; margin-top: 5px; color: var(--gd-muted); }
    .gd-device-list { display: grid; gap: 3px; }
    .gd-device-list button {
      display: grid; grid-template-columns: 88px minmax(0, 1fr) 36px; gap: 8px; align-items: center;
      min-block-size: 33px; text-align: start; background: transparent; border: 0; border-radius: 8px; padding: 3px 6px;
    }
    .gd-device-list button:is(:hover, [aria-pressed="true"]) { background: var(--gd-inner); }
    .gd-device-list button strong { text-align: end; font-weight: 850; font-size: 11.5px; }
    .gd-mix-track { height: 4px; }
    .gd-mix-track .gd-fill { display: block; block-size: 100%; border-radius: inherit; background: var(--gd-series); transform-origin: left center; }

    .gd-lanes { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 11px; }
    .gd-lanes[data-filtered="true"] { grid-template-columns: minmax(0, 1fr); }
    .gd-lane { min-inline-size: 0; border: 1px solid var(--gd-line); background: var(--gd-inner); padding: 10px; border-radius: 16px; }
    .gd-lane header { display: flex; align-items: center; gap: 6px; padding: 3px 4px 10px; }
    .gd-lane header i { display: inline-grid; place-items: center; border-radius: 7px; width: 25px; height: 25px; color: var(--gd-series); background: color-mix(in srgb, var(--gd-series) 13%, transparent); }
    .gd-lane header svg { width: 13.5px; height: 13.5px; }
    .gd-lane header h3 { min-inline-size: 0; font-size: 12px; font-weight: 840; }
    .gd-lane header span { margin-inline-start: auto; color: var(--gd-muted); font-size: 11px; font-weight: 760; }
    .gd-work-item {
      display: grid; gap: 6px; width: 100%; text-align: start; border-radius: 13px; padding: 12px;
      border: 1px solid var(--gd-rim); background: var(--gd-card);
      box-shadow: inset 0 1px 0 var(--gd-gloss);
    }
    .gd-work-item + .gd-work-item { margin-top: 7px; }
    .gd-work-item:hover { background: var(--gd-raised); }
    .gd-work-titlerow, .gd-work-meta { display: flex; align-items: flex-start; justify-content: space-between; gap: 6px; }
    .gd-work-titlerow strong { font-size: 12.5px; font-weight: 820; }
    .gd-work-titlerow svg { width: 14px; height: 14px; }
    .gd-work-detail { font-size: 11.5px; line-height: 1.45; color: var(--gd-muted); }
    .gd-work-meta { font-size: 10.5px; font-weight: 750; margin-top: 2px; color: var(--gd-muted); }

    .gd-dock {
      position: absolute; z-index: 3;
      display: flex; align-items: center; gap: 2px; padding: 4px; border-radius: 999px;
    }
    .gd-dock-side { flex-direction: column; left: -21px; top: 28px; }
    .gd-dock-bottom { left: 50%; bottom: -22px; translate: -50% 0; }
    .gd-dock button {
      z-index: 1; position: relative; display: flex; gap: 6px; justify-content: center; align-items: center;
      min-inline-size: 36px; min-block-size: 36px; padding: 0 12px; border-radius: 999px; border: 0; background: transparent;
      font-size: 11px; font-weight: 800; white-space: nowrap;
    }
    .gd-dock-side button { padding: 0; }
    .gd-dock button svg { width: 15px; height: 15px; stroke-width: 1.9; }
    .gd-dock button[aria-current="page"] {
      color: var(--gd-pick-ink);
      background: var(--gd-pick);
      box-shadow: inset 0 1px 0 white, 0 2px 7px rgb(var(--gd-dark-shadow) / 16%);
    }
    .gd-dock button:not([aria-current="page"]):hover { background: var(--gd-inner); }
    .gd-dock-side .gd-dock-text, .gd-dock-short { display: none; }
    .gd-dock-tip {
      display: none; position: absolute; left: calc(100% + 8px); z-index: 10; pointer-events: none;
      color: var(--gd-ink); background: var(--gd-surface); padding: 6px 10px; border: 1px solid var(--gd-rim);
      border-radius: 8px; box-shadow: 0 4px 12px rgb(var(--gd-dark-shadow) / 22%); font-size: 11px; font-weight: 780;
    }
    .gd-dock-side button:is(:hover, :focus-visible) .gd-dock-tip { display: inline; }
    .gd-footer { padding: 30px 3px 6px; display: flex; justify-content: space-between; align-items: center; gap: 10px; }
    .gd-footer > * {
      border-radius: 999px; padding: 5px 10px; color: var(--gd-ink); font-size: 10px; font-weight: 740;
      background: var(--gd-raised); min-block-size: 24px; display: flex; align-items: center; gap: 4px;
    }
    .gd-input, .gd-select, .gd-textarea {
      width: 100%;
      border: 1px solid var(--gd-line);
      border-radius: 11px;
      background: var(--gd-inner);
      padding: 8px 11px;
      font-size: 11.5px;
      font-weight: 650;
      color: var(--gd-ink);
    }
    .gd-select option { background: var(--gd-surface); color: var(--gd-ink); }
    .gd-work-facts { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 6px; }
    .gd-work-facts div { border: 1px solid var(--gd-line); border-radius: 10px; padding: 8px 10px; background: var(--gd-inner); }
    .gd-work-facts dt { font-size: 10px; color: var(--gd-muted); }
    .gd-work-facts dd { margin: 3px 0 0; font-weight: 810; font-size: 11.5px; }
    @media (max-width: 1060px) {
      .gd-surround { inline-size: calc(100% - 74px); }
      .gd-stage-scroll { padding-inline: 26px; }
      .gd-command-grid { grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); }
      .gd-command-grid > .gd-command-chart { grid-column: 1; }
      .gd-command-side { grid-column: 2; }
      .gd-command-grid > .gd-activity { grid-column: 1 / -1; }
    }
    @media (max-width: 760px) {
      .gd-surround { padding-top: 11px; inline-size: calc(100% - 24px); }
      .gd-top { grid-template-columns: minmax(0, 1fr) auto; padding: 7px 9px; gap: 6px 12px; border-radius: 21px; }
      .gd-ask { grid-area: 2 / 1 / 3 / -1; min-block-size: 41px; }
      .gd-top-actions { grid-area: 1 / 2; }
      .gd-stage { border-radius: 23px; }
      .gd-stage-scroll { block-size: auto; padding: 15px 13px 17px; overflow: visible; }
      .gd-view-head { align-items: flex-start; flex-direction: column; gap: 10px; margin-bottom: 14px; }
      .gd-command-grid, .gd-analytics-grid { grid-template-columns: minmax(0, 1fr); }
      .gd-command-side, .gd-command-grid > .gd-activity { grid-column: 1; }
      .gd-metric-grid, .gd-lanes { grid-template-columns: repeat(2, minmax(0, 1fr)); }
      .gd-dock-side { display: none; }
    }

    /* =======================================================================
       EARTHY MINIMAL STOREFRONT & SPLIT-GLASS HERO / FOREST FOOTER SYSTEM
       ======================================================================= */
    .topo-bg {
      background-color: #F8F6EE;
    }
    .apple-glass-hero {
      background: rgba(30, 42, 32, 0.42);
      backdrop-filter: blur(22px) saturate(160%);
      -webkit-backdrop-filter: blur(22px) saturate(160%);
      border: 1px solid rgba(248, 246, 238, 0.26);
      box-shadow: 0 14px 36px -10px rgba(12, 19, 14, 0.28), inset 0 1px 0 rgba(255, 255, 255, 0.28);
    }
    .apple-glass-scrolled {
      background: rgba(248, 246, 238, 0.78);
      backdrop-filter: blur(22px) saturate(160%);
      -webkit-backdrop-filter: blur(22px) saturate(160%);
      border: 1px solid rgba(217, 201, 178, 0.88);
      box-shadow: 0 14px 36px -10px rgba(46, 58, 47, 0.12), inset 0 1px 0 rgba(255, 255, 255, 0.75);
    }
    .apple-glass-dark {
      background: rgba(30, 40, 31, 0.68);
      backdrop-filter: blur(22px) saturate(150%);
      -webkit-backdrop-filter: blur(22px) saturate(150%);
      border: 1px solid rgba(248, 246, 238, 0.20);
      box-shadow: 0 20px 44px -14px rgba(0, 0, 0, 0.35), inset 0 1px 0 rgba(255, 255, 255, 0.18);
    }
    /* Reusable Glassmorphism Panels & Buttons */
    .gr-glass-panel-light {
      background: rgba(255, 255, 255, 0.64);
      backdrop-filter: blur(20px) saturate(150%);
      -webkit-backdrop-filter: blur(20px) saturate(150%);
      border: 1px solid rgba(217, 201, 178, 0.85);
      box-shadow: 0 16px 36px -14px rgba(46, 58, 47, 0.10), inset 0 1px 0 rgba(255, 255, 255, 0.85);
    }
    .gr-glass-panel-dark {
      background: rgba(248, 246, 238, 0.10);
      backdrop-filter: blur(22px) saturate(150%);
      -webkit-backdrop-filter: blur(22px) saturate(150%);
      border: 1px solid rgba(248, 246, 238, 0.22);
      box-shadow: 0 18px 40px -14px rgba(10, 16, 11, 0.35), inset 0 1px 0 rgba(255, 255, 255, 0.24);
    }

    /* =======================================================================
       VITRA GLASS CARDS & CTA (TRUE TRANSLUCENT WATER-GLASS — 60FPS)
       ======================================================================= */
    .vt-gear-card {
      --vt-rx: 0deg;
      --vt-ry: 0deg;
      --vt-gx: 50%;
      --vt-gy: 50%;
      --vt-amber: #E07B56;
      --vt-sage: #769163;
      --vt-sand: #FFF6E6;
      position: relative;
      isolation: isolate;
      overflow: hidden;
      border-radius: 26px;
      border: 1px solid rgba(255, 255, 255, 0.72);
      background:
        linear-gradient(
          148deg,
          rgba(255, 255, 255, 0.52) 0%,
          rgba(255, 255, 255, 0.20) 36%,
          rgba(248, 246, 238, 0.14) 64%,
          rgba(255, 255, 255, 0.42) 100%
        ),
        rgba(255, 252, 245, 0.22);
      -webkit-backdrop-filter: blur(18px) saturate(175%);
      backdrop-filter: blur(18px) saturate(175%);
      box-shadow:
        inset 1.5px 1.5px 0 rgba(255, 255, 255, 0.98),
        inset -1.5px -1.5px 0 rgba(255, 255, 255, 0.46),
        inset 0 0 0 1px rgba(255, 255, 255, 0.35),
        inset 0 22px 44px -18px rgba(255, 255, 255, 0.72),
        inset 0 -32px 60px -28px rgba(107, 127, 91, 0.18),
        0 26px 56px -24px rgba(36, 48, 37, 0.22),
        0 6px 16px -6px rgba(36, 48, 37, 0.08);
      transform: perspective(1100px) rotateX(var(--vt-rx)) rotateY(var(--vt-ry));
      transition:
        transform 0.42s cubic-bezier(0.22, 1, 0.36, 1),
        border-color 0.36s cubic-bezier(0.22, 1, 0.36, 1),
        box-shadow 0.42s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .vt-gear-card.is-tilting {
      transition:
        transform 0.11s ease-out,
        border-color 0.3s cubic-bezier(0.22, 1, 0.36, 1),
        box-shadow 0.35s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .vt-gear-card:hover {
      border-color: rgba(255, 255, 255, 0.92);
      box-shadow:
        inset 2px 2px 0 #FFFFFF,
        inset -1.5px -1.5px 0 rgba(224, 123, 86, 0.38),
        inset 0 0 0 1px rgba(255, 255, 255, 0.55),
        inset 0 24px 48px -16px rgba(255, 255, 255, 0.85),
        inset 0 -32px 62px -26px rgba(201, 111, 79, 0.18),
        0 34px 70px -26px rgba(36, 48, 37, 0.30),
        0 0 42px -12px rgba(255, 255, 255, 0.65);
    }

    /* Dark Forest Water-Glass Variant (for #2E3A2F section & Hero floating cards) */
    .vt-gear-card--dark {
      border-color: rgba(255, 255, 255, 0.26);
      background:
        linear-gradient(
          150deg,
          rgba(255, 255, 255, 0.22) 0%,
          rgba(255, 255, 255, 0.06) 34%,
          rgba(255, 255, 255, 0.02) 62%,
          rgba(255, 255, 255, 0.13) 100%
        ),
        rgba(12, 18, 13, 0.30);
      box-shadow:
        inset 1.5px 1.5px 0 rgba(255, 255, 255, 0.58),
        inset -1px -1px 0 rgba(255, 255, 255, 0.16),
        inset 0 0 0 1px rgba(255, 255, 255, 0.08),
        inset 0 18px 40px -18px rgba(255, 255, 255, 0.24),
        inset 0 -30px 60px -30px rgba(255, 255, 255, 0.12),
        0 30px 70px -28px rgba(0, 0, 0, 0.72);
    }
    .vt-gear-card--dark:hover {
      border-color: rgba(255, 255, 255, 0.45);
      box-shadow:
        inset 1.5px 1.5px 0 rgba(255, 255, 255, 0.75),
        inset -1px -1px 0 rgba(224, 123, 86, 0.36),
        inset 0 18px 42px -16px rgba(255, 255, 255, 0.30),
        0 36px 80px -28px rgba(0, 0, 0, 0.85);
    }

    /* Diffused Photo Color-Bleed Under Frosted Glass (Makes Product & Guide Cards Visibly Refract Color!) */
    .vt-card-bleed {
      position: absolute;
      inset: -12%;
      width: 124%;
      height: 124%;
      object-fit: cover;
      z-index: 0;
      pointer-events: none;
      opacity: 0.23;
      filter: blur(28px) saturate(165%);
      transform: scale(1.08);
    }

    /* 1.5px Iridescent Conic Rim Masked to Card Edge (Subtle at rest, Spins bright on hover!) */
    .vt-rim {
      position: absolute;
      inset: 0;
      z-index: 3;
      border-radius: inherit;
      padding: 1.5px;
      -webkit-mask: linear-gradient(#000 0 0) content-box, linear-gradient(#000 0 0);
      -webkit-mask-composite: xor;
      mask: linear-gradient(#000 0 0) content-box exclude, linear-gradient(#000 0 0);
      overflow: hidden;
      pointer-events: none;
      opacity: 0.52;
      transition: opacity 0.45s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .vt-rim i {
      position: absolute;
      inset: -60%;
      background: conic-gradient(
        from 25deg,
        transparent 0% 5%,
        var(--vt-amber) 11%,
        #FFFFFF 15%,
        transparent 22%,
        transparent 32%,
        var(--vt-sage) 39%,
        #FFFFFF 43%,
        transparent 50%,
        transparent 60%,
        var(--vt-sand) 67%,
        var(--vt-amber) 73%,
        transparent 80%,
        transparent 88%,
        #FFFFFF 94%,
        transparent 100%
      );
      animation: vt-rim-spin 8s linear infinite;
      animation-play-state: paused;
    }
    .vt-gear-card:hover > .vt-rim {
      opacity: 1;
    }
    .vt-gear-card:hover > .vt-rim i {
      animation-play-state: running;
    }
    @keyframes vt-rim-spin {
      to { transform: rotate(1turn); }
    }

    /* Specular Glass Sheen + Diagonal Light Sweep on Hover (Direct from Vitra .vt-sheen & .vt-sweep) */
    .vt-sheen {
      position: absolute;
      inset: 0;
      z-index: 1;
      pointer-events: none;
      border-radius: inherit;
      background:
        radial-gradient(75% 38% at 16% 0%, rgba(255, 255, 255, 0.78), transparent 68%),
        radial-gradient(62% 28% at 90% 100%, rgba(255, 255, 255, 0.38), transparent 70%),
        linear-gradient(118deg, transparent 32%, rgba(255, 255, 255, 0.38) 46%, rgba(255, 255, 255, 0.12) 52%, transparent 62%);
    }
    .vt-sheen::after {
      content: "";
      position: absolute;
      top: -10%;
      bottom: -10%;
      left: 0;
      width: 68%;
      pointer-events: none;
      background: linear-gradient(
        100deg,
        transparent 18%,
        rgba(255, 255, 255, 0.14) 40%,
        rgba(255, 255, 255, 0.52) 50%,
        rgba(255, 255, 255, 0.14) 60%,
        transparent 82%
      );
      transform: translateX(-180%);
    }
    .vt-gear-card:hover > .vt-sheen::after {
      animation: vt-card-sweep 1.05s cubic-bezier(0.22, 1, 0.36, 1) both;
    }
    @keyframes vt-card-sweep {
      from { transform: translateX(-180%); }
      to { transform: translateX(240%); }
    }
    .vt-gear-card--dark > .vt-sheen {
      background:
        radial-gradient(70% 34% at 18% 0%, rgba(255, 255, 255, 0.34), transparent 70%),
        radial-gradient(60% 22% at 90% 100%, rgba(255, 255, 255, 0.14), transparent 70%),
        linear-gradient(115deg, transparent 38%, rgba(255, 255, 255, 0.09) 46%, transparent 54%);
    }
    .vt-gear-card--dark > .vt-sheen::after {
      background: linear-gradient(
        100deg,
        transparent 20%,
        rgba(255, 255, 255, 0.08) 42%,
        rgba(255, 255, 255, 0.24) 50%,
        rgba(255, 255, 255, 0.08) 58%,
        transparent 80%
      );
    }

    /* Cursor-Following Radial Glare */
    .vt-glare {
      position: absolute;
      left: var(--vt-gx);
      top: var(--vt-gy);
      width: 440px;
      height: 440px;
      margin: -220px 0 0 -220px;
      border-radius: 50%;
      z-index: 2;
      pointer-events: none;
      opacity: 0;
      background: radial-gradient(circle, rgba(255, 255, 255, 0.78) 0%, rgba(224, 123, 86, 0.14) 34%, transparent 64%);
      transition: opacity 0.38s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .vt-gear-card--dark > .vt-glare {
      background: radial-gradient(circle, rgba(255, 255, 255, 0.22) 0%, rgba(255, 255, 255, 0.06) 36%, transparent 64%);
    }
    .vt-gear-card.is-tilting > .vt-glare {
      opacity: 1;
    }

    /* Ensure interactive card content sits cleanly above bleed/sheen/glare */
    .vt-gear-card > *:not(.vt-rim):not(.vt-sheen):not(.vt-glare):not(.vt-card-bleed) {
      position: relative;
      z-index: 4;
    }

    /* Translucent Inner Sub-Panes Inside Customer Glass Cards (replaces opaque bg-canvas / bg-white) */
    .vt-subglass {
      background: linear-gradient(145deg, rgba(255, 255, 255, 0.52), rgba(255, 255, 255, 0.24));
      -webkit-backdrop-filter: blur(10px) saturate(150%);
      backdrop-filter: blur(10px) saturate(150%);
      border: 1px solid rgba(255, 255, 255, 0.74);
      box-shadow: inset 1px 1px 0 rgba(255, 255, 255, 0.9), 0 6px 18px -10px rgba(46, 58, 47, 0.12);
    }

    /* Badge Shimmer (from Vitra .vt-pop) */
    .vt-badge-glass {
      position: relative;
      overflow: hidden;
      background: rgba(255, 255, 255, 0.62);
      backdrop-filter: blur(14px) saturate(165%);
      -webkit-backdrop-filter: blur(14px) saturate(165%);
      border: 1px solid rgba(255, 255, 255, 0.88);
      box-shadow: 0 6px 16px -6px rgba(46, 58, 47, 0.22), inset 0 1px 0 #FFFFFF;
    }
    .vt-gear-card:hover .vt-badge-glass::after {
      content: "";
      position: absolute;
      inset: 0;
      background: linear-gradient(100deg, transparent 25%, rgba(255, 255, 255, 0.88) 50%, transparent 75%);
      animation: vt-badge-shimmer 1.1s cubic-bezier(0.22, 1, 0.36, 1) both;
    }
    @keyframes vt-badge-shimmer {
      from { transform: translateX(-130%); }
      to { transform: translateX(130%); }
    }

    /* Vitra Glass Pill CTA Button (Rolling Label + Shine Sweep + Sliding Arrow Chip) */
    .vt-cta-gear {
      position: relative;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      height: 40px;
      padding: 0 42px 0 16px;
      border-radius: 999px;
      border: 1px solid rgba(255, 255, 255, 0.34);
      background:
        linear-gradient(180deg, rgba(255, 255, 255, 0.18), rgba(255, 255, 255, 0.03) 62%),
        rgba(38, 50, 40, 0.82);
      -webkit-backdrop-filter: blur(12px) saturate(150%);
      backdrop-filter: blur(12px) saturate(150%);
      color: #F8F6EE;
      font-size: 12px;
      font-weight: 600;
      letter-spacing: 0.01em;
      overflow: hidden;
      cursor: pointer;
      box-shadow:
        inset 0 1px 0 rgba(255, 255, 255, 0.38),
        inset 0 -1px 0 rgba(0, 0, 0, 0.38),
        0 10px 22px -10px rgba(24, 34, 25, 0.52);
      transition: transform 0.22s cubic-bezier(0.22, 1, 0.36, 1), box-shadow 0.3s cubic-bezier(0.22, 1, 0.36, 1), background-color 0.3s ease;
    }
    .vt-cta-gear:hover {
      background:
        linear-gradient(180deg, rgba(255, 255, 255, 0.24), rgba(255, 255, 255, 0.05) 62%),
        rgba(32, 43, 34, 0.92);
      box-shadow:
        inset 0 1px 0 rgba(255, 255, 255, 0.52),
        0 14px 28px -10px rgba(24, 34, 25, 0.65);
    }
    .vt-cta-gear:active {
      transform: scale(0.968);
    }
    .vt-cta-gear__shine {
      position: absolute;
      top: 0;
      bottom: 0;
      left: 0;
      width: 46%;
      pointer-events: none;
      background: linear-gradient(100deg, transparent, rgba(255, 255, 255, 0.36) 50%, transparent);
      transform: translateX(-170%) skewX(-18deg);
    }
    .vt-cta-gear:hover .vt-cta-gear__shine {
      animation: vt-cta-shine 0.85s cubic-bezier(0.22, 1, 0.36, 1);
    }
    @keyframes vt-cta-shine {
      to { transform: translateX(340%) skewX(-18deg); }
    }
    .vt-cta-gear__labels {
      position: relative;
      display: grid;
      height: 1.5em;
      line-height: 1.5em;
      overflow: clip;
    }
    .vt-cta-gear__labels > span {
      grid-area: 1 / 1;
      place-self: center;
      white-space: nowrap;
      transition: transform 0.48s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .vt-cta-gear__labels > span + span {
      transform: translateY(115%);
      color: #F3E5D0;
    }
    .vt-cta-gear:hover .vt-cta-gear__labels > span:first-child {
      transform: translateY(-115%);
    }
    .vt-cta-gear:hover .vt-cta-gear__labels > span + span {
      transform: translateY(0);
    }
    .vt-cta-gear__chip {
      position: absolute;
      top: 5px;
      bottom: 5px;
      right: 5px;
      aspect-ratio: 1;
      border-radius: 50%;
      display: grid;
      place-items: center;
      overflow: hidden;
      background: rgba(255, 255, 255, 0.15);
      border: 1px solid rgba(255, 255, 255, 0.25);
      transition: background-color 0.35s cubic-bezier(0.22, 1, 0.36, 1), border-color 0.35s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .vt-cta-gear:hover .vt-cta-gear__chip {
      background: #F8F6EE;
      border-color: #F8F6EE;
    }
    .vt-cta-gear__arrows {
      position: relative;
      width: 13px;
      height: 13px;
    }
    .vt-cta-gear__arrows svg {
      position: absolute;
      inset: 0;
      width: 13px;
      height: 13px;
      transition: transform 0.45s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .vt-cta-gear__arrows svg:first-child {
      color: #F8F6EE;
    }
    .vt-cta-gear__arrows svg + svg {
      color: #2E3A2F;
      transform: translateX(-180%);
    }
    .vt-cta-gear:hover .vt-cta-gear__arrows svg:first-child {
      transform: translateX(180%);
    }
    .vt-cta-gear:hover .vt-cta-gear__arrows svg + svg {
      transform: translateX(0);
    }

    .gr-btn-glass-light {
      background: rgba(255, 255, 255, 0.68);
      backdrop-filter: blur(16px) saturate(150%);
      -webkit-backdrop-filter: blur(16px) saturate(150%);
      border: 1px solid rgba(217, 201, 178, 0.95);
      box-shadow: 0 6px 18px -6px rgba(46, 58, 47, 0.12), inset 0 1px 0 rgba(255, 255, 255, 0.9);
      color: #2E3A2F;
      transition: all 0.28s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .gr-btn-glass-light:hover {
      background: rgba(255, 255, 255, 0.92);
      border-color: #6B7F5B;
      transform: translateY(-1px);
    }
    .gr-btn-glass-pine {
      background: rgba(46, 58, 47, 0.84);
      backdrop-filter: blur(16px) saturate(150%);
      -webkit-backdrop-filter: blur(16px) saturate(150%);
      border: 1px solid rgba(248, 246, 238, 0.24);
      box-shadow: 0 10px 24px -8px rgba(30, 40, 31, 0.32), inset 0 1px 0 rgba(255, 255, 255, 0.26);
      color: #F8F6EE;
      transition: all 0.28s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .gr-btn-glass-pine:hover {
      background: rgba(46, 58, 47, 0.96);
      transform: translateY(-1px);
    }
    .gr-btn-glass-frost {
      background: rgba(248, 246, 238, 0.16);
      backdrop-filter: blur(16px) saturate(150%);
      -webkit-backdrop-filter: blur(16px) saturate(150%);
      border: 1px solid rgba(248, 246, 238, 0.32);
      box-shadow: 0 8px 22px -6px rgba(10, 16, 11, 0.28), inset 0 1px 0 rgba(255, 255, 255, 0.35);
      color: #F8F6EE;
      transition: all 0.28s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .gr-btn-glass-frost:hover {
      background: rgba(248, 246, 238, 0.26);
      border-color: rgba(248, 246, 238, 0.55);
      transform: translateY(-1px);
    }
    .gear-crate-card {
      position: relative;
      background: #FFFFFF;
      border: 1px solid rgba(217, 201, 178, 0.85);
      box-shadow: 0 10px 28px -16px rgba(46, 58, 47, 0.07);
      transition: transform 0.35s cubic-bezier(0.22, 1, 0.36, 1), box-shadow 0.35s cubic-bezier(0.22, 1, 0.36, 1), border-color 0.3s ease;
    }
    .gear-crate-card:hover {
      transform: translateY(-3px);
      border-color: #6B7F5B;
      box-shadow: 0 20px 40px -18px rgba(46, 58, 47, 0.14);
    }

    /* Split-Glass Hero (50% Left Frosted Blur / 50% Right Clear HD Nature) */
    .gr-hero-frost {
      background: linear-gradient(160deg, rgba(46, 58, 47, 0.34) 0%, rgba(19, 28, 21, 0.56) 100%);
      backdrop-filter: blur(22px) saturate(125%);
      -webkit-backdrop-filter: blur(22px) saturate(125%);
      border-right: 1px solid rgba(248, 246, 238, 0.24);
    }
    .gr-split-word {
      font-family: 'Plus Jakarta Sans', sans-serif;
      font-weight: 800;
      font-size: clamp(2.8rem, 9.6vw, 8.8rem);
      line-height: 1;
      letter-spacing: 0.16em;
      padding-left: 0.16em;
      text-transform: uppercase;
      user-select: none;
      white-space: nowrap;
      width: 100%;
      text-align: center;
    }
    .gr-split-word-left {
      clip-path: inset(0 50% 0 0);
      color: rgba(248, 246, 238, 0.34);
      text-shadow:
        0 1px 0 rgba(255, 255, 255, 0.35),
        0 10px 30px rgba(12, 19, 14, 0.38);
      filter: blur(0.55px);
    }
    .gr-split-word-right {
      clip-path: inset(0 0 0 50%);
      color: #F8F6EE;
      text-shadow: 0 14px 40px rgba(12, 19, 14, 0.42);
    }
    .gr-vertical-scroll {
      writing-mode: vertical-rl;
      text-orientation: mixed;
      letter-spacing: 0.24em;
    }

    /* Floo-inspired Blur + Rise Entrance & Scroll Reveal Keyframes */
    @keyframes floo-blur-rise {
      0% {
        opacity: 0;
        filter: blur(14px);
        transform: translateY(16px);
      }
      100% {
        opacity: 1;
        filter: blur(0px);
        transform: translateY(0);
      }
    }
    @keyframes floo-hero-open {
      0% {
        opacity: 0.3;
        transform: scale(1.05);
        filter: blur(8px);
      }
      100% {
        opacity: 1;
        transform: scale(1);
        filter: blur(0px);
      }
    }
    .floo-enter-1 { animation: floo-blur-rise 0.75s cubic-bezier(0.22, 1, 0.36, 1) 0.10s both; }
    .floo-enter-2 { animation: floo-blur-rise 0.78s cubic-bezier(0.22, 1, 0.36, 1) 0.22s both; }
    .floo-enter-3 { animation: floo-blur-rise 0.80s cubic-bezier(0.22, 1, 0.36, 1) 0.34s both; }
    .floo-enter-4 { animation: floo-blur-rise 0.82s cubic-bezier(0.22, 1, 0.36, 1) 0.46s both; }
    .floo-enter-5 { animation: floo-blur-rise 0.86s cubic-bezier(0.22, 1, 0.36, 1) 0.58s both; }
    .floo-bg-open { animation: floo-hero-open 1.15s cubic-bezier(0.22, 1, 0.36, 1) both; }

    /* Scroll-triggered blur-reveal items (driven by IntersectionObserver) */
    [data-floo-reveal] {
      opacity: 0;
      transform: translateY(12px);
      transition:
        opacity 0.42s cubic-bezier(0.22, 1, 0.36, 1),
        transform 0.42s cubic-bezier(0.22, 1, 0.36, 1);
      transition-delay: var(--floo-delay, 0ms);
    }
    [data-floo-reveal].is-revealed {
      opacity: 1;
      transform: translateY(0);
    }

    /* =======================================================================
       LIQUID GLASS SIGN-IN & REGISTER (EARTHY MINIMAL GEARORA EDITION)
       ======================================================================= */
    .lgs {
      --lgs-pine: #2E3A2F;
      --lgs-pine-deep: #18211A;
      --lgs-sage: #6B7F5B;
      --lgs-sand: #D9C9B2;
      --lgs-clay: #C96F4F;
      --lgs-ivory: #F8F6EE;
      position: relative;
      isolation: isolate;
      min-height: 100svh;
      display: grid;
      place-items: center;
      padding: 112px 18px 56px;
      overflow: hidden;
      background-color: #161F17;
      color: var(--lgs-ivory);
    }
    .lgs__bg-photo {
      position: absolute;
      inset: 0;
      width: 100%;
      height: 100%;
      object-fit: cover;
      object-position: center;
      opacity: 0.46;
      filter: saturate(1.08) contrast(1.04);
      transform: scale(1.03);
      z-index: -3;
      pointer-events: none;
    }
    .lgs__aurora {
      position: absolute;
      inset: -12%;
      z-index: -2;
      pointer-events: none;
      opacity: 0.9;
    }
    .lgs__aurora span {
      position: absolute;
      border-radius: 9999px;
      mix-blend-mode: screen;
      animation: lgs-drift 18s ease-in-out infinite alternate;
    }
    .lgs__aurora span:nth-child(1) {
      width: 52vw;
      height: 52vw;
      max-width: 640px;
      max-height: 640px;
      left: 6%;
      top: 8%;
      background: radial-gradient(circle, rgba(107, 127, 91, 0.56) 0%, rgba(46, 58, 47, 0) 70%);
    }
    .lgs__aurora span:nth-child(2) {
      width: 46vw;
      height: 46vw;
      max-width: 560px;
      max-height: 560px;
      right: 8%;
      top: 14%;
      background: radial-gradient(circle, rgba(201, 111, 79, 0.42) 0%, rgba(201, 111, 79, 0) 70%);
      animation-duration: 22s;
      animation-delay: -5s;
    }
    .lgs__aurora span:nth-child(3) {
      width: 54vw;
      height: 54vw;
      max-width: 660px;
      max-height: 660px;
      left: 24%;
      bottom: -8%;
      background: radial-gradient(circle, rgba(217, 201, 178, 0.34) 0%, rgba(217, 201, 178, 0) 72%);
      animation-duration: 25s;
      animation-delay: -11s;
    }
    .lgs__aurora span:nth-child(4) {
      width: 38vw;
      height: 38vw;
      max-width: 460px;
      max-height: 460px;
      right: 20%;
      bottom: 10%;
      background: radial-gradient(circle, rgba(46, 58, 47, 0.72) 0%, rgba(22, 31, 23, 0) 72%);
      animation-duration: 19s;
      animation-delay: -7s;
    }
    @keyframes lgs-drift {
      0% { transform: translate3d(-3%, -2%, 0) scale(0.96); }
      50% { transform: translate3d(4%, 3%, 0) scale(1.05); }
      100% { transform: translate3d(-2%, 4%, 0) scale(0.99); }
    }
    .lgs__lines {
      position: absolute;
      inset: 0;
      z-index: -1;
      pointer-events: none;
      background:
        linear-gradient(180deg, rgba(16, 23, 18, 0.42) 0%, rgba(16, 23, 18, 0.72) 100%),
        repeating-linear-gradient(
          90deg,
          rgba(248, 246, 238, 0.025) 0px,
          rgba(248, 246, 238, 0.025) 1px,
          transparent 1px,
          transparent 72px
        );
    }
    .lgs__defs {
      position: absolute;
      width: 0;
      height: 0;
      pointer-events: none;
    }
    .lgs__panel {
      --mx: 50%;
      --my: 18%;
      position: relative;
      width: 100%;
      max-width: 450px;
      border-radius: 30px;
      padding: 34px 32px 30px;
      background:
        radial-gradient(
          380px circle at var(--mx) var(--my),
          rgba(248, 246, 238, 0.22),
          rgba(217, 201, 178, 0.07) 42%,
          transparent 72%
        ),
        linear-gradient(
          160deg,
          rgba(248, 246, 238, 0.20) 0%,
          rgba(46, 58, 47, 0.42) 52%,
          rgba(22, 31, 23, 0.62) 100%
        );
      backdrop-filter: blur(26px) saturate(165%) brightness(1.04);
      -webkit-backdrop-filter: blur(26px) saturate(165%) brightness(1.04);
      border: 1px solid rgba(248, 246, 238, 0.28);
      box-shadow:
        0 32px 72px -18px rgba(8, 13, 9, 0.64),
        0 4px 20px rgba(8, 13, 9, 0.35),
        inset 0 1.5px 1px rgba(255, 255, 255, 0.42),
        inset 0 -1.5px 2px rgba(16, 23, 18, 0.45),
        inset 0 0 24px rgba(248, 246, 238, 0.07);
      color: var(--lgs-ivory);
      transform-origin: center bottom;
      transition: max-width 0.35s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .lgs__panel--wide {
      max-width: 660px;
    }
    .lgs__panel[data-squish="a"] {
      animation: lgs-squish-a 0.56s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .lgs__panel[data-squish="b"] {
      animation: lgs-squish-b 0.56s cubic-bezier(0.22, 1, 0.36, 1);
    }
    @keyframes lgs-squish-a {
      0% { transform: scale(1, 1); }
      28% { transform: scale(1.035, 0.955) translateY(4px); }
      62% { transform: scale(0.988, 1.015) translateY(-2px); }
      100% { transform: scale(1, 1); }
    }
    @keyframes lgs-squish-b {
      0% { transform: scale(1, 1); }
      28% { transform: scale(1.035, 0.955) translateY(4px); }
      62% { transform: scale(0.988, 1.015) translateY(-2px); }
      100% { transform: scale(1, 1); }
    }
    .lgs__rim {
      position: absolute;
      inset: 0;
      border-radius: inherit;
      pointer-events: none;
      padding: 1.25px;
      background: radial-gradient(
        300px circle at var(--mx) var(--my),
        rgba(255, 255, 255, 0.72),
        rgba(217, 201, 178, 0.25) 45%,
        rgba(248, 246, 238, 0.08) 78%
      );
      -webkit-mask: linear-gradient(#000 0 0) content-box, linear-gradient(#000 0 0);
      -webkit-mask-composite: xor;
      mask-composite: exclude;
    }
    .lgs__brand {
      display: inline-flex;
      align-items: center;
      gap: 9px;
      font-family: 'Plus Jakarta Sans', sans-serif;
      font-size: 12px;
      font-weight: 800;
      letter-spacing: 0.18em;
      text-transform: uppercase;
      color: var(--lgs-ivory);
      margin: 0 0 16px;
    }
    .lgs__logo {
      width: 26px;
      height: 26px;
      border-radius: 999px;
      object-fit: cover;
      border: 1px solid rgba(248, 246, 238, 0.45);
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.25);
    }
    .lgs__title {
      font-family: 'Plus Jakarta Sans', sans-serif;
      font-size: clamp(26px, 3vw, 31px);
      font-weight: 800;
      letter-spacing: -0.025em;
      line-height: 1.12;
      color: var(--lgs-ivory);
      margin: 0;
    }
    .lgs__sub {
      font-size: 13px;
      color: rgba(248, 246, 238, 0.76);
      margin: 6px 0 20px;
      line-height: 1.55;
    }
    .lgs__modes {
      position: relative;
      display: grid;
      grid-template-columns: 1fr 1fr;
      align-items: center;
      padding: 4px;
      border-radius: 999px;
      background: rgba(18, 26, 20, 0.42);
      border: 1px solid rgba(248, 246, 238, 0.18);
      box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.32);
      margin-bottom: 18px;
      user-select: none;
    }
    .lgs__drop {
      position: absolute;
      top: 4px;
      bottom: 4px;
      left: 0;
      border-radius: 999px;
      background: linear-gradient(
        165deg,
        rgba(248, 246, 238, 0.30) 0%,
        rgba(107, 127, 91, 0.38) 100%
      );
      border: 1px solid rgba(248, 246, 238, 0.44);
      box-shadow:
        0 6px 16px rgba(10, 16, 12, 0.35),
        inset 0 1px 1px rgba(255, 255, 255, 0.55);
      backdrop-filter: blur(12px);
      -webkit-backdrop-filter: blur(12px);
      pointer-events: none;
      transform-origin: center center;
      will-change: transform, width;
    }
    .lgs__mode {
      position: relative;
      z-index: 1;
      height: 36px;
      border: 0;
      border-radius: 999px;
      background: transparent;
      color: rgba(248, 246, 238, 0.72);
      font-size: 12.5px;
      font-weight: 700;
      letter-spacing: 0.01em;
      cursor: pointer;
      transition: color 0.2s ease;
    }
    .lgs__mode[aria-checked="true"] {
      color: #FFFFFF;
      text-shadow: 0 1px 2px rgba(0, 0, 0, 0.35);
    }
    .lgs__form {
      display: grid;
      gap: 14px;
    }
    .lgs__grid-2 {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
    }
    @media (max-width: 600px) {
      .lgs__grid-2 { grid-template-columns: 1fr; }
      .lgs__panel { padding: 26px 20px 24px; }
    }
    .lgs__field {
      display: grid;
      gap: 6px;
    }
    .lgs__label-row {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
    }
    .lgs__label {
      font-size: 12px;
      font-weight: 600;
      color: rgba(248, 246, 238, 0.86);
      letter-spacing: 0.01em;
    }
    .lgs__link {
      font-size: 11.5px;
      font-weight: 600;
      color: var(--lgs-sand);
      text-decoration: none;
      background: transparent;
      border: 0;
      padding: 0;
      cursor: pointer;
      transition: color 0.18s ease;
    }
    .lgs__link:hover {
      color: #FFFFFF;
      text-decoration: underline;
    }
    .lgs__input {
      width: 100%;
      height: 44px;
      padding: 0 14px;
      border-radius: 14px;
      background: rgba(18, 26, 20, 0.38);
      border: 1px solid rgba(248, 246, 238, 0.22);
      box-shadow: inset 0 1px 2px rgba(0, 0, 0, 0.26);
      color: var(--lgs-ivory);
      font-size: 13.5px;
      font-weight: 500;
      transition: border-color 0.2s ease, background 0.2s ease, box-shadow 0.2s ease;
    }
    .lgs__input::placeholder {
      color: rgba(248, 246, 238, 0.42);
    }
    .lgs__input:focus {
      outline: none;
      background: rgba(18, 26, 20, 0.54);
      border-color: rgba(217, 201, 178, 0.72);
      box-shadow: 0 0 0 3px rgba(107, 127, 91, 0.28), inset 0 1px 2px rgba(0, 0, 0, 0.25);
    }
    .lgs__input[aria-invalid="true"] {
      border-color: #F28B6D;
      box-shadow: 0 0 0 3px rgba(201, 111, 79, 0.28);
    }
    .lgs__more {
      display: grid;
      grid-template-rows: 0fr;
      opacity: 0;
      transition: grid-template-rows 0.34s cubic-bezier(0.22, 1, 0.36, 1), opacity 0.26s ease;
      overflow: hidden;
    }
    .lgs__more[data-open="true"] {
      grid-template-rows: 1fr;
      opacity: 1;
    }
    .lgs__more > div {
      min-height: 0;
    }
    .lgs__hint {
      font-size: 12px;
      color: rgba(217, 201, 178, 0.88);
      background: rgba(18, 26, 20, 0.32);
      border: 1px solid rgba(217, 201, 178, 0.22);
      border-radius: 12px;
      padding: 10px 12px;
      margin: 0;
      line-height: 1.5;
    }
    .lgs__error {
      font-size: 12px;
      font-weight: 600;
      color: #FFD7CB;
      background: rgba(201, 111, 79, 0.28);
      border: 1px solid rgba(242, 139, 109, 0.55);
      border-radius: 12px;
      padding: 10px 12px;
      margin: 0;
      line-height: 1.45;
    }
    .lgs__submit {
      position: relative;
      height: 46px;
      width: 100%;
      margin-top: 4px;
      border-radius: 999px;
      border: 1px solid rgba(248, 246, 238, 0.42);
      background: linear-gradient(
        160deg,
        rgba(248, 246, 238, 0.94) 0%,
        rgba(217, 201, 178, 0.88) 100%
      );
      color: var(--lgs-pine-deep);
      font-family: 'Plus Jakarta Sans', sans-serif;
      font-size: 13.5px;
      font-weight: 800;
      letter-spacing: 0.02em;
      cursor: pointer;
      box-shadow:
        0 12px 26px -8px rgba(10, 16, 11, 0.55),
        inset 0 1px 0 #FFFFFF;
      transition: transform 0.2s cubic-bezier(0.22, 1, 0.36, 1), box-shadow 0.2s ease, filter 0.2s ease;
      overflow: hidden;
    }
    .lgs__submit:hover:not(:disabled) {
      transform: translateY(-1.5px);
      filter: brightness(1.03);
      box-shadow:
        0 16px 32px -8px rgba(10, 16, 11, 0.65),
        inset 0 1px 0 #FFFFFF;
    }
    .lgs__submit:disabled {
      opacity: 0.72;
      cursor: wait;
    }
    .lgs__roll {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      white-space: pre;
    }
    .lgs__roll > span {
      display: inline-block;
      animation: lgs-roll-in 0.38s cubic-bezier(0.22, 1, 0.36, 1) backwards;
      animation-delay: calc(var(--i, 0) * 16ms);
    }
    @keyframes lgs-roll-in {
      0% {
        opacity: 0;
        transform: translateY(11px) rotateX(-65deg);
        filter: blur(2px);
      }
      100% {
        opacity: 1;
        transform: translateY(0) rotateX(0);
        filter: blur(0);
      }
    }
    .lgs__foot {
      margin: 18px 0 0;
      text-align: center;
      font-size: 12.5px;
      color: rgba(248, 246, 238, 0.75);
    }
    .lgs__foot a,
    .lgs__foot button {
      color: var(--lgs-sand);
      font-weight: 700;
      background: transparent;
      border: 0;
      padding: 0;
      cursor: pointer;
      text-decoration: underline;
      text-underline-offset: 3px;
    }
    .lgs__foot a:hover,
    .lgs__foot button:hover {
      color: #FFFFFF;
    }
    .lgs__done {
      text-align: center;
      padding: 14px 6px 8px;
      display: grid;
      justify-items: center;
      gap: 10px;
    }
    .lgs__mark {
      width: 54px;
      height: 54px;
      border-radius: 999px;
      display: grid;
      place-items: center;
      background: rgba(107, 127, 91, 0.32);
      border: 1px solid rgba(248, 246, 238, 0.42);
      box-shadow: inset 0 1px 1px rgba(255, 255, 255, 0.45), 0 10px 24px rgba(0, 0, 0, 0.28);
      color: var(--lgs-ivory);
      margin-bottom: 4px;
    }
    .lgs__mark svg {
      width: 24px;
      height: 24px;
      fill: none;
      stroke: currentColor;
      stroke-width: 2.2;
      stroke-linecap: round;
      stroke-linejoin: round;
    }
    .lgs__ghost {
      margin-top: 8px;
      padding: 8px 16px;
      border-radius: 999px;
      border: 1px solid rgba(248, 246, 238, 0.28);
      background: rgba(248, 246, 238, 0.12);
      color: var(--lgs-ivory);
      font-size: 12px;
      font-weight: 600;
      cursor: pointer;
      transition: background 0.2s ease;
    }
    .lgs__ghost:hover {
      background: rgba(248, 246, 238, 0.22);
    }
  </style>
</head>
<body class="min-h-screen selection:bg-forest selection:text-white topo-bg">

  <!-- =================================================================== -->
  <!-- DYNAMIC ROLE-BASED NAVBAR                                           -->
  <!-- =================================================================== -->
  <header id="top-navbar-wrapper" class="fixed top-0 inset-x-0 z-40 transition-all duration-300 pt-4 px-4 md:px-10 pointer-events-none">
    <div id="navbar-container" class="max-w-7xl mx-auto pointer-events-auto"></div>
  </header>

  <!-- =================================================================== -->
  <!-- MAIN CONTENT VIEWPORT (BAGIAN 1 S.D. BAGIAN 15)                     -->
  <!-- =================================================================== -->
  <main id="app-viewport" class="min-h-screen"></main>

  <!-- =================================================================== -->
  <!-- POP-UP MODALS (PANDUAN PENGGUNAAN ALAT, KONFIRMASI BATAL & ADMIN)   -->
  <!-- =================================================================== -->
  <div id="modal-backdrop" onclick="if(event.target===this)closeModal()" class="fixed inset-0 z-50 hidden items-center justify-center bg-ink/60 backdrop-blur-md p-4">
    <div id="modal-content" class="vt-gear-card rounded-3xl max-w-2xl w-full p-7 shadow-2xl transform transition-all max-h-[90vh] overflow-y-auto"></div>
  </div>
  <div id="webfiks-toast" class="fixed bottom-5 right-5 z-50 hidden px-4 py-2.5 rounded-full bg-forest text-[#F8F6EE] shadow-lg border border-white/20 text-xs font-medium transition-all"></div>



  <script>
    // =========================================================================
    // DATASET PRODUK & KATEGORI DENGAN SIGNATURE TELEMETRY GEARORA
    // =========================================================================
    const CATEGORIES = [
      { id: 'Tenda', code: 'GR-CAT//01', elev: '2.500–3.700 MDPL', name: 'Tenda & Shelter', count: 3, tag: 'STORM SHELTER', img: '/images/products/tenda/1-tenda-1.jpg', desc: 'Tenda double-layer tahan badai & kabut tebal pegunungan.' },
      { id: 'Carrier', code: 'GR-CAT//02', elev: 'MULTI-DAY TREK', name: 'Tas & Carrier', count: 3, tag: 'LOAD HAULER', img: '/images/products/backpack-carrier/1-backpack-carrier-1.jpg', desc: 'Carrier ultralight & heavy-load 38L hingga 75L ergonomis.' },
      { id: 'Sleeping Bag', code: 'GR-CAT//03', elev: '-5°C COMFORT', name: 'Sleeping Bag & Matras', count: 3, tag: 'THERMAL CORE', img: '/images/products/sleeping-bag/1-sleeping-bag-1.jpg', desc: 'Kantong tidur bulu angsa, polar termal, & bantal/matras puncak dingin.' },
      { id: 'Jaket', code: 'GR-CAT//04', elev: 'WIND & RAIN SHELL', name: 'Jaket & Apparel', count: 3, tag: 'OUTER ARMOR', img: '/images/products/jacket/1-jacket-1.jpg', desc: 'Jaket GORE-TEX waterproof, down parka, & windbreaker ekspedisi.' },
      { id: 'Sepatu', code: 'GR-CAT//05', elev: 'ROCK & MUD GRIP', name: 'Sepatu & Trail Run', count: 4, tag: 'ALL-TERRAIN', img: '/images/products/hiking-shoes/1-hiking-shoes-1.jpg', desc: 'Sepatu trekking ankle-support & trail running anti selip di jalur akar & batu.' },
      { id: 'Masak & Lampu', code: 'GR-CAT//06', elev: 'BASECAMP UTILS', name: 'Kompor & Penerangan', count: 4, tag: 'FIELD SUPPLY', img: '/images/products/stove-portable/1-stove-portable-1.jpg', desc: 'Kompor portable windproof, cookset nesting, headlamp, & senter taktis.' },
      { id: 'Trekking & Aksesori', code: 'GR-CAT//07', elev: 'SUMMIT SUPPORT', name: 'Trekking Pole & Aksesori', count: 4, tag: 'TRAIL ESSENTIALS', img: '/images/products/tracking-pole/1-tracking-pole-1.jpg', desc: 'Trekking pole carbon, sarung tangan gunung, topi rimba, & tripod ekspedisi.' },
    ];

    const PRODUCTS = [
      {
        id: 1,
        serial: 'GR-EQ//TND-01',
        brand: 'EIGER',
        elevGrade: '3.428 MDPL · STORMPROOF',
        name: 'Eiger Stormhaven',
        category: 'Tenda',
        rentPrice: 80000,
        buyPrice: 1250000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 4,
        totalStock: 9,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Kapasitas Tenda',
        sizeOptions: [
          { label: '2P', stock: 3 },
          { label: '4P', stock: 4 },
          { label: '6P', stock: 2 },
        ],
        defaultSize: '4P',
        size: 'Opsi Size: 2P (3) · 4P (4) · 6P (2)',
        condition: 'Baik · Lulus Uji Waterproof PU3000',
        img: '/images/products/tenda/1-tenda-1.jpg',
        gallery: ['/images/products/tenda/1-tenda-1.jpg', '/images/products/tenda/2-tenda-2.jpg', '/images/editorial/story-alpine.jpg'],
        specs: 'Outer Fly: 210T Ripstop Polyester PU 3000mm · Frame: Aluminum Alloy 8.5mm · Pasak: 14 pcs Duralumin.',
        guideTitle: 'Panduan Pemasangan & Perawatan Tenda Eiger Stormhaven',
        guideTime: '± 8 Menit Pemasangan · 2 Orang',
        guideSteps: [
          { step: '01 · Tapak & Footprint', desc: 'Bersihkan area dari batu tajam/ranting, bentangkan footprint/alas, lalu gelar inner tent menghadap arah angin.' },
          { step: '02 · Rangkai Frame Alloy', desc: 'Sambungkan 2 batang frame aluminum alloy secara menyilang, masukkan ujung pin ke lubang grommet di 4 sudut tenda.' },
          { step: '03 · Kaitkan Klip & Flysheet', desc: 'Pasang klip inner tent ke frame, lalu tudungkan flysheet luar (PU 3000mm) dan kencangkan buckle di keempat sudut.' },
          { step: '04 · Pasak & Tali Badai', desc: 'Tancapkan 14 pasak duralumin miring 45° dan tarik guyline (tali badai) agar air hujan tidak menggenang.' }
        ],
        guideWarning: 'Jangan menyalakan kompor di dalam inner tent & pastikan kain tenda dikeringkan/dianginkan sebelum dilipat kembali ke tas.'
      },
      {
        id: 2,
        serial: 'GR-EQ//CRR-02',
        brand: 'OSPREY',
        elevGrade: 'ANTI-GRAVITY · ERGO TORSO',
        name: 'Osprey Atmos AG',
        category: 'Carrier',
        rentPrice: 60000,
        buyPrice: 1150000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 5,
        totalStock: 10,
        rentedStock: 3,
        hasSize: true,
        sizeLabel: 'Ukuran Liter / Torso',
        sizeOptions: [
          { label: '50L (S/M)', stock: 3 },
          { label: '65L (M/L)', stock: 5 },
          { label: '75L (XL)', stock: 2 },
        ],
        defaultSize: '65L (M/L)',
        size: 'Opsi Size: 50L (3) · 65L (5) · 75L (2)',
        condition: 'Baik · Buckle & Backsystem Utuh',
        img: '/images/products/backpack-carrier/1-backpack-carrier-1.jpg',
        gallery: ['/images/products/backpack-carrier/1-backpack-carrier-1.jpg', '/images/products/backpack-carrier/2-backpack-carrier-2.jpg'],
        specs: 'Material: High-Tenacity Nylon · Backsystem: Anti-Gravity 3D Suspended Mesh · Termasuk Raincover bawaan.',
        guideTitle: 'Panduan Packing & Penyetelan Torso Osprey Atmos AG',
        guideTime: '± 5 Menit Penyetelan Backsystem',
        guideSteps: [
          { step: '01 · Zona Bawah (Ringan)', desc: 'Masukkan sleeping bag dan pakaian ganti di kompartemen dasar carrier sebagai bantalan.' },
          { step: '02 · Zona Tengah (Berat)', desc: 'Letakkan tenda, logistik makanan, dan kompor menempel dekat punggung agar titik gravitasi stabil.' },
          { step: '03 · Zona Atas (Akses Cepat)', desc: 'Simpan jas hujan, headlamp, P3K, dan camilan di kepala carrier (top lid).' },
          { step: '04 · Kunci Hipbelt & Sternum', desc: 'Kencangkan sabuk pinggang (hipbelt) hingga 70% beban bertumpu di pinggul, baru sesuaikan shoulder strap.' }
        ],
        guideWarning: 'Gunakan raincover bawaan di kantong bawah saat hujan/kabut tebal, dan jangan mengangkat carrier hanya dari satu tali bahu.'
      },
      {
        id: 3,
        serial: 'GR-EQ//JKT-03',
        brand: "ARC'TERYX",
        elevGrade: 'GORE-TEX PRO · H2O SHELL',
        name: "Arc'teryx Beta AR",
        category: 'Jaket',
        rentPrice: 50000,
        buyPrice: 1450000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 5,
        totalStock: 15,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Ukuran Jaket (Unisex)',
        sizeOptions: [
          { label: 'S', stock: 2 },
          { label: 'M', stock: 4 },
          { label: 'L', stock: 5 },
          { label: 'XL', stock: 3 },
          { label: 'XXL', stock: 1 },
        ],
        defaultSize: 'L',
        size: 'Opsi Size: S (2) · M (4) · L (5) · XL (3) · XXL (1)',
        condition: 'Baik · Seam-Seal Steril & Rapat',
        img: '/images/products/jacket/1-jacket-1.jpg',
        gallery: ['/images/products/jacket/1-jacket-1.jpg', '/images/products/jacket/10-jacket-10.jpg'],
        specs: 'Membran 3-Layer GORE-TEX Waterproof 28.000mm · Windproof 100% · Ventilasi Pit-Zip · StormHood.',
        guideTitle: "Panduan Layering & Penggunaan Jaket Arc'teryx Beta AR",
        guideTime: 'Sistem 3-Layer Pendakian',
        guideSteps: [
          { step: '01 · Base Layer', desc: 'Gunakan pakaian dalam berbahan quick-dry/merino (hindari katun yang menyerap keringat).' },
          { step: '02 · Mid Layer (Insulasi)', desc: 'Tambahkan fleece/inner polar saat suhu turun di bawah 12°C.' },
          { step: '03 · Outer Shell & Pit-Zip', desc: "Kenakan jaket Arc'teryx Beta AR sebagai penahan angin/hujan; buka ritsleting ketiak (pit-zip) saat menanjak." },
          { step: '04 · Pengaturan Hood & Cuff', desc: 'Tarik stopper tudung kepala dan velcro pergelangan tangan agar air hujan tidak merembes.' }
        ],
        guideWarning: 'Jangan mencuci jaket dengan deterjen pelembut (softener) atau menyetrika membran waterproof.'
      },
      {
        id: 4,
        serial: 'GR-EQ//BOT-04',
        brand: 'SALOMON',
        elevGrade: 'CONTAGRIP · ANKLE LOCK',
        name: 'Salomon Quest 4 GTX',
        category: 'Sepatu',
        rentPrice: 55000,
        buyPrice: 1120000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 4,
        totalStock: 12,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Ukuran Sepatu (EUR)',
        sizeOptions: [
          { label: '39', stock: 1 },
          { label: '40', stock: 2 },
          { label: '41', stock: 3 },
          { label: '42', stock: 4 },
          { label: '43', stock: 2 },
          { label: '44', stock: 1 },
        ],
        defaultSize: '42',
        size: 'Opsi Size: 39 (1) · 40 (2) · 41 (3) · 42 (4) · 43 (2) · 44 (1)',
        condition: 'Baik · Outsole Tebal & Steril',
        img: '/images/products/hiking-shoes/1-hiking-shoes-1.jpg',
        gallery: ['/images/products/hiking-shoes/1-hiking-shoes-1.jpg', '/images/products/hiking-shoes/10-hiking-shoes-10.jpg'],
        specs: 'Upper: Nubuck Leather + GORE-TEX Membrane · Outsole: All-Terrain Contagrip · 4D Advanced Chassis.',
        guideTitle: 'Panduan Pemakaian & Ikatan Tali Sepatu Salomon Quest 4 GTX',
        guideTime: 'Teknik Heel-Lock Lacing',
        guideSteps: [
          { step: '01 · Kaos Kaki Trekking', desc: 'Gunakan kaos kaki tebal di atas mata kaki untuk mencegah lecet (blister).' },
          { step: '02 · Saat Menanjak', desc: 'Longgarkan sedikit ikatan di kait paling atas agar pergelangan kaki fleksibel melangkah.' },
          { step: '03 · Saat Turun Gunung', desc: 'Kencangkan simpul pengunci tumit (heel-lock) agar jari kaki tidak menabrak ujung depan sepatu.' },
          { step: '04 · Pembersihan Lumpur', desc: 'Cukup bilas lumpur di outsole; jangan menjemur sepatu kulit langsung di dekat bara api unggun.' }
        ],
        guideWarning: 'Jangan mengeringkan sepatu di atas bara api karena dapat merusak lem outsole Contagrip.'
      },
      {
        id: 5,
        serial: 'GR-EQ//SLB-05',
        brand: 'NATUREHIKE',
        elevGrade: '-5°C · THERMAL MUMMY',
        name: 'Naturehike Polar Down',
        category: 'Sleeping Bag',
        rentPrice: 30000,
        buyPrice: 420000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 6,
        totalStock: 10,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Ukuran Panjang Badan',
        sizeOptions: [
          { label: 'Regular (≤175cm)', stock: 6 },
          { label: 'Long (≤190cm)', stock: 4 },
        ],
        defaultSize: 'Regular (≤175cm)',
        size: 'Opsi Size: Regular (6) · Long (4)',
        condition: 'Baik · Sanitasi Uap & Bersih',
        img: '/images/products/sleeping-bag/1-sleeping-bag-1.jpg',
        gallery: ['/images/products/sleeping-bag/1-sleeping-bag-1.jpg', '/images/products/sleeping-bag/2-sleeping-bag-2.jpg'],
        specs: 'Comfort Rating: 0°C s.d. -5°C · Inner: Thermal Down & Fleece · Outer: 400T Water-Repellent Nylon.',
        guideTitle: 'Panduan Tidur Hangat & Cara Menggulung Naturehike Polar Down',
        guideTime: 'Isolasi Termal Maksimal',
        guideSteps: [
          { step: '01 · Gunakan Matras Alas', desc: 'Selalu gelar matras di bawah sleeping bag agar hawa dingin tanah tidak menyerap panas tubuh.' },
          { step: '02 · Kembangkan Loft 10 Menit', desc: 'Keluarkan sleeping bag dari kantong kompresi 10 menit sebelum tidur agar serat termal mengembang.' },
          { step: '03 · Tarik Drawcord Tudung', desc: 'Kencangkan tali kerut di sekitar kepala dan leher untuk mengunci udara hangat di dalam.' },
          { step: '04 · Masukkan ke Stuff Sack', desc: 'Saat mengemas, masukkan dari bagian kaki lebih dulu sambil ditekan agar udara keluar.' }
        ],
        guideWarning: 'Selalu lapisi bagian luar dengan drybag/plastik di dalam carrier agar tetap kering 100%.'
      },
      {
        id: 6,
        serial: 'GR-EQ//STV-06',
        brand: 'KOVEA',
        elevGrade: '3200W · ROTARY FLAME',
        name: 'Kovea Spider Pro',
        category: 'Masak & Lampu',
        rentPrice: 25000,
        buyPrice: 310000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 5,
        totalStock: 6,
        rentedStock: 1,
        hasSize: false,
        sizeLabel: 'Paket Standar',
        sizeOptions: [
          { label: 'All-Size (Set Cookset)', stock: 5 },
        ],
        defaultSize: 'All-Size (Set Cookset)',
        size: 'All-Size · Tersedia 5 Set Lengkap',
        condition: 'Baik · Pemantik Piezo Aktif',
        img: '/images/products/stove-portable/1-stove-portable-1.jpg',
        gallery: ['/images/products/stove-portable/1-stove-portable-1.jpg', '/images/products/headlamp/1-headlamp-1.jpg'],
        specs: 'Daya Api: 3200W Anti-Flare Preheating Tube · Material: Stainless & Aluminum · Berat Total: 480g.',
        guideTitle: 'Panduan Aman Menyalakan Kompor Kovea Spider Pro',
        guideTime: 'Protokol Keamanan Api',
        guideSteps: [
          { step: '01 · Tutup Katup Dulu', desc: 'Pastikan keran pengatur gas dalam posisi tertutup penuh (+) sebelum memasang tabung gas.' },
          { step: '02 · Pasang di Permukaan Rata', desc: 'Buka kaki penyangga panci penuh dan kunci tabung gas hingga tidak terdengar desisan.' },
          { step: '03 · Nyalakan Pemantik Piezo', desc: 'Putar keran gas perlahan 1/4 putaran lalu tekan tombol pemantik hingga api biru menyala stabil.' },
          { step: '04 · Lepas Tabung Setelah Dingin', desc: 'Matikan keran gas, tunggu tungku dingin 3 menit, lalu lepaskan tabung sebelum dikemas.' }
        ],
        guideWarning: 'Wajib digunakan di luar tenda atau di area vestibule terbuka dengan sirkulasi udara lancar.'
      },
      {
        id: 7,
        serial: 'GR-EQ//TND-07',
        brand: 'NATUREHIKE',
        elevGrade: 'ULTRALIGHT 20D · SILNYLON',
        name: 'Naturehike Cloud Up Ultralight',
        category: 'Tenda',
        rentPrice: 70000,
        buyPrice: 1480000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 5,
        totalStock: 8,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Kapasitas Ultralight',
        sizeOptions: [
          { label: '1P Solo', stock: 2 },
          { label: '2P Ultralight', stock: 5 },
          { label: '3P Trek', stock: 3 },
        ],
        defaultSize: '2P Ultralight',
        size: 'Opsi Size: 1P (2) · 2P (5) · 3P (3)',
        condition: 'Baik · Frame DAC Y-Pole & Footprint Lengkap',
        img: '/images/products/tenda/3-tenda-3.jpg',
        gallery: ['/images/products/tenda/3-tenda-3.jpg', '/images/products/tenda/4-tenda-4.jpg', '/images/products/tenda/5-tenda-5.jpg'],
        specs: 'Flysheet: 20D Silicone Coated Nylon PU 4000mm · Pole: 7001 Aluminum Y-Structure · Bobot: 1.45 kg.',
        guideTitle: 'Panduan Mendirikan Tenda Naturehike Cloud Up Y-Pole',
        guideTime: '± 5 Menit Pemasangan Cepat · 1 Orang',
        guideSteps: [
          { step: '01 · Gelar Footprint & Inner', desc: 'Bentangkan footprint sesuai bentuk heksagonal inner tent dan pasak kedua sudut belakang.' },
          { step: '02 · Rangkai Satu Frame Y-Pole', desc: 'Sambungkan rangkaian frame Y-Pole tunggal hingga terkunci otomatis oleh shock-cord.' },
          { step: '03 · Cantolkan Hook Inner', desc: 'Pasang seluruh kait plastik inner tent ke batang Y-Pole sampai kubah berdiri tegak.' },
          { step: '04 · Tutup Flysheet & Vestibule', desc: 'Pasang flysheet 20D Silnylon, kaitkan buckle sudut, dan tarik pasak vestibule depan.' }
        ],
        guideWarning: 'Hindari menarik ritsleting vestibule secara paksa saat kain flysheet terlalu tegang.'
      },
      {
        id: 8,
        serial: 'GR-EQ//TND-08',
        brand: 'REI CO-OP',
        elevGrade: 'BASECAMP DOME · WIND-SHIELD',
        name: 'REI Co-op Base Camp Dome',
        category: 'Tenda',
        rentPrice: 110000,
        buyPrice: 2450000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 3,
        totalStock: 6,
        rentedStock: 1,
        hasSize: true,
        sizeLabel: 'Kapasitas Tim / Keluarga',
        sizeOptions: [
          { label: '4P Dome', stock: 3 },
          { label: '6P Expedition', stock: 2 },
        ],
        defaultSize: '4P Dome',
        size: 'Opsi Size: 4P (3) · 6P (2)',
        condition: 'Baik · 4-Pole Geodesic Tahan Angin Kencang',
        img: '/images/products/tenda/6-tenda-6.jpg',
        gallery: ['/images/products/tenda/6-tenda-6.jpg', '/images/products/tenda/7-tenda-7.jpg', '/images/products/tenda/8-tenda-8.jpg'],
        specs: 'Struktur 4-Pole Geodesic Dome · 2 Pintu Vestibule Luas · Rainfly 75D Polyester Taffeta PU 3500mm.',
        guideTitle: 'Panduan Pemasangan Tenda Tim REI Co-op Base Camp Dome',
        guideTime: '± 10 Menit Pemasangan · 2–3 Orang',
        guideSteps: [
          { step: '01 · Bentangkan Tapak Utama', desc: 'Pilih area lapang minimal 3x3 meter dan gelar lantai tenda beserta footprint pelindung.' },
          { step: '02 · Silangkan 2 Frame Utama', desc: 'Masukkan 2 frame utama diagonal melalui sleeve tengah untuk membentuk kubah dasar.' },
          { step: '03 · Pasang 2 Frame Sayap', desc: 'Tambahkan 2 frame penyangga sisi untuk memperluas ruang kepala dan teras vestibule.' },
          { step: '04 · Kencangkan 8 Titik Guyline', desc: 'Pasang flysheet penuh dan tancapkan pasak badai di ke-8 sudut untuk stabilitas puncak.' }
        ],
        guideWarning: 'Bagi beban bawaan tenda (inner, flysheet, dan frame) ke 2 anggota tim agar distribusi beban carrier merata.'
      },
      {
        id: 9,
        serial: 'GR-EQ//CRR-09',
        brand: 'DEUTER',
        elevGrade: 'AIRCONTACT · VARIQUICK',
        name: 'Deuter Aircontact Core',
        category: 'Carrier',
        rentPrice: 65000,
        buyPrice: 1380000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 4,
        totalStock: 8,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Kapasitas Liter',
        sizeOptions: [
          { label: '50+10L', stock: 4 },
          { label: '60+10L', stock: 3 },
          { label: '70+10L', stock: 2 },
        ],
        defaultSize: '50+10L',
        size: 'Opsi Size: 50+10L (4) · 60+10L (3) · 70+10L (2)',
        condition: 'Baik · Busa Aircontact & Raincover Lengkap',
        img: '/images/products/backpack-carrier/3-backpack-carrier-3.jpg',
        gallery: ['/images/products/backpack-carrier/3-backpack-carrier-3.jpg', '/images/products/backpack-carrier/4-backpack-carrier-4.jpg', '/images/products/backpack-carrier/5-backpack-carrier-5.jpg'],
        specs: 'Material: 500D Textura Polyamide · Sistem Torso VariQuick Adjustable · Y-Frame Aluminum · Bukaan Depan J-Zip.',
        guideTitle: 'Panduan Penyetelan VariQuick & Packing Deuter Aircontact',
        guideTime: '± 4 Menit Penyesuaian Torso',
        guideSteps: [
          { step: '01 · Atur Tinggi VariQuick', desc: 'Lepas velcro panel punggung dan sesuaikan ketinggian shoulder strap dengan panjang tulang punggung.' },
          { step: '02 · Manfaatkan Bukaan J-Zip', desc: 'Gunakan ritsleting depan berbentuk J untuk mengambil barang di tengah carrier tanpa membongkar isi atas.' },
          { step: '03 · Kunci VariFlex Hipfin', desc: 'Posisikan bantalan pinggul tepat di tulang iliaka lalu tarik tali pengencang ke arah depan.' },
          { step: '04 · Tarik Load Lifter 45°', desc: 'Kencangkan tali penarik di atas bahu hingga membentuk sudut 45 derajat agar carrier rapat ke punggung.' }
        ],
        guideWarning: 'Pastikan beban maksimum tidak melebihi 22 kg dan seluruh strap dikencangkan agar tidak tersangkut dahan.'
      },
      {
        id: 10,
        serial: 'GR-EQ//CRR-10',
        brand: 'GREGORY',
        elevGrade: 'FREEFLOAT · SUMMIT PACK',
        name: 'Gregory Zulu Trekking Pack',
        category: 'Carrier',
        rentPrice: 45000,
        buyPrice: 980000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 5,
        totalStock: 9,
        rentedStock: 1,
        hasSize: true,
        sizeLabel: 'Kapasitas Daypack / Semi-Carrier',
        sizeOptions: [
          { label: '35L Summit', stock: 3 },
          { label: '45L Multi-Day', stock: 5 },
          { label: '55L Trek', stock: 2 },
        ],
        defaultSize: '45L Multi-Day',
        size: 'Opsi Size: 35L (3) · 45L (5) · 55L (2)',
        condition: 'Baik · Jaring Ventilasi Punggung Kencang',
        img: '/images/products/backpack-carrier/6-backpack-carrier-6.jpg',
        gallery: ['/images/products/backpack-carrier/6-backpack-carrier-6.jpg', '/images/products/backpack-carrier/7-backpack-carrier-7.jpg', '/images/products/backpack-carrier/8-backpack-carrier-8.jpg'],
        specs: 'FreeFloat Dynamic Suspension · 400D Ripstop Polyester · Kantong Hipbelt Lebar · Kompatibel Water Bladder 3L.',
        guideTitle: 'Panduan Packing Ringkas & Summit Attack Gregory Zulu',
        guideTime: '± 3 Menit Persiapan Jalur',
        guideSteps: [
          { step: '01 · Pasang Water Bladder', desc: 'Gantung kantong air di slot internal dan keluarkan selang minum melalui lubang H2O di bahu kanan.' },
          { step: '02 · Distribusi Beban Tengah', desc: 'Tempatkan jaket cadangan dan logistik berat di dekat jaring punggung FreeFloat.' },
          { step: '03 · Kaitkan Trekking Pole', desc: 'Gunakan loop elastis di sisi depan kiri untuk mengikat trekking pole saat melewati jalur scrambling.' },
          { step: '04 · Sesuaikan Sternum Strap', desc: 'Geser klip dada setinggi 5 cm di bawah tulang selangka agar pernapasan tetap lega saat menanjak.' }
        ],
        guideWarning: 'Jangan menaruh benda tajam tanpa pelindung langsung menempel pada jaring mesh punggung.'
      },
      {
        id: 11,
        serial: 'GR-EQ//SLB-11',
        brand: 'EIGER',
        elevGrade: 'THERMAL HOOD · SLEEP SYSTEM',
        name: 'Eiger Sleep Sack Mummy 600',
        category: 'Sleeping Bag',
        rentPrice: 25000,
        buyPrice: 365000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 6,
        totalStock: 11,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Ukuran Kantong Tidur',
        sizeOptions: [
          { label: 'Regular (205×75cm)', stock: 6 },
          { label: 'Large (220×80cm)', stock: 4 },
        ],
        defaultSize: 'Regular (205×75cm)',
        size: 'Opsi Size: Regular (6) · Large (4)',
        condition: 'Baik · Ritsleting 2-Arah & Bersih Wangi',
        img: '/images/products/sleeping-bag/3-sleeping-bag-3.jpg',
        gallery: ['/images/products/sleeping-bag/3-sleeping-bag-3.jpg', '/images/products/sleeping-bag/4-sleeping-bag-4.jpg'],
        specs: 'Insulasi: Hollow Fiber Dacron 600g · Comfort: 5°C · Extreme: -2°C · Ritsleting Anti-Snag Dua Arah.',
        guideTitle: 'Panduan Penggunaan & Pengemasan Eiger Sleep Sack 600',
        guideTime: '± 2 Menit Pengemasan Kompresi',
        guideSteps: [
          { step: '01 · Kebaskan Sebelum Dipakai', desc: 'Keluarkan dari kantong dan kebaskan 3–4 kali agar serat hollow fiber kembali mengembang rata.' },
          { step: '02 · Tutup Draft Collar Leher', desc: 'Rapatkan velcro di bagian kerah agar udara hangat tubuh tidak keluar saat tidur miring.' },
          { step: '03 · Angin-anginkan Pagi Hari', desc: 'Buka ritsleting penuh selama 10 menit di pagi hari untuk menghilangkan kelembapan sisa napas.' },
          { step: '04 · Tarik 4 Strap Kompresi', desc: 'Setelah masuk ke kantong, tarik 4 tali kompresi secara menyilang hingga ukurannya ringkas.' }
        ],
        guideWarning: 'Hindari tidur menggunakan pakaian basah terkena hujan di dalam sleeping bag karena menurunkan daya insulasi.'
      },
      {
        id: 12,
        serial: 'GR-EQ//SLB-12',
        brand: 'SEA TO SUMMIT',
        elevGrade: 'R-VALUE 4.2 · ULTRALIGHT PAD',
        name: 'Sea to Summit Ultralight Mat & Pillow',
        category: 'Sleeping Bag',
        rentPrice: 22000,
        buyPrice: 490000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 5,
        totalStock: 9,
        rentedStock: 1,
        hasSize: true,
        sizeLabel: 'Paket Matras & Bantal',
        sizeOptions: [
          { label: 'Regular Pad + Pillow', stock: 5 },
          { label: 'Large Pad + Pillow', stock: 3 },
        ],
        defaultSize: 'Regular Pad + Pillow',
        size: 'Opsi Size: Regular Set (5) · Large Set (3)',
        condition: 'Baik · Katup Multi-Function Anti Bocor',
        img: '/images/products/sleeping-bag/5-sleeping-bag-5.jpg',
        gallery: ['/images/products/sleeping-bag/5-sleeping-bag-5.jpg', '/images/products/sleeping-bag/2-sleeping-bag-2.jpg'],
        specs: 'Air Sprung Cells 40D Ripstop Nylon · Termasuk Pompa Airstream Sack & Bantal Aeros Ultralight · Berat 480g.',
        guideTitle: 'Panduan Mengembangkan Matras Udara Sea to Summit',
        guideTime: '± 2 Menit Pompa Kantong Udara',
        guideSteps: [
          { step: '01 · Pastikan Lantai Tenda Bersih', desc: 'Periksa tidak ada kerikil tajam atau duri di bawah lantai tenda sebelum menggelar matras udara.' },
          { step: '02 · Gunakan Katup Satu Arah', desc: 'Buka penutup katup bagian atas (mode inflate) dan hubungkan ujung kantong pompa Airstream.' },
          { step: '03 · Pompa 3–4 Kali Tiupan Kantong', desc: 'Tangkap udara ke dalam kantong pompa, gulung ujungnya, dan dorong udara masuk ke sel matras.' },
          { step: '04 · Kempeskan Instan (Deflate)', desc: 'Saat berkemas, tarik katup bagian dasar untuk membuang seluruh udara dalam 3 detik lalu gulung.' }
        ],
        guideWarning: 'Gunakan kantong pompa bawaan (jangan ditiup langsung dengan mulut) agar uap air napas tidak mengembun di dalam matras.'
      },
      {
        id: 13,
        serial: 'GR-EQ//JKT-13',
        brand: 'THE NORTH FACE',
        elevGrade: '700-FILL DOWN · SUMMIT THERMAL',
        name: 'The North Face Summit Down Parka',
        category: 'Jaket',
        rentPrice: 55000,
        buyPrice: 1580000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 4,
        totalStock: 12,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Ukuran Jaket Down',
        sizeOptions: [
          { label: 'S', stock: 2 },
          { label: 'M', stock: 3 },
          { label: 'L', stock: 4 },
          { label: 'XL', stock: 3 },
        ],
        defaultSize: 'L',
        size: 'Opsi Size: S (2) · M (3) · L (4) · XL (3)',
        condition: 'Baik · Loft Bulu Angsa Mengembang Penuh',
        img: '/images/products/jacket/2-jacket-2.jpg',
        gallery: ['/images/products/jacket/2-jacket-2.jpg', '/images/products/jacket/3-jacket-3.jpg', '/images/products/jacket/4-jacket-4.jpg'],
        specs: 'Insulasi: 700-Fill ProDown Water-Repellent · Shell: Pertex Quantum Ripstop Windproof · Kantong Internal Goggle.',
        guideTitle: 'Panduan Pemakaian Jaket Bulu Angsa TNF Summit Parka',
        guideTime: 'Insulasi Suhu Dingin Ekstrem (-5°C)',
        guideSteps: [
          { step: '01 · Kenakan Saat Camp / Summit', desc: 'Gunakan jaket down saat berhenti istirahat di camp atau saat summit attack dini hari yang membeku.' },
          { step: '02 · Hindari Keringat Berlebih', desc: 'Lepas jaket down ketika trekking siang hari yang terik agar bulu angsa tidak lembap oleh keringat.' },
          { step: '03 · Lapisi Hardshell Saat Hujan', desc: 'Jika turun hujan deras, lapisi bagian luar dengan jaket hardshell waterproof.' },
          { step: '04 · Simpan di Kantong Drysack', desc: 'Kemas ke dalam stuff-sack kedap air saat dimasukkan ke dalam carrier.' }
        ],
        guideWarning: 'Jangan menindih jaket down dengan beban berat dalam keadaan basah agar loft bulu angsa tetap awet.'
      },
      {
        id: 14,
        serial: 'GR-EQ//JKT-14',
        brand: 'PATAGONIA',
        elevGrade: 'H2NO SHELL · ALPINE ANORAK',
        name: 'Patagonia Torrentshell 3L Jacket',
        category: 'Jaket',
        rentPrice: 45000,
        buyPrice: 1220000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 5,
        totalStock: 14,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Ukuran Jaket (Unisex)',
        sizeOptions: [
          { label: 'S', stock: 3 },
          { label: 'M', stock: 4 },
          { label: 'L', stock: 5 },
          { label: 'XL', stock: 2 },
        ],
        defaultSize: 'M',
        size: 'Opsi Size: S (3) · M (4) · L (5) · XL (2)',
        condition: 'Baik · Lapisan DWR Anti-Air Aktif',
        img: '/images/products/jacket/5-jacket-5.jpg',
        gallery: ['/images/products/jacket/5-jacket-5.jpg', '/images/products/jacket/6-jacket-6.jpg', '/images/products/jacket/7-jacket-7.jpg'],
        specs: 'H2No Performance Standard 3-Layer Waterproof/Breathable · 100% Recycled Nylon Ripstop · Dual Pit-Zips.',
        guideTitle: 'Panduan Pengaturan Ventilasi Patagonia Torrentshell 3L',
        guideTime: 'Perlindungan Hujan & Angin Puncak',
        guideSteps: [
          { step: '01 · Sesuaikan Visor Tudung', desc: 'Atur kawat visor di tudung kepala dan tarik cord belakang agar pandangan tetap luas saat hujan.' },
          { step: '02 · Buka Pit-Zip Saat Menanjak', desc: 'Buka ritsleting ventilasi di bawah lengan untuk membuang uap panas tubuh tanpa kemasukan air.' },
          { step: '03 · Kunci Hem Drawcord', desc: 'Tarik tali karet di pinggang bawah jaket agar angin lembah tidak masuk dari bawah.' },
          { step: '04 · Lipat ke Kantong Sendiri', desc: 'Saat cuaca cerah, lipat jaket masuk ke dalam saku kiri yang dilengkapi loop carabiner.' }
        ],
        guideWarning: 'Jauhkan kain jaket dari percikan bara api unggun atau kompor lapangan.'
      },
      {
        id: 15,
        serial: 'GR-EQ//BOT-15',
        brand: 'MERRELL',
        elevGrade: 'VIBRAM TC5+ · MID WATERPROOF',
        name: 'Merrell Moab 3 Mid GTX',
        category: 'Sepatu',
        rentPrice: 50000,
        buyPrice: 1050000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 4,
        totalStock: 13,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Ukuran Sepatu (EUR)',
        sizeOptions: [
          { label: '39', stock: 2 },
          { label: '40', stock: 3 },
          { label: '41', stock: 3 },
          { label: '42', stock: 4 },
          { label: '43', stock: 3 },
          { label: '44', stock: 2 },
        ],
        defaultSize: '42',
        size: 'Opsi Size: 39 (2) · 40 (3) · 41 (3) · 42 (4) · 43 (3) · 44 (2)',
        condition: 'Baik · Sol Vibram & Insole Nyaman',
        img: '/images/products/hiking-shoes/2-hiking-shoes-2.jpg',
        gallery: ['/images/products/hiking-shoes/2-hiking-shoes-2.jpg', '/images/products/hiking-shoes/3-hiking-shoes-3.jpg', '/images/products/hiking-shoes/4-hiking-shoes-4.jpg'],
        specs: 'Pig Suede Leather & Breathable Mesh · GORE-TEX Waterproof Membrane · Vibram TC5+ Outsole 5mm Lug.',
        guideTitle: 'Panduan Kenyamanan Trekking Merrell Moab 3 Mid GTX',
        guideTime: 'All-Day Trekking Support',
        guideSteps: [
          { step: '01 · Pilih Ukuran +0.5/1 Nomor', desc: 'Gunakan ukuran setengah atau satu nomor di atas sepatu harian untuk ruang gerak jari saat turun.' },
          { step: '02 · Masukkan Lidah Bellows', desc: 'Pastikan lipatan lidah sepatu (bellows tongue) rapi agar kerikil dan pasir vulkanik tidak masuk.' },
          { step: '03 · Kaitkan Hook Ankle', desc: 'Silangkan tali sepatu pada dua hook besi teratas untuk menopang engkel di jalur berbatu.' },
          { step: '04 · Lepas Insole Saat Menganginkan', desc: 'Keluarkan insole Kinetic Fit saat malam di tenda agar bagian dalam sepatu tetap segar.' }
        ],
        guideWarning: 'Cuci lumpur hanya menggunakan air bersih dan sikat halus sebelum dikembalikan ke basecamp.'
      },
      {
        id: 16,
        serial: 'GR-EQ//TRS-16',
        brand: 'SALOMON',
        elevGrade: 'QUICKLACE · MUD CONTAGRIP',
        name: 'Salomon Speedcross 6 Trail Run',
        category: 'Sepatu',
        rentPrice: 45000,
        buyPrice: 990000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 4,
        totalStock: 10,
        rentedStock: 1,
        hasSize: true,
        sizeLabel: 'Ukuran Trail Run (EUR)',
        sizeOptions: [
          { label: '39', stock: 2 },
          { label: '40', stock: 3 },
          { label: '41', stock: 4 },
          { label: '42', stock: 4 },
          { label: '43', stock: 2 },
        ],
        defaultSize: '41',
        size: 'Opsi Size: 39 (2) · 40 (3) · 41 (4) · 42 (4) · 43 (2)',
        condition: 'Baik · Sistem Quicklace & Lug Tajam',
        img: '/images/products/trail-run-shoes/1-trail-run-shoes-1.jpg',
        gallery: ['/images/products/trail-run-shoes/1-trail-run-shoes-1.jpg', '/images/products/trail-run-shoes/2-trail-run-shoes-2.jpg', '/images/products/trail-run-shoes/3-trail-run-shoes-3.jpg'],
        specs: 'Mud Contagrip Deep Chevron Lugs · EnergyCell+ Midsole · SensiFit Construction · Quicklace One-Pull.',
        guideTitle: 'Panduan Penguncian Quicklace Salomon Speedcross 6',
        guideTime: 'Fast-Hike & Trail Running',
        guideSteps: [
          { step: '01 · Tarik Tuas Quicklace', desc: 'Pegang pengunci tengah dan tarik tali kevlar Quicklace hingga sepatu memeluk punggung kaki secara merata.' },
          { step: '02 · Simpan Sisa Tali di Lace Pocket', desc: 'Selipkan pengunci dan sisa loop tali ke dalam kantong kecil di lidah sepatu agar tidak tersangkut akar.' },
          { step: '03 · Pijakan Lug Chevron', desc: 'Manfaatkan tapak chevron agresif saat menapak tanah basah, rumput savana, dan jalur kerikil.' },
          { step: '04 · Longgarkan dengan Tekan Tombol', desc: 'Tekan kedua sisi klip pengunci saat akan melepas sepatu tanpa perlu membuka ikatan manual.' }
        ],
        guideWarning: 'Jangan menggunting atau menyimpulkan tali Quicklace kevlar; gunakan kantong lidah sepatu.'
      },
      {
        id: 17,
        serial: 'GR-EQ//TRS-17',
        brand: 'HOKA',
        elevGrade: 'VIBRAM MEGAGRIP · MAX CUSHION',
        name: 'Hoka Speedgoat 5 Trail Shoes',
        category: 'Sepatu',
        rentPrice: 48000,
        buyPrice: 1080000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 3,
        totalStock: 9,
        rentedStock: 1,
        hasSize: true,
        sizeLabel: 'Ukuran Sepatu (EUR)',
        sizeOptions: [
          { label: '40', stock: 2 },
          { label: '41', stock: 3 },
          { label: '42', stock: 3 },
          { label: '43', stock: 2 },
          { label: '44', stock: 1 },
        ],
        defaultSize: '42',
        size: 'Opsi Size: 40 (2) · 41 (3) · 42 (3) · 43 (2) · 44 (1)',
        condition: 'Baik · Bantalan CMEVA Empuk & Megagrip Utuh',
        img: '/images/products/trail-run-shoes/4-trail-run-shoes-4.jpg',
        gallery: ['/images/products/trail-run-shoes/4-trail-run-shoes-4.jpg', '/images/products/trail-run-shoes/5-trail-run-shoes-5.jpg', '/images/products/trail-run-shoes/6-trail-run-shoes-6.jpg'],
        specs: 'Vibram Megagrip with Traction Lug 5mm · Double-Layer Jacquard Engineered Mesh · Late-Stage Meta-Rocker.',
        guideTitle: 'Panduan Penggunaan Hoka Speedgoat 5 untuk Long-Trail',
        guideTime: 'Redaman Lutut Maksimal',
        guideSteps: [
          { step: '01 · Posisikan Tumit ke Belakang', desc: 'Ketukkan tumit ke tanah sebelum mengikat tali agar tumit terkunci di heel-cup.' },
          { step: '02 · Gunakan Lubang Lace Terakhir', desc: 'Masukkan tali ke lubang ekstra di kerah sepatu untuk mencegah selip saat turunan curam.' },
          { step: '03 · Nikmati Roll Meta-Rocker', desc: 'Biarkan geometri sol melengkung membantu transisi langkah dari tumit ke ujung kaki secara efisien.' },
          { step: '04 · Bersihkan Sela Traction Lug', desc: 'Ketukkan kedua sol sepatu setelah melewati tanah liat agar daya cengkeram Vibram Megagrip tetap optimal.' }
        ],
        guideWarning: 'Hindari merendam sepatu dengan deterjen keras agar daya rekat midsole CMEVA tetap prima.'
      },
      {
        id: 18,
        serial: 'GR-EQ//STV-18',
        brand: 'JETBOIL',
        elevGrade: 'FLUXRING · 100-SEC BOIL',
        name: 'Jetboil Flash Cooking System',
        category: 'Masak & Lampu',
        rentPrice: 35000,
        buyPrice: 780000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 4,
        totalStock: 7,
        rentedStock: 1,
        hasSize: true,
        sizeLabel: 'Kapasitas Cup FluxRing',
        sizeOptions: [
          { label: '1.0L FluxRing Set', stock: 4 },
          { label: '1.8L Sumo Group Set', stock: 2 },
        ],
        defaultSize: '1.0L FluxRing Set',
        size: 'Opsi Size: 1.0L Set (4) · 1.8L Group Set (2)',
        condition: 'Baik · Indikator Panas Thermochromatic Aktif',
        img: '/images/products/stove-portable/2-stove-portable-2.jpg',
        gallery: ['/images/products/stove-portable/2-stove-portable-2.jpg', '/images/products/stove-portable/3-stove-portable-3.jpg', '/images/products/stove-portable/4-stove-portable-4.jpg'],
        specs: 'Mendidihkan 0.5L Air dalam 100 Detik · FluxRing Heat Exchanger · Lapisan Neoprene dengan Indikator Suhu.',
        guideTitle: 'Panduan Memasak Cepat Jetboil Flash Cooking System',
        guideTime: '± 100 Detik Air Mendidih',
        guideSteps: [
          { step: '01 · Keluarkan Burner dari Cup', desc: 'Buka tutup atas cup Jetboil dan keluarkan unit burner, kaki stabilizer, serta penyangga panci.' },
          { step: '02 · Pasang Stabilizer & Gas', desc: 'Kaitkan kaki segitiga stabilizer di bawah tabung gas canister lalu putar burner ke katup tabung.' },
          { step: '03 · Kunci Cup & Nyalakan Api', desc: 'Isi air maksimal batas garis dalam cup, nyalakan pemantik piezo, lalu putar cup 90° ke atas burner.' },
          { step: '04 · Pantau Indikator Oranye', desc: 'Logo api di sarung neoprene akan berubah warna menjadi oranye terang saat air di dalam sudah mendidih.' }
        ],
        guideWarning: 'Jangan pernah menyalakan burner Jetboil dengan cup dalam keadaan kosong tanpa air.'
      },
      {
        id: 19,
        serial: 'GR-EQ//HDL-19',
        brand: 'BLACK DIAMOND',
        elevGrade: '450 LUMENS · IP67 WATERPROOF',
        name: 'Black Diamond Spot 400 Headlamp',
        category: 'Masak & Lampu',
        rentPrice: 18000,
        buyPrice: 380000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 8,
        totalStock: 14,
        rentedStock: 3,
        hasSize: true,
        sizeLabel: 'Paket Baterai',
        sizeOptions: [
          { label: 'Unit + Rechargeable BD1500', stock: 8 },
          { label: 'Unit + Extra Pack AAA', stock: 5 },
        ],
        defaultSize: 'Unit + Rechargeable BD1500',
        size: 'Opsi: Rechargeable (8) · Extra AAA (5)',
        condition: 'Baik · Baterai Penuh 100% & Strap Elastis Bersih',
        img: '/images/products/headlamp/1-headlamp-1.jpg',
        gallery: ['/images/products/headlamp/1-headlamp-1.jpg', '/images/products/headlamp/2-headlamp-2.jpg', '/images/products/headlamp/3-headlamp-3.jpg'],
        specs: 'Output Maks: 400–450 Lumens · Jarak Sorot: 100m · Mode Red Night-Vision · PowerTap Touch · IP67 Waterproof.',
        guideTitle: 'Panduan Mode Cahaya & Lock Black Diamond Spot 400',
        guideTime: 'Summit Attack Night-Vision',
        guideSteps: [
          { step: '01 · Aktifkan Digital Lock', desc: 'Tekan kedua tombol atas bersamaan selama 3 detik saat disimpan di carrier agar tidak menyala sendiri.' },
          { step: '02 · Atur Dimming Redup/Terang', desc: 'Tahan tombol utama untuk menurunkan atau menaikkan intensitas lumen sesuai jarak pandang kabut.' },
          { step: '03 · Sentuh Sisi Kanan (PowerTap)', desc: 'Ketuk bodi samping kanan headlamp satu kali untuk beralih instan ke sorotan maksimal 400 lumen.' },
          { step: '04 · Gunakan Mode Lampu Merah', desc: 'Aktifkan lampu merah saat berada di dalam tenda atau camp agar tidak menyilaukan mata rekan tim.' }
        ],
        guideWarning: 'Gunakan cahaya kuning/redup atau posisi lampu menunduk saat menembus kabut tebal agar cahaya tidak memantul balik.'
      },
      {
        id: 20,
        serial: 'GR-EQ//FLS-20',
        brand: 'FENIX',
        elevGrade: '1600 LUMENS · USB-C TACTICAL',
        name: 'Fenix PD36R Pro Tactical Flashlight',
        category: 'Masak & Lampu',
        rentPrice: 20000,
        buyPrice: 460000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 6,
        totalStock: 10,
        rentedStock: 1,
        hasSize: true,
        sizeLabel: 'Paket Senter & Diffuser',
        sizeOptions: [
          { label: 'Senter + Baterai 5000mAh', stock: 6 },
          { label: 'Senter + Lampion Diffuser', stock: 4 },
        ],
        defaultSize: 'Senter + Baterai 5000mAh',
        size: 'Opsi: Standard (6) · + Diffuser Lampion (4)',
        condition: 'Baik · Bodi A6061-T6 Aluminum & Baterai Penuh',
        img: '/images/products/flashlight/1-flashlight-1.jpg',
        gallery: ['/images/products/flashlight/1-flashlight-1.jpg', '/images/products/flashlight/2-flashlight-2.jpg', '/images/products/flashlight/3-flashlight-3.jpg'],
        specs: 'Output: 1600 Lumens · Jarak Sorot: 283 Meter · Baterai 21700 Li-ion 5000mAh (Tahan s.d. 42 Jam Eco) · IP68.',
        guideTitle: 'Panduan Penggunaan Senter Fenix PD36R & Diffuser Camp',
        guideTime: 'Penerangan Jalur & Lampion Tenda',
        guideSteps: [
          { step: '01 · Tombol Ekor Taktis', desc: 'Tekan penuh sakelar belakang (tail switch) untuk menyalakan senter pada mode memori terakhir.' },
          { step: '02 · Pilih 5 Level Kecerahan', desc: 'Klik sakelar kecil pendamping untuk berpindah dari mode Eco (30 lm), Low, Med, High, hingga Turbo.' },
          { step: '03 · Pasang Cone Diffuser Putih', desc: 'Tancapkan tudung diffuser putih di kepala senter untuk mengubah sorotan menjadi lampion gantung tenda.' },
          { step: '04 · Cek Indikator Baterai LED', desc: 'Perhatikan lampu indikator di leher senter (Hijau = 85–100%, Merah berkedip = perlu isi ulang USB-C).' }
        ],
        guideWarning: 'Jangan menyorotkan mode Turbo 1600 Lumens langsung ke arah mata pendaki lain dari jarak dekat.'
      },
      {
        id: 21,
        serial: 'GR-EQ//TRK-21',
        brand: 'BLACK DIAMOND',
        elevGrade: 'CARBON Z-POLE · FLICKLOCK PRO',
        name: 'Black Diamond Trail Pro Trekking Pole',
        category: 'Trekking & Aksesori',
        rentPrice: 20000,
        buyPrice: 410000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 7,
        totalStock: 14,
        rentedStock: 3,
        hasSize: true,
        sizeLabel: 'Pilihan Paket Pole',
        sizeOptions: [
          { label: '1 Batang (Single Pole)', stock: 6 },
          { label: 'Sepasang (2 Batang / Pair)', stock: 7 },
        ],
        defaultSize: 'Sepasang (2 Batang / Pair)',
        size: 'Opsi: 1 Batang (6) · Sepasang / 2 Batang (7)',
        condition: 'Baik · Pengunci FlickLock Pro & Mud Basket Utuh',
        img: '/images/products/tracking-pole/1-tracking-pole-1.jpg',
        gallery: ['/images/products/tracking-pole/1-tracking-pole-1.jpg', '/images/products/tracking-pole/2-tracking-pole-2.jpg', '/images/products/tracking-pole/3-tracking-pole-3.jpg'],
        specs: '7075 Aluminum & Carbon Lower Shaft · FlickLock Pro Metal Lever · Cork Ergonomic Grip · Panjang 65–140 cm.',
        guideTitle: 'Panduan Mengatur Panjang Trekking Pole Black Diamond',
        guideTime: 'Mengurangi Beban Lutut 25%',
        guideSteps: [
          { step: '01 · Masukkan Tangan dari Bawah Strap', desc: 'Masukkan telapak tangan dari arah bawah tali wrist-strap lalu genggam grip gabus agar beban ditopang pergelangan.' },
          { step: '02 · Sudut Siku 90° di Jalur Datar', desc: 'Buka tuas FlickLock Pro, tarik batang bawah hingga siku membentuk sudut 90 derajat, lalu kunci tuas.' },
          { step: '03 · Pendekkan 5–10 cm Saat Menanjak', desc: 'Kurangi panjang pole sekitar 5–10 cm pada tanjakan curam untuk daya dorong maksimal.' },
          { step: '04 · Panjangkan 5–10 cm Saat Turun', desc: 'Tambah panjang pole 5–10 cm ketika turun gunung agar pole menumpu tanah lebih dulu dan menahan beban lutut.' }
        ],
        guideWarning: 'Jangan memanjangkan batang melewati garis batas "STOP" agar batang tidak melengkung atau patah.'
      },
      {
        id: 22,
        serial: 'GR-EQ//GLV-22',
        brand: 'THE NORTH FACE',
        elevGrade: 'WINDSTOPPER · E-TIP TOUCH',
        name: 'The North Face Montana Gore-Tex Gloves',
        category: 'Trekking & Aksesori',
        rentPrice: 15000,
        buyPrice: 285000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 6,
        totalStock: 12,
        rentedStock: 2,
        hasSize: true,
        sizeLabel: 'Ukuran Sarung Tangan',
        sizeOptions: [
          { label: 'M', stock: 4 },
          { label: 'L', stock: 6 },
          { label: 'XL', stock: 3 },
        ],
        defaultSize: 'L',
        size: 'Opsi Size: M (4) · L (6) · XL (3)',
        condition: 'Baik · Bagian Dalam Fleece Hangat & Steril',
        img: '/images/products/gloves/1-gloves-1.jpg',
        gallery: ['/images/products/gloves/1-gloves-1.jpg', '/images/products/gloves/2-gloves-2.jpg', '/images/products/gloves/3-gloves-3.jpg'],
        specs: 'DryVent & Windstopper Insert · Heatseeker Eco Thermal Insulation · Etip Touchscreen Compatible Thumb & Index.',
        guideTitle: 'Panduan Pemakaian Sarung Tangan Puncak TNF Montana',
        guideTime: 'Perlindungan Frostnip & Angin Puncak',
        guideSteps: [
          { step: '01 · Pakai Sebelum Tangan Membeku', desc: 'Kenakan sarung tangan sebelum memulai perjalanan summit dini hari agar panas alami jari tetap terjaga.' },
          { step: '02 · Kencangkan Gauntlet Pergelangan', desc: 'Tarik tali pengunci di ujung pergelangan sarung tangan di atas manset jaket untuk menutup celah angin.' },
          { step: '03 · Gunakan Jari E-Tip untuk Layar', desc: 'Ujung ibu jari dan telunjuk dilengkapi konduktor E-Tip sehingga tetap bisa mengoperasikan kamera/HP.' },
          { step: '04 · Kaitkan Klip Pasangan', desc: 'Kaitkan buckle kecil penggabung kiri-kanan saat sarung tangan dilepas agar tidak tercecer satu sisi.' }
        ],
        guideWarning: 'Jangan memegang panci panas atau bara kompor langsung menggunakan telapak sarung tangan sintetis.'
      },
      {
        id: 23,
        serial: 'GR-EQ//HAT-23',
        brand: 'EIGER',
        elevGrade: 'UPF 50+ · TROPICAL VENT',
        name: 'Eiger Rimba Tropic Field Hat',
        category: 'Trekking & Aksesori',
        rentPrice: 12000,
        buyPrice: 175000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 8,
        totalStock: 12,
        rentedStock: 1,
        hasSize: true,
        sizeLabel: 'Ukuran Lingkar Kepala',
        sizeOptions: [
          { label: 'M/L (56–58cm)', stock: 8 },
          { label: 'XL (59–61cm)', stock: 4 },
        ],
        defaultSize: 'M/L (56–58cm)',
        size: 'Opsi Size: M/L (8) · XL (4)',
        condition: 'Baik · Sudah Dicuci Steril & Chin-Strap Lengkap',
        img: '/images/products/hat/1-hat-1.jpg',
        gallery: ['/images/products/hat/1-hat-1.jpg', '/images/products/hat/2-hat-2.jpg', '/images/products/hat/3-hat-3.jpg'],
        specs: 'Ripstop Quick-Dry Nylon · UPF 50+ Sun Protection · Mesh Side Vents · Adjustable Chin Strap Anti-Terbang.',
        guideTitle: 'Panduan Pemakaian Topi Rimba Eiger di Jalur Savana',
        guideTime: 'Perlindungan UV & Angin Punggungan',
        guideSteps: [
          { step: '01 · Atur Stopper Belakang', desc: 'Sesuaikan karet pengencang di bagian belakang kepala agar topi duduk nyaman di atas alis.' },
          { step: '02 · Kunci Chin-Strap di Punggungan', desc: 'Naikkan stopper tali dagu saat melintasi punggungan terbuka agar topi tidak terbang tertiup angin.' },
          { step: '03 · Lipat Brim Samping (Snap Button)', desc: 'Kancingkan kedua sisi daun topi ke atas saat melewati hutan rapat untuk memperluas pandangan samping.' },
          { step: '04 · Cuci & Keringkan Cepat', desc: 'Bahan ripstop quick-dry akan kering dalam 15 menit saat dianginkan di luar tenda.' }
        ],
        guideWarning: 'Selalu kaitkan tali dagu saat berada di area puncak kawah atau tebing berangin kencang.'
      },
      {
        id: 24,
        serial: 'GR-EQ//TRP-24',
        brand: 'ULANZI',
        elevGrade: 'CARBON TRAVEL · 360 BALLHEAD',
        name: 'Ulanzi Zero Y Carbon Travel Tripod',
        category: 'Trekking & Aksesori',
        rentPrice: 30000,
        buyPrice: 650000,
        type: 'SEWA & BELI',
        status: 'Tersedia',
        stock: 4,
        totalStock: 6,
        rentedStock: 1,
        hasSize: true,
        sizeLabel: 'Paket Mount Kamera / HP',
        sizeOptions: [
          { label: 'Tripod + Arca Plate + Clamp HP', stock: 4 },
          { label: 'Tripod + Ballhead Pro', stock: 2 },
        ],
        defaultSize: 'Tripod + Arca Plate + Clamp HP',
        size: 'Opsi: Full Set + Holder HP (4) · Camera Pro (2)',
        condition: 'Baik · Kaki Carbon Ringan & Kunci Flip Rapat',
        img: '/images/products/tripod/1-tripod-1.jpg',
        gallery: ['/images/products/tripod/1-tripod-1.jpg', '/images/products/tripod/2-tripod-2.jpg', '/images/products/tripod/3-tripod-3.jpg'],
        specs: 'Full Carbon Fiber Legs · Bobot Hanya 1.1 kg · Tinggi Maks 156 cm · Beban Maks 18 kg · Termasuk Holder Smartphone.',
        guideTitle: 'Panduan Dokumentasi Sunrise & Astrophotography Tripod',
        guideTime: 'Stabilitas Angin Puncak',
        guideSteps: [
          { step: '01 · Buka Kunci Flip dari Atas', desc: 'Panjangkan segmen kaki karbon yang paling tebal terlebih dahulu untuk stabilitas maksimal.' },
          { step: '02 · Gantungkan Beban di Center Hook', desc: 'Kaitkan tas daypack atau kantong air di pengait bawah tiang tengah agar tripod tahan guncangan angin puncak.' },
          { step: '03 · Kunci Quick-Release Arca', desc: 'Pasang plate kamera atau holder HP pada ballhead 360° dan pastikan tuas pengunci terkunci rapat.' },
          { step: '04 · Bersihkan Pasir Sebelum Melipat', desc: 'Seka debu vulkanik pada kaki karbon sebelum menutup segmen agar mekanisme flip-lock tetap halus.' }
        ],
        guideWarning: 'Jangan meninggalkan kamera di atas tripod tanpa pemberat di bawah center-hook saat angin puncak bertiup kencang.'
      },
    ];

    const PAGE_TO_URL = {
      'beranda': '/',
      'masuk': '/masuk',
      'daftar': '/daftar',
      'katalog': '/katalog',
      'detail-produk': '/detail-produk',
      'cek-ketersediaan': '/cek-ketersediaan',
      'form-pemesanan': '/form-pemesanan',
      'pesanan-saya': '/pesanan-saya',
      'detail-pesanan': '/detail-pesanan',
      'rekomendasi': '/rekomendasi',
      'panduan': '/panduan',
      'profil': '/profil',
      'admin': '/admin-panel',
      'gudang': '/gudang',
      'owner': '/owner',
    };
    const URL_TO_PAGE = Object.fromEntries(Object.entries(PAGE_TO_URL).map(([k, v]) => [v, k]));
    URL_TO_PAGE['/admin'] = 'admin';
    URL_TO_PAGE['/rekomendasi-trip'] = 'rekomendasi';
    URL_TO_PAGE['/akun'] = 'pesanan-saya';
    URL_TO_PAGE['/akun/pesanan'] = 'pesanan-saya';
    URL_TO_PAGE['/akun/profil'] = 'profil';
    URL_TO_PAGE['/pesanan/konfirmasi'] = 'form-pemesanan';

    const savedRole = sessionStorage.getItem('gearora_role');
    const serverRole = @js($initialRole ?? 'guest');
    const serverPage = @js($initialPage ?? 'beranda');
    const serverProductId = Number(@js($initialProductId ?? 3)) || 3;

    const state = {
      role: (['admin', 'gudang', 'owner'].includes(serverPage)) ? serverPage : (savedRole || serverRole),
      page: serverPage,
      isScrolledPastHero: false,
      startDate: '2026-11-26',
      endDate: '2026-11-28',
      selectedCategory: 'Semua',
      selectedTxType: 'Semua',
      selectedStatus: 'Semua',
      searchQuery: '',
      currentProductId: serverProductId,
      selectedSizes: { 1: '4P', 2: '65L (M/L)', 3: 'L', 4: '42', 5: 'Regular (≤175cm)', 6: 'All-Size (Set Cookset)' },
      inPlaceCheckDone: true,
      qty: 1,
      bookingPreset: 'multi', // 'single80k' | 'multi' | 'ten1m'
      accountDropdownOpen: false,
      ownerReportDropdownOpen: false,
      orderTab: 'berjalan',
      orderStatus: 'Diajukan',
      adminMenu: '1. Dashboard',
      adminProductFormOpen: false,
      gudangMenu: 'Dashboard',
      ownerMenu: 'Dashboard',
      rekomShown: true,
      panduanDetailOpen: false,
      profileSavedMsg: false,
      loginErrorDemo: false,
      registerErrorDemo: false,
    };

    function getSelectedSizeObj(p) {
      const chosen = state.selectedSizes[p.id] || p.defaultSize;
      return (p.sizeOptions || []).find(s => s.label === chosen) || (p.sizeOptions ? p.sizeOptions[0] : { label: 'All-Size', stock: p.stock });
    }

    function selectProductSize(productId, sizeLabel, evt) {
      if (evt) evt.stopPropagation();
      state.selectedSizes[productId] = sizeLabel;
      const p = PRODUCTS.find(x => x.id === productId);
      if (p) {
        const sObj = getSelectedSizeObj(p);
        if (state.qty > sObj.stock) state.qty = Math.max(1, sObj.stock);
      }
      renderViewport();
    }

    window.addEventListener('scroll', () => {
      const passed = window.scrollY > 420;
      if (passed !== state.isScrolledPastHero) {
        state.isScrolledPastHero = passed;
        renderNavbar();
      }
    });

    function formatRp(num) {
      return 'Rp ' + Number(num).toLocaleString('id-ID');
    }

    function switchRole(newRole) {
      state.role = newRole;
      try { sessionStorage.setItem('gearora_role', newRole); } catch (e) {}
      if (newRole === 'guest') {
        webfiksApi('/webfiks/api/auth/logout', 'POST', {}, true);
      }
      state.accountDropdownOpen = false;
      state.ownerReportDropdownOpen = false;
      if (newRole === 'admin') goPage('admin');
      else if (newRole === 'gudang') goPage('gudang');
      else if (newRole === 'owner') goPage('owner');
      else if (['admin', 'gudang', 'owner'].includes(state.page)) goPage('beranda');
      else renderAll();
    }

    function goPage(pageName, extra = {}) {
      Object.assign(state, extra);
      state.page = pageName;
      state.accountDropdownOpen = false;
      state.ownerReportDropdownOpen = false;
      if (pageName === 'admin') state.role = 'admin';
      else if (pageName === 'gudang') state.role = 'gudang';
      else if (pageName === 'owner') state.role = 'owner';
      else if (['form-pemesanan', 'pesanan-saya', 'detail-pesanan', 'profil'].includes(pageName) && state.role === 'guest') {
        state.role = 'customer';
      } else if (['beranda', 'katalog', 'detail-produk', 'cek-ketersediaan', 'rekomendasi', 'panduan', 'masuk', 'daftar'].includes(pageName) && ['admin', 'gudang', 'owner'].includes(state.role)) {
        state.role = 'guest';
      }
      try { sessionStorage.setItem('gearora_role', state.role); } catch (e) {}
      const targetPath = PAGE_TO_URL[pageName] || '/';
      const targetUrl = (pageName === 'detail-produk' && state.currentProductId)
        ? targetPath + '?product_id=' + state.currentProductId
        : targetPath;
      if (!extra._fromPopState && (window.location.pathname + window.location.search) !== targetUrl) {
        try {
          window.history.pushState({ page: pageName, role: state.role, currentProductId: state.currentProductId }, '', targetUrl);
        } catch (e) {}
      }
      window.scrollTo({ top: 0, behavior: 'instant' });
      state.isScrolledPastHero = false;
      renderAll();
    }

    // =========================================================================
    // SIGNATURE BRAND HEADER STAMP COMPONENT (+ FLOO SCROLL REVEAL)
    // =========================================================================
    // CLEAN EDITORIAL SECTION HEADER (ZERO AI-SLOP, TITLE CASE)
    // =========================================================================
    const HERO_SCENES = [
      { num: '01', title: 'Persewaan & Penjualan Alat Outdoor', subtitle: 'Perlengkapan pendakian dan berkemah terkurasi dengan pengecekan ketersediaan tanggal secara langsung serta jaminan pemesanan 50% di awal.', img: '/images/editorial/candidate-hero-3.jpg' },
      { num: '02', title: 'Siap Menemani Setiap Jalur Pendakian', subtitle: 'Tenda, carrier, jaket, dan sepatu lapangan yang selalu melewati proses pembersihan serta pengecekan fungsi sebelum diserahkan di basecamp.', img: '/images/editorial/candidate-footer-1.jpg' },
      { num: '03', title: 'Sewa Praktis Sesuai Jadwal Perjalanan', subtitle: 'Pilih ukuran yang sesuai, cek stok langsung pada tanggal keberangkatanmu, dan cukup bayar setengah dari total biaya sewa di awal.', img: '/images/editorial/candidate-hero-2.jpg' },
    ];
    state.heroSceneIdx = 0;

    function setHeroScene(idx) {
      state.heroSceneIdx = idx;
      renderViewport();
    }

    function brandSectionHeader(num, label, title, subtitle = '') {
      return `
        <div data-floo-reveal class="flex flex-col md:flex-row md:items-end justify-between gap-4 mb-10 pb-5 border-b border-sand-line relative">
          <div>
            <div class="flex items-center gap-2.5 text-xs font-medium tracking-widest uppercase text-sage mb-2">
              <span class="font-mono text-trail font-semibold">${num}</span>
              <span class="w-6 h-px bg-sand-line"></span>
              <span>${label}</span>
            </div>
            <h2 class="font-display font-bold text-2xl sm:text-4xl text-ink tracking-tight leading-tight">${title}</h2>
          </div>
          ${subtitle ? `<p class="text-xs sm:text-sm text-ink/65 max-w-md leading-relaxed">${subtitle}</p>` : ''}
        </div>
      `;
    }

    // =========================================================================
    // FLOO-INSPIRED SCROLL BLUR-REVEAL & HERO PARALLAX ENGINE
    // =========================================================================
    let flooObserver = null;
    let flooScrollHandler = null;

    function initFlooAnimations(skipFadeForInput) {
      hydrateVitraCards();
      if (flooObserver) {
        flooObserver.disconnect();
        flooObserver = null;
      }
      if (flooScrollHandler) {
        window.removeEventListener('scroll', flooScrollHandler);
        flooScrollHandler = null;
      }

      const items = document.querySelectorAll('[data-floo-reveal]');
      if (skipFadeForInput) {
        items.forEach(el => el.classList.add('is-revealed'));
      } else if ('IntersectionObserver' in window) {
        flooObserver = new IntersectionObserver((entries) => {
          entries.forEach(entry => {
            if (entry.isIntersecting) {
              entry.target.classList.add('is-revealed');
              flooObserver.unobserve(entry.target);
            }
          });
        }, { threshold: 0.10, rootMargin: '0px 0px -40px 0px' });

        items.forEach(el => flooObserver.observe(el));
      } else {
        items.forEach(el => el.classList.add('is-revealed'));
      }

      const heroBg = document.getElementById('gearora-hero-bg');
      const heroWord = document.getElementById('gearora-hero-word');
      const heroCopy = document.getElementById('gearora-hero-copy');
      const heroHint = document.getElementById('gearora-hero-hint');

      if (heroBg || heroWord || heroCopy) {
        let scrollTicking = false;
        flooScrollHandler = () => {
          if (scrollTicking) return;
          scrollTicking = true;
          requestAnimationFrame(() => {
            scrollTicking = false;
            const sy = Math.max(0, window.scrollY);
            const prog = Math.min(1, sy / 700);
            const eo = 1 - Math.pow(1 - prog, 3);
            if (heroBg) {
              heroBg.style.transform = `scale(${(1.02 + eo * 0.05).toFixed(4)}) translateY(${(sy * 0.14).toFixed(1)}px)`;
            }
            if (heroWord) {
              heroWord.style.transform = `translateY(${(-sy * 0.10).toFixed(1)}px)`;
              heroWord.style.opacity = Math.max(0.18, 1 - prog * 0.82).toFixed(3);
            }
            if (heroCopy) {
              heroCopy.style.transform = `translateY(${(-sy * 0.06).toFixed(1)}px)`;
              heroCopy.style.opacity = Math.max(0.2, 1 - prog * 0.8).toFixed(3);
            }
            if (heroHint) {
              heroHint.style.opacity = Math.max(0, 1 - sy / 160).toFixed(3);
            }
          });
        };
        window.addEventListener('scroll', flooScrollHandler, { passive: true });
      }
    }

    // =========================================================================
    // RENDER NAVBAR DINAMIS (100% CONSISTENT FLOATING GLASSMORPHISM BAR)
    // =========================================================================
    function renderNavbar() {
      const container = document.getElementById('navbar-container');
      const wrapper = document.getElementById('top-navbar-wrapper');

      if (['admin', 'gudang', 'owner'].includes(state.page)) {
        wrapper.classList.add('hidden');
        return;
      }
      wrapper.classList.remove('hidden');

      const navItems = [
        { id: 'beranda', label: 'Beranda' },
        { id: 'katalog', label: 'Katalog' },
        { id: 'cek-ketersediaan', label: 'Cek Ketersediaan' },
        { id: 'rekomendasi', label: 'Rekomendasi' },
        { id: 'panduan', label: 'Panduan' },
      ];
      if (state.role === 'customer') {
        navItems.push({ id: 'pesanan-saya', label: 'Pesanan Saya' });
      }

      const overDarkHero = (['beranda', 'masuk', 'daftar'].includes(state.page)) && !state.isScrolledPastHero;
      const barShellClass = overDarkHero
        ? 'apple-glass-hero text-[#F8F6EE]'
        : 'apple-glass-scrolled text-ink';
      const activeItemClass = overDarkHero
        ? 'bg-[#F8F6EE]/22 text-[#F8F6EE] border border-[#F8F6EE]/35 shadow-sm'
        : 'bg-forest/90 text-[#F8F6EE] border border-forest/20 shadow-sm';
      const inactiveItemClass = overDarkHero
        ? 'text-[#F8F6EE]/80 hover:text-[#F8F6EE] hover:bg-[#F8F6EE]/10 border border-transparent'
        : 'text-ink/75 hover:text-ink hover:bg-white/60 border border-transparent';

      container.innerHTML = `
        <div class="${barShellClass} rounded-full px-5 py-2.5 flex items-center justify-between gap-4 transition-all duration-300">
          <!-- Left: Brand Wordmark + Glass Quick Icons -->
          <div class="flex items-center gap-4">
            <button onclick="goPage('beranda')" class="flex items-center gap-2.5 text-left">
              <img src="/images/gearora-logo.png" alt="Gearora" class="w-7 h-7 rounded-full object-cover border ${overDarkHero ? 'border-[#F8F6EE]/40' : 'border-sand-line'}" />
              <span class="font-display font-bold text-sm tracking-[0.16em] uppercase">Gearora</span>
            </button>
            <div class="hidden lg:flex items-center gap-1.5 pl-3 border-l ${overDarkHero ? 'border-[#F8F6EE]/20' : 'border-sand-line'}">
              <button onclick="goPage('katalog')" title="Katalog Perlengkapan" class="w-7 h-7 rounded-full border ${overDarkHero ? 'border-[#F8F6EE]/25 hover:bg-[#F8F6EE]/15' : 'border-sand-line hover:bg-white/80'} flex items-center justify-center transition">
                <svg class="w-3.5 h-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 19l8-14 8 14H4z"/><path d="M9 19l3-5 3 5"/></svg>
              </button>
              <button onclick="goPage('cek-ketersediaan')" title="Cek Tanggal Sewa" class="w-7 h-7 rounded-full border ${overDarkHero ? 'border-[#F8F6EE]/25 hover:bg-[#F8F6EE]/15' : 'border-sand-line hover:bg-white/80'} flex items-center justify-center transition">
                <svg class="w-3.5 h-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
              </button>
              <button onclick="goPage('panduan')" title="Panduan Penggunaan" class="w-7 h-7 rounded-full border ${overDarkHero ? 'border-[#F8F6EE]/25 hover:bg-[#F8F6EE]/15' : 'border-sand-line hover:bg-white/80'} flex items-center justify-center transition">
                <svg class="w-3.5 h-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg>
              </button>
            </div>
          </div>

          <!-- Center: Consistent Glassmorphic Pill Links -->
          <nav class="hidden md:flex items-center gap-1">
            ${navItems.map(item => {
              const isActive = state.page === item.id ||
                (item.id === 'katalog' && state.page === 'detail-produk') ||
                (item.id === 'pesanan-saya' && ['form-pemesanan', 'detail-pesanan'].includes(state.page));
              return `
                <button
                  onclick="goPage('${item.id}')"
                  class="px-3.5 py-1.5 rounded-full text-xs font-medium backdrop-blur-md transition-all duration-300 ${isActive ? activeItemClass : inactiveItemClass}"
                >
                  ${item.label}
                </button>
              `;
            }).join('')}
          </nav>

          <!-- Right: Consistent Glassmorphic Auth / Account Buttons -->
          <div class="relative">
            ${state.role === 'guest' ? `
              <div class="flex items-center gap-2">
                <button onclick="goPage('masuk')" class="px-4 py-1.5 rounded-full text-xs font-medium transition ${overDarkHero ? 'gr-btn-glass-frost' : 'gr-btn-glass-light'}">Masuk</button>
                <button onclick="goPage('daftar')" class="px-4 py-1.5 rounded-full text-xs font-semibold transition ${overDarkHero ? 'bg-[#F8F6EE]/90 text-[#2E3A2F] hover:bg-white shadow-sm' : 'gr-btn-glass-pine'}">Daftar</button>
              </div>
            ` : `
              <div class="relative">
                <button onclick="state.accountDropdownOpen = !state.accountDropdownOpen; renderNavbar()" class="rounded-full pl-2 pr-3.5 py-1 ${overDarkHero ? 'gr-btn-glass-frost' : 'gr-btn-glass-light'} flex items-center gap-2">
                  <div class="w-6 h-6 rounded-full bg-forest text-[#F8F6EE] text-[11px] font-bold flex items-center justify-center">${((state.currentProfile && state.currentProfile.name) || 'Heikmatiar R').split(/\s+/).slice(0, 2).map(w => (w[0] || '').toUpperCase()).join('') || 'U'}</div>
                  <span class="text-xs font-medium">${(state.currentProfile && state.currentProfile.name) || 'Heikmatiar R.'}</span>
                </button>
                ${state.accountDropdownOpen ? `
                  <div class="absolute right-0 mt-2 w-48 gr-glass-panel-light text-ink rounded-2xl p-1.5 z-50">
                    <button onclick="goPage('profil')" class="w-full text-left px-3.5 py-2 rounded-xl text-xs font-medium text-ink hover:bg-white/80">Profil Pelanggan</button>
                    <button onclick="goPage('pesanan-saya')" class="w-full text-left px-3.5 py-2 rounded-xl text-xs font-medium text-ink hover:bg-white/80">Pesanan Saya</button>
                    <div class="my-1 border-t border-sand-line"></div>
                    <button onclick="switchRole('guest')" class="w-full text-left px-3.5 py-2 rounded-xl text-xs font-medium text-trail hover:bg-white/80">Keluar Akun</button>
                  </div>
                ` : ''}
              </div>
            `}
          </div>
        </div>
      `;
    }

    // =========================================================================
    // EDITORIAL PRODUCT CARD WITH GLASSMORPHISM ACCENTS & BUTTONS
    // =========================================================================

    function vtCtaButton(label, onclickAttr, extraClass = 'flex-1') {
      return `
        <button type="button" onclick="${onclickAttr}" class="vt-cta-gear ${extraClass}">
          <span class="vt-cta-gear__shine" aria-hidden="true"></span>
          <span class="vt-cta-gear__labels">
            <span>${label}</span>
            <span>${label}</span>
          </span>
          <span class="vt-cta-gear__chip" aria-hidden="true">
            <span class="vt-cta-gear__arrows">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
            </span>
          </span>
        </button>
      `;
    }

    function hydrateVitraCards() {
      document.querySelectorAll('.vt-gear-card').forEach(card => {
        if (!card.querySelector(':scope > .vt-rim')) {
          const rim = document.createElement('div');
          rim.className = 'vt-rim';
          rim.setAttribute('aria-hidden', 'true');
          rim.innerHTML = '<i></i>';
          const sheen = document.createElement('div');
          sheen.className = 'vt-sheen';
          sheen.setAttribute('aria-hidden', 'true');
          const glare = document.createElement('div');
          glare.className = 'vt-glare';
          glare.setAttribute('aria-hidden', 'true');
          card.prepend(glare);
          card.prepend(sheen);
          card.prepend(rim);
        }
      });
    }

    (function bindVitraCardTilt() {
      if (window.__vtTiltBound) return;
      window.__vtTiltBound = true;
      let activeCard = null;
      let rafId = 0;
      let lastX = 0;
      let lastY = 0;
      const finePointer = window.matchMedia && window.matchMedia('(hover: hover) and (pointer: fine)').matches;
      if (!finePointer) return;

      document.addEventListener('pointermove', (e) => {
        const card = e.target && e.target.closest ? e.target.closest('.vt-gear-card') : null;
        if (activeCard && activeCard !== card) {
          activeCard.classList.remove('is-tilting');
          activeCard.style.setProperty('--vt-rx', '0deg');
          activeCard.style.setProperty('--vt-ry', '0deg');
          activeCard = null;
        }
        if (!card) return;
        activeCard = card;
        lastX = e.clientX;
        lastY = e.clientY;
        if (rafId) return;
        rafId = requestAnimationFrame(() => {
          rafId = 0;
          if (!activeCard) return;
          const r = activeCard.getBoundingClientRect();
          if (!r.width || !r.height) return;
          const maxTilt = parseFloat(activeCard.dataset.vtTilt ?? '6.5');
          const px = (lastX - r.left) / r.width;
          const py = (lastY - r.top) / r.height;
          if (maxTilt > 0) {
            const ry = ((px - 0.5) * maxTilt).toFixed(2) + 'deg';
            const rx = ((0.5 - py) * maxTilt * 0.82).toFixed(2) + 'deg';
            activeCard.style.setProperty('--vt-rx', rx);
            activeCard.style.setProperty('--vt-ry', ry);
          }
          activeCard.style.setProperty('--vt-gx', (lastX - r.left).toFixed(0) + 'px');
          activeCard.style.setProperty('--vt-gy', (lastY - r.top).toFixed(0) + 'px');
          activeCard.classList.add('is-tilting');
        });
      }, { passive: true });

      document.addEventListener('pointerleave', () => {
        if (activeCard) {
          activeCard.classList.remove('is-tilting');
          activeCard.style.setProperty('--vt-rx', '0deg');
          activeCard.style.setProperty('--vt-ry', '0deg');
          activeCard = null;
        }
      }, { passive: true });
    })();

    function renderProductCard(p, showRemainingBadge = false, idx = 0) {
      const selSize = getSelectedSizeObj(p);
      const halfPrice = Math.round(p.rentPrice * 0.5);
      const delayMs = (idx % 3) * 60;
      return `
        <article data-floo-reveal data-vt-tilt="6.5" style="--floo-delay: ${delayMs}ms" onclick="goPage('detail-produk', { currentProductId: ${p.id} })" class="vt-gear-card p-4 sm:p-5 group cursor-pointer flex flex-col justify-between">
          <img src="${p.img}" alt="" aria-hidden="true" class="vt-card-bleed" />
          <div class="vt-rim" aria-hidden="true"><i></i></div>
          <div class="vt-sheen" aria-hidden="true"></div>
          <div class="vt-glare" aria-hidden="true"></div>

          <div>
            <!-- 4:3 Product Frame with Vitra Glass Shimmer Pills -->
            <div class="relative aspect-[4/3] w-full bg-[#EFECE2] rounded-2xl overflow-hidden border border-white/80 shadow-sm">
              <img src="${p.img}" alt="${p.name}" class="w-full h-full object-cover group-hover:scale-[1.04] transition-transform duration-500" />
              <div class="absolute top-3 left-3 right-3 flex items-center justify-between gap-2 pointer-events-none">
                <span class="px-3 py-1 rounded-full text-xs font-medium vt-badge-glass text-ink">
                  ${selSize.stock} tersedia (${selSize.label})
                </span>
                <span class="px-2.5 py-1 rounded-full text-xs font-medium vt-badge-glass text-sage">
                  ${p.category}
                </span>
              </div>
            </div>

            <!-- Card Info -->
            <div class="pt-4 px-0.5">
              <div class="flex items-baseline justify-between gap-3">
                <h3 class="font-display font-semibold text-lg text-ink group-hover:text-forest transition-colors">${p.name}</h3>
                <span class="font-display font-semibold text-base text-ink tabular-nums shrink-0">${formatRp(p.rentPrice)} <span class="text-xs text-ink/55 font-normal">/ hari</span></span>
              </div>

              <div class="mt-1 flex items-center justify-between gap-3 text-xs sm:text-sm text-ink/65">
                <span>${p.brand || 'Gearora'} · ${p.condition.split('·')[0].trim()}</span>
                <span class="text-trail font-medium tabular-nums">Jaminan 50%: ${formatRp(halfPrice)}</span>
              </div>

              <!-- Glassmorphic Size Option Pills -->
              <div class="mt-3.5 flex flex-wrap items-center gap-1.5">
                ${(p.sizeOptions || []).map(so => {
                  const isAct = so.label === selSize.label;
                  return `
                    <button
                      type="button"
                      onclick="selectProductSize(${p.id}, '${so.label}', event)"
                      class="px-2.5 py-1 rounded-lg text-xs font-medium transition ${isAct ? 'gr-btn-glass-pine' : 'gr-btn-glass-light'}"
                    >
                      ${so.label} · ${so.stock}
                    </button>
                  `;
                }).join('')}
              </div>
            </div>
          </div>

          <!-- Vitra Action Row -->
          <div class="mt-4 pt-3.5 border-t border-sand-line/70 flex items-center justify-between gap-2.5 text-xs">
            <button
              type="button"
              onclick="event.stopPropagation(); openProductGuideModal(${p.id})"
              class="px-3.5 h-10 rounded-full gr-btn-glass-light font-medium shrink-0"
            >
              Panduan Alat
            </button>
            ${vtCtaButton('Lihat Detail', `event.stopPropagation(); goPage('detail-produk', { currentProductId: ${p.id} })`, 'flex-1')}
          </div>
        </article>
      `;
    }

    // =========================================================================
    // BAGIAN 1: HALAMAN BERANDA (FRAMED SPLIT-GLASS HERO + BALANCED GLASS/EDITORIAL BODY + FOREST FOOTER)
    // =========================================================================
    function renderBeranda() {
      const sc = HERO_SCENES[state.heroSceneIdx || 0] || HERO_SCENES[0];
      return `
        <!-- SEKSI 1: PROPORTIONALLY FRAMED SPLIT-GLASS HERO "G E A [R] O R A" (MATCHING REFERENCE PROPORTIONS) -->
        <section class="max-w-[1340px] mx-auto px-4 md:px-8 pt-20 pb-4 select-none">
          <div class="relative h-[78vh] min-h-[560px] max-h-[740px] w-full rounded-[28px] overflow-hidden bg-[#1B241C] shadow-2xl border border-sand-line/60">
            <!-- Right & Framed HD Nature Photograph (Balanced Aspect Ratio, Not Over-Stretched) -->
            <img
              id="gearora-hero-bg"
              src="${sc.img}"
              alt="Pegunungan Gearora"
              class="floo-bg-open absolute inset-0 w-full h-full object-cover object-center"
            />
            <!-- Subtle Atmospheric Gradient for Legibility -->
            <div class="absolute inset-0 bg-gradient-to-b from-[#141D15]/30 via-transparent to-[#141D15]/60 pointer-events-none"></div>

            <!-- Left 50% Frosted Glass Panel (Splits the Stage & Bisects the Middle "R" of GEARORA) -->
            <div class="gr-hero-frost absolute inset-y-0 left-0 w-1/2 z-10 pointer-events-none"></div>

            <!-- Monumental "GEARORA" Typography Split Across the 50% Glass Seam (G E A ½R = Glass Blur | ½R O R A = Crisp Solid Ivory) -->
            <div id="gearora-hero-word" class="absolute inset-0 z-20 flex items-center justify-center pointer-events-none floo-enter-2">
              <div class="relative w-full">
                <!-- Left 50% Clipped Layer: G E A + Left Half of R (Frosted Translucent Embossed) -->
                <div class="gr-split-word gr-split-word-left">GEARORA</div>
                <!-- Right 50% Clipped Layer: Right Half of R + O R A (Crisp Solid Ivory #F8F6EE) -->
                <div class="gr-split-word gr-split-word-right absolute inset-0">GEARORA</div>
              </div>
            </div>

            <!-- Bottom-Left Editorial Story Block + Glassmorphic Action Buttons -->
            <div id="gearora-hero-copy" class="absolute inset-x-0 bottom-0 z-30 px-6 sm:px-10 pb-8 sm:pb-11 grid grid-cols-12 items-end pointer-events-none">
              <div class="col-span-12 md:col-span-6 pr-0 md:pr-8 text-[#F8F6EE] pointer-events-auto floo-enter-4">
                <div class="flex flex-col sm:flex-row sm:items-start gap-4 sm:gap-6">
                  <!-- Left Index Number & Scene Switcher Dots (01 ● ○ ○) -->
                  <div class="shrink-0">
                    <span class="font-mono text-3xl sm:text-4xl font-light tracking-tight text-[#F8F6EE]/90 block leading-none">${sc.num}</span>
                    <div class="flex items-center gap-2 mt-3">
                      ${HERO_SCENES.map((item, idx) => `
                        <button
                          type="button"
                          onclick="setHeroScene(${idx})"
                          title="Pemandangan ${item.num}"
                          class="w-2.5 h-2.5 rounded-full transition ${idx === (state.heroSceneIdx || 0) ? 'bg-[#F8F6EE] scale-110' : 'border border-[#F8F6EE]/60 hover:bg-[#F8F6EE]/40'}"
                        ></button>
                      `).join('')}
                    </div>
                  </div>

                  <!-- Right Title, Calm Description & Glassmorphism CTA Buttons -->
                  <div class="max-w-md">
                    <h1 class="font-display font-semibold text-lg sm:text-xl tracking-wide text-[#F8F6EE]">
                      ${sc.title}
                    </h1>
                    <p class="text-xs sm:text-sm text-[#F8F6EE]/80 mt-2 leading-relaxed">
                      ${sc.subtitle}
                    </p>
                    <div class="mt-5 flex flex-wrap items-center gap-3">
                      <button
                        onclick="goPage('katalog')"
                        class="gr-btn-glass-frost px-5 py-2.5 rounded-full text-xs uppercase tracking-[0.16em] font-medium inline-flex items-center gap-3"
                      >
                        <span>Jelajahi Katalog</span>
                        <span>→</span>
                      </button>
                      <button
                        onclick="goPage('cek-ketersediaan')"
                        class="gr-btn-glass-frost px-4 py-2.5 rounded-full text-xs uppercase tracking-[0.14em] font-medium"
                      >
                        Cek Tanggal Sewa
                      </button>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Bottom-Right Floating Glass Quick Info + Vertical Scroll Indicator -->
              <div id="gearora-hero-hint" class="hidden md:flex col-span-6 justify-between items-end pl-8 pointer-events-auto floo-enter-5">
                <div class="gr-glass-panel-dark rounded-2xl px-4 py-3 text-[#F8F6EE] max-w-xs">
                  <span class="text-[11px] uppercase tracking-wider text-[#D9C9B2] block">Basecamp Purwokerto</span>
                  <p class="text-xs text-[#F8F6EE]/85 mt-0.5">108 unit perlengkapan siap sewa dengan jaminan awal cukup 50%.</p>
                </div>
                <button
                  onclick="document.getElementById('section-offer').scrollIntoView({ behavior: 'smooth' })"
                  class="flex flex-col items-center gap-2.5 text-[#F8F6EE]/85 hover:text-[#F8F6EE] transition"
                >
                  <span class="gr-vertical-scroll text-[10px] uppercase">Scroll</span>
                  <span class="w-px h-10 bg-gradient-to-b from-[#F8F6EE]/85 to-transparent"></span>
                </button>
              </div>
            </div>
          </div>
        </section>

        <!-- SEKSI 2: KATEGORI & TARIF SEWA (FILLED BALANCED GRID + GLASSMORPHIC SUMMARY CARD) -->
        <section id="section-offer" class="max-w-7xl mx-auto px-6 md:px-10 py-20 md:py-24">
          <!-- Editorial Head Row -->
          <div data-floo-reveal class="flex flex-col md:flex-row md:items-center justify-between gap-4 mb-12">
            <div>
              <span class="text-xs uppercase tracking-widest text-sage font-medium block mb-1.5">Divisi Perlengkapan</span>
              <h2 class="font-display font-medium text-3xl sm:text-4xl text-ink tracking-tight">Kategori perlengkapan dan tarif harian</h2>
            </div>
            <div class="flex flex-wrap items-center gap-3">
              <button onclick="goPage('cek-ketersediaan')" class="gr-btn-glass-light px-4 py-2.5 rounded-full text-xs font-medium">
                Cek Ketersediaan Tanggal
              </button>
              <button onclick="goPage('katalog', { selectedCategory: 'Semua' })" class="gr-btn-glass-pine px-5 py-2.5 rounded-full text-xs font-medium inline-flex items-center gap-2">
                <span>Lihat Katalog Lengkap</span>
                <span>→</span>
              </button>
            </div>
          </div>

          <div class="grid lg:grid-cols-12 gap-10 items-stretch">
            <!-- Left Span-6: Clean Ruled Category Rows + Bottom Glassmorphic Summary Strip -->
            <div data-floo-reveal class="lg:col-span-6 flex flex-col justify-between">
              <div class="border-t border-sand-line">
                ${[
                  { id: 'Tenda', name: 'Tenda & Shelter', desc: 'Tenda dome & ultralight kapasitas 1, 2, 4, hingga 6 orang tahan badai', count: '3 produk', price: 'mulai Rp 70.000 / hari' },
                  { id: 'Carrier', name: 'Tas & Carrier', desc: 'Carrier 35L hingga 75L dengan penyangga punggung ergonomis', count: '3 produk', price: 'mulai Rp 45.000 / hari' },
                  { id: 'Jaket', name: 'Jaket & Pakaian Gunung', desc: 'Jaket GORE-TEX waterproof & down parka ukuran S sampai XXL', count: '3 produk', price: 'mulai Rp 45.000 / hari' },
                  { id: 'Sepatu', name: 'Sepatu Hiking & Trail Run', desc: 'Sepatu trekking pelindung engkel & trail running ukuran 39–44', count: '4 produk', price: 'mulai Rp 45.000 / hari' },
                  { id: 'Sleeping Bag', name: 'Kantong Tidur & Matras', desc: 'Sleeping bag bulu angsa, polar, dan matras udara puncak dingin', count: '3 produk', price: 'mulai Rp 22.000 / hari' },
                  { id: 'Masak & Lampu', name: 'Kompor & Penerangan', desc: 'Kompor portable, Jetboil, headlamp 400 lm, dan senter taktis', count: '4 produk', price: 'mulai Rp 18.000 / hari' },
                  { id: 'Trekking & Aksesori', name: 'Trekking Pole & Aksesori', desc: 'Trekking pole carbon, sarung tangan gunung, topi rimba, & tripod', count: '4 produk', price: 'mulai Rp 12.000 / hari' },
                ].map(row => `
                  <div
                    onclick="goPage('katalog', { selectedCategory: '${row.id}' })"
                    class="group py-4 border-b border-sand-line cursor-pointer flex flex-col sm:flex-row sm:items-baseline justify-between gap-2 transition-colors hover:bg-[#EFECE2]/60 px-2 -mx-2"
                  >
                    <div>
                      <div class="flex items-baseline gap-3">
                        <h3 class="font-display font-medium text-lg text-ink group-hover:text-trail transition-colors">${row.name}</h3>
                        <span class="text-xs text-sage">${row.count}</span>
                      </div>
                      <p class="text-sm text-ink/65 mt-0.5">${row.desc}</p>
                    </div>
                    <div class="flex items-center gap-3 shrink-0 sm:text-right">
                      <span class="text-sm font-medium text-ink tabular-nums">${row.price}</span>
                      <span class="text-ink/50 group-hover:text-ink group-hover:translate-x-1 transition-all">→</span>
                    </div>
                  </div>
                `).join('')}
              </div>

              <!-- Bottom Glassmorphism Highlight Card Filling Left Column Foot -->
              <div data-vt-tilt="4" class="mt-6 p-5 vt-gear-card flex flex-wrap items-center justify-between gap-4">
                <div>
                  <span class="text-xs font-semibold text-ink block">Bingung menentukan perlengkapan yang cocok?</span>
                  <span class="text-xs text-ink/65">Gunakan rekomendasi otomatis berdasarkan tujuan gunung dan jumlah peserta.</span>
                </div>
                <button onclick="goPage('rekomendasi')" class="gr-btn-glass-pine px-4 py-2 rounded-xl text-xs font-medium shrink-0">
                  Coba Rekomendasi →
                </button>
              </div>
            </div>

            <!-- Right Span-6: Balanced Asymmetric Pair with Glassmorphism Info Card Filling the Upper-Right Space -->
            <div data-floo-reveal style="--floo-delay: 100ms" class="lg:col-span-6 grid sm:grid-cols-12 gap-5 items-stretch">
              <div onclick="goPage('katalog', { selectedCategory: 'Jaket' })" class="sm:col-span-7 rounded-2xl overflow-hidden bg-[#EFECE2] cursor-pointer group relative min-h-[380px]">
                <img src="/images/editorial/story-forest.jpg" alt="Pendakian Hutan" class="w-full h-full object-cover group-hover:scale-[1.03] transition-transform duration-500" />
                <div class="absolute inset-x-3 bottom-3 p-4 rounded-xl gr-glass-panel-dark text-[#F8F6EE]">
                  <span class="text-xs text-[#D9C9B2] block">Pakaian & Jaket Gunung</span>
                  <p class="text-sm font-medium mt-0.5">Tersedia pilihan ukuran S, M, L, XL, hingga XXL</p>
                </div>
              </div>

              <div class="sm:col-span-5 flex flex-col justify-between gap-5">
                <!-- Glassmorphic Inspection & Guarantee Card (Eliminates Empty Gap Above Square Photo) -->
                <div data-vt-tilt="5" class="p-5 vt-gear-card flex-1 flex flex-col justify-between">
                  <div>
                    <span class="text-xs uppercase tracking-wider text-sage font-medium block">Standar Basecamp</span>
                    <h3 class="font-display font-medium text-lg text-ink mt-1">Bersih, terawat, dan siap pakai</h3>
                    <p class="text-xs text-ink/70 mt-2 leading-relaxed">
                      Setiap tenda, carrier, dan kantong tidur disanitasi serta diperiksa kelengkapan pasak dan ritsletingnya oleh tim gudang sebelum diserahkan.
                    </p>
                  </div>
                  <div class="mt-4 pt-3 border-t border-sand-line/80 flex items-center justify-between text-xs">
                    <span class="font-medium text-trail">Jaminan awal 50%</span>
                    <button onclick="goPage('panduan')" class="font-medium text-ink hover:text-trail transition">Panduan →</button>
                  </div>
                </div>

                <div onclick="goPage('katalog', { selectedCategory: 'Tenda' })" class="rounded-2xl overflow-hidden bg-[#EFECE2] cursor-pointer group relative aspect-square">
                  <img src="/images/editorial/trip-banner.jpg" alt="Kemah Gunung" class="w-full h-full object-cover group-hover:scale-[1.03] transition-transform duration-500" />
                  <div class="absolute inset-x-3 bottom-3 px-3.5 py-2.5 rounded-xl gr-glass-panel-dark text-[#F8F6EE] flex items-center justify-between text-xs">
                    <span>Tenda & Shelter</span>
                    <span>→</span>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </section>

        <!-- SEKSI 3: PERLENGKAPAN PILIHAN (OPEN EDITORIAL GOODS GRID WITH GLASS BUTTONS) -->
        <section class="max-w-7xl mx-auto px-6 md:px-10 pb-24">
          <div data-floo-reveal class="flex flex-col md:flex-row md:items-center justify-between gap-4 pt-14 border-t border-sand-line mb-12">
            <div>
              <span class="text-xs uppercase tracking-widest text-sage font-medium block mb-1.5">Katalog Pilihan</span>
              <h2 class="font-display font-medium text-3xl sm:text-4xl text-ink tracking-tight">Perlengkapan siap sewa dan beli</h2>
            </div>
            <div class="flex flex-wrap items-center gap-3">
              <span class="text-sm text-ink/65">Pilih ukuran langsung pada produk</span>
              <button onclick="goPage('katalog', { selectedCategory: 'Semua' })" class="gr-btn-glass-light px-5 py-2.5 rounded-full text-xs font-medium inline-flex items-center gap-2">
                <span>Semua Perlengkapan (${PRODUCTS.length} Gear)</span>
                <span>→</span>
              </button>
            </div>
          </div>

          <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-x-8 gap-y-12">
            ${[PRODUCTS[0], PRODUCTS[1], PRODUCTS[2], PRODUCTS[3], PRODUCTS[17], PRODUCTS[20]].filter(Boolean).map((p, idx) => renderProductCard(p, false, idx)).join('')}
          </div>
        </section>

        <!-- SEKSI 4: FULL-WIDTH CONTRAST BRAND BAND (#2E3A2F) — ALUR SEWA, JAMINAN 50% & BALANCED PHOTO + GLASS GRID -->
        <section id="cara-sewa" class="bg-[#2E3A2F] text-[#F8F6EE] py-24">
          <div class="max-w-7xl mx-auto px-6 md:px-10">
            <!-- Display Type Moment + Glass Action Buttons -->
            <div data-floo-reveal class="flex flex-col lg:flex-row lg:items-end justify-between gap-6">
              <div class="max-w-3xl">
                <span class="text-xs uppercase tracking-widest text-[#D9C9B2] block mb-2.5">Prosedur & Ketentuan Penyewaan</span>
                <h2 class="font-display font-medium text-3xl sm:text-5xl leading-[1.08] tracking-tight text-[#F8F6EE]">
                  Jaminan sewa cukup setengah harga di awal.
                </h2>
                <p class="text-sm sm:text-base text-[#F8F6EE]/80 mt-3.5 max-w-2xl leading-relaxed">
                  Pelanggan cukup membayar 50% dari total biaya sewa saat mengajukan pesanan untuk mengunci jadwal perlengkapan. Sisa 50% dilunasi saat pengambilan atau pengembalian di basecamp.
                </p>
              </div>
              <div class="flex flex-wrap items-center gap-3 shrink-0">
                <button onclick="goPage('form-pemesanan')" class="gr-btn-glass-frost px-5 py-3 rounded-full text-xs font-medium">
                  Simulasi Jaminan 50% →
                </button>
                <button onclick="goPage('cek-ketersediaan')" class="gr-btn-glass-frost px-5 py-3 rounded-full text-xs font-medium">
                  Cek Tanggal Sewa
                </button>
              </div>
            </div>

            <!-- 4 Glassmorphic Step Cards -->
            <div class="grid sm:grid-cols-2 lg:grid-cols-4 gap-5 mt-12">
              ${[
                { num: '01', title: 'Pilih perlengkapan & ukuran', desc: 'Tentukan perlengkapan di katalog atau gunakan halaman rekomendasi, lalu pilih ukuran yang sesuai.' },
                { num: '02', title: 'Periksa ketersediaan tanggal', desc: 'Masukkan tanggal mulai dan selesai sewa untuk memastikan stok pada ukuran tersebut tersedia.' },
                { num: '03', title: 'Bayar jaminan awal 50%', desc: 'Ajukan pesanan dan bayar setengah dari total biaya sewa sebagai uang jaminan pemesanan.' },
                { num: '04', title: 'Ambil di basecamp', desc: 'Ambil perlengkapan yang telah disiapkan oleh tim gudang kami di basecamp Purwokerto.' },
              ].map((s, idx) => `
                <div data-floo-reveal data-vt-tilt="6" style="--floo-delay: ${idx * 70}ms" class="p-6 vt-gear-card vt-gear-card--dark flex flex-col justify-between">
                  <div class="flex items-center justify-between pb-3 mb-3 border-b border-[#F8F6EE]/15">
                    <span class="font-mono text-base text-[#D9C9B2] font-medium">${s.num}</span>
                    <span class="text-xs text-[#F8F6EE]/60">Langkah ${s.num}</span>
                  </div>
                  <div>
                    <h3 class="font-display font-medium text-lg text-[#F8F6EE]">${s.title}</h3>
                    <p class="text-sm text-[#F8F6EE]/75 mt-2 leading-relaxed">${s.desc}</p>
                  </div>
                </div>
              `).join('')}
            </div>

            <!-- Balanced Trio Photos + Glassmorphic 50% Guarantee Calculator Strip Filling the Bottom-Right Space -->
            <div data-floo-reveal class="grid lg:grid-cols-12 gap-6 items-stretch mt-8">
              <!-- Left Span-5: Tall 4:5 Mountain Photo -->
              <div class="lg:col-span-5 rounded-2xl overflow-hidden bg-[#1D261E] min-h-[360px]">
                <img src="/images/editorial/candidate-hero-3.jpg" alt="Jalur Pegunungan" class="w-full h-full object-cover" />
              </div>

              <!-- Right Span-7: Top 2 Photos + Bottom Glassmorphism Simulasi Jaminan 50% Box (Zero Empty Space!) -->
              <div class="lg:col-span-7 flex flex-col justify-between gap-6">
                <div class="grid sm:grid-cols-12 gap-6 flex-1">
                  <div class="sm:col-span-7 rounded-2xl overflow-hidden bg-[#1D261E] h-56 sm:h-auto">
                    <img src="/images/editorial/story-lake.jpg" alt="Danau Pegunungan" class="w-full h-full object-cover" />
                  </div>
                  <div class="sm:col-span-5 rounded-2xl overflow-hidden bg-[#1D261E] h-56 sm:h-auto">
                    <img src="/images/editorial/story-alpine.jpg" alt="Lembah Pinus" class="w-full h-full object-cover" />
                  </div>
                </div>

                <!-- Dark Frosted Glass Panel Filling the Space Below the Two Right Photos -->
                <div data-vt-tilt="3.5" class="p-6 vt-gear-card vt-gear-card--dark flex flex-col sm:flex-row sm:items-center justify-between gap-5">
                  <div>
                    <span class="text-xs uppercase tracking-wider text-[#D9C9B2] block">Contoh Perhitungan Jaminan 50%</span>
                    <div class="mt-2 grid sm:grid-cols-2 gap-3 text-xs text-[#F8F6EE]/85">
                      <div class="p-3 rounded-xl bg-[#F8F6EE]/10 border border-[#F8F6EE]/15">
                        <span class="text-[#D9C9B2] block">Sewa 1 Tenda (Total Rp 80.000)</span>
                        <strong class="text-sm text-[#F8F6EE]">Bayar di Awal: Rp 40.000</strong>
                      </div>
                      <div class="p-3 rounded-xl bg-[#F8F6EE]/10 border border-[#F8F6EE]/15">
                        <span class="text-[#D9C9B2] block">Sewa Paket Tim (Total Rp 380.000)</span>
                        <strong class="text-sm text-[#F8F6EE]">Bayar di Awal: Rp 190.000</strong>
                      </div>
                    </div>
                  </div>
                  <button onclick="goPage('form-pemesanan')" class="gr-btn-glass-frost px-5 py-3 rounded-xl text-xs font-medium shrink-0">
                    Buka Form Pemesanan →
                  </button>
                </div>
              </div>
            </div>
          </div>
        </section>

        <!-- SEKSI 5: CEK KETERSEDIAAN, REKOMENDASI & KUNJUNGI BASECAMP (6/6 SPLIT WITH GLASS OVERLAY CARD) -->
        <section id="quick-date-bar" class="max-w-7xl mx-auto px-6 md:px-10 py-24">
          <div data-floo-reveal class="flex flex-col md:flex-row md:items-baseline justify-between gap-4 mb-10">
            <div>
              <span class="text-xs uppercase tracking-widest text-sage font-medium block mb-1.5">Jadwal & Basecamp</span>
              <h2 class="font-display font-medium text-3xl sm:text-4xl text-ink tracking-tight">Cek jadwal sewa dan kunjungi basecamp</h2>
            </div>
            <span class="text-sm text-ink/70">Buka setiap hari pukul 08.00 sampai 21.00 WIB</span>
          </div>

          <div class="grid lg:grid-cols-12 gap-8 items-stretch">
            <!-- Left Span-6: Glassmorphic Surface Panel -->
            <div data-floo-reveal data-vt-tilt="2.5" class="lg:col-span-6 vt-gear-card p-8 sm:p-10 flex flex-col justify-between">
              <div>
                <h3 class="font-display font-medium text-2xl text-ink">Periksa ketersediaan tanggal sewa</h3>
                <p class="text-sm text-ink/70 mt-1.5">Masukkan tanggal keberangkatan dan kepulangan untuk melihat stok ukuran secara langsung.</p>

                <div class="grid sm:grid-cols-2 gap-4 mt-6">
                  <label class="block bg-white/80 rounded-xl p-4 border border-sand-line">
                    <span class="text-xs text-ink/60 block">Tanggal Mulai Sewa</span>
                    <input type="date" value="${state.startDate}" onchange="state.startDate=this.value" class="mt-1 w-full bg-transparent font-display font-medium text-sm text-ink focus:outline-none" />
                  </label>
                  <label class="block bg-white/80 rounded-xl p-4 border border-sand-line">
                    <span class="text-xs text-ink/60 block">Tanggal Selesai Sewa</span>
                    <input type="date" value="${state.endDate}" onchange="state.endDate=this.value" class="mt-1 w-full bg-transparent font-display font-medium text-sm text-ink focus:outline-none" />
                  </label>
                </div>

                <button onclick="goPage('cek-ketersediaan')" class="mt-4 w-full py-3.5 px-6 rounded-xl gr-btn-glass-pine font-display font-medium text-sm flex items-center justify-between">
                  <span>Lihat perlengkapan yang tersedia</span>
                  <span>→</span>
                </button>
              </div>

              <!-- Ruled Quick Links to Rekomendasi, Panduan & Address -->
              <div class="mt-8 pt-6 border-t border-sand-line divide-y divide-sand-line">
                <div onclick="goPage('rekomendasi')" class="py-3.5 flex items-baseline justify-between gap-4 cursor-pointer group">
                  <div>
                    <h4 class="font-display font-medium text-base text-ink group-hover:text-trail transition-colors">Rekomendasi perlengkapan gunung</h4>
                    <p class="text-xs text-ink/65">Saran daftar bawaan otomatis sesuai tujuan gunung, durasi, dan jumlah orang.</p>
                  </div>
                  <span class="text-ink group-hover:translate-x-1 transition-transform shrink-0">→</span>
                </div>
                <div onclick="goPage('panduan')" class="py-3.5 flex items-baseline justify-between gap-4 cursor-pointer group">
                  <div>
                    <h4 class="font-display font-medium text-base text-ink group-hover:text-trail transition-colors">Panduan pemasangan dan perawatan alat</h4>
                    <p class="text-xs text-ink/65">Langkah pemasangan tenda, penyetelan carrier, dan cara merawat perlengkapan.</p>
                  </div>
                  <span class="text-ink group-hover:translate-x-1 transition-transform shrink-0">→</span>
                </div>
                <div class="pt-3.5 flex flex-col sm:flex-row sm:items-baseline justify-between gap-2 text-xs text-ink/75">
                  <span>Basecamp: Jl. DI Panjaitan, Purwokerto Selatan</span>
                  <span class="tabular-nums font-medium text-ink">0812-3456-7890</span>
                </div>
              </div>
            </div>

            <!-- Right Span-6: HD Mountain Photo with Bottom Floating Glassmorphism Destination Card -->
            <div data-floo-reveal style="--floo-delay: 100ms" class="lg:col-span-6 relative rounded-2xl overflow-hidden bg-[#EFECE2] min-h-[440px] flex flex-col justify-end p-6">
              <img src="/images/editorial/candidate-hero-2.jpg" alt="Lembah Pegunungan Gearora" class="absolute inset-0 w-full h-full object-cover" />
              <div class="absolute inset-0 bg-gradient-to-t from-[#141D15]/70 via-transparent to-transparent"></div>
              <div data-vt-tilt="4" class="relative z-10 p-6 vt-gear-card vt-gear-card--dark text-[#F8F6EE]">
                <span class="text-xs uppercase tracking-wider text-[#D9C9B2] block">Paket & Rekomendasi Jalur</span>
                <h3 class="font-display font-medium text-xl mt-1">Persiapan ke Gunung Slamet, Gunung Prau, atau Limpakuwus?</h3>
                <p class="text-xs text-[#F8F6EE]/80 mt-1.5 leading-relaxed">
                  Dapatkan saran kombinasi tenda, carrier, kantong tidur, dan kompor lapangan yang pas untuk jumlah anggota timmu.
                </p>
                <div class="mt-4 flex flex-wrap items-center gap-2.5">
                  <button onclick="goPage('rekomendasi')" class="gr-btn-glass-frost px-4 py-2 rounded-xl text-xs font-medium">
                    Buka Rekomendasi Gunung →
                  </button>
                  <button onclick="goPage('panduan')" class="gr-btn-glass-frost px-4 py-2 rounded-xl text-xs font-medium">
                    Lihat Panduan Alat
                  </button>
                </div>
              </div>
            </div>
          </div>
        </section>

        ${renderFooter()}
      `;
    }

    // =========================================================================
    // SEKSI 7: FOOTER SILUET HUTAN PINUS & MENARA PANDANG (MATCHING REFERENCE IMAGE 4)
    // =========================================================================
    function renderFooter() {
      return `
        <footer class="relative mt-8 select-none overflow-hidden">
          <!-- HD Nature Pine Forest & Mountain Horizon Blended with Fire Lookout Watchtower Silhouette -->
          <div class="relative w-full overflow-hidden leading-none bg-[#F8F6EE]">
            <img src="/images/editorial/candidate-footer-1.jpg" alt="Hutan Pinus Gearora" class="absolute inset-0 w-full h-full object-cover object-center opacity-55" />
            <div class="absolute inset-0 bg-gradient-to-b from-[#F8F6EE] via-[#F8F6EE]/35 to-[#111912]"></div>
            <svg class="relative z-10 w-full h-[230px] sm:h-[310px] md:h-[370px] block" viewBox="0 0 1440 360" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg">
              <!-- Layer 1: Distant Misty Mountain Peaks (#6B7F5B) -->
              <polygon fill="#6B7F5B" fill-opacity="0.48" points="0,230 95,180 185,205 310,125 420,165 530,115 620,140 715,58 815,135 920,145 1045,95 1145,140 1265,108 1365,155 1440,130 1440,360 0,360" />

              <!-- Layer 2: Mid-Distance Alpine Ridge (#486049) -->
              <polygon fill="#486049" points="0,255 70,210 155,235 255,170 365,215 470,155 585,195 715,130 835,190 955,150 1070,195 1190,142 1310,190 1390,168 1440,185 1440,360 0,360" />

              <!-- Layer 3: Central Hill, Fire Lookout Watchtower, Cables & Flying Birds (#2E3A2F) -->
              <polygon fill="#2E3A2F" points="0,290 120,250 260,275 410,235 575,255 685,210 755,210 865,255 1020,230 1180,265 1320,235 1440,260 1440,360 0,360" />

              <!-- Central Fire Lookout Watchtower (Menara Pandang Basecamp) -->
              <g fill="#222E23" stroke="#222E23">
                <!-- Roof & Finial -->
                <line x1="720" y1="74" x2="720" y2="86" stroke-width="2.2" />
                <polygon points="676,104 720,84 764,104" />
                <!-- Cabin & Windows -->
                <rect x="688" y="104" width="64" height="22" fill="#222E23" />
                <rect x="694" y="108" width="14" height="10" fill="#6B7F5B" fill-opacity="0.55" stroke="none" />
                <rect x="713" y="108" width="14" height="10" fill="#6B7F5B" fill-opacity="0.55" stroke="none" />
                <rect x="732" y="108" width="14" height="10" fill="#6B7F5B" fill-opacity="0.55" stroke="none" />
                <!-- Balcony Deck & Railing -->
                <rect x="678" y="126" width="84" height="5" />
                <line x1="681" y1="117" x2="681" y2="126" stroke-width="2" />
                <line x1="759" y1="117" x2="759" y2="126" stroke-width="2" />
                <line x1="678" y1="118" x2="762" y2="118" stroke-width="1.6" />
                <!-- Tower Legs -->
                <line x1="692" y1="131" x2="678" y2="225" stroke-width="4" />
                <line x1="748" y1="131" x2="762" y2="225" stroke-width="4" />
                <line x1="704" y1="131" x2="696" y2="225" stroke-width="2.2" />
                <line x1="736" y1="131" x2="744" y2="225" stroke-width="2.2" />
                <!-- X-Bracing Lattice -->
                <line x1="690" y1="152" x2="750" y2="152" stroke-width="2" />
                <line x1="686" y1="178" x2="754" y2="178" stroke-width="2" />
                <line x1="682" y1="204" x2="758" y2="204" stroke-width="2" />
                <line x1="692" y1="131" x2="750" y2="152" stroke-width="1.6" />
                <line x1="748" y1="131" x2="690" y2="152" stroke-width="1.6" />
                <line x1="690" y1="152" x2="754" y2="178" stroke-width="1.6" />
                <line x1="750" y1="152" x2="686" y2="178" stroke-width="1.6" />
                <line x1="686" y1="178" x2="758" y2="204" stroke-width="1.6" />
                <line x1="754" y1="178" x2="682" y2="204" stroke-width="1.6" />
                <!-- Utility Poles & Sagging Cables to the Right -->
                <line x1="818" y1="172" x2="818" y2="245" stroke-width="2.6" />
                <line x1="892" y1="192" x2="892" y2="255" stroke-width="2.2" />
                <path d="M 756 130 Q 786 168 818 174" fill="none" stroke="#222E23" stroke-width="1.4" />
                <path d="M 818 174 Q 855 202 892 194" fill="none" stroke="#222E23" stroke-width="1.3" />
              </g>

              <!-- Flock of Birds Flying Right of the Watchtower -->
              <g fill="none" stroke="#222E23" stroke-width="1.6" stroke-linecap="round">
                <path d="M 790 116 Q 794 111 798 115 Q 802 111 806 116" />
                <path d="M 812 106 Q 815 102 818 105 Q 821 102 824 106" />
                <path d="M 828 118 Q 831 114 834 117 Q 837 114 840 118" />
                <path d="M 846 102 Q 849 98 852 101 Q 855 98 858 102" />
                <path d="M 862 112 Q 865 108 868 111 Q 871 108 874 112" />
              </g>

              <!-- Layer 4: Midground Pine Tree Silhouettes (#1B261D) -->
              <path fill="#1B261D" d="
                M0,360 L0,250
                L18,215 L28,238 L42,188 L56,235 L72,198 L86,245 L105,172 L124,242 L142,204 L158,252
                L182,190 L202,254 L222,212 L240,262 L264,195 L285,258 L308,218 L328,266 L352,205 L374,268
                L402,222 L424,272 L450,196 L474,268 L498,225 L520,275 L546,210 L570,275 L595,228 L618,278
                L645,212 L668,275 L695,232 L720,276 L748,224 L772,276 L798,185 L822,272 L848,215 L872,275
                L900,198 L924,270 L950,222 L974,276 L1002,190 L1028,270 L1055,215 L1080,272 L1108,185 L1134,268
                L1162,212 L1188,270 L1215,178 L1242,265 L1270,208 L1296,268 L1325,182 L1352,262 L1380,202 L1408,264 L1428,215 L1440,248
                L1440,360 Z" />

              <!-- Layer 5: Foreground Deep Nocturnal Pine Canopy Merging into Footer Base (#111912) -->
              <path fill="#111912" d="
                M0,360 L0,285
                L24,242 L44,292 L68,228 L92,295 L118,248 L142,302 L170,235 L196,304 L224,256 L250,308
                L280,245 L308,308 L338,264 L366,314 L398,242 L428,310 L458,266 L488,315 L520,252 L550,315
                L582,268 L612,318 L646,246 L678,315 L710,268 L742,318 L774,238 L806,314 L838,262 L870,315
                L904,248 L936,314 L968,265 L1000,316 L1034,242 L1066,312 L1098,260 L1130,314 L1164,236 L1196,310
                L1228,258 L1260,312 L1294,240 L1326,308 L1358,255 L1390,310 L1418,248 L1440,292
                L1440,360 Z" />
            </svg>
          </div>

          <!-- Footer Main Body (#111912) Matching Reference Image 4 Layout -->
          <div class="bg-[#111912] text-[#F8F6EE] pt-4 pb-24 px-6 md:px-12">
            <div class="max-w-7xl mx-auto">
              <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-12 gap-10 pb-12 items-end">
                <!-- Column 1: Navigasi (With Crisp White Bottom Border Rule) -->
                <div class="lg:col-span-2">
                  <h4 class="font-display font-bold text-sm text-[#F8F6EE] pb-2.5 mb-4 border-b-2 border-[#F8F6EE]/85">Navigasi</h4>
                  <ul class="space-y-2 text-xs text-[#F8F6EE]/80 font-medium">
                    <li><button onclick="goPage('beranda')" class="hover:text-white transition">Beranda</button></li>
                    <li><button onclick="goPage('katalog')" class="hover:text-white transition">Katalog Produk</button></li>
                    <li><button onclick="goPage('cek-ketersediaan')" class="hover:text-white transition">Cek Ketersediaan</button></li>
                  </ul>
                </div>

                <!-- Column 2: Fitur & Panduan -->
                <div class="lg:col-span-2">
                  <h4 class="font-display font-bold text-sm text-[#F8F6EE] pb-2.5 mb-4 border-b-2 border-[#F8F6EE]/85">Layanan</h4>
                  <ul class="space-y-2 text-xs text-[#F8F6EE]/80 font-medium">
                    <li><button onclick="goPage('rekomendasi')" class="hover:text-white transition">Rekomendasi Alat</button></li>
                    <li><button onclick="goPage('panduan')" class="hover:text-white transition">Panduan Penggunaan</button></li>
                    <li><button onclick="goPage('masuk')" class="hover:text-white transition">Masuk / Daftar</button></li>
                  </ul>
                </div>

                <!-- Column 3: Ketentuan Sewa -->
                <div class="lg:col-span-3">
                  <h4 class="font-display font-bold text-sm text-[#F8F6EE] pb-2.5 mb-4 border-b-2 border-[#F8F6EE]/85">Ketentuan</h4>
                  <ul class="space-y-2 text-xs text-[#F8F6EE]/80 font-medium">
                    <li><button onclick="goPage('form-pemesanan')" class="hover:text-white transition">Aturan Jaminan Awal 50%</button></li>
                    <li><button onclick="goPage('panduan')" class="hover:text-white transition">Perawatan & Pengembalian</button></li>
                    <li><button onclick="goPage('cek-ketersediaan')" class="hover:text-white transition">Prosedur Pengambilan</button></li>
                  </ul>
                </div>

                <!-- Center-Right: 3 Circular White-Outline Icon Badges -->
                <div class="lg:col-span-2 flex items-center lg:justify-center gap-3.5 pb-1">
                  <button onclick="goPage('beranda')" title="Email Gearora" class="w-11 h-11 rounded-full border-2 border-[#F8F6EE]/80 flex items-center justify-center text-[#F8F6EE] hover:bg-[#F8F6EE] hover:text-[#111912] transition">
                    <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="4" width="20" height="16" rx="2"/><path d="m22 7-10 7L2 7"/></svg>
                  </button>
                  <button onclick="goPage('katalog')" title="Katalog Outdoor" class="w-11 h-11 rounded-full border-2 border-[#F8F6EE]/80 flex items-center justify-center text-[#F8F6EE] hover:bg-[#F8F6EE] hover:text-[#111912] transition">
                    <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="2" width="20" height="20" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.5" cy="6.5" r="1"/></svg>
                  </button>
                  <button onclick="goPage('panduan')" title="Basecamp Purwokerto" class="w-11 h-11 rounded-full border-2 border-[#F8F6EE]/80 flex items-center justify-center text-[#F8F6EE] hover:bg-[#F8F6EE] hover:text-[#111912] transition">
                    <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
                  </button>
                </div>

                <!-- Right: Right-Aligned Contact Info with Mini SVG Icons -->
                <div class="lg:col-span-3 sm:text-right space-y-1.5">
                  <h4 class="font-display font-bold text-base text-[#F8F6EE] mb-2">Gearora.id</h4>
                  <p class="text-xs text-[#F8F6EE]/80 flex sm:justify-end items-center gap-2">
                    <span>Jl. DI Panjaitan, Purwokerto Selatan</span>
                    <svg class="w-3.5 h-3.5 text-[#D9C9B2] shrink-0" viewBox="0 0 24 24" fill="currentColor"><path d="M12 2L4.5 20.29l.71.71L12 18l6.79 3 .71-.71z"/></svg>
                  </p>
                  <p class="text-xs text-[#F8F6EE]/80 flex sm:justify-end items-center gap-2">
                    <span>Banyumas, Jawa Tengah</span>
                    <svg class="w-3.5 h-3.5 text-[#D9C9B2] shrink-0" viewBox="0 0 24 24" fill="currentColor"><path d="M12 2L4.5 20.29l.71.71L12 18l6.79 3 .71-.71z"/></svg>
                  </p>
                  <p class="text-xs text-[#F8F6EE]/80 flex sm:justify-end items-center gap-2">
                    <span>tel.: 0812-3456-7890</span>
                    <svg class="w-3.5 h-3.5 text-[#D9C9B2] shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.12.81.36 1.6.7 2.35a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45c.75.34 1.54.58 2.35.7A2 2 0 0 1 22 16.92z"/></svg>
                  </p>
                  <p class="text-xs text-[#F8F6EE]/80 flex sm:justify-end items-center gap-2">
                    <span>email: halo@gearora.id</span>
                    <svg class="w-3.5 h-3.5 text-[#D9C9B2] shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="4" width="20" height="16" rx="2"/><path d="m22 7-10 7L2 7"/></svg>
                  </p>
                </div>
              </div>

              <!-- Bottom Bar Below Thin Divider Line -->
              <div class="pt-6 border-t border-[#F8F6EE]/15 flex flex-col md:flex-row items-center justify-between gap-4 text-xs">
                <div class="flex flex-wrap items-center gap-6">
                  <span class="font-display font-extrabold text-lg tracking-tight">
                    <span class="text-[#F8F6EE]">Gear</span><span class="text-[#C96F4F]">ora</span><sup class="text-[10px] text-[#F8F6EE]/60 ml-0.5">©</sup>
                  </span>
                  <div class="flex flex-wrap items-center gap-4 text-[11px] text-[#F8F6EE]/75">
                    <button onclick="goPage('form-pemesanan')" class="hover:text-white">Jaminan Sewa 50%</button>
                    <button onclick="goPage('panduan')" class="hover:text-white">Kebijakan Perawatan</button>
                    <button onclick="goPage('cek-ketersediaan')" class="hover:text-white">Syarat & Ketentuan</button>
                  </div>
                </div>

                <!-- Payment Method Badges -->
                <div class="flex items-center gap-2">
                  <span class="px-2.5 py-1 rounded bg-[#F8F6EE]/10 text-[10px] font-semibold text-[#D9C9B2]">QRIS</span>
                  <span class="px-2.5 py-1 rounded bg-[#F8F6EE]/10 text-[10px] font-semibold text-[#D9C9B2]">BCA</span>
                  <span class="px-2.5 py-1 rounded bg-[#F8F6EE]/10 text-[10px] font-semibold text-[#D9C9B2]">Mandiri</span>
                  <span class="px-2.5 py-1 rounded bg-[#F8F6EE]/10 text-[10px] font-semibold text-[#D9C9B2]">Tunai</span>
                </div>

                <p class="text-[11px] text-[#F8F6EE]/60">
                  Dirancang untuk Gearora Outdoor Purwokerto. Seluruh hak cipta dilindungi.
                </p>
              </div>
            </div>
          </div>
        </footer>
      `;
    }

    // =========================================================================
    // BAGIAN 2 & 3: LIQUID GLASS SIGN-IN & REGISTER (GEARORA EARTHY MINIMAL)
    // =========================================================================
    Object.assign(state, {
      lgsMode: 'password', // 'password' | 'link'
      lgsPhase: 'idle', // 'idle' | 'busy' | 'done'
      lgsSquish: 0,
      lgsEmail: '',
      lgsPassword: '',
      lgsError: null,
      lgsRegName: '',
      lgsRegUsername: '',
      lgsRegEmail: '',
      lgsRegPhone: '',
      lgsRegAddress: '',
      lgsRegPass: '',
      lgsRegPassConfirm: '',
      lgsRegPhase: 'idle', // 'idle' | 'busy' | 'done'
      lgsRegError: null,
    });

    const LGS_BEZEL = 20;
    const lgsSpring = { x: 0, w: 0, vx: 0, tx: 0, tw: 0, raf: 0 };

    function lgsLensMap(w, h) {
      const r = 30;
      const bw = Math.max(40, w - LGS_BEZEL * 2);
      const bh = Math.max(40, h - LGS_BEZEL * 2);
      const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}"><defs><linearGradient id="x" x1="0" x2="1"><stop offset="0" stop-color="#f00"/><stop offset="1" stop-color="#000"/></linearGradient><linearGradient id="y" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#00f"/><stop offset="1" stop-color="#000"/></linearGradient><filter id="b"><feGaussianBlur stdDeviation="${(LGS_BEZEL / 2.4).toFixed(2)}"/></filter></defs><rect width="${w}" height="${h}" fill="#000"/><rect width="${w}" height="${h}" rx="${r}" fill="url(#x)"/><rect width="${w}" height="${h}" rx="${r}" fill="url(#y)" style="mix-blend-mode:difference"/><rect x="${LGS_BEZEL}" y="${LGS_BEZEL}" width="${bw}" height="${bh}" rx="${r - 8}" fill="#808080" filter="url(#b)"/></svg>`;
      return 'data:image/svg+xml,' + encodeURIComponent(svg);
    }

    function renderLgsRoll(text) {
      return `
        <span class="lgs__roll" aria-hidden="true">
          ${String(text).split('').map((c, i) => `<span style="--i:${i}">${c === ' ' ? '&nbsp;' : c}</span>`).join('')}
        </span>
      `;
    }

    let lgsLightRaf = 0;
    function lgsPointerLight(evt, panelEl) {
      if (!panelEl || lgsLightRaf) return;
      const cx = evt.clientX;
      const cy = evt.clientY;
      lgsLightRaf = requestAnimationFrame(() => {
        lgsLightRaf = 0;
        const r = panelEl.getBoundingClientRect();
        if (!r.width || !r.height) return;
        const mx = (((cx - r.left) / r.width) * 100).toFixed(1) + '%';
        const my = (((cy - r.top) / r.height) * 100).toFixed(1) + '%';
        panelEl.style.setProperty('--mx', mx);
        panelEl.style.setProperty('--my', my);
      });
    }

    function lgsPaintDrop() {
      const el = document.getElementById('lgs-drop-pill');
      if (!el) return;
      const v = Math.abs(lgsSpring.vx);
      const sx = (1 + Math.min(0.22, v / 2600)).toFixed(3);
      const sy = (1 - Math.min(0.12, v / 4200)).toFixed(3);
      el.style.width = `${lgsSpring.w}px`;
      el.style.transform = `translateX(${lgsSpring.x}px) scale(${sx}, ${sy})`;
    }

    function lgsAimDrop(idx, jump = false) {
      const btn = document.getElementById(`lgs-mode-btn-${idx}`);
      if (!btn) return;
      lgsSpring.tx = btn.offsetLeft;
      lgsSpring.tw = btn.offsetWidth;
      if (jump) {
        lgsSpring.x = lgsSpring.tx;
        lgsSpring.w = lgsSpring.tw;
        lgsSpring.vx = 0;
        lgsPaintDrop();
        return;
      }
      if (lgsSpring.raf) cancelAnimationFrame(lgsSpring.raf);
      let last = performance.now();
      const tick = (now) => {
        const dt = Math.min(0.032, (now - last) / 1000);
        last = now;
        lgsSpring.vx += (-(lgsSpring.x - lgsSpring.tx) * 480 - lgsSpring.vx * 28) * dt;
        lgsSpring.x += lgsSpring.vx * dt;
        lgsSpring.w += (lgsSpring.tw - lgsSpring.w) * Math.min(1, dt * 14);
        lgsPaintDrop();
        if (Math.abs(lgsSpring.x - lgsSpring.tx) < 0.2 && Math.abs(lgsSpring.vx) < 2) {
          lgsSpring.x = lgsSpring.tx;
          lgsSpring.w = lgsSpring.tw;
          lgsSpring.vx = 0;
          lgsPaintDrop();
          lgsSpring.raf = 0;
          return;
        }
        lgsSpring.raf = requestAnimationFrame(tick);
      };
      lgsSpring.raf = requestAnimationFrame(tick);
    }

    function lgsPickMode(newMode) {
      if (state.lgsMode === newMode) return;
      state.lgsMode = newMode;
      state.lgsError = null;
      const b0 = document.getElementById('lgs-mode-btn-0');
      const b1 = document.getElementById('lgs-mode-btn-1');
      if (b0 && b1) {
        b0.setAttribute('aria-checked', String(newMode === 'password'));
        b1.setAttribute('aria-checked', String(newMode === 'link'));
      }
      const moreEl = document.getElementById('lgs-pw-more');
      const hintEl = document.getElementById('lgs-magic-hint');
      const submitBtn = document.getElementById('lgs-submit-btn');
      if (moreEl) {
        if (newMode === 'password') moreEl.setAttribute('data-open', 'true');
        else moreEl.removeAttribute('data-open');
      }
      if (hintEl) {
        hintEl.style.display = newMode === 'link' ? 'block' : 'none';
      }
      if (submitBtn) {
        const label = newMode === 'password' ? 'Masuk ke Gearora' : 'Kirim Tautan Masuk';
        submitBtn.setAttribute('aria-label', label);
        submitBtn.innerHTML = renderLgsRoll(label);
      }
      lgsAimDrop(newMode === 'password' ? 0 : 1, false);
    }

    function initLiquidGlassEffects() {
      const panel = document.getElementById('lgs-glass-panel');
      if (!panel) return;
      const w = panel.offsetWidth;
      const h = panel.offsetHeight;
      const feImg = document.getElementById('lgs-fe-image');
      const filterEl = document.getElementById('lgs-svg-filter');
      if (feImg && filterEl && w > 0 && h > 0) {
        filterEl.setAttribute('width', String(w));
        filterEl.setAttribute('height', String(h));
        feImg.setAttribute('width', String(w));
        feImg.setAttribute('height', String(h));
        feImg.setAttribute('href', lgsLensMap(w, h));
        const isChromium = /Chrome\//.test(navigator.userAgent) && !/Edg\/|OPR\//.test(navigator.userAgent);
        if (isChromium && window.CSS && CSS.supports('backdrop-filter', 'url(#x) blur(1px)')) {
          panel.style.backdropFilter = 'url(#lgs-svg-filter) blur(6px) saturate(1.5) brightness(1.04)';
        }
      }
      if (state.page === 'masuk' && state.lgsPhase !== 'done') {
        lgsAimDrop(state.lgsMode === 'password' ? 0 : 1, true);
      }
    }

    async function handleLgsSignInSubmit(evt) {
      if (evt) evt.preventDefault();
      if (state.lgsPhase === 'busy') return;
      const emailEl = document.getElementById('lgs-email-input');
      const pwEl = document.getElementById('lgs-pw-input');
      const emailVal = (emailEl ? emailEl.value : state.lgsEmail).trim();
      const pwVal = (pwEl ? pwEl.value : state.lgsPassword).trim();
      state.lgsEmail = emailVal;
      state.lgsPassword = pwVal;

      if (!emailVal || (!emailVal.includes('@') && emailVal.length < 3)) {
        state.lgsError = { field: 'email', text: 'Masukkan alamat email atau username Gearora yang valid.' };
        renderViewport();
        return;
      }
      if (state.lgsMode === 'password' && pwVal.length < 6) {
        state.lgsError = { field: 'pw', text: 'Kata sandi minimal 6 karakter. Periksa kembali atau gunakan Tautan Kilat.' };
        renderViewport();
        return;
      }

      state.lgsError = null;
      state.lgsPhase = 'busy';
      renderViewport();

      const res = await webfiksApi('/webfiks/api/auth/login', 'POST', {
        email: emailVal,
        password: pwVal,
        mode: state.lgsMode,
      }, true);

      if (!res || !res.ok) {
        state.lgsPhase = 'idle';
        state.lgsError = { field: 'email', text: (res && res.message) || 'Gagal masuk ke akun.' };
        renderViewport();
        return;
      }

      state.lgsSquish += 1;
      state.lgsPhase = 'done';
      renderViewport();

      if (state.lgsMode === 'password') {
        const nextRole = res.role || 'customer';
        setTimeout(() => {
          state.lgsPhase = 'idle';
          switchRole(nextRole);
          if (nextRole === 'customer') goPage('beranda');
        }, 700);
      }
    }

    async function handleLgsRegisterSubmit(evt) {
      if (evt) evt.preventDefault();
      if (state.lgsRegPhase === 'busy') return;

      const nameVal = (document.getElementById('lgs-reg-name')?.value || '').trim();
      const userVal = (document.getElementById('lgs-reg-user')?.value || '').trim();
      const emailVal = (document.getElementById('lgs-reg-email')?.value || '').trim();
      const phoneVal = (document.getElementById('lgs-reg-phone')?.value || '').trim();
      const addrVal = (document.getElementById('lgs-reg-addr')?.value || '').trim();
      const passVal = (document.getElementById('lgs-reg-pass')?.value || '').trim();
      const confVal = (document.getElementById('lgs-reg-conf')?.value || '').trim();

      Object.assign(state, {
        lgsRegName: nameVal,
        lgsRegUsername: userVal,
        lgsRegEmail: emailVal,
        lgsRegPhone: phoneVal,
        lgsRegAddress: addrVal,
        lgsRegPass: passVal,
        lgsRegPassConfirm: confVal,
      });

      if (!nameVal || !userVal) {
        state.lgsRegError = 'Nama lengkap dan username wajib diisi.';
        renderViewport();
        return;
      }
      if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(emailVal)) {
        state.lgsRegError = 'Format alamat email belum lengkap (pastikan menyertakan @ dan domain).';
        renderViewport();
        return;
      }
      if (passVal.length < 6) {
        state.lgsRegError = 'Kata sandi minimal terdiri dari 6 karakter.';
        renderViewport();
        return;
      }
      if (passVal !== confVal) {
        state.lgsRegError = 'Konfirmasi kata sandi belum cocok dengan kata sandi baru.';
        renderViewport();
        return;
      }

      state.lgsRegError = null;
      state.lgsRegPhase = 'busy';
      renderViewport();

      const res = await webfiksApi('/webfiks/api/auth/register', 'POST', {
        name: nameVal,
        username: userVal,
        email: emailVal,
        phone: phoneVal,
        address: addrVal,
        password: passVal,
      }, true);

      if (!res || !res.ok) {
        state.lgsRegPhase = 'idle';
        state.lgsRegError = (res && res.message) || 'Pendaftaran gagal disimpan.';
        renderViewport();
        return;
      }

      if (!res.state || !res.state.currentProfile) {
        state.currentProfile = { name: nameVal, email: emailVal, phone: phoneVal, address: addrVal, role: 'pelanggan' };
      }

      state.lgsSquish += 1;
      state.lgsRegPhase = 'done';
      renderViewport();

      setTimeout(() => {
        state.lgsRegPhase = 'idle';
        switchRole('customer');
        goPage('beranda');
        showGlobalToast(res.message || 'Pendaftaran berhasil.');
      }, 700);
    }

    function renderMasuk() {
      const mode = state.lgsMode || 'password';
      const phase = state.lgsPhase || 'idle';
      const squishAttr = state.lgsSquish ? (state.lgsSquish % 2 ? 'a' : 'b') : '';
      const label = phase === 'busy'
        ? (mode === 'password' ? 'Memverifikasi akun…' : 'Mengirim tautan…')
        : (mode === 'password' ? 'Masuk ke Gearora' : 'Kirim Tautan Masuk');

      return `
        <section class="lgs">
          <img class="lgs__bg-photo" src="/images/editorial/candidate-hero-3.jpg" alt="" aria-hidden="true" />
          <div class="lgs__aurora" aria-hidden="true">
            <span></span>
            <span></span>
            <span></span>
            <span></span>
          </div>
          <div class="lgs__lines" aria-hidden="true"></div>

          <div
            id="lgs-glass-panel"
            class="lgs__panel"
            ${squishAttr ? `data-squish="${squishAttr}"` : ''}
            onpointermove="lgsPointerLight(event, this)"
          >
            <svg width="0" height="0" class="lgs__defs" aria-hidden="true">
              <filter id="lgs-svg-filter" x="0" y="0" width="450" height="540" filterUnits="userSpaceOnUse" color-interpolation-filters="sRGB">
                <feImage id="lgs-fe-image" x="0" y="0" width="450" height="540" result="map" />
                <feDisplacementMap in="SourceGraphic" in2="map" scale="-44" xChannelSelector="R" yChannelSelector="B" />
              </filter>
            </svg>
            <span class="lgs__rim" aria-hidden="true"></span>

            ${phase === 'done' ? `
              <div class="lgs__done" role="status">
                <span class="lgs__mark" aria-hidden="true">
                  <svg viewBox="0 0 24 24">
                    ${mode === 'link'
                      ? `<path d="M3.5 7.5h17v10h-17zM3.5 7.5l8.5 6 8.5-6" pathLength="1" />`
                      : `<path d="M5 12.5l4.5 4.5L19 7.5" pathLength="1" />`
                    }
                  </svg>
                </span>
                <h2 class="lgs__title">
                  ${mode === 'link' ? 'Periksa kotak masukmu' : 'Selamat datang kembali'}
                </h2>
                <p class="lgs__sub">
                  ${mode === 'link'
                    ? `Kami telah mengirim tautan masuk sekali pakai ke <strong>${state.lgsEmail}</strong>. Berlaku selama 15 menit ke depan.`
                    : `Berhasil masuk sebagai <strong>${state.lgsEmail}</strong>. Membuka halaman Gearora…`
                  }
                </p>
                <button
                  type="button"
                  class="lgs__ghost"
                  onclick="state.lgsPhase='idle'; renderViewport()"
                >
                  ${mode === 'link' ? 'Gunakan alamat email lain' : 'Bukan kamu? Ganti akun'}
                </button>
              </div>
            ` : `
              <p class="lgs__brand">
                <img src="/images/gearora-logo.png" alt="" class="lgs__logo" aria-hidden="true" />
                GEARORA
              </p>
              <h1 class="lgs__title">Masuk Akun</h1>
              <p class="lgs__sub">Lanjutkan penyewaan perlengkapan dan pantau jaminan awal 50% pesananmu.</p>

              <div class="lgs__modes" role="radiogroup" aria-label="Metode masuk">
                <span id="lgs-drop-pill" class="lgs__drop" aria-hidden="true"></span>
                <button
                  id="lgs-mode-btn-0"
                  type="button"
                  role="radio"
                  aria-checked="${mode === 'password'}"
                  class="lgs__mode"
                  onclick="lgsPickMode('password')"
                >
                  Kata Sandi
                </button>
                <button
                  id="lgs-mode-btn-1"
                  type="button"
                  role="radio"
                  aria-checked="${mode === 'link'}"
                  class="lgs__mode"
                  onclick="lgsPickMode('link')"
                >
                  Tautan Kilat
                </button>
              </div>

              <form class="lgs__form" onsubmit="handleLgsSignInSubmit(event)" novalidate>
                <label class="lgs__field">
                  <span class="lgs__label">Email atau Username</span>
                  <input
                    id="lgs-email-input"
                    class="lgs__input"
                    type="text"
                    autocomplete="email"
                    value="${state.lgsEmail}"
                    oninput="state.lgsEmail = this.value"
                    ${state.lgsError?.field === 'email' ? 'aria-invalid="true"' : ''}
                    placeholder="nama@email.com"
                  />
                </label>

                <div
                  id="lgs-pw-more"
                  class="lgs__more"
                  ${mode === 'password' ? 'data-open="true"' : ''}
                >
                  <div>
                    <label class="lgs__field">
                      <span class="lgs__label-row">
                        <span class="lgs__label">Kata Sandi</span>
                        <button
                          type="button"
                          class="lgs__link"
                          onclick="const el=document.getElementById('lgs-pw-input'); if(el) el.type = el.type==='password'?'text':'password'"
                        >
                          Lihat sandi
                        </button>
                      </span>
                      <input
                        id="lgs-pw-input"
                        class="lgs__input"
                        type="password"
                        autocomplete="current-password"
                        value="${state.lgsPassword}"
                        oninput="state.lgsPassword = this.value"
                        ${state.lgsError?.field === 'pw' ? 'aria-invalid="true"' : ''}
                        placeholder="Masukkan kata sandi"
                      />
                    </label>
                  </div>
                </div>

                <p id="lgs-magic-hint" class="lgs__hint" style="display:${mode === 'link' ? 'block' : 'none'}">
                  Kami akan mengirimkan tautan masuk instan ke emailmu — praktis tanpa perlu mengetik kata sandi.
                </p>

                ${state.lgsError ? `
                  <p class="lgs__error" role="alert">${state.lgsError.text}</p>
                ` : ''}

                <button
                  id="lgs-submit-btn"
                  type="submit"
                  class="lgs__submit"
                  ${phase === 'busy' ? 'disabled' : ''}
                  aria-label="${label}"
                >
                  ${renderLgsRoll(label)}
                </button>
              </form>

              <p class="lgs__foot">
                Baru di Gearora? <button type="button" onclick="goPage('daftar')">Buat akun pelanggan</button>
              </p>
            `}
          </div>
        </section>
      `;
    }

    function renderDaftar() {
      const phase = state.lgsRegPhase || 'idle';
      const squishAttr = state.lgsSquish ? (state.lgsSquish % 2 ? 'a' : 'b') : '';
      const label = phase === 'busy' ? 'Mendaftarkan akun…' : 'Daftar dan Masuk';

      return `
        <section class="lgs">
          <img class="lgs__bg-photo" src="/images/editorial/candidate-footer-1.jpg" alt="" aria-hidden="true" />
          <div class="lgs__aurora" aria-hidden="true">
            <span></span>
            <span></span>
            <span></span>
            <span></span>
          </div>
          <div class="lgs__lines" aria-hidden="true"></div>

          <div
            id="lgs-glass-panel"
            class="lgs__panel lgs__panel--wide"
            ${squishAttr ? `data-squish="${squishAttr}"` : ''}
            onpointermove="lgsPointerLight(event, this)"
          >
            <svg width="0" height="0" class="lgs__defs" aria-hidden="true">
              <filter id="lgs-svg-filter" x="0" y="0" width="660" height="620" filterUnits="userSpaceOnUse" color-interpolation-filters="sRGB">
                <feImage id="lgs-fe-image" x="0" y="0" width="660" height="620" result="map" />
                <feDisplacementMap in="SourceGraphic" in2="map" scale="-44" xChannelSelector="R" yChannelSelector="B" />
              </filter>
            </svg>
            <span class="lgs__rim" aria-hidden="true"></span>

            ${phase === 'done' ? `
              <div class="lgs__done" role="status">
                <span class="lgs__mark" aria-hidden="true">
                  <svg viewBox="0 0 24 24">
                    <path d="M5 12.5l4.5 4.5L19 7.5" pathLength="1" />
                  </svg>
                </span>
                <h2 class="lgs__title">Akun berhasil dibuat</h2>
                <p class="lgs__sub">
                  Selamat datang di Gearora, <strong>${state.lgsRegName}</strong>. Mengarahkanmu ke Beranda…
                </p>
              </div>
            ` : `
              <div class="flex flex-wrap items-center justify-between gap-2 mb-1">
                <p class="lgs__brand !mb-0">
                  <img src="/images/gearora-logo.png" alt="" class="lgs__logo" aria-hidden="true" />
                  GEARORA · KEANGGOTAAN
                </p>
                <span class="text-[11px] font-medium px-3 py-1 rounded-full bg-white/10 border border-white/20 text-[#D9C9B2]">
                  Jaminan Sewa 50%
                </span>
              </div>
              <h1 class="lgs__title mt-2">Buat Akun Baru</h1>
              <p class="lgs__sub">Satu akun pelanggan untuk menyewa perlengkapan, cek ketersediaan tanggal, dan memantau pesanan di basecamp Purwokerto.</p>

              <form class="lgs__form" onsubmit="handleLgsRegisterSubmit(event)" novalidate>
                <div class="lgs__grid-2">
                  <label class="lgs__field">
                    <span class="lgs__label">Nama Lengkap</span>
                    <input
                      id="lgs-reg-name"
                      class="lgs__input"
                      type="text"
                      autocomplete="name"
                      value="${state.lgsRegName}"
                      oninput="state.lgsRegName = this.value"
                      placeholder="Nama lengkap sesuai KTP/Kartu Pelajar"
                    />
                  </label>
                  <label class="lgs__field">
                    <span class="lgs__label">Username</span>
                    <input
                      id="lgs-reg-user"
                      class="lgs__input"
                      type="text"
                      autocomplete="username"
                      value="${state.lgsRegUsername}"
                      oninput="state.lgsRegUsername = this.value"
                      placeholder="username_kamu"
                    />
                  </label>
                </div>

                <div class="lgs__grid-2">
                  <label class="lgs__field">
                    <span class="lgs__label">Alamat Email</span>
                    <input
                      id="lgs-reg-email"
                      class="lgs__input"
                      type="email"
                      autocomplete="email"
                      value="${state.lgsRegEmail}"
                      oninput="state.lgsRegEmail = this.value"
                      placeholder="nama@email.com"
                    />
                  </label>
                  <label class="lgs__field">
                    <span class="lgs__label">Nomor Telepon / WhatsApp</span>
                    <input
                      id="lgs-reg-phone"
                      class="lgs__input"
                      type="tel"
                      autocomplete="tel"
                      value="${state.lgsRegPhone}"
                      oninput="state.lgsRegPhone = this.value"
                      placeholder="0812-xxxx-xxxx"
                    />
                  </label>
                </div>

                <label class="lgs__field">
                  <span class="lgs__label">Alamat Lengkap</span>
                  <input
                    id="lgs-reg-addr"
                    class="lgs__input"
                    type="text"
                    autocomplete="street-address"
                    value="${state.lgsRegAddress}"
                    oninput="state.lgsRegAddress = this.value"
                    placeholder="Jalan, Kecamatan, Kabupaten/Kota"
                  />
                </label>

                <div class="lgs__grid-2">
                  <label class="lgs__field">
                    <span class="lgs__label">Kata Sandi</span>
                    <input
                      id="lgs-reg-pass"
                      class="lgs__input"
                      type="password"
                      autocomplete="new-password"
                      value="${state.lgsRegPass}"
                      oninput="state.lgsRegPass = this.value"
                      placeholder="Minimal 6 karakter"
                    />
                  </label>
                  <label class="lgs__field">
                    <span class="lgs__label">Ulangi Kata Sandi</span>
                    <input
                      id="lgs-reg-conf"
                      class="lgs__input"
                      type="password"
                      autocomplete="new-password"
                      value="${state.lgsRegPassConfirm}"
                      oninput="state.lgsRegPassConfirm = this.value"
                      placeholder="Ketik ulang kata sandi"
                    />
                  </label>
                </div>

                ${state.lgsRegError ? `
                  <p class="lgs__error" role="alert">${state.lgsRegError}</p>
                ` : ''}

                <button
                  type="submit"
                  class="lgs__submit"
                  ${phase === 'busy' ? 'disabled' : ''}
                  aria-label="${label}"
                >
                  ${renderLgsRoll(label)}
                </button>
              </form>

              <p class="lgs__foot">
                Sudah memiliki akun Gearora? <button type="button" onclick="goPage('masuk')">Masuk di sini</button>
              </p>
            `}
          </div>
        </section>
      `;
    }

    // =========================================================================
    // BAGIAN 4: HALAMAN KATALOG PRODUK
    // =========================================================================
    function renderKatalog() {
      const cats = ['Semua', 'Tenda', 'Carrier', 'Sleeping Bag', 'Jaket', 'Sepatu', 'Masak & Lampu', 'Trekking & Aksesori'];
      const filtered = PRODUCTS.filter(p => {
        const matchCat = state.selectedCategory === 'Semua' || p.category === state.selectedCategory;
        const matchQ = !state.searchQuery || `${p.name} ${p.brand} ${p.category}`.toLowerCase().includes(state.searchQuery.toLowerCase());
        return matchCat && matchQ;
      });

      return `
        <section class="pt-28 pb-20 px-4 md:px-10 max-w-7xl mx-auto">
          <div data-floo-reveal class="relative rounded-2xl overflow-hidden mb-8 text-[#F8F6EE] border border-sand-line">
            <img src="/images/editorial/candidate-hero-3.jpg" class="absolute inset-0 w-full h-full object-cover" />
            <div class="relative z-10 p-8 sm:p-10 bg-[#2E3A2F]/75 backdrop-blur-md flex flex-col lg:flex-row lg:items-end justify-between gap-6">
              <div>
                <span class="text-xs uppercase tracking-widest text-[#D9C9B2]">Katalog Perlengkapan</span>
                <h1 class="font-display font-bold text-3xl sm:text-4xl mt-1.5">Perlengkapan Pendakian & Berkemah</h1>
                <p class="text-xs sm:text-sm text-[#F8F6EE]/80 mt-2 max-w-xl">Cari perlengkapan berdasarkan nama, kategori, jenis transaksi penyewaan maupun pembelian, serta pilihan ukuran yang tersedia.</p>
              </div>
              <div class="w-full lg:w-96">
                <div class="rounded-xl p-1.5 flex items-center bg-[#F8F6EE] border border-sand-line">
                  <input
                    id="gd-kat-search"
                    type="text"
                    placeholder="Cari perlengkapan (mis. Tenda, Carrier)..."
                    value="${state.searchQuery}"
                    oninput="state.searchQuery=this.value; renderViewport()"
                    class="w-full px-3.5 py-2 bg-transparent text-xs font-medium text-ink placeholder-ink/50 focus:outline-none"
                  />
                  <button onclick="renderViewport()" class="px-4 py-2 rounded-lg bg-forest text-[#F8F6EE] text-xs font-semibold shrink-0">Cari</button>
                </div>
              </div>
            </div>
          </div>

          <!-- Filter Bar -->
          <div data-floo-reveal data-vt-tilt="2" style="--floo-delay: 80ms" class="vt-gear-card p-4 sm:p-5 mb-8 flex flex-wrap items-center justify-between gap-4">
            <div class="flex flex-wrap items-center gap-1.5">
              ${cats.map(c => `
                <button onclick="state.selectedCategory='${c}'; renderViewport()" class="px-3.5 py-1.5 rounded-full text-xs font-medium transition ${state.selectedCategory === c ? 'bg-forest text-[#F8F6EE]' : 'bg-canvas text-ink/75 hover:text-ink border border-sand-line/70'}">${c}</button>
              `).join('')}
            </div>
            <div class="flex flex-wrap items-center gap-2">
              <select onchange="state.selectedTxType=this.value; renderViewport()" class="px-3.5 py-1.5 rounded-full bg-canvas border border-sand-line text-xs font-medium text-ink">
                <option value="Semua">Transaksi: Sewa & Beli</option>
                <option value="Penyewaan">Khusus Penyewaan</option>
                <option value="Pembelian">Khusus Pembelian</option>
              </select>
              <select onchange="state.selectedStatus=this.value; renderViewport()" class="px-3.5 py-1.5 rounded-full bg-canvas border border-sand-line text-xs font-medium text-ink">
                <option value="Semua">Status: Tersedia</option>
              </select>
              <button onclick="state.selectedCategory='Semua'; state.searchQuery=''; renderViewport()" class="px-3.5 py-1.5 rounded-full text-xs font-medium bg-canvas border border-sand-line text-trail hover:bg-trail hover:text-white transition">Atur Ulang</button>
            </div>
          </div>

          <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
            ${filtered.map((p, idx) => renderProductCard(p, false, idx)).join('')}
          </div>
        </section>
        ${renderFooter()}
      `;
    }

    // =========================================================================
    // BAGIAN 5: HALAMAN DETAIL PRODUK (2 KOLOM + OPSI SIZE + JAMINAN 50%)
    // =========================================================================
    function renderDetailProduk() {
      const p = PRODUCTS.find(x => x.id === state.currentProductId) || PRODUCTS[0];
      const selSize = getSelectedSizeObj(p);
      const halfRate = Math.round(p.rentPrice * 0.5);
      const estTotal = p.rentPrice * state.qty;
      const estHalf = Math.round(estTotal * 0.5);

      return `
        <section class="pt-28 pb-20 px-4 md:px-10 max-w-7xl mx-auto">
          <div class="flex flex-wrap items-center justify-between gap-2 mb-6">
            <button onclick="goPage('katalog')" class="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-white border border-sand-line text-xs font-medium text-ink hover:bg-forest hover:text-[#F8F6EE] transition">
              ← Kembali ke Katalog
            </button>
            <div class="flex flex-wrap items-center gap-1.5">
              <span class="text-xs text-ink/55 mr-1">Lihat produk lain:</span>
              ${PRODUCTS.slice(0, 5).map(prod => `
                <button onclick="goPage('detail-produk', { currentProductId: ${prod.id}, qty: 1 })" class="px-3 py-1 rounded-full text-xs font-medium transition ${prod.id === p.id ? 'bg-forest text-[#F8F6EE]' : 'bg-white border border-sand-line text-ink/80 hover:border-sage'}">${prod.name}</button>
              `).join('')}
            </div>
          </div>

          <div class="grid lg:grid-cols-12 gap-8 items-start">
            <!-- KOLOM KIRI: GALERI FOTO -->
            <div data-floo-reveal style="--floo-delay: 0ms" class="lg:col-span-6 space-y-4">
              <div data-vt-tilt="3.5" class="vt-gear-card p-2 h-[440px] relative"><div class="w-full h-full rounded-2xl overflow-hidden">
                <img id="main-detail-img" src="${p.img}" alt="${p.name}" class="w-full h-full object-cover" /></div>
              </div>
              <div class="grid grid-cols-3 gap-3">
                ${p.gallery.map(g => `
                  <button onclick="document.getElementById('main-detail-img').src='${g}'" class="h-24 rounded-xl overflow-hidden border border-sand-line hover:border-forest transition">
                    <img src="${g}" class="w-full h-full object-cover" />
                  </button>
                `).join('')}
              </div>
            </div>

            <!-- KOLOM KANAN: OPSI SIZE + JAMINAN 50% + CEK KETERSEDIAAN IN-PLACE -->
            <div data-floo-reveal data-vt-tilt="2" style="--floo-delay: 90ms" class="lg:col-span-6 vt-gear-card p-7 sm:p-8">
              <div class="flex flex-wrap items-center gap-2 mb-2 text-xs font-medium">
                <span class="px-3 py-1 rounded-full bg-canvas border border-sand-line text-ink">${p.brand}</span>
                <span class="px-3 py-1 rounded-full bg-canvas border border-sand-line text-sage">${p.category}</span>
                <span class="px-3 py-1 rounded-full bg-canvas border border-sand-line text-forest">${p.condition}</span>
              </div>

              <h1 class="font-display font-bold text-2xl sm:text-3xl text-ink mt-2">${p.name}</h1>

              <!-- Panel Harga & Aturan Jaminan Bayar di Awal 50% -->
              <div class="mt-4 p-4 rounded-2xl vt-subglass grid grid-cols-3 gap-3">
                <div>
                  <span class="text-[11px] text-ink/55 block">Harga Sewa / Hari</span>
                  <span class="font-display font-bold text-xl text-ink tabular-nums">${formatRp(p.rentPrice)}</span>
                </div>
                <div class="border-l border-sand-line pl-3">
                  <span class="text-[11px] text-trail font-medium block">Jaminan Awal (50%)</span>
                  <span class="font-display font-bold text-xl text-trail tabular-nums">${formatRp(halfRate)}</span>
                  <span class="text-[10px] text-ink/55 block">Bayar setengah di awal</span>
                </div>
                <div class="border-l border-sand-line pl-3">
                  <span class="text-[11px] text-ink/55 block">Harga Beli Unit</span>
                  <span class="font-display font-semibold text-base text-ink tabular-nums">${formatRp(p.buyPrice)}</span>
                </div>
              </div>

              <!-- FITUR OPSI SIZE INTERAKTIF + JUMLAH TERSEDIA -->
              <div class="mt-5 p-4 rounded-2xl vt-subglass">
                <div class="flex items-center justify-between mb-2.5">
                  <span class="text-xs font-semibold text-ink">Pilih Ukuran (${p.sizeLabel})</span>
                  <span class="text-xs font-medium text-sage">
                    Ukuran ${selSize.label}: Tersedia ${selSize.stock} Unit
                  </span>
                </div>
                <div class="grid grid-cols-2 sm:grid-cols-3 gap-2">
                  ${(p.sizeOptions || []).map(so => {
                    const isAct = so.label === selSize.label;
                    return `
                      <button
                        type="button"
                        onclick="selectProductSize(${p.id}, '${so.label}', event)"
                        class="p-2.5 rounded-xl border text-left transition flex items-center justify-between ${isAct ? 'bg-forest text-[#F8F6EE] border-forest' : 'bg-white text-ink border-sand-line hover:border-sage'}"
                      >
                        <span class="font-display font-semibold text-xs">${so.label}</span>
                        <span class="text-[11px] ${isAct ? 'text-[#D9C9B2]' : 'text-sage'}">
                          ${so.stock} unit
                        </span>
                      </button>
                    `;
                  }).join('')}
                </div>
              </div>

              <div class="mt-4 p-3.5 rounded-2xl vt-subglass text-xs text-ink/80 leading-relaxed">
                <p><strong class="text-ink">Spesifikasi:</strong> ${p.specs}</p>
              </div>

              <!-- TRIGGER POP-UP CARD PANDUAN PENGGUNAAN ALAT (NO EMOJI) -->
              <div onclick="openProductGuideModal(${p.id})" class="mt-4 p-4 rounded-2xl vt-subglass hover:border-forest cursor-pointer transition flex items-center justify-between gap-4 group">
                <div>
                  <span class="text-[11px] text-sage font-medium block">Panduan Penggunaan & Perawatan</span>
                  <h3 class="font-display font-semibold text-xs sm:text-sm text-ink group-hover:text-forest transition">${p.guideTitle}</h3>
                </div>
                <span class="px-3 py-1.5 rounded-lg bg-forest text-[#F8F6EE] text-xs font-medium shrink-0">Lihat Panduan</span>
              </div>

              <!-- CEK KETERSEDIAAN IN-PLACE -->
              <div class="mt-4 p-4 rounded-2xl vt-subglass">
                <div class="flex items-center justify-between mb-2.5">
                  <span class="text-xs font-semibold text-ink">Cek Ketersediaan Tanggal Sewa</span>
                  <span class="text-xs font-medium text-sage">Ukuran ${selSize.label}</span>
                </div>
                <div class="grid sm:grid-cols-3 gap-2">
                  <label class="bg-white rounded-lg p-2 border border-sand-line">
                    <span class="text-[10px] text-ink/50 block">Mulai Sewa</span>
                    <input type="date" value="${state.startDate}" onchange="state.startDate=this.value" class="text-xs font-semibold text-ink bg-transparent w-full focus:outline-none" />
                  </label>
                  <label class="bg-white rounded-lg p-2 border border-sand-line">
                    <span class="text-[10px] text-ink/50 block">Selesai Sewa</span>
                    <input type="date" value="${state.endDate}" onchange="state.endDate=this.value" class="text-xs font-semibold text-ink bg-transparent w-full focus:outline-none" />
                  </label>
                  <button onclick="state.inPlaceCheckDone=true; renderViewport()" class="py-2 px-3 rounded-lg bg-forest text-[#F8F6EE] text-xs font-semibold hover:bg-forest-deep transition">
                    Cek Stok
                  </button>
                </div>

                ${state.inPlaceCheckDone ? `
                  <div class="mt-2.5 p-2.5 rounded-lg bg-white border border-sand-line text-ink text-xs font-medium flex items-center justify-between">
                    <span>Ukuran ${selSize.label} tersedia pada ${state.startDate} s.d. ${state.endDate}</span>
                    <span class="text-forest font-semibold">${selSize.stock} Unit Tersedia</span>
                  </div>
                ` : ''}
              </div>

              <!-- KALKULATOR LANGSUNG JAMINAN BAYAR DI AWAL (50% DARI TOTAL) -->
              <div class="mt-4 p-3.5 rounded-2xl vt-subglass flex flex-wrap items-center justify-between gap-2 text-xs">
                <div>
                  <span class="font-semibold text-ink block">Estimasi Jaminan Bayar di Awal (50%)</span>
                  <span class="text-ink/75">${state.qty} Unit (Ukuran ${selSize.label}) × ${formatRp(p.rentPrice)} = Total <strong>${formatRp(estTotal)}</strong></span>
                </div>
                <div class="text-right">
                  <span class="text-[10px] text-ink/55 block">Bayar di Awal (50%)</span>
                  <span class="font-display font-bold text-lg text-trail tabular-nums">${formatRp(estHalf)}</span>
                </div>
              </div>

              <div class="mt-5 flex flex-col sm:flex-row items-stretch sm:items-center gap-3">
                <div class="flex items-center justify-between bg-canvas border border-sand-line rounded-xl px-4 py-3 sm:w-44">
                  <span class="text-xs font-medium text-ink/70">Jumlah</span>
                  <div class="flex items-center gap-3">
                    <button onclick="state.qty = Math.max(1, state.qty - 1); renderViewport()" class="w-7 h-7 rounded-lg bg-white border border-sand-line text-xs font-bold">-</button>
                    <span class="font-display font-bold text-sm tabular-nums">${state.qty}</span>
                    <button onclick="state.qty = Math.min(${selSize.stock}, state.qty + 1); renderViewport()" class="w-7 h-7 rounded-lg bg-white border border-sand-line text-xs font-bold">+</button>
                  </div>
                </div>

                <button
                  onclick="${state.role === 'guest' ? "goPage('masuk')" : "goPage('form-pemesanan')"}"
                  class="flex-1 py-3.5 px-6 rounded-xl bg-forest hover:bg-forest-deep text-[#F8F6EE] font-display font-semibold text-sm transition flex items-center justify-center gap-2"
                >
                  <span>${state.role === 'guest' ? 'Pesan Sekarang (Masuk Terlebih Dahulu →)' : 'Lanjut ke Form Pemesanan →'}</span>
                </button>
              </div>
            </div>
          </div>
        </section>
        ${renderFooter()}
      `;
    }

    // =========================================================================
    // BAGIAN 6: HALAMAN CEK KETERSEDIAAN
    // =========================================================================
    function renderCekKetersediaan() {
      return `
        <section class="pt-28 pb-20 px-4 md:px-10 max-w-7xl mx-auto">
          <div data-floo-reveal data-vt-tilt="2" class="vt-gear-card p-7 sm:p-9 mb-8">
            <span class="text-xs uppercase tracking-widest text-sage font-medium">Pengecekan Jadwal Sewa</span>
            <div class="flex flex-col lg:flex-row lg:items-end justify-between gap-6 mt-1.5">
              <div>
                <h1 class="font-display font-bold text-2xl sm:text-4xl text-ink">Perlengkapan Tersedia Sesuai Tanggal</h1>
                <p class="text-xs sm:text-sm text-ink/70 mt-1">Menampilkan stok per ukuran pada rentang tanggal <strong>${state.startDate}</strong> s.d. <strong>${state.endDate}</strong>.</p>
              </div>
              <div class="flex flex-wrap items-center gap-2.5 vt-subglass p-2 rounded-2xl">
                <input type="date" value="${state.startDate}" onchange="state.startDate=this.value; renderViewport()" class="px-3.5 py-2 rounded-lg bg-white border border-sand-line text-ink text-xs font-semibold" />
                <span class="text-xs text-ink/50">s.d.</span>
                <input type="date" value="${state.endDate}" onchange="state.endDate=this.value; renderViewport()" class="px-3.5 py-2 rounded-lg bg-white border border-sand-line text-ink text-xs font-semibold" />
                <button onclick="renderViewport()" class="px-5 py-2 rounded-lg bg-forest text-[#F8F6EE] text-xs font-semibold">Perbarui</button>
              </div>
            </div>
          </div>

          <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
            ${PRODUCTS.map((p, idx) => renderProductCard(p, true, idx)).join('')}
          </div>
        </section>
        ${renderFooter()}
      `;
    }

    // =========================================================================
    // BAGIAN 7: FORM PEMESANAN (JAMINAN BAYAR DI AWAL = 50% DARI TOTAL SEWA)
    // =========================================================================
    function getBookingData() {
      const p = PRODUCTS.find(x => x.id === state.currentProductId) || PRODUCTS[0];
      const selSize = getSelectedSizeObj(p);
      const txMode = state.bookingTxMode || 'sewa';
      const d1 = new Date(state.startDate);
      const d2 = new Date(state.endDate);
      const diffDays = Math.max(1, Math.round((d2 - d1) / (1000 * 60 * 60 * 24)) || 2);
      const qty = Math.max(1, Number(state.qty) || 1);
      const isBeli = txMode === 'beli';
      const unitRate = isBeli ? p.buyPrice : p.rentPrice;
      const sub = isBeli ? (unitRate * qty) : (unitRate * qty * diffDays);
      const upfront = isBeli ? sub : Math.round(sub * 0.5);
      return {
        product: p,
        selSize,
        txMode,
        isBeli,
        title: `${qty}x ${p.name} (Ukuran ${selSize.label})`,
        days: diffDays,
        daysLabel: `${diffDays} Hari`,
        totalRent: sub,
        upfront50: upfront,
        remaining50: sub - upfront,
        items: [
          { name: p.name, size: `Ukuran ${selSize.label}`, sizeLabel: selSize.label, stock: selSize.stock, qty: qty, rate: unitRate, days: diffDays, sub: sub, img: p.img }
        ]
      };
    }

    async function submitCustomerOrder() {
      if (state.isSubmittingOrder) return;
      const b = getBookingData();
      if (b.selSize.stock < state.qty) {
        showGlobalToast(`Stok ukuran ${b.selSize.label} sisa ${b.selSize.stock} unit.`, true);
        return;
      }
      state.isSubmittingOrder = true;
      renderViewport();

      const res = await webfiksApi('/webfiks/api/orders', 'POST', {
        tx_type: b.txMode,
        product_id: b.product.id,
        size_label: b.selSize.label,
        qty: state.qty,
        start_date: state.startDate,
        end_date: state.endDate,
        payment_method: state.bookingPaymentMethod || 'Transfer BCA',
      });

      state.isSubmittingOrder = false;
      if (!res || !res.ok) {
        renderViewport();
        return;
      }

      if (res.txType === 'beli') {
        state.orderTab = 'selesai';
        goPage('pesanan-saya');
      } else {
        state.selectedOrderId = res.orderId || (ADMIN_ORDERS[0] && ADMIN_ORDERS[0].id);
        state.orderTab = 'berjalan';
        goPage('detail-pesanan');
      }
    }

    async function cancelCustomerOrder(orderId) {
      closeModal();
      const res = await webfiksApi(`/webfiks/api/orders/${orderId}/cancel`, 'POST', {});
      if (res && res.ok) {
        renderViewport();
      }
    }

    function renderFormPemesanan() {
      const b = getBookingData();
      const payMethod = state.bookingPaymentMethod || 'Transfer BCA';
      const outOfStock = b.selSize.stock < 1 || state.qty > b.selSize.stock;
      return `
        <section class="pt-28 pb-20 px-4 md:px-10 max-w-6xl mx-auto">
          ${brandSectionHeader('07', 'Form Pemesanan', 'Pengajuan Penyewaan & Jaminan Awal 50%.', 'Pelanggan cukup membayar 50% (setengah) dari total harga sewa di awal sebagai jaminan pemesanan.')}

          <div class="grid lg:grid-cols-12 gap-8">
            <div data-floo-reveal data-vt-tilt="2" style="--floo-delay: 60ms" class="lg:col-span-7 vt-gear-card p-7 space-y-6">
              <div>
                <label class="text-xs font-semibold text-ink block mb-2">Jenis Transaksi</label>
                <div class="grid grid-cols-2 gap-3">
                  <button type="button" onclick="state.bookingTxMode='sewa'; renderViewport()" class="py-3 px-4 rounded-xl text-xs font-semibold transition ${!b.isBeli ? 'bg-forest text-[#F8F6EE]' : 'bg-canvas border border-sand-line text-ink/70'}">Penyewaan Alat (Jaminan Awal 50%)</button>
                  <button type="button" onclick="state.bookingTxMode='beli'; renderViewport()" class="py-3 px-4 rounded-xl text-xs font-semibold transition ${b.isBeli ? 'bg-forest text-[#F8F6EE]' : 'bg-canvas border border-sand-line text-ink/70'}">Pembelian Unit (Lunas 100%)</button>
                </div>
              </div>

              ${!b.isBeli ? `
              <div>
                <label class="text-xs font-semibold text-ink block mb-2">Periode Tanggal Sewa</label>
                <div class="grid grid-cols-2 gap-3">
                  <label class="p-3.5 rounded-xl vt-subglass block">
                    <span class="text-[11px] text-ink/55 block">Tanggal Mulai Sewa</span>
                    <input type="date" value="${state.startDate}" onchange="state.startDate=this.value; renderViewport()" class="font-display font-bold text-sm text-ink bg-transparent w-full focus:outline-none mt-0.5" />
                  </label>
                  <label class="p-3.5 rounded-xl vt-subglass block">
                    <span class="text-[11px] text-ink/55 block">Tanggal Selesai Sewa (${b.daysLabel})</span>
                    <input type="date" value="${state.endDate}" onchange="state.endDate=this.value; renderViewport()" class="font-display font-bold text-sm text-ink bg-transparent w-full focus:outline-none mt-0.5" />
                  </label>
                </div>
              </div>
              ` : ''}

              <div>
                <label class="text-xs font-semibold text-ink block mb-2">Metode Pembayaran</label>
                <div class="grid grid-cols-3 gap-2.5">
                  ${['Transfer BCA', 'QRIS', 'Tunai di Basecamp'].map(m => `
                    <button type="button" onclick="state.bookingPaymentMethod='${m}'; renderViewport()" class="py-2.5 px-3 rounded-xl text-xs font-semibold transition ${payMethod === m ? 'bg-forest text-[#F8F6EE]' : 'bg-canvas border border-sand-line text-ink/75'}">${m}</button>
                  `).join('')}
                </div>
              </div>

              <div>
                <div class="flex items-center justify-between mb-2.5">
                  <label class="text-xs font-semibold text-ink">Daftar Perlengkapan & Ukuran (Stok Tersedia: ${b.selSize.stock} Unit)</label>
                  <button onclick="goPage('katalog')" class="text-xs font-medium text-forest hover:underline">Ganti Perlengkapan</button>
                </div>
                <div class="space-y-3">
                  ${b.items.map(it => `
                    <div class="p-4 rounded-2xl vt-subglass flex flex-wrap items-center gap-4">
                      <img src="${it.img}" class="w-16 h-16 rounded-lg object-cover border border-sand-line" />
                      <div class="flex-1 min-w-[180px]">
                        <span class="px-2 py-0.5 rounded bg-white border border-sand-line text-sage text-[11px] font-medium">${it.size} · Sisa ${it.stock} unit</span>
                        <h4 class="font-display font-bold text-sm text-ink mt-1">${it.name}</h4>
                        <p class="text-xs text-ink/65">${b.isBeli ? `${it.qty} Unit × ${formatRp(it.rate)} = <strong class="text-ink">${formatRp(it.sub)}</strong>` : `${it.qty} Unit × ${formatRp(it.rate)} × ${it.days} Hari = <strong class="text-ink">${formatRp(it.sub)}</strong>`}</p>
                      </div>
                      <div class="flex items-center gap-2">
                        <button type="button" onclick="state.qty=Math.max(1, state.qty-1); renderViewport()" class="w-7 h-7 rounded-lg bg-white border border-sand-line text-xs font-bold">-</button>
                        <span class="font-display font-bold text-sm w-5 text-center">${state.qty}</span>
                        <button type="button" onclick="state.qty=Math.min(Math.max(1, ${it.stock}), state.qty+1); renderViewport()" class="w-7 h-7 rounded-lg bg-white border border-sand-line text-xs font-bold">+</button>
                      </div>
                    </div>
                  `).join('')}
                </div>
              </div>
            </div>

            <!-- RINGKASAN BIAYA & JAMINAN 50% -->
            <div data-floo-reveal data-vt-tilt="2.5" style="--floo-delay: 130ms" class="lg:col-span-5 vt-gear-card overflow-hidden flex flex-col justify-between">
              <div class="bg-forest text-[#F8F6EE] p-6">
                <span class="text-xs text-[#D9C9B2]">Ringkasan Pembayaran (${payMethod})</span>
                <h3 class="font-display font-bold text-xl mt-0.5">${b.isBeli ? 'Rincian Pembelian Unit Baru' : 'Rincian Biaya & Jaminan 50%'}</h3>
              </div>

              <div class="p-7 space-y-4 flex-1">
                <div class="space-y-2 text-xs">
                  ${b.items.map(it => `
                    <div class="flex justify-between">
                      <span class="text-ink/75">${it.qty}x ${it.name} (${it.size})</span>
                      <span class="font-semibold tabular-nums">${formatRp(it.sub)}</span>
                    </div>
                  `).join('')}
                  <div class="flex justify-between pt-3 border-t border-sand-line text-sm">
                    <span class="font-semibold text-ink">${b.isBeli ? 'Total Pembelian Unit (100%)' : 'Total Biaya Sewa Keseluruhan'}</span>
                    <span class="font-display font-bold text-ink tabular-nums">${formatRp(b.totalRent)}</span>
                  </div>
                </div>

                <div class="p-4 rounded-2xl vt-subglass space-y-2">
                  <div class="flex items-center justify-between">
                    <span class="text-xs font-semibold text-ink">${b.isBeli ? 'Total Bayar Lunas (100%)' : 'Wajib Bayar di Awal (Jaminan 50%)'}</span>
                    <span class="px-2 py-0.5 rounded bg-forest text-[#F8F6EE] text-[10px] font-medium">${b.isBeli ? 'Lunas Penuh' : 'Setengah Total'}</span>
                  </div>
                  <div class="flex items-baseline justify-between">
                    <span class="text-xs text-ink/70">${b.isBeli ? '100%' : '50%'} × ${formatRp(b.totalRent)}</span>
                    <span class="font-display font-bold text-2xl text-trail tabular-nums">${formatRp(b.upfront50)}</span>
                  </div>
                  <div class="pt-2 border-t border-sand-line flex items-center justify-between text-xs text-ink/75">
                    <span>Sisa Pelunasan:</span>
                    <strong class="tabular-nums">${formatRp(b.remaining50)}</strong>
                  </div>
                </div>

                <label class="flex items-start gap-2.5 text-xs text-ink/80 cursor-pointer pt-1">
                  <input type="checkbox" checked class="mt-0.5 rounded text-forest" />
                  <span>Saya menyetujui pembayaran sebesar ${formatRp(b.upfront50)} serta ketentuan perlengkapan Gearora.</span>
                </label>

                <button
                  type="button"
                  ${outOfStock || state.isSubmittingOrder ? 'disabled' : ''}
                  onclick="submitCustomerOrder()"
                  class="w-full py-3.5 rounded-xl ${outOfStock ? 'bg-ink/40 cursor-not-allowed' : 'bg-forest hover:bg-forest-deep'} text-[#F8F6EE] font-display font-semibold text-sm transition">
                  ${outOfStock ? 'Stok Ukuran Ini Habis' : state.isSubmittingOrder ? 'Memproses Pesanan...' : (b.isBeli ? `Beli Sekarang (${formatRp(b.upfront50)}) →` : `Ajukan Pesanan (Jaminan ${formatRp(b.upfront50)}) →`)}
                </button>
              </div>
            </div>
          </div>
        </section>
        ${renderFooter()}
      `;
    }

    // =========================================================================
    // BAGIAN 8 & 9: PESANAN SAYA & DETAIL PESANAN (LIVE DARI DATABASE)
    // =========================================================================
    function renderPesananSaya() {
      const finishedStatuses = ['Selesai', 'Dibatalkan', 'Ditolak'];
      const myCustId = state.currentProfile && state.currentProfile.role === 'pelanggan' ? state.currentProfile.id : null;
      const scopedOrders = myCustId ? ADMIN_ORDERS.filter(o => o.customerId === myCustId) : ADMIN_ORDERS;
      const scopedSales = myCustId && state.currentProfile ? OWNER_SALES_DATA.filter(s => s.buyer === state.currentProfile.name) : OWNER_SALES_DATA;
      const runningOrders = scopedOrders.filter(o => !finishedStatuses.includes(o.status));
      const historyOrders = scopedOrders.filter(o => finishedStatuses.includes(o.status));
      const shownOrders = state.orderTab === 'berjalan' ? runningOrders : historyOrders;

      return `
        <section class="pt-28 pb-20 px-4 md:px-10 max-w-6xl mx-auto">
          <div data-floo-reveal class="flex flex-col sm:flex-row sm:items-end justify-between gap-4 mb-8 pb-5 border-b border-sand-line">
            <div>
              <span class="text-xs uppercase tracking-widest text-sage font-medium">Riwayat Penyewaan & Pembelian</span>
              <h1 class="font-display font-bold text-3xl text-ink mt-1">Pesanan Saya</h1>
            </div>
            <div class="inline-flex p-1 rounded-full bg-white border border-sand-line">
              <button onclick="state.orderTab='berjalan'; renderViewport()" class="px-4 py-1.5 rounded-full text-xs font-medium transition ${state.orderTab === 'berjalan' ? 'bg-forest text-[#F8F6EE]' : 'text-ink/70'}">Pesanan Berjalan (${runningOrders.length})</button>
              <button onclick="state.orderTab='selesai'; renderViewport()" class="px-4 py-1.5 rounded-full text-xs font-medium transition ${state.orderTab === 'selesai' ? 'bg-forest text-[#F8F6EE]' : 'text-ink/70'}">Selesai / Dibatalkan (${historyOrders.length + scopedSales.length})</button>
            </div>
          </div>

          <div class="space-y-5">
            ${shownOrders.map((ord, idx) => {
              const pImg = ord.productImg || (PRODUCTS.find(x => x.id === ord.productId)?.img) || '/images/products/tenda/1-tenda-1.jpg';
              const isCancel = ['Dibatalkan', 'Ditolak'].includes(ord.status);
              return `
                <div data-floo-reveal data-vt-tilt="2.2" style="--floo-delay: ${Math.min(240, idx * 50)}ms" onclick="state.selectedOrderId=${ord.id}; goPage('detail-pesanan')" class="vt-gear-card overflow-hidden cursor-pointer">
                  <img src="${pImg}" alt="" aria-hidden="true" class="vt-card-bleed" />
                  <div class="bg-white/35 backdrop-blur-md px-6 py-3 border-b border-white/60 flex flex-wrap items-center justify-between gap-2 text-xs">
                    <span class="font-semibold text-ink">Pesanan ${ord.no} · ${ord.cust}</span>
                    <span class="text-ink/70">Periode: ${ord.dates} (${ord.days} Hari)</span>
                    <span class="px-3 py-0.5 rounded-full text-[11px] font-semibold ${isCancel ? 'bg-red-600 text-white' : 'bg-forest text-[#F8F6EE]'}">${ord.status}</span>
                  </div>
                  <div class="p-6 flex flex-col md:flex-row md:items-center justify-between gap-6">
                    <div class="flex items-center gap-4">
                      <img src="${pImg}" class="w-20 h-20 rounded-xl object-cover border border-sand-line" />
                      <div>
                        <h3 class="font-display font-bold text-lg text-ink">${ord.items}</h3>
                        <p class="text-xs text-ink/65 mt-1">Total Sewa: <strong>${formatRp(ord.total)}</strong> · <span class="text-trail font-semibold">Jaminan Awal (50%): ${formatRp(ord.dp50)}</span></p>
                      </div>
                    </div>
                    <div class="flex items-center justify-between md:justify-end gap-6 border-t md:border-t-0 pt-4 md:pt-0 border-sand-line">
                      <div class="text-left md:text-right">
                        <span class="text-[11px] text-ink/55 block">${ord.payStatus}</span>
                        <span class="font-display font-bold text-xl text-ink tabular-nums">${formatRp(ord.dp50)} <span class="text-xs font-normal text-ink/60">/ ${formatRp(ord.total)}</span></span>
                      </div>
                      ${vtCtaButton("Lihat Detail", `event.stopPropagation(); state.selectedOrderId=${ord.id}; goPage('detail-pesanan')`, "shrink-0")}
                    </div>
                  </div>
                </div>
              `;
            }).join('')}

            ${state.orderTab === 'selesai' ? scopedSales.map(sl => `
              <div class="vt-gear-card p-6 flex flex-wrap items-center justify-between gap-4">
                <div>
                  <span class="px-2.5 py-0.5 rounded-full bg-sage text-white text-[10px] font-semibold">PEMBELIAN UNIT BARU · ${sl.no}</span>
                  <h3 class="font-display font-bold text-base text-ink mt-1.5">${sl.item}</h3>
                  <p class="text-xs text-ink/65 mt-0.5">Pembeli: ${sl.buyer} · Tanggal: ${sl.date} · Metode: ${sl.method}</p>
                </div>
                <div class="text-right">
                  <span class="text-[11px] text-sage font-semibold block">${sl.status}</span>
                  <strong class="font-display font-bold text-lg text-ink">${formatRp(sl.total)}</strong>
                </div>
              </div>
            `).join('') : ''}

            ${shownOrders.length === 0 && state.orderTab === 'berjalan' ? `
              <div class="vt-gear-card p-10 text-center space-y-3">
                <h3 class="font-display font-bold text-lg text-ink">Belum Ada Pesanan Berjalan</h3>
                <p class="text-xs text-ink/70">Silakan pilih perlengkapan di Katalog untuk mengajukan penyewaan baru.</p>
                <button onclick="goPage('katalog')" class="px-5 py-2.5 rounded-xl bg-forest text-[#F8F6EE] text-xs font-semibold">Jelajahi Katalog →</button>
              </div>
            ` : ''}
          </div>
        </section>
        ${renderFooter()}
      `;
    }

    function renderDetailPesanan() {
      const ord = ADMIN_ORDERS.find(o => o.id === state.selectedOrderId) || ADMIN_ORDERS[0];
      if (!ord) {
        return `<section class="pt-28 pb-20 px-4 max-w-5xl mx-auto"><p class="text-sm">Pesanan tidak ditemukan.</p></section>${renderFooter()}`;
      }
      const remaining50 = Math.max(0, ord.total - ord.paidAmount);
      const penalty = (ord.lateDays || 0) * (ord.dailyRate || 0) + (ord.condFee || 0);
      const isCancel = ['Dibatalkan', 'Ditolak'].includes(ord.status);

      return `
        <section class="pt-28 pb-20 px-4 md:px-10 max-w-5xl mx-auto">
          <div class="flex items-center justify-between mb-6">
            <button onclick="goPage('pesanan-saya')" class="px-4 py-2 rounded-full bg-white border border-sand-line text-xs font-medium text-ink hover:bg-forest hover:text-[#F8F6EE] transition">← Kembali ke Pesanan Saya</button>
            <span class="text-xs text-sage font-medium">Detail Pesanan Tersimpan</span>
          </div>

          <div data-floo-reveal data-vt-tilt="1.8" class="vt-gear-card overflow-hidden">
            <div class="bg-forest text-[#F8F6EE] p-7 sm:p-8 flex flex-wrap items-center justify-between gap-4">
              <div>
                <span class="text-xs text-[#D9C9B2]">Nomor Pesanan ${ord.no} · ${ord.cust}</span>
                <h1 class="font-display font-bold text-2xl sm:text-3xl mt-1">Penyewaan Perlengkapan (${ord.days} Hari)</h1>
                <p class="text-xs text-[#F8F6EE]/80 mt-1">Periode Sewa: ${ord.dates}</p>
              </div>
              <span class="px-4 py-1.5 rounded-full text-xs font-semibold ${isCancel ? 'bg-red-600 text-white' : 'bg-[#F8F6EE] text-ink'}">
                Status: ${ord.status}
              </span>
            </div>

            <div class="p-7 sm:p-9 space-y-6">
              <div class="grid md:grid-cols-2 gap-6">
                <div class="p-5 rounded-2xl vt-subglass">
                  <span class="text-xs font-semibold text-ink">Rincian Barang & Jaminan 50%</span>
                  <ul class="mt-3 space-y-2.5 text-xs">
                    <li class="flex justify-between gap-3"><span>${ord.items}</span><strong class="tabular-nums shrink-0">${formatRp(ord.total)}</strong></li>
                    <li class="flex justify-between pt-2 border-t border-sand-line font-semibold text-ink"><span>Total Biaya Sewa (100%)</span><strong class="tabular-nums">${formatRp(ord.total)}</strong></li>
                    <li class="flex justify-between text-trail font-semibold"><span>Wajib Bayar di Awal / Jaminan (50%)</span><strong class="tabular-nums">${formatRp(ord.dp50)}</strong></li>
                    <li class="flex justify-between text-ink/75"><span>Sisa Pelunasan</span><strong class="tabular-nums">${formatRp(remaining50)}</strong></li>
                    <li class="flex justify-between text-ink/75"><span>Denda Keterlambatan / Kerusakan</span><strong class="tabular-nums">${formatRp(penalty)}</strong></li>
                  </ul>
                </div>

                <div class="space-y-4">
                  <div class="p-5 rounded-2xl vt-subglass">
                    <span class="text-xs font-semibold text-ink">Informasi Pembayaran (${ord.payStatus})</span>
                    <p class="text-xs font-semibold text-ink mt-1">Tagihan Jaminan (50%): <span class="text-trail">${formatRp(ord.dp50)}</span> dari Total ${formatRp(ord.total)}</p>
                    <p class="text-xs text-ink/70 mt-1.5 leading-relaxed">Pembayaran uang jaminan sebesar 50% (${formatRp(ord.dp50)}) dilakukan melalui transfer BCA 1234567890 a.n. Gearora, QRIS, atau tunai di basecamp.</p>
                  </div>

                  <div class="p-5 rounded-2xl vt-subglass">
                    <span class="text-xs font-semibold text-ink">Status Pengembalian Perlengkapan</span>
                    <p class="text-xs text-ink/75 mt-1">Periode: <strong>${ord.dates}</strong> · Status: <strong>${ord.status}</strong> · Denda: <strong>${formatRp(penalty)}</strong></p>
                  </div>
                </div>
              </div>

              ${['Diajukan', 'Dikonfirmasi'].includes(ord.status) ? `
                <div class="pt-5 border-t border-sand-line flex flex-wrap items-center justify-between gap-4">
                  <span class="text-xs text-ink/65">Pesanan masih dapat dibatalkan sebelum barang diserahkan.</span>
                  <button onclick="openCancelModal(${ord.id})" class="px-5 py-2.5 rounded-xl bg-red-600 hover:bg-red-700 text-white text-xs font-semibold transition">
                    Batalkan Pesanan
                  </button>
                </div>
              ` : ''}
            </div>
          </div>
        </section>
        ${renderFooter()}
      `;
    }

    function openCancelModal(orderId) {
      const ord = ADMIN_ORDERS.find(o => o.id === (orderId || state.selectedOrderId)) || ADMIN_ORDERS[0];
      if (!ord) return;
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden');
      bd.classList.add('flex');
      mc.innerHTML = `
        <span class="text-xs text-red-600 font-semibold">Konfirmasi Pembatalan</span>
        <h3 class="font-display font-bold text-xl text-ink mt-1">Batalkan Pesanan ${ord.no}?</h3>
        <p class="text-xs text-ink/70 mt-2 leading-relaxed">Pesanan yang dibatalkan tidak dapat dilanjutkan kembali.</p>
        <div class="mt-6 flex items-center justify-end gap-3">
          <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas border border-sand-line text-xs font-semibold text-ink">Kembali</button>
          <button onclick="cancelCustomerOrder(${ord.id})" class="px-5 py-2.5 rounded-xl bg-red-600 text-white text-xs font-semibold">Ya, Batalkan</button>
        </div>
      `;
    }

    function closeModal() {
      const bd = document.getElementById('modal-backdrop');
      bd.classList.add('hidden');
      bd.classList.remove('flex');
    }

    function openProductGuideModal(productId) {
      const p = PRODUCTS.find(x => x.id === productId) || PRODUCTS[0];
      state.currentGuideProductId = p.id;
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden');
      bd.classList.add('flex');
      mc.innerHTML = `
        <div class="-m-7 mb-5 px-6 py-5 bg-forest text-[#F8F6EE] rounded-t-3xl flex items-center justify-between gap-4">
          <div class="flex items-center gap-3.5">
            <img src="${p.img}" alt="${p.name}" class="w-12 h-12 rounded-xl object-cover border border-[#F8F6EE]/30 shrink-0" />
            <div>
              <span class="text-[11px] text-[#D9C9B2]">Panduan Singkat Penggunaan Alat</span>
              <h3 class="font-display font-bold text-base sm:text-lg text-[#F8F6EE] leading-snug">${p.guideTitle}</h3>
              <p class="text-xs text-[#F8F6EE]/80">${p.name} · ${p.guideTime}</p>
            </div>
          </div>
          <button onclick="closeModal()" class="w-8 h-8 rounded-full bg-[#F8F6EE]/15 hover:bg-[#F8F6EE]/25 text-[#F8F6EE] text-xs shrink-0">✕</button>
        </div>

        <div class="grid sm:grid-cols-2 gap-3 mt-4">
          ${(p.guideSteps || []).map(gs => `
            <div class="p-3.5 rounded-xl vt-subglass">
              <span class="inline-block text-xs font-semibold text-forest mb-1">${gs.step}</span>
              <p class="text-xs text-ink/80 leading-relaxed">${gs.desc}</p>
            </div>
          `).join('')}
        </div>

        <div class="mt-3 p-3.5 rounded-xl bg-canvas border border-sand-line">
          <span class="text-xs font-semibold text-trail block mb-0.5">Catatan Perawatan</span>
          <p class="text-xs text-ink/80 leading-relaxed">${p.guideWarning}</p>
        </div>

        <div class="mt-5 pt-4 border-t border-sand-line flex flex-wrap items-center justify-between gap-2.5">
          <button
            onclick="closeModal(); state.currentGuideProductId=${p.id}; state.panduanDetailOpen=true; goPage('panduan')"
            class="px-4 py-2.5 rounded-xl bg-forest hover:bg-forest-deep text-[#F8F6EE] text-xs font-semibold transition"
          >
            Lihat Panduan Lengkap →
          </button>
          <div class="flex items-center gap-2">
            <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas border border-sand-line text-xs font-medium text-ink">Tutup</button>
            <button onclick="closeModal(); goPage('detail-produk', { currentProductId: ${p.id} })" class="px-4 py-2.5 rounded-xl bg-trail text-white text-xs font-semibold transition">
              Ke Detail Produk →
            </button>
          </div>
        </div>
      `;
    }

    // =========================================================================
    // BAGIAN 10, 11 & 12: REKOMENDASI, PANDUAN & PROFIL PELANGGAN
    // =========================================================================
    Object.assign(state, {
      rekomDest: 'Gunung Prau',
      rekomAct: 'Pendakian & Berkemah',
      rekomDur: '2 Hari 1 Malam',
      rekomPax: '4 Orang Peserta',
    });

    function renderRekomendasi() {
      let recList = [PRODUCTS[0], PRODUCTS[1], PRODUCTS[4], PRODUCTS[5], PRODUCTS[18], PRODUCTS[20]];
      if (state.rekomDest === 'Gunung Slamet') {
        recList = [PRODUCTS[0], PRODUCTS[8], PRODUCTS[2], PRODUCTS[12], PRODUCTS[3], PRODUCTS[17], PRODUCTS[18], PRODUCTS[20], PRODUCTS[21]];
      } else if (state.rekomDest === 'Hutan Pinus Limpakuwus') {
        recList = [PRODUCTS[7], PRODUCTS[10], PRODUCTS[11], PRODUCTS[5], PRODUCTS[19], PRODUCTS[23]];
      } else if (state.rekomPax === '2 Orang Peserta') {
        recList = [PRODUCTS[6], PRODUCTS[9], PRODUCTS[4], PRODUCTS[14], PRODUCTS[17], PRODUCTS[18]];
      }
      recList = recList.filter(Boolean);

      return `
        <section class="pt-28 pb-20 px-4 md:px-10 max-w-7xl mx-auto">
          <div data-floo-reveal data-vt-tilt="2" class="vt-gear-card p-7 sm:p-9 mb-10">
            <span class="text-xs uppercase tracking-widest text-sage font-medium">Rekomendasi Perlengkapan</span>
            <h1 class="font-display font-bold text-2xl sm:text-4xl text-ink mt-1.5">Saran Perlengkapan Sesuai Tujuan & Durasi</h1>
            <p class="text-xs sm:text-sm text-ink/70 mt-1">Pilih tujuan kegiatan, jenis aktivitas, durasi perjalanan, dan jumlah peserta untuk melihat daftar perlengkapan yang disarankan.</p>

            <div class="mt-6 grid sm:grid-cols-2 lg:grid-cols-5 gap-3 text-ink">
              <div class="p-3.5 rounded-xl vt-subglass">
                <span class="text-[11px] text-ink/55 block">Tujuan Kegiatan</span>
                <select onchange="state.rekomDest=this.value; renderViewport()" class="w-full bg-transparent font-display font-semibold text-xs text-ink mt-1 focus:outline-none">
                  <option ${state.rekomDest === 'Gunung Prau' ? 'selected' : ''}>Gunung Prau</option>
                  <option ${state.rekomDest === 'Gunung Slamet' ? 'selected' : ''}>Gunung Slamet</option>
                  <option ${state.rekomDest === 'Hutan Pinus Limpakuwus' ? 'selected' : ''}>Hutan Pinus Limpakuwus</option>
                </select>
              </div>
              <div class="p-3.5 rounded-xl vt-subglass">
                <span class="text-[11px] text-ink/55 block">Jenis Aktivitas</span>
                <select onchange="state.rekomAct=this.value; renderViewport()" class="w-full bg-transparent font-display font-semibold text-xs text-ink mt-1 focus:outline-none">
                  <option ${state.rekomAct === 'Pendakian & Berkemah' ? 'selected' : ''}>Pendakian & Berkemah</option>
                  <option ${state.rekomAct === 'Berkemah Keluarga' ? 'selected' : ''}>Berkemah Keluarga</option>
                </select>
              </div>
              <div class="p-3.5 rounded-xl vt-subglass">
                <span class="text-[11px] text-ink/55 block">Durasi Perjalanan</span>
                <select onchange="state.rekomDur=this.value; renderViewport()" class="w-full bg-transparent font-display font-semibold text-xs text-ink mt-1 focus:outline-none">
                  <option ${state.rekomDur === '2 Hari 1 Malam' ? 'selected' : ''}>2 Hari 1 Malam</option>
                  <option ${state.rekomDur === '3 Hari 2 Malam' ? 'selected' : ''}>3 Hari 2 Malam</option>
                </select>
              </div>
              <div class="p-3.5 rounded-xl vt-subglass">
                <span class="text-[11px] text-ink/55 block">Jumlah Peserta</span>
                <select onchange="state.rekomPax=this.value; renderViewport()" class="w-full bg-transparent font-display font-semibold text-xs text-ink mt-1 focus:outline-none">
                  <option ${state.rekomPax === '4 Orang Peserta' ? 'selected' : ''}>4 Orang Peserta</option>
                  <option ${state.rekomPax === '2 Orang Peserta' ? 'selected' : ''}>2 Orang Peserta</option>
                </select>
              </div>
              <button onclick="state.rekomShown=true; renderViewport()" class="py-3.5 px-5 rounded-xl bg-forest hover:bg-forest-deep text-[#F8F6EE] font-display font-semibold text-xs transition">
                Tampilkan Saran →
              </button>
            </div>
          </div>

          <div class="mb-6 flex flex-wrap items-center justify-between gap-2">
            <h2 class="font-display font-bold text-xl sm:text-2xl text-ink">Daftar Perlengkapan yang Disarankan (${state.rekomDest} · ${state.rekomPax} · ${state.rekomDur}):</h2>
            <span class="text-xs font-medium text-sage">Menampilkan ${recList.length} perlengkapan terkurasi</span>
          </div>
          <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
            ${recList.map((p, idx) => renderProductCard(p, true, idx)).join('')}
          </div>
        </section>
        ${renderFooter()}
      `;
    }

    function renderPanduan() {
      const gp = PRODUCTS.find(x => x.id === (state.currentGuideProductId || 1)) || PRODUCTS[0];
      return `
        <section class="pt-28 pb-20 px-4 md:px-10 max-w-7xl mx-auto">
          <div data-floo-reveal class="flex flex-col sm:flex-row sm:items-end justify-between gap-4 mb-8 pb-5 border-b border-sand-line">
            <div>
              <span class="text-xs uppercase tracking-widest text-sage font-medium">Panduan Penggunaan</span>
              <h1 class="font-display font-bold text-2xl sm:text-3xl text-ink mt-1">Cara Pemasangan & Perawatan Perlengkapan</h1>
            </div>
            <div class="flex flex-wrap gap-2">
              <button onclick="goPage('katalog')" class="px-4 py-2.5 rounded-full bg-white border border-sand-line text-xs font-medium text-ink">
                ← Ke Katalog Produk
              </button>
              <button onclick="state.panduanDetailOpen = !state.panduanDetailOpen; renderViewport()" class="px-5 py-2.5 rounded-full bg-forest text-[#F8F6EE] text-xs font-semibold">
                ${state.panduanDetailOpen ? 'Lihat Semua Daftar Panduan' : 'Buka Detail Panduan →'}
              </button>
            </div>
          </div>

          ${!state.panduanDetailOpen ? `
            <div class="grid md:grid-cols-3 gap-6">
              ${PRODUCTS.map((item, idx) => `
                <article data-floo-reveal data-vt-tilt="6.5" style="--floo-delay: ${(idx % 3) * 65}ms" onclick="state.currentGuideProductId=${item.id}; state.panduanDetailOpen=true; renderViewport()" class="vt-gear-card p-4 group cursor-pointer flex flex-col justify-between">
                  <img src="${item.img}" alt="" aria-hidden="true" class="vt-card-bleed" />
                  <div>
                    <div class="rounded-2xl overflow-hidden h-52 border border-white/80 relative">
                      <img src="${item.img}" class="w-full h-full object-cover group-hover:scale-[1.04] transition-transform duration-500" />
                      <span class="absolute top-3 left-3 px-3 py-1 rounded-full text-xs font-medium vt-badge-glass text-ink">${item.category}</span>
                    </div>
                    <div class="pt-4 px-1">
                      <span class="text-xs text-sage font-medium block">${item.guideTime}</span>
                      <h3 class="font-display font-bold text-lg text-ink mt-1 group-hover:text-forest transition-colors">${item.guideTitle}</h3>
                    </div>
                  </div>
                  <div class="mt-4 pt-3 border-t border-sand-line/70 flex">
                    ${vtCtaButton('Baca Panduan Lengkap', `event.stopPropagation(); state.currentGuideProductId=${item.id}; state.panduanDetailOpen=true; renderViewport()`, 'w-full')}
                  </div>
                </article>
              `).join('')}
            </div>
          ` : `
            <div data-floo-reveal data-vt-tilt="1.5" class="vt-gear-card p-8 sm:p-10">
              <div class="flex flex-wrap items-center justify-between gap-2">
                <span class="text-xs uppercase tracking-widest text-sage font-medium">Panduan Lengkap · ${gp.category}</span>
                <span class="px-3 py-1 rounded-full bg-canvas border border-sand-line text-ink text-xs font-medium">${gp.guideTime}</span>
              </div>
              <h2 class="font-display font-bold text-2xl sm:text-3xl text-ink mt-2">${gp.guideTitle}</h2>
              <p class="text-sm text-ink/70 mt-1">Langkah penggunaan dan perawatan untuk <strong>${gp.name}</strong> (${gp.specs}).</p>

              <div class="grid lg:grid-cols-12 gap-6 my-6 items-center">
                <div class="lg:col-span-5">
                  <img src="${gp.img}" class="w-full h-72 object-cover rounded-xl border border-sand-line" />
                </div>
                <div class="lg:col-span-7 grid sm:grid-cols-2 gap-4 text-xs text-ink/80 leading-relaxed">
                  ${(gp.guideSteps || []).map(gs => `
                    <div data-vt-tilt="5" class="p-4 vt-gear-card">
                      <strong class="block text-forest font-semibold mb-1.5">${gs.step}</strong>
                      <p>${gs.desc}</p>
                    </div>
                  `).join('')}
                </div>
              </div>

              <div class="p-5 rounded-2xl vt-subglass mb-8 flex flex-wrap items-center justify-between gap-4">
                <div>
                  <span class="text-xs font-semibold text-trail block">Catatan Perawatan & Keamanan</span>
                  <p class="text-xs text-ink/80 mt-1">${gp.guideWarning}</p>
                </div>
                <button onclick="goPage('detail-produk', { currentProductId: ${gp.id} })" class="px-5 py-2.5 rounded-xl bg-forest text-[#F8F6EE] text-xs font-semibold shrink-0">
                  Lihat Detail ${gp.name} →
                </button>
              </div>

              <h3 class="font-display font-bold text-lg text-ink mb-4">Perlengkapan Terkait:</h3>
              <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
                ${PRODUCTS.slice(0, 3).map((p, idx) => renderProductCard(p, false, idx)).join('')}
              </div>
            </div>
          `}
        </section>
        ${renderFooter()}
      `;
    }

    async function saveCustomerProfile() {
      const name = document.getElementById('prof-name')?.value || '';
      const email = document.getElementById('prof-email')?.value || '';
      const phone = document.getElementById('prof-phone')?.value || '';
      const address = document.getElementById('prof-address')?.value || '';
      const newPass = document.getElementById('prof-pass-new')?.value || '';
      const confPass = document.getElementById('prof-pass-conf')?.value || '';

      if (newPass && newPass !== confPass) {
        showGlobalToast('Konfirmasi kata sandi tidak cocok.', true);
        return;
      }

      const res = await webfiksApi('/webfiks/api/profile', 'PUT', {
        name,
        email,
        phone,
        address,
        new_password: newPass,
      });
      if (res && res.ok) {
        state.profileSavedMsg = true;
        renderViewport();
      }
    }

    function renderProfil() {
      const prof = state.currentProfile || {
        name: 'Heikmatiar Rabbaniy',
        email: '541251139@student.smktelkom-pwt.sch.id',
        phone: '0812-3456-7890',
        address: 'Jl. DI Panjaitan, Purwokerto Selatan',
      };
      return `
        <section class="pt-28 pb-20 px-4 md:px-10 max-w-4xl mx-auto">
          <div data-floo-reveal data-vt-tilt="1.5" class="vt-gear-card p-8 sm:p-10">
            <span class="text-xs uppercase tracking-widest text-sage font-medium">Profil Pelanggan</span>
            <h1 class="font-display font-bold text-2xl sm:text-3xl text-ink mt-1">Data Diri & Keamanan Akun</h1>

            ${state.profileSavedMsg ? `
              <div class="mt-4 p-4 rounded-xl bg-canvas border border-forest/30 text-forest text-xs font-semibold">
                Profil berhasil diperbarui.
              </div>
            ` : ''}

            <div class="mt-6 grid sm:grid-cols-2 gap-4">
              <div>
                <label class="text-xs font-medium text-ink/75 block mb-1">Nama Lengkap</label>
                <input id="prof-name" type="text" value="${prof.name}" class="w-full px-4 py-3 rounded-xl bg-canvas border border-sand-line text-sm" />
              </div>
              <div>
                <label class="text-xs font-medium text-ink/75 block mb-1">Email</label>
                <input id="prof-email" type="email" value="${prof.email}" class="w-full px-4 py-3 rounded-xl bg-canvas border border-sand-line text-sm" />
              </div>
              <div>
                <label class="text-xs font-medium text-ink/75 block mb-1">Nomor Telepon / WhatsApp</label>
                <input id="prof-phone" type="text" value="${prof.phone}" class="w-full px-4 py-3 rounded-xl bg-canvas border border-sand-line text-sm" />
              </div>
              <div>
                <label class="text-xs font-medium text-ink/75 block mb-1">Alamat Lengkap</label>
                <input id="prof-address" type="text" value="${prof.address}" class="w-full px-4 py-3 rounded-xl bg-canvas border border-sand-line text-sm" />
              </div>
            </div>

            <div class="mt-6 pt-6 border-t border-sand-line">
              <h3 class="font-display font-semibold text-base text-ink mb-3">Ubah Kata Sandi</h3>
              <div class="grid sm:grid-cols-3 gap-3">
                <input id="prof-pass-old" type="password" placeholder="Kata Sandi Lama" class="px-4 py-3 rounded-xl bg-canvas border border-sand-line text-xs" />
                <input id="prof-pass-new" type="password" placeholder="Kata Sandi Baru" class="px-4 py-3 rounded-xl bg-canvas border border-sand-line text-xs" />
                <input id="prof-pass-conf" type="password" placeholder="Ulangi Sandi Baru" class="px-4 py-3 rounded-xl bg-canvas border border-sand-line text-xs" />
              </div>
            </div>

            <button type="button" onclick="saveCustomerProfile()" class="mt-6 px-6 py-3.5 rounded-xl bg-forest hover:bg-forest-deep text-[#F8F6EE] text-xs font-semibold transition">
              Simpan Perubahan →
            </button>
          </div>
        </section>
        ${renderFooter()}
      `;
    }

    // =========================================================================
    // STATEFUL DATASETS UNTUK 10 MENU SIDEBAR ADMIN (100% INTERAKTIF)
    // =========================================================================
    const ADMIN_CUSTOMERS = [
      { id: 1, name: 'Heikmatiar Rabbaniy', email: '541251139@student.smktelkom-pwt.sch.id', hp: '0812-3456-7890', address: 'Jl. DI Panjaitan No. 128, Purwokerto Selatan', ktpStatus: 'KTP & Kartu Pelajar Terverifikasi' },
      { id: 2, name: 'Queenza', email: 'queenza@student.smktelkom-pwt.sch.id', hp: '0813-9876-5432', address: 'Jl. Jenderal Sudirman No. 45, Sokaraja', ktpStatus: 'KTP Terverifikasi' },
      { id: 3, name: 'Bima Sakti', email: 'bima.sakti@gmail.com', hp: '0857-1122-3344', address: 'Jl. HR Bunyamin No. 19, Purwokerto Utara', ktpStatus: 'KTP Terverifikasi' },
      { id: 4, name: 'Raka Pratama', email: 'raka.trek@gmail.com', hp: '0821-7788-9900', address: 'Jl. Kampus Unsoed, Grendeng', ktpStatus: 'SIM A Terverifikasi' },
    ];

    const ADMIN_ORDERS = [
      { id: 1, no: '#GR-2026-0041', customerId: 1, cust: 'Heikmatiar Rabbaniy', dates: '26 Nov – 28 Nov 2026', days: 2, items: "2x Eiger Stormhaven (Size 4P), 4x Arc'teryx Beta AR (Size L), 2x Salomon Quest 4 (Size 42)", productId: 1, sizeLabel: '4P', qty: 2, dailyRate: 80000, total: 1000000, dp50: 500000, paidAmount: 500000, payStatus: 'Jaminan 50% Masuk', status: 'Diajukan', lateDays: 0, condFee: 0 },
      { id: 2, no: '#GR-2026-0040', customerId: 3, cust: 'Bima Sakti', dates: '27 Nov – 28 Nov 2026', days: 1, items: '1x Eiger Stormhaven (Size 4P)', productId: 1, sizeLabel: '4P', qty: 1, dailyRate: 80000, total: 80000, dp50: 40000, paidAmount: 40000, payStatus: 'Lunas Jaminan 50%', status: 'Dikonfirmasi', lateDays: 0, condFee: 0 },
      { id: 3, no: '#GR-2026-0039', customerId: 2, cust: 'Queenza', dates: '24 Nov – 28 Nov 2026', days: 2, items: '1x Osprey Atmos AG (Size 65L), 1x Naturehike Polar (Size Regular)', productId: 2, sizeLabel: '65L (M/L)', qty: 1, dailyRate: 60000, total: 180000, dp50: 90000, paidAmount: 90000, payStatus: 'Lunas Jaminan 50%', status: 'Disewa', lateDays: 0, condFee: 0 },
      { id: 4, no: '#GR-2026-0037', customerId: 4, cust: 'Raka Pratama', dates: '25 Nov – 27 Nov 2026', days: 2, items: '1x Salomon Quest 4 GTX (Size 42)', productId: 4, sizeLabel: '42', qty: 1, dailyRate: 55000, total: 110000, dp50: 55000, paidAmount: 55000, payStatus: 'Lunas Jaminan 50%', status: 'Disewa', lateDays: 1, condFee: 0 },
      { id: 5, no: '#GR-2026-0035', customerId: 1, cust: 'Heikmatiar Rabbaniy', dates: '18 Nov – 20 Nov 2026', days: 2, items: '1x Kovea Spider Pro (All-Size)', productId: 6, sizeLabel: 'All-Size (Set Cookset)', qty: 1, dailyRate: 25000, total: 50000, dp50: 25000, paidAmount: 50000, payStatus: 'Lunas 100%', status: 'Selesai', lateDays: 0, condFee: 0 },
    ];

    const ADMIN_PAYMENTS = [
      { id: 1, orderNo: '#GR-2026-0041', cust: 'Heikmatiar Rabbaniy', totalRent: 1000000, type: 'Jaminan Awal (50%)', amount: 500000, method: 'Transfer BCA', status: 'Lunas' },
      { id: 2, orderNo: '#GR-2026-0040', cust: 'Bima Sakti', totalRent: 80000, type: 'Jaminan Awal (50%)', amount: 40000, method: 'QRIS', status: 'Lunas' },
      { id: 3, orderNo: '#GR-2026-0039', cust: 'Queenza', totalRent: 180000, type: 'Jaminan Awal (50%)', amount: 90000, method: 'Tunai di Basecamp', status: 'Lunas' },
      { id: 4, orderNo: '#GR-2026-0035', cust: 'Heikmatiar Rabbaniy', totalRent: 50000, type: 'Pelunasan Sisa (50%)', amount: 25000, method: 'Tunai di Basecamp', status: 'Lunas' },
    ];

    const STOK_LOG = [
      { tag: '+1 STOK KEMBALI', color: 'text-emerald-300', time: '28 Nov 14:20', text: 'Eiger Stormhaven (Size 4P) dikembalikan kondisi BAIK oleh Queenza.' },
      { tag: '-4 DISEWA', color: 'text-amber-300', time: '28 Nov 09:15', text: "Arc'teryx Beta AR (Size L) diserahkan ke Heikmatiar (#GR-2026-0041)." },
      { tag: 'SERVIS PASAK', color: 'text-red-300', time: '27 Nov 18:05', text: '1 unit Eiger Stormhaven (Size 2P) ditandai Perlu Servis oleh Salman (Gudang).' },
    ];

    const ADMIN_REKOM_RULES = [
      { id: 1, title: 'GUNUNG PRAU (2.590 MDPL) · 2H1M · 4 ORANG', gear: '1x Eiger Stormhaven (Size 4P), 4x Osprey Atmos AG (65L), 4x Naturehike Polar Down' },
      { id: 2, title: 'GUNUNG SLAMET (3.428 MDPL) · 3H2M · 4 ORANG', gear: "1x Eiger Stormhaven (Size 4P), 4x Arc'teryx Beta AR (Size L), 4x Salomon Quest 4 GTX, 1x Kovea Spider Pro" },
    ];

    const ADMIN_USERS = [
      { id: 1, name: 'Kiandra Gagah', email: 'kiandra@gearora.id', role: 'admin', active: true },
      { id: 2, name: 'Salman', email: 'salman.gudang@gearora.id', role: 'petugas_gudang', active: true },
      { id: 3, name: 'Queenza', email: 'queenza.owner@gearora.id', role: 'pemilik_usaha', active: true },
      { id: 4, name: 'Heikmatiar Rabbaniy', email: '541251139@student.smktelkom-pwt.sch.id', role: 'pelanggan', active: true },
    ];

    // Extend state with Admin sub-view & GlassyDashboard interactive states
    Object.assign(state, {
      adminNotice: '',
      adminTheme: 'light', // 'light' | 'dark'
      adminPeriod: '30 Hari', // '7 Hari' | '30 Hari' | '90 Hari'
      adminReadNotices: false,
      adminStackActive: null,
      adminLineActive: null,
      adminDonutActive: null,
      adminActivitySearch: '',
      adminActivityFilter: 'Semua Status',
      adminLaneFilter: 'Semua Lane',
      adminProdSearch: '',
      adminProdCatFilter: 'Semua',
      editingProductId: null,
      adminCustSearch: '',
      selectedCustomerId: 1,
      adminOrderFilter: 'Semua',
      selectedReturnOrderId: 4,
      returnLateDays: 1,
      returnCondType: 'Baik',
      returnCondFee: 0,
    });

    // =========================================================================
    // LUCIDE SVG ICONS & GLASSY DASHBOARD PRIMITIVES (GEARORA EDITION)
    // =========================================================================
    const GD_ICONS = {
      layoutDashboard: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><rect width="7" height="9" x="3" y="3" rx="1"/><rect width="7" height="5" x="14" y="3" rx="1"/><rect width="7" height="9" x="14" y="12" rx="1"/><rect width="7" height="5" x="3" y="16" rx="1"/></svg>`,
      box: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z"/><path d="m3.3 7 8.7 5 8.7-5"/><path d="M12 22V12"/></svg>`,
      layers: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="m12.83 2.18a2 2 0 0 0-1.66 0L2.6 6.08a1 1 0 0 0 0 1.83l8.58 3.91a2 2 0 0 0 1.66 0l8.58-3.9a1 1 0 0 0 0-1.83Z"/><path d="m22 17.65-9.17 4.16a2 2 0 0 1-1.66 0L2 17.65"/><path d="m22 12.65-9.17 4.16a2 2 0 0 1-1.66 0L2 12.65"/></svg>`,
      shieldCheck: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z"/><path d="m9 12 2 2 4-4"/></svg>`,
      users: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>`,
      shoppingBag: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4Z"/><path d="M3 6h18"/><path d="M16 10a4 4 0 0 1-8 0"/></svg>`,
      circleDollarSign: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M16 8h-6a2 2 0 1 0 0 4h4a2 2 0 1 1 0 4H8"/><path d="M12 18V6"/></svg>`,
      clock3: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16.5 12"/></svg>`,
      bookOpen: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M12 7v14"/><path d="M3 18a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1h5a4 4 0 0 1 4 4 4 4 0 0 1 4-4h5a1 1 0 0 1 1 1v13a1 1 0 0 1-1 1h-6a3 3 0 0 0-3 3 3 3 0 0 0-3-3z"/></svg>`,
      userCog: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><circle cx="18" cy="15" r="3"/><circle cx="9" cy="7" r="4"/><path d="M10 15H6a4 4 0 0 0-4 4v2"/><path d="m21.7 16.4-.9-.3"/><path d="m15.2 13.9-.9-.3"/><path d="m16.6 18.7.3-.9"/><path d="m19.1 12.2.3-.9"/><path d="m19.6 18.7-.4-1"/><path d="m16.8 12.3-.4-1"/><path d="m14.3 16.6 1-.4"/><path d="m20.7 13.8 1-.4"/></svg>`,
      search: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round" class="gd-ask-search"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/></svg>`,
      filter: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><polygon points="22 3 2 3 10 12.46 10 19 14 21 14 12.46 22 3"/></svg>`,
      moon: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3a6 6 0 0 0 9 9 9 9 0 1 1-9-9Z"/></svg>`,
      sun: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="4"/><path d="M12 2v2"/><path d="M12 20v2"/><path d="m4.93 4.93 1.41 1.41"/><path d="m17.66 17.66 1.41 1.41"/><path d="M2 12h2"/><path d="M20 12h2"/><path d="m6.34 17.66-1.41 1.41"/><path d="m19.07 4.93-1.41 1.41"/></svg>`,
      bell: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9"/><path d="M10.3 21a1.94 1.94 0 0 0 3.4 0"/></svg>`,
      arrowUpRight: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M7 7h10v10"/><path d="M7 17 17 7"/></svg>`,
      arrowDownRight: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m7 7 10 10"/><path d="M17 7v10H7"/></svg>`,
      arrowRight: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>`,
      arrowDownToLine: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 17V3"/><path d="m6 11 6 6 6-6"/><path d="M19 21H5"/></svg>`,
      zap: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M4 14a1 1 0 0 1-.78-1.63l9.9-10.2a.5.5 0 0 1 .86.46l-1.92 6.02A1 1 0 0 0 13 10h7a1 1 0 0 1 .78 1.63l-9.9 10.2a.5.5 0 0 1-.86-.46l1.92-6.02A1 1 0 0 0 11 14z"/></svg>`,
      listChecks: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="m3 17 2 2 4-4"/><path d="m3 7 2 2 4-4"/><path d="M13 6h8"/><path d="M13 12h8"/><path d="M13 18h8"/></svg>`,
      triangleAlert: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3"/><path d="M12 9v4"/><path d="M12 17h.01"/></svg>`,
      ellipsis: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="1"/><circle cx="19" cy="12" r="1"/><circle cx="5" cy="12" r="1"/></svg>`,
      chevronRight: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m9 18 6-6-6-6"/></svg>`,
      logOut: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" x2="9" y1="12" y2="12"/></svg>`,
    };

    const ADMIN_MENU_META = [
      { id: '1. Dashboard', short: 'Command', title: 'Command Center', icon: GD_ICONS.layoutDashboard, desc: 'Ringkasan pendapatan sewa, jaminan awal 50%, kesiapan stok, dan antrean konfirmasi.', prompt: 'Tampilkan pesanan baru & jaminan 50% yang perlu konfirmasi.' },
      { id: '2. Data Produk', short: 'Produk', title: 'Data Produk & Opsi Size', icon: GD_ICONS.box, desc: 'Kelola produk bermerk, tarif sewa/beli, perhitungan otomatis DP 50%, dan stok per size.', prompt: 'Cari atau ubah stok size produk bermerk di katalog.' },
      { id: '3. Kategori Produk', short: 'Kategori', title: 'Divisi Kategori Gear', icon: GD_ICONS.layers, desc: 'Atur pengelompokan divisi perlengkapan ekspedisi gunung & shelter.', prompt: 'Kelola divisi kategori perlengkapan ekspedisi.' },
      { id: '4. Stok dan Kondisi Barang', short: 'Stok', title: 'Stok & Kondisi Fisik', icon: GD_ICONS.shieldCheck, desc: 'Inspeksi matriks stok per opsi size, kondisi kelayakan unit, dan log audit stok_barang.', prompt: 'Periksa ketersediaan stok per size & riwayat stok_barang.' },
      { id: '5. Data Pelanggan', short: 'Pelanggan', title: 'Direktori Pelanggan', icon: GD_ICONS.users, desc: 'Verifikasi identitas KTP/Kartu Pelajar penyewa dan pantau riwayat transaksi per akun.', prompt: 'Cari profil pelanggan dan riwayat jaminan 50%.' },
      { id: '6. Pemesanan', short: 'Pesanan', title: 'Operasional Pemesanan', icon: GD_ICONS.shoppingBag, desc: 'Papan kerja 4-lane untuk konfirmasi pesanan, persiapan gudang, sewa aktif, dan selesai.', prompt: 'Pesanan mana yang menunggu konfirmasi hari ini?' },
      { id: '7. Pembayaran', short: 'Pembayaran', title: 'Analitik & Buku Besar Pembayaran', icon: GD_ICONS.circleDollarSign, desc: 'Tren pendapatan sewa vs jaminan awal 50%, komposisi metode bayar, dan pencatatan kas.', prompt: 'Bagaimana tren pendapatan sewa & jaminan 50% bulan ini?' },
      { id: '8. Pengembalian', short: 'Kembali', title: 'Inspeksi Pengembalian & Denda', icon: GD_ICONS.clock3, desc: 'Kalkulator otomatis keterlambatan hari, pemeriksaan kondisi fisik, dan pemulihan stok.', prompt: 'Hitung denda keterlambatan dan kembalikan stok unit.' },
      { id: '9. Panduan dan Rekomendasi', short: 'Panduan', title: 'Panduan Alat & Rekomendasi Trip', icon: GD_ICONS.bookOpen, desc: 'Kelola konten pop-up kartu panduan penggunaan produk dan paket rekomendasi gunung.', prompt: 'Perbarui pop-up panduan pemakaian alat dan aturan trip.' },
      { id: '10. Data Pengguna', short: 'Pengguna', title: 'Manajemen Akun & Hak Akses', icon: GD_ICONS.userCog, desc: 'Atur peran staf (Admin, Petugas Gudang, Pemilik Usaha, Pelanggan) dan status aktif akun.', prompt: 'Kelola hak akses users.role dan akun staf basecamp.' },
    ];

    const GD_PERIOD_STATS = {
      '7 Hari': {
        revenue: 5420000, dpCollected: 2710000, retailSales: 1450000, ordersCount: 18,
        revChange: '+6.8%', ordChange: '+9.2%',
        axis: ['Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min', 'Sen'],
        revSeries: [0.55, 0.72, 0.64, 0.95, 1.15, 0.82, 0.59],
        dpSeries: [0.28, 0.36, 0.32, 0.48, 0.58, 0.41, 0.30],
        payMix: [54, 34, 12],
      },
      '30 Hari': {
        revenue: 18450000, dpCollected: 5800000, retailSales: 6850000, ordersCount: 64,
        revChange: '+12.4%', ordChange: '+14.8%',
        axis: ['19 Okt', '24 Okt', '29 Okt', '03 Nov', '08 Nov', '13 Nov', '28 Nov'],
        revSeries: [1.8, 2.4, 2.1, 2.9, 2.6, 3.1, 3.55],
        dpSeries: [0.9, 1.2, 1.05, 1.45, 1.3, 1.55, 1.78],
        payMix: [56, 32, 12],
      },
      '90 Hari': {
        revenue: 48900000, dpCollected: 16400000, retailSales: 16100000, ordersCount: 178,
        revChange: '+18.7%', ordChange: '+21.3%',
        axis: ['Agu 20', 'Sep 04', 'Sep 19', 'Okt 04', 'Okt 19', 'Nov 03', 'Nov 28'],
        revSeries: [5.2, 6.1, 5.8, 6.9, 7.4, 8.1, 9.4],
        dpSeries: [2.6, 3.05, 2.9, 3.45, 3.7, 4.05, 4.7],
        payMix: [58, 31, 11],
      },
    };

    function gdBadge(statusText) {
      const s = String(statusText || '');
      const stateTone = /Nonaktif|Diajukan|Ditolak|Dibatalkan|Terlambat|Rusak|Servis|Review/i.test(s)
        ? 'coral'
        : /Selesai|Lunas|Disewa|Dikonfirmasi|Disiapkan|Baik|Aktif|Complete/i.test(s)
          ? 'teal'
          : 'ink';
      return `<span class="gd-status" data-state="${stateTone}"><i aria-hidden="true"></i>${s}</span>`;
    }

    function gdMetric({ title, icon, value, change = '', detail = 'vs periode lalu', tone = '', onClick = '' }) {
      const isDown = change.startsWith('−') || change.startsWith('-');
      const clickAttr = onClick ? `onclick="${onClick}" style="cursor:pointer"` : '';
      return `
        <article class="gd-metric" ${tone ? `data-tone="${tone}"` : ''} ${clickAttr}>
          <div class="gd-metric-head">
            <span>${title}</span>
            <span class="gd-metric-icon" aria-hidden="true">${icon}</span>
          </div>
          <strong class="gd-metric-value">${value}</strong>
          <div class="gd-metric-caption">
            ${change ? `<span class="gd-delta" data-attention="${tone === 'coral'}">${isDown ? GD_ICONS.arrowDownRight : GD_ICONS.arrowUpRight}${change}</span>` : ''}
            <span>${detail}</span>
          </div>
        </article>
      `;
    }

    function gdStackChart({ items, labels, tones, title, formatFn = v => v + ' Unit' }) {
      const max = Math.max(1, ...items.map(i => i.lower + i.upper)) * 1.12;
      const sel = state.adminStackActive !== null ? items[state.adminStackActive] : null;
      return `
        <figure class="gd-stack" aria-label="${title}">
          <div class="gd-stack-meta">
            <div class="gd-legend">
              ${labels.map((lbl, idx) => `<span><i data-tone="${tones[idx]}" aria-hidden="true"></i>${lbl}</span>`).join('')}
            </div>
            ${sel ? `<span class="gd-chart-readout">${sel.label} · ${formatFn(sel.lower + sel.upper)} (${labels[0]}: ${sel.lower}, ${labels[1]}: ${sel.upper})</span>` : `<span class="gd-chart-readout">Klik balok untuk detail</span>`}
          </div>
          <div class="gd-stack-plot" style="--gd-series-count: ${items.length}">
            ${items.map((it, idx) => `
              <button type="button" class="gd-stack-column" aria-pressed="${state.adminStackActive === idx}"
                onclick="state.adminStackActive = (state.adminStackActive === ${idx} ? null : ${idx}); renderViewport()">
                <span class="gd-stack-track" aria-hidden="true">
                  <span class="gd-stack-bar" style="height: ${((it.lower + it.upper) / max * 100).toFixed(1)}%">
                    <i data-tone="${tones[1]}" style="flex-grow: ${it.upper}"></i>
                    <i data-tone="${tones[0]}" style="flex-grow: ${it.lower}"></i>
                  </span>
                </span>
                <span class="gd-stack-label" aria-hidden="true">${it.label}</span>
              </button>
            `).join('')}
          </div>
        </figure>
      `;
    }

    function gdCurve(points) {
      return points.reduce((path, [x, y], index) => {
        if (index === 0) return `M ${x.toFixed(1)} ${y.toFixed(1)}`;
        const [prevX, prevY] = points[index - 1];
        const mid = ((x + prevX) / 2).toFixed(1);
        return `${path} C ${mid} ${prevY.toFixed(1)}, ${mid} ${y.toFixed(1)}, ${x.toFixed(1)} ${y.toFixed(1)}`;
      }, '');
    }

    function gdRevenueChart({ labels, revenue, dp50 }) {
      const plotHeight = 204;
      const width = 600;
      const max = Math.ceil(Math.max(...revenue, ...dp50) * 1.15 * 2) / 2;
      const toPts = vals => vals.map((v, i) => [
        i * width / Math.max(1, vals.length - 1),
        plotHeight - (v / max * plotHeight),
      ]);
      const revPts = toPts(revenue);
      const dpPts = toPts(dp50);
      const revLine = gdCurve(revPts);
      const dpLine = gdCurve(dpPts);
      const lastX = (revPts.length - 1) * width / Math.max(1, revPts.length - 1);
      const ticks = [max, max * 0.75, max * 0.5, max * 0.25, 0];
      const act = state.adminLineActive;
      const pt = act !== null && revPts[act] ? revPts[act] : null;
      const dpt = act !== null && dpPts[act] ? dpPts[act] : null;

      return `
        <figure class="gd-revenue-chart" aria-label="Tren Pendapatan Sewa dan Jaminan Awal 50%">
          <div class="gd-revenue-main">
            <div class="gd-chart-y" aria-hidden="true">
              ${ticks.map(v => `<span>${v === 0 ? '0' : 'Rp ' + v.toFixed(1) + 'Jt'}</span>`).join('')}
            </div>
            <div class="gd-line-plot">
              <svg viewBox="0 0 ${width} ${plotHeight}" preserveAspectRatio="none" aria-hidden="true">
                <defs>
                  <linearGradient id="gd-rev-grad" x1="0" x2="0" y1="0" y2="1" gradientUnits="objectBoundingBox">
                    <stop offset="0" stop-color="var(--gd-coral)" stop-opacity=".30" />
                    <stop offset="1" stop-color="var(--gd-coral)" stop-opacity=".025" />
                  </linearGradient>
                </defs>
                ${ticks.map((_, idx) => `<line class="gd-grid-line" x1="0" x2="${width}" y1="${plotHeight * idx / 4}" y2="${plotHeight * idx / 4}" />`).join('')}
                <g class="gd-line-reveal">
                  <path d="${revLine} L ${lastX} ${plotHeight} H 0 Z" fill="url(#gd-rev-grad)" />
                  <path class="gd-chart-path" data-tone="coral" d="${revLine}" />
                  <path class="gd-chart-path" data-tone="ink" d="${dpLine}" />
                </g>
                ${pt && dpt ? `
                  <g>
                    <line class="gd-line-cursor" x1="${pt[0]}" x2="${pt[0]}" y1="0" y2="${plotHeight}" />
                    <circle cx="${pt[0]}" cy="${pt[1]}" r="4.5" fill="var(--gd-coral)" />
                    <circle cx="${dpt[0]}" cy="${dpt[1]}" r="4.5" fill="var(--gd-graph-ink)" />
                  </g>
                ` : ''}
              </svg>
              <div class="gd-chart-zones">
                ${labels.map((lbl, idx) => `
                  <button type="button" title="Klik untuk lihat rincian ${lbl}" aria-label="${lbl}" aria-pressed="${act === idx}"
                    onclick="state.adminLineActive=(state.adminLineActive===${idx}?null:${idx}); renderViewport()"></button>
                `).join('')}
              </div>
              ${act !== null && labels[act] ? `
                <div class="gd-line-tooltip" style="--gd-tooltip-x: ${(act / Math.max(1, labels.length - 1) * 100).toFixed(1)}%">
                  <strong>${labels[act]}</strong>
                  <span>Total Sewa <b>${formatRp(Math.round(revenue[act] * 1000000))}</b></span>
                  <span>Jaminan 50% <b>${formatRp(Math.round(dp50[act] * 1000000))}</b></span>
                </div>
              ` : ''}
            </div>
          </div>
          <div class="gd-chart-axis" aria-hidden="true">${labels.map(l => `<span>${l}</span>`).join('')}</div>
        </figure>
      `;
    }

    function gdDeviceChart({ mix, labels = ['QRIS Instant', 'Transfer BCA', 'Tunai Basecamp'], totalCount }) {
      const tones = ['coral', 'ink', 'teal'];
      const act = state.adminDonutActive;
      let offsetAcc = 0;
      const circles = mix.map((ratio, idx) => {
        const dash = `${Math.max(0, ratio - 1.1)} 100`;
        const off = -offsetAcc;
        offsetAcc += ratio;
        return `<circle cx="62" cy="62" r="47" pathLength="100" fill="none" stroke-width="14" data-tone="${tones[idx]}" class="gd-device-segment" data-muted="${act !== null && act !== idx}" stroke-dasharray="${dash}" stroke-dashoffset="${off}" />`;
      }).join('');

      return `
        <div class="gd-device" aria-label="Komposisi Metode Pembayaran">
          <div class="gd-device-ring">
            <svg viewBox="0 0 124 124" aria-hidden="true">
              <circle cx="62" cy="62" r="47" fill="none" stroke="var(--gd-track)" stroke-width="14" />
              <g transform="rotate(-90 62 62)">${circles}</g>
            </svg>
            <div class="gd-device-total">
              <strong>${act === null ? totalCount : Math.round(totalCount * mix[act] / 100)}</strong>
              <span>${act === null ? 'Transaksi' : labels[act]}</span>
            </div>
          </div>
          <div class="gd-device-list">
            ${mix.map((ratio, idx) => `
              <button type="button" aria-pressed="${act === idx}" onclick="state.adminDonutActive = (state.adminDonutActive === ${idx} ? null : ${idx}); renderViewport()">
                <span><i data-tone="${tones[idx]}" aria-hidden="true"></i>${labels[idx]}</span>
                <span class="gd-mix-track" aria-hidden="true"><i class="gd-fill" data-tone="${tones[idx]}" style="width: ${ratio}%"></i></span>
                <strong>${ratio}%</strong>
              </button>
            `).join('')}
          </div>
        </div>
      `;
    }

    function exportAdminCsv() {
      let filename = 'gearora-admin-report.csv';
      let rows = [];
      if (state.adminMenu === '2. Data Produk') {
        filename = 'gearora-katalog-produk-size.csv';
        rows = [
          ['Serial', 'Brand', 'Nama Produk', 'Kategori', 'Sewa/Hari (Rp)', 'Jaminan Awal 50% (Rp)', 'Opsi Size & Stok', 'Kondisi'],
          ...PRODUCTS.map(p => [p.serial, p.brand, p.name, p.category, p.rentPrice, Math.round(p.rentPrice * 0.5), p.size, p.condition])
        ];
      } else if (state.adminMenu === '6. Pemesanan' || state.adminMenu === '8. Pengembalian') {
        filename = 'gearora-operasional-pemesanan.csv';
        rows = [
          ['No. Pesanan', 'Pelanggan', 'Periode', 'Barang & Size', 'Total Sewa (Rp)', 'Jaminan Awal 50% (Rp)', 'Status Bayar', 'Status Pesanan'],
          ...ADMIN_ORDERS.map(o => [o.no, o.cust, o.dates, o.items, o.total, o.dp50, o.payStatus, o.status])
        ];
      } else {
        filename = `gearora-pembayaran-${state.adminPeriod.replace(/\s+/g, '-').toLowerCase()}.csv`;
        rows = [
          ['No. Pesanan', 'Pelanggan', 'Total Sewa (Rp)', 'Jenis Pembayaran', 'Nominal Masuk (Rp)', 'Metode', 'Status'],
          ...ADMIN_PAYMENTS.map(pm => [pm.orderNo, pm.cust, pm.totalRent, pm.type, pm.amount, pm.method, pm.status])
        ];
      }
      const csv = rows.map(r => r.map(c => `"${String(c).replace(/"/g, '""')}"`).join(',')).join('\r\n');
      const url = URL.createObjectURL(new Blob([csv], { type: 'text/csv;charset=utf-8' }));
      const a = document.createElement('a');
      a.href = url;
      a.download = filename;
      a.click();
      setTimeout(() => URL.revokeObjectURL(url), 100);
      showAdminToast(`✓ File CSV "${filename}" berhasil diunduh ke perangkat Anda.`);
    }

    function openGdSearchModal() {
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      mc.innerHTML = `
        <div class="flex items-center justify-between pb-3 border-b border-sand-line">
          <div>
            <span class="text-[10px] font-mono uppercase tracking-widest text-trail font-bold">GEARORA COMMAND PALETTE</span>
            <h3 class="font-display font-extrabold text-xl text-ink">Cari Menu & Modul Operasional Admin (10 Menu)</h3>
          </div>
          <button onclick="closeModal()" class="w-9 h-9 rounded-full bg-canvas border border-sand-line font-bold">✕</button>
        </div>
        <div class="mt-3">
          <input id="gd-cmd-q" type="search" placeholder="Ketik nama menu (mis. Produk, Stok, Pemesanan, Pembayaran, Pengembalian)..."
            oninput="filterGdQuickList(this.value)"
            class="w-full px-4 py-3 rounded-2xl bg-canvas border border-sand-line text-xs font-semibold focus:outline-none" />
        </div>
        <div id="gd-cmd-list" class="mt-3 space-y-1.5 max-h-[55vh] overflow-y-auto pr-1">
          ${ADMIN_MENU_META.map(m => `
            <button type="button" data-search="${(m.id + ' ' + m.title + ' ' + m.desc).toLowerCase()}"
              onclick="state.adminMenu='${m.id}'; state.adminProductFormOpen=false; closeModal(); renderViewport()"
              class="w-full text-left p-3 rounded-2xl bg-canvas hover:bg-forest hover:text-white border border-sand-line transition flex items-center justify-between gap-3 group">
              <div class="flex items-center gap-3">
                <span class="w-8 h-8 rounded-xl bg-white text-ink grid place-items-center shrink-0">${m.icon}</span>
                <div>
                  <strong class="text-xs font-extrabold block">${m.id} · ${m.title}</strong>
                  <small class="text-[11px] opacity-75 block">${m.desc}</small>
                </div>
              </div>
              <span class="font-mono text-xs font-bold">→</span>
            </button>
          `).join('')}
        </div>
      `;
      setTimeout(() => document.getElementById('gd-cmd-q')?.focus(), 50);
    }

    function filterGdQuickList(q) {
      const term = (q || '').toLowerCase().trim();
      document.querySelectorAll('#gd-cmd-list button[data-search]').forEach(btn => {
        btn.style.display = !term || btn.dataset.search.includes(term) ? 'flex' : 'none';
      });
    }

    function openGdNotificationsModal() {
      state.adminReadNotices = true;
      renderViewport();
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      const pending = ADMIN_ORDERS.filter(o => o.status === 'Diajukan');
      const late = ADMIN_ORDERS.filter(o => o.lateDays > 0 && o.status === 'Disewa');
      mc.innerHTML = `
        <div class="flex items-center justify-between pb-3 border-b border-sand-line">
          <div>
            <span class="text-[10px] font-mono uppercase tracking-widest text-trail font-bold">NOTIFIKASI OPERASIONAL BASECAMP</span>
            <h3 class="font-display font-extrabold text-xl text-ink">Perlu Tindakan Admin (${pending.length + late.length + 1})</h3>
          </div>
          <button onclick="closeModal()" class="w-9 h-9 rounded-full bg-canvas border border-sand-line font-bold">✕</button>
        </div>
        <div class="mt-4 space-y-2.5 text-xs">
          ${pending.map(o => `
            <button onclick="state.adminMenu='6. Pemesanan'; closeModal(); renderViewport()" class="w-full text-left p-4 rounded-2xl bg-amber-50 border border-amber-200 flex items-center justify-between gap-3 hover:border-forest transition">
              <div>
                <span class="font-mono font-bold text-amber-800">${o.no} · MENUNGGU KONFIRMASI ADMIN</span>
                <p class="font-bold text-ink mt-0.5">${o.cust} · ${o.items}</p>
                <span class="text-trail font-bold">Jaminan Awal 50% Masuk: ${formatRp(o.dp50)} (Total: ${formatRp(o.total)})</span>
              </div>
              <span class="px-3 py-1.5 rounded-xl bg-forest text-amber-300 font-mono font-bold shrink-0">Buka →</span>
            </button>
          `).join('')}
          ${late.map(o => `
            <button onclick="selectReturnOrder(${o.id}); state.adminMenu='8. Pengembalian'; closeModal(); renderViewport()" class="w-full text-left p-4 rounded-2xl bg-red-50 border border-red-200 flex items-center justify-between gap-3 hover:border-red-500 transition">
              <div>
                <span class="font-mono font-bold text-red-700">${o.no} · TERLAMBAT ${o.lateDays} HARI</span>
                <p class="font-bold text-ink mt-0.5">${o.cust} · ${o.items}</p>
                <span class="text-red-600 font-bold">Estimasi Denda: +${formatRp(o.lateDays * o.dailyRate)}</span>
              </div>
              <span class="px-3 py-1.5 rounded-xl bg-red-600 text-white font-mono font-bold shrink-0">Hitung Denda →</span>
            </button>
          `).join('')}
          <button onclick="state.adminMenu='4. Stok dan Kondisi Barang'; closeModal(); renderViewport()" class="w-full text-left p-4 rounded-2xl bg-canvas border border-sand-line flex items-center justify-between gap-3 hover:border-forest transition">
            <div>
              <span class="font-mono font-bold text-forest">LOG STOK_BARANG · INSPEKSI PASAK</span>
              <p class="font-bold text-ink mt-0.5">1 unit Eiger Stormhaven (Size 2P) dicatat Perlu Servis oleh Salman (Gudang).</p>
            </div>
            <span class="px-3 py-1.5 rounded-xl bg-ink text-white font-mono font-bold shrink-0">Cek Stok →</span>
          </button>
        </div>
      `;
    }

    function openGdWorkItemModal(orderId) {
      const ord = ADMIN_ORDERS.find(o => o.id === orderId);
      if (!ord) return;
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      mc.innerHTML = `
        <div class="flex items-center justify-between pb-3 border-b border-sand-line">
          <div>
            <span class="text-[10px] font-mono uppercase tracking-widest text-trail font-bold">INSPEKSI WORKFLOW PEMESANAN</span>
            <h3 class="font-display font-extrabold text-xl text-ink">${ord.no} · ${ord.cust}</h3>
          </div>
          <button onclick="closeModal()" class="w-9 h-9 rounded-full bg-canvas border border-sand-line font-bold">✕</button>
        </div>
        <div class="mt-4 space-y-4 text-xs">
          <div class="flex flex-wrap items-center justify-between gap-2">
            ${gdBadge(ord.status)}
            <span class="font-mono font-bold text-forest">${ord.payStatus}</span>
          </div>
          <p class="text-sm font-semibold text-ink">${ord.items}</p>
          <div class="grid grid-cols-3 gap-2.5">
            <div class="p-3 rounded-xl bg-canvas border border-sand-line">
              <span class="text-[10px] font-mono text-ink/60 block">PERIODE SEWA</span>
              <strong class="font-bold text-ink mt-0.5 block">${ord.dates} (${ord.days} Hr)</strong>
            </div>
            <div class="p-3 rounded-xl bg-canvas border border-sand-line">
              <span class="text-[10px] font-mono text-ink/60 block">TOTAL BIAYA SEWA</span>
              <strong class="font-bold text-forest mt-0.5 block">${formatRp(ord.total)}</strong>
            </div>
            <div class="p-3 rounded-xl bg-trail-soft border border-trail/30">
              <span class="text-[10px] font-mono text-trail font-bold block">JAMINAN AWAL (50%)</span>
              <strong class="font-extrabold text-trail mt-0.5 block">${formatRp(ord.dp50)}</strong>
            </div>
          </div>
          <div class="flex flex-wrap items-center justify-between gap-2 pt-2">
            <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas border border-sand-line font-bold">Tutup</button>
            <div class="flex flex-wrap gap-2">
              ${ord.status === 'Diajukan' ? `
                <button onclick="advanceOrderStatus(${ord.id}, 'Ditolak'); closeModal()" class="px-4 py-2.5 rounded-xl bg-red-50 text-red-700 font-mono font-bold">Tolak Pesanan</button>
                <button onclick="advanceOrderStatus(${ord.id}, 'Dikonfirmasi'); closeModal()" class="px-5 py-2.5 rounded-xl bg-forest text-amber-300 font-mono font-bold">✓ Konfirmasi Pesanan & DP 50%</button>
              ` : ord.status !== 'Selesai' && ord.status !== 'Ditolak' ? `
                <button onclick="advanceOrderStatus(${ord.id}); closeModal()" class="px-5 py-2.5 rounded-xl bg-forest text-amber-300 font-mono font-bold">Majukan ke Tahap Berikutnya ↗</button>
              ` : ''}
            </div>
          </div>
        </div>
      `;
    }

    function showAdminToast(msg) {
      state.adminNotice = msg;
      renderViewport();
      setTimeout(() => {
        if (state.adminNotice === msg) {
          state.adminNotice = '';
          if (['admin', 'gudang', 'owner'].includes(state.page)) renderViewport();
        }
      }, 4000);
    }

    async function advanceOrderStatus(orderId, targetStatus) {
      await webfiksApi(`/webfiks/api/orders/${orderId}/status`, 'POST', {
        status: targetStatus || '',
      });
    }

    function selectReturnOrder(orderId) {
      const ord = ADMIN_ORDERS.find(o => o.id === orderId);
      if (!ord) return;
      state.selectedReturnOrderId = ord.id;
      state.returnLateDays = ord.lateDays || 0;
      state.returnCondType = 'Baik';
      state.returnCondFee = 0;
      renderViewport();
    }

    async function completeOrderReturn(orderId) {
      await webfiksApi(`/webfiks/api/orders/${orderId}/return`, 'POST', {
        stage: 'admin',
        late_days: state.returnLateDays || 0,
        cond_type: state.returnCondType || 'Baik',
        cond_fee: state.returnCondFee || 0,
      });
    }

    // =========================================================================
    // BAGIAN 13: POV ADMIN GLASSY DASHBOARD (10 MENU SPATIAL FROSTED WORKSPACE)
    // =========================================================================
    function renderAdminSubView() {
      const totalProductsCount = PRODUCTS.reduce((acc, p) => acc + (p.sizeOptions ? p.sizeOptions.reduce((s, o) => s + Number(o.stock), 0) : p.stock), 0);
      const pendingOrders = ADMIN_ORDERS.filter(o => o.status === 'Diajukan');
      const activeRentals = ADMIN_ORDERS.filter(o => o.status === 'Disewa');
      const pStats = GD_PERIOD_STATS[state.adminPeriod] || GD_PERIOD_STATS['30 Hari'];
      const sumDp = ADMIN_PAYMENTS.filter(p => p.type.includes('Jaminan')).reduce((a, b) => a + b.amount, 0);
      const sumPelunasan = ADMIN_PAYMENTS.filter(p => p.type.includes('Pelunasan')).reduce((a, b) => a + b.amount, 0);
      const sumDenda = ADMIN_PAYMENTS.filter(p => p.type.includes('Denda')).reduce((a, b) => a + b.amount, 0);

      switch (state.adminMenu) {
        // ---------------------------------------------------------------------
        // 13.1 DASHBOARD (COMMAND CENTER GLASSY VIEW)
        // ---------------------------------------------------------------------
        case '1. Dashboard': {
          const stackData = [
            { label: 'Sel', lower: 14, upper: 3 },
            { label: 'Rab', lower: 19, upper: 4 },
            { label: 'Kam', lower: 16, upper: 3 },
            { label: 'Jum', lower: 26, upper: 6 },
            { label: 'Sab', lower: 31, upper: 7 },
            { label: 'Min', lower: 24, upper: 5 },
            { label: 'Sen', lower: 22, upper: 4 },
          ];
          const actList = ADMIN_ORDERS.filter(o => {
            const matchQ = !state.adminActivitySearch || `${o.no} ${o.cust} ${o.items} ${o.status} ${o.payStatus}`.toLowerCase().includes(state.adminActivitySearch.toLowerCase());
            const matchSt = state.adminActivityFilter === 'Semua Status' || o.status === state.adminActivityFilter;
            return matchQ && matchSt;
          });

          return `
            <div class="gd-command-grid">
              <!-- Panel 1: Total Revenue & Jaminan 50% Balance -->
              <section class="gd-panel gd-balance">
                <header class="gd-panel-head">
                  <div>
                    <h2>Total Pendapatan (${state.adminPeriod})</h2>
                    <p>Sewa perlengkapan, jaminan 50% & penjualan unit</p>
                  </div>
                  <span class="gd-unit">IDR</span>
                </header>
                <div class="gd-balance-number">${formatRp(pStats.revenue)}</div>
                <div class="gd-balance-change">
                  <span class="gd-delta">${GD_ICONS.arrowUpRight}${pStats.revChange}</span>
                  <span>vs periode sebelumnya</span>
                </div>
                <div class="gd-balance-actions">
                  <button type="button" class="gd-primary" onclick="state.adminMenu='7. Pembayaran'; renderViewport()">
                    Lihat Tren Pembayaran ${GD_ICONS.arrowUpRight}
                  </button>
                  <button type="button" class="gd-secondary" onclick="state.adminMenu='6. Pemesanan'; renderViewport()">
                    Papan Pemesanan ${GD_ICONS.arrowRight}
                  </button>
                </div>
                <div class="gd-streams" aria-label="Rincian sumber kas">
                  <div><span>Sewa Gear</span><strong>${formatRp(pStats.revenue - pStats.retailSales)}</strong></div>
                  <div><span>Jaminan Awal 50%</span><strong>${formatRp(pStats.dpCollected)}</strong></div>
                  <div><span>Penjualan Retail</span><strong>${formatRp(pStats.retailSales)}</strong></div>
                </div>
              </section>

              <!-- Panel 2: 2x2 Summary Metrics (Klik langsung ke menu terkait) -->
              <div class="gd-summary">
                ${gdMetric({
                  title: 'Stok Unit Siap Sewa',
                  icon: GD_ICONS.box,
                  value: `${totalProductsCount} Unit`,
                  change: `${PRODUCTS.length} Seri`,
                  detail: `${CATEGORIES.length} kategori opsi size`,
                  tone: 'teal',
                  onClick: "state.adminMenu='2. Data Produk'; renderViewport()"
                })}
                ${gdMetric({
                  title: 'Pelanggan Terdaftar',
                  icon: GD_ICONS.users,
                  value: `${ADMIN_CUSTOMERS.length} Akun`,
                  change: '+100%',
                  detail: 'KTP & Kartu Pelajar valid',
                  onClick: "state.adminMenu='5. Data Pelanggan'; renderViewport()"
                })}
                ${gdMetric({
                  title: 'Menunggu Konfirmasi',
                  icon: GD_ICONS.listChecks,
                  value: `${pendingOrders.length} Pesanan`,
                  change: 'DP 50%',
                  detail: 'klik untuk verifikasi pesanan',
                  tone: 'coral',
                  onClick: "state.adminMenu='6. Pemesanan'; renderViewport()"
                })}
                ${gdMetric({
                  title: 'Sedang Disewa Aktif',
                  icon: GD_ICONS.clock3,
                  value: `${activeRentals.length} Pesanan`,
                  change: `${ADMIN_ORDERS.filter(o => o.lateDays > 0).length} Terlambat`,
                  detail: 'klik untuk cek pengembalian',
                  onClick: "state.adminMenu='8. Pengembalian'; renderViewport()"
                })}
              </div>

              <!-- Panel 3: StackChart Aktivitas Penyewaan & Pengembalian 7 Hari -->
              <section class="gd-panel gd-command-chart">
                <header class="gd-panel-head">
                  <div>
                    <h2>Aktivitas Keluar-Masuk Gear</h2>
                    <p>Unit disewa vs dikembalikan · 7 hari terakhir</p>
                  </div>
                </header>
                ${gdStackChart({
                  items: stackData,
                  labels: ['Unit Disewa', 'Inspeksi Kembali'],
                  tones: ['ink', 'teal'],
                  title: 'Aktivitas sewa mingguan'
                })}
              </section>

              <!-- Column 1 Side Stack: Capacity Meter & Approvals -->
              <div class="gd-command-side">
                <section class="gd-panel gd-capacity">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Kesiapan Stok Fisik Basecamp</h2>
                      <p>Persentase unit lulus uji fungsi & sanitasi</p>
                    </div>
                  </header>
                  <div class="gd-capacity-track" role="meter" aria-valuenow="${totalProductsCount}" aria-valuemin="0" aria-valuemax="${totalProductsCount + 6}">
                    <span class="gd-fill" style="width: ${Math.min(100, Math.round(totalProductsCount / (totalProductsCount + 5) * 100))}%"></span>
                  </div>
                  <div class="gd-capacity-label">
                    <span><strong>${totalProductsCount} unit</strong> siap disewa</span>
                    <span>${totalProductsCount + 5} total inventaris gudang</span>
                  </div>
                </section>

                <section class="gd-panel gd-approvals">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Otorisasi & Radar Pengembalian</h2>
                      <p>Konfirmasi jaminan 50% & pengembalian jatuh tempo</p>
                    </div>
                  </header>
                  <div class="gd-approval-content">
                    <span class="gd-list-icon">${GD_ICONS.shieldCheck}</span>
                    <div>
                      <strong>${pendingOrders.length} Pesanan Baru · ${activeRentals.length} Di Lapangan</strong>
                      <small>Verifikasi DP 50% atau hitung denda kembali</small>
                    </div>
                    <button type="button" class="gd-icon-button" title="Buka Papan Operasional Pemesanan" onclick="state.adminMenu='6. Pemesanan'; renderViewport()">
                      ${GD_ICONS.arrowUpRight}
                    </button>
                  </div>
                </section>
              </div>

              <!-- Panel 5: Recent Activity & Quick Confirmation Table -->
              <section class="gd-panel gd-activity">
                <header class="gd-panel-head">
                  <div>
                    <h2>Antrean Pesanan & Aktivitas Terbaru</h2>
                    <p>Konfirmasi langsung pesanan baru atau lanjutkan tahap operasional</p>
                  </div>
                  <div class="gd-table-tools">
                    <label class="gd-search">
                      ${GD_ICONS.search}
                      <input id="gd-act-search" type="search" placeholder="Cari pesanan / nama" value="${state.adminActivitySearch}"
                        oninput="state.adminActivitySearch=this.value; renderViewport()" />
                    </label>
                    <label class="gd-filter">
                      ${GD_ICONS.filter}
                      <select onchange="state.adminActivityFilter=this.value; renderViewport()">
                        ${['Semua Status', 'Diajukan', 'Dikonfirmasi', 'Disiapkan', 'Disewa', 'Selesai', 'Ditolak'].map(s => `<option value="${s}" ${state.adminActivityFilter === s ? 'selected' : ''}>${s}</option>`).join('')}
                      </select>
                    </label>
                  </div>
                </header>
                <div class="gd-table-scroll">
                  <table>
                    <thead>
                      <tr>
                        <th>No. Pesanan & Penyewa</th>
                        <th>Perlengkapan & Opsi Size</th>
                        <th>Total & Jaminan 50%</th>
                        <th>Status</th>
                        <th>Tindakan Cepat</th>
                      </tr>
                    </thead>
                    <tbody>
                      ${actList.map(o => `
                        <tr>
                          <td>
                            <button type="button" onclick="openGdWorkItemModal(${o.id})" style="background:transparent; border:0; padding:0; text-align:start; font-weight:820; text-decoration:underline; text-underline-offset:3px">${o.no}</button>
                            <div style="font-size:10.5px; color:var(--gd-muted)">${o.cust} · ${o.dates}</div>
                          </td>
                          <td style="max-width:250px; overflow:hidden; text-overflow:ellipsis">${o.items}</td>
                          <td>
                            <strong>${formatRp(o.total)}</strong>
                            <div style="font-size:10px; color:var(--gd-coral); font-weight:800">DP 50%: ${formatRp(o.dp50)}</div>
                          </td>
                          <td>${gdBadge(o.status)}</td>
                          <td>
                            <div style="display:flex; gap:5px; align-items:center">
                              ${o.status === 'Diajukan' ? `
                                <button type="button" class="gd-primary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px" onclick="advanceOrderStatus(${o.id}, 'Dikonfirmasi')">✓ Konfirmasi</button>
                                <button type="button" class="gd-secondary" style="min-block-size:30px; padding:4px 9px; font-size:10.5px" onclick="advanceOrderStatus(${o.id}, 'Ditolak')">Tolak</button>
                              ` : o.status === 'Disewa' ? `
                                <button type="button" class="gd-secondary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px" onclick="selectReturnOrder(${o.id}); state.adminMenu='8. Pengembalian'; renderViewport()">Proses Kembali →</button>
                              ` : o.status !== 'Selesai' && o.status !== 'Ditolak' ? `
                                <button type="button" class="gd-secondary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px" onclick="advanceOrderStatus(${o.id})">Lanjut Status →</button>
                              ` : `<span style="font-size:10px; color:var(--gd-muted)">Tuntas</span>`}
                            </div>
                          </td>
                        </tr>
                      `).join('')}
                    </tbody>
                  </table>
                </div>
                ${actList.length === 0 ? `<p class="gd-empty">Tidak ada pesanan yang cocok dengan filter.</p>` : ''}
              </section>
            </div>
          `;
        }

        // ---------------------------------------------------------------------
        // 13.2 DATA PRODUK (GLASSY INVENTORY + OPSI SIZE + FORM PENUH)
        // ---------------------------------------------------------------------
        case '2. Data Produk': {
          if (state.adminProductFormOpen) {
            const ep = PRODUCTS.find(x => x.id === state.editingProductId) || {
              id: null, name: '', brand: 'EIGER', category: 'Tenda', rentPrice: 75000, buyPrice: 1100000,
              specs: 'Waterproof PU 3000mm · Frame Alloy · Lulus Inspeksi Basecamp.',
              sizeOptions: [{ label: 'S', stock: 3 }, { label: 'M', stock: 4 }, { label: 'L', stock: 5 }, { label: 'XL', stock: 2 }]
            };
            if (!state.editingSizeOptions || !state.editingSizeOptions.length) {
              state.editingSizeOptions = (ep.sizeOptions || [{ label: 'All-Size', stock: 4 }]).map(s => ({ ...s }));
            }
            return `
              <section class="gd-panel">
                <header class="gd-panel-head">
                  <div>
                    <h2>${ep.id ? 'Ubah Produk & Opsi Size: ' + ep.name : 'Tambah Produk Bermerk Baru'}</h2>
                    <p>Jaminan bayar di awal otomatis dihitung 50% (setengah) dari tarif sewa harian</p>
                  </div>
                  <button type="button" class="gd-secondary" onclick="state.adminProductFormOpen=false; state.editingSizeOptions=null; renderViewport()">← Kembali ke Daftar Produk</button>
                </header>

                <div class="grid sm:grid-cols-3 gap-3.5" style="margin-top:10px">
                  <div>
                    <label style="font-size:11px; font-weight:780; display:block; margin-bottom:5px">Nama Produk Bermerk</label>
                    <input id="fp-name" type="text" value="${ep.name}" placeholder="Mis. Deuter Aircontact 65L" class="gd-input" />
                  </div>
                  <div>
                    <label style="font-size:11px; font-weight:780; display:block; margin-bottom:5px">Brand / Merk</label>
                    <input id="fp-brand" type="text" value="${ep.brand || 'EIGER'}" class="gd-input" />
                  </div>
                  <div>
                    <label style="font-size:11px; font-weight:780; display:block; margin-bottom:5px">Kategori Produk</label>
                    <select id="fp-cat" class="gd-select">
                      ${CATEGORIES.map(c => `<option value="${c.id}" ${ep.category === c.id ? 'selected' : ''}>${c.name}</option>`).join('')}
                    </select>
                  </div>
                  <div>
                    <label style="font-size:11px; font-weight:780; display:block; margin-bottom:5px">Harga Sewa / Hari (Rp)</label>
                    <input id="fp-rent" type="number" value="${ep.rentPrice}"
                      oninput="document.getElementById('fp-dp50').value = formatRp(Math.round(this.value * 0.5)) + ' / hari (50%)'"
                      class="gd-input" />
                  </div>
                  <div>
                    <label style="font-size:11px; font-weight:820; color:var(--gd-coral); display:block; margin-bottom:5px">Jaminan Awal (Otomatis 50%)</label>
                    <input id="fp-dp50" type="text" readonly value="${formatRp(Math.round(ep.rentPrice * 0.5))} / hari (50%)" class="gd-input" style="color:var(--gd-coral); font-weight:820" />
                  </div>
                  <div>
                    <label style="font-size:11px; font-weight:780; display:block; margin-bottom:5px">Harga Beli Unit Baru (Rp)</label>
                    <input id="fp-buy" type="number" value="${ep.buyPrice}" class="gd-input" />
                  </div>

                  <div class="sm:col-span-3" style="padding:12px; border-radius:14px; border:1px solid var(--gd-line); background:var(--gd-inner)">
                    <div style="display:flex; align-items:center; justify-content:space-between; margin-bottom:8px">
                      <label style="font-size:11px; font-weight:820">Pengaturan Opsi Size & Jumlah Stok Tersedia per Size</label>
                      <button type="button" class="gd-secondary" style="min-block-size:28px; padding:3px 10px; font-size:10.5px"
                        onclick="syncDraftSizeInputs(); state.editingSizeOptions.push({label:'XXL', stock:2}); renderViewport()">+ Tambah Opsi Size</button>
                    </div>
                    <div class="grid grid-cols-2 sm:grid-cols-5 gap-2.5">
                      ${state.editingSizeOptions.map((so, idx) => `
                        <div style="padding:9px; border-radius:11px; border:1px solid var(--gd-rim); background:var(--gd-card); position:relative">
                          ${state.editingSizeOptions.length > 1 ? `
                            <button type="button" title="Hapus size ini"
                              onclick="syncDraftSizeInputs(); state.editingSizeOptions.splice(${idx},1); renderViewport()"
                              style="position:absolute; top:5px; right:6px; border:0; background:transparent; font-size:10px; color:var(--gd-coral); font-weight:800">✕</button>
                          ` : ''}
                          <input id="fp-sz-lbl-${idx}" type="text" value="${so.label}" class="gd-input" style="margin-bottom:6px; font-weight:820" />
                          <input id="fp-sz-stk-${idx}" type="number" value="${so.stock}" class="gd-input" />
                          <span style="font-size:9.5px; color:var(--gd-muted); display:block; margin-top:4px">Unit Tersedia</span>
                        </div>
                      `).join('')}
                    </div>
                  </div>

                  <div class="sm:col-span-3">
                    <label style="font-size:11px; font-weight:780; display:block; margin-bottom:5px">Spesifikasi Teknis & Standar Inspeksi</label>
                    <textarea id="fp-specs" rows="2" class="gd-textarea">${ep.specs}</textarea>
                  </div>
                </div>

                <div style="margin-top:16px; display:flex; justify-content:flex-end; gap:8px">
                  <button type="button" class="gd-secondary" onclick="state.adminProductFormOpen=false; state.editingSizeOptions=null; renderViewport()">Batal</button>
                  <button type="button" class="gd-primary" onclick="saveAdminProductForm(${ep.id || 'null'}, ${state.editingSizeOptions.length})">
                    Simpan Data Produk & Opsi Size ${GD_ICONS.arrowRight}
                  </button>
                </div>
              </section>
            `;
          }

          const filteredProds = PRODUCTS.filter(p => {
            const mCat = state.adminProdCatFilter === 'Semua' || p.category === state.adminProdCatFilter;
            const mQ = !state.adminProdSearch || p.name.toLowerCase().includes(state.adminProdSearch.toLowerCase()) || (p.brand || '').toLowerCase().includes(state.adminProdSearch.toLowerCase());
            return mCat && mQ;
          });
          const avgRent = Math.round(PRODUCTS.reduce((a, b) => a + b.rentPrice, 0) / Math.max(1, PRODUCTS.length));

          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Produk Bermerk', icon: GD_ICONS.box, value: `${PRODUCTS.length} Seri`, change: '+100% Aktif', detail: 'klik untuk reset filter', tone: 'teal', onClick: "state.adminProdCatFilter='Semua'; state.adminProdSearch=''; renderViewport()" })}
                ${gdMetric({ title: 'Total Stok Tersedia', icon: GD_ICONS.shieldCheck, value: `${totalProductsCount} Unit`, change: 'Multi-Size', detail: 'klik untuk cek matriks stok', onClick: "state.adminMenu='4. Stok dan Kondisi Barang'; renderViewport()" })}
                ${gdMetric({ title: 'Rata-Rata Tarif Sewa', icon: GD_ICONS.circleDollarSign, value: formatRp(avgRent), detail: 'per hari penyewaan' })}
                ${gdMetric({ title: 'Tambah Produk Baru', icon: GD_ICONS.zap, value: '+ Form Produk', change: 'DP 50%', detail: 'klik untuk tambah produk', tone: 'coral', onClick: "state.editingProductId=null; state.editingSizeOptions=null; state.adminProductFormOpen=true; renderViewport()" })}
              </div>

              <section class="gd-panel">
                <header class="gd-panel-head">
                  <div>
                    <h2>Katalog Produk Bermerk & Ketersediaan Opsi Size (${filteredProds.length})</h2>
                    <p>Setiap produk mendukung pemilihan size, jumlah stok per size, dan aturan jaminan awal 50%</p>
                  </div>
                  <div class="gd-table-tools">
                    <label class="gd-search">
                      ${GD_ICONS.search}
                      <input id="gd-prod-search" type="search" placeholder="Cari merk / produk..." value="${state.adminProdSearch}"
                        oninput="state.adminProdSearch=this.value; renderViewport()" />
                    </label>
                    <label class="gd-filter">
                      ${GD_ICONS.filter}
                      <select onchange="state.adminProdCatFilter=this.value; renderViewport()">
                        ${['Semua', ...CATEGORIES.map(c => c.id)].map(cat => `<option value="${cat}" ${state.adminProdCatFilter === cat ? 'selected' : ''}>${cat}</option>`).join('')}
                      </select>
                    </label>
                    <button type="button" class="gd-primary" onclick="state.editingProductId=null; state.editingSizeOptions=null; state.adminProductFormOpen=true; renderViewport()">
                      + Tambah Produk Baru
                    </button>
                  </div>
                </header>

                <div class="grid md:grid-cols-2 gap-3">
                  ${filteredProds.map(p => `
                    <article class="gd-work-item" style="padding:12px">
                      <div style="display:flex; gap:12px; align-items:flex-start">
                        <img src="${p.img}" alt="${p.name}" style="width:74px; height:74px; border-radius:14px; object-fit:cover; border:1px solid var(--gd-rim); flex:none" />
                        <div style="flex:1; min-width:0">
                          <div class="gd-work-titlerow">
                            <div>
                              <span style="font-size:10px; color:var(--gd-muted); font-weight:800">${p.brand} · ${p.serial} · ${p.category}</span>
                              <strong style="display:block; font-size:14px; margin-top:1px">${p.name}</strong>
                            </div>
                            ${gdBadge(p.status)}
                          </div>
                          <div style="display:flex; flex-wrap:wrap; gap:4px; margin-top:7px">
                            ${(p.sizeOptions || []).map(so => `
                              <span style="padding:2px 7px; border-radius:7px; border:1px solid var(--gd-line); background:var(--gd-inner); font-size:10px; font-weight:780">
                                Size ${so.label}: <b style="color:var(--gd-teal)">${so.stock}</b>
                              </span>
                            `).join('')}
                          </div>
                          <div style="display:flex; flex-wrap:wrap; align-items:center; justify-content:space-between; gap:8px; margin-top:9px; padding-top:8px; border-top:1px solid var(--gd-line)">
                            <div style="font-size:11px">
                              Sewa: <strong>${formatRp(p.rentPrice)}/hr</strong> · <span style="color:var(--gd-coral); font-weight:820">DP 50%: ${formatRp(Math.round(p.rentPrice * 0.5))}</span>
                            </div>
                            <div style="display:flex; gap:6px">
                              <button type="button" class="gd-secondary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px"
                                onclick="state.editingProductId=${p.id}; state.editingSizeOptions=null; state.adminProductFormOpen=true; renderViewport()">Ubah & Size</button>
                              <button type="button" class="gd-secondary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px; color:var(--gd-coral)"
                                onclick="openDeleteProductModal(${p.id})">Hapus</button>
                            </div>
                          </div>
                        </div>
                      </div>
                    </article>
                  `).join('')}
                </div>
              </section>
            </div>
          `;
        }

        // ---------------------------------------------------------------------
        // 13.3 KATEGORI PRODUK (GLASSY BENTO CARDS + CRUD MODAL)
        // ---------------------------------------------------------------------
        case '3. Kategori Produk':
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Total Divisi Kategori', icon: GD_ICONS.layers, value: `${CATEGORIES.length} Divisi`, change: 'Aktif', detail: 'terhubung ke filter katalog', tone: 'teal' })}
                ${gdMetric({ title: 'Total Unit Terdaftar', icon: GD_ICONS.box, value: `${CATEGORIES.reduce((a, b) => a + Number(b.count || 0), 0)} Produk`, detail: 'di seluruh divisi outdoor' })}
                ${gdMetric({ title: 'Kategori Terpopuler', icon: GD_ICONS.zap, value: 'Tenda & Jaket', change: '64% Sewa', detail: 'permintaan tertinggi minggu ini' })}
                ${gdMetric({ title: 'Standar Kelayakan', icon: GD_ICONS.shieldCheck, value: '100% Lulus', detail: 'inspeksi waterproof & buckle' })}
              </div>

              <section class="gd-panel">
                <header class="gd-panel-head">
                  <div>
                    <h2>Manajemen Kategori Perlengkapan Ekspedisi (${CATEGORIES.length})</h2>
                    <p>Tambah, ubah, atau hapus divisi kategori produk melalui pop-up form singkat</p>
                  </div>
                  <button type="button" class="gd-primary" onclick="openCategoryFormModal()">+ Pop-up Tambah Kategori</button>
                </header>

                <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-3.5">
                  ${CATEGORIES.map((c, idx) => `
                    <article class="gd-work-item" style="padding:0; overflow:hidden; display:flex; flex-direction:column; justify-content:space-between">
                      <div>
                        <div style="position:relative; height:124px; overflow:hidden">
                          <img src="${c.img}" alt="${c.name}" style="width:100%; height:100%; object-fit:cover" />
                          <div style="position:absolute; inset:0; background:linear-gradient(to top, rgba(24,18,15,.84), transparent)"></div>
                          <span style="position:absolute; top:10px; left:10px; padding:3px 8px; border-radius:999px; background:rgba(24,18,15,.75); color:#fff6e9; font-size:10px; font-weight:800">${c.code} · ${c.tag}</span>
                          <strong style="position:absolute; bottom:10px; left:12px; color:#fff6e9; font-size:15px; font-weight:830">${c.name}</strong>
                        </div>
                        <div style="padding:12px">
                          <p class="gd-work-detail">${c.desc}</p>
                          <div style="margin-top:8px">${gdBadge(c.count + ' Produk Terdaftar')}</div>
                        </div>
                      </div>
                      <div style="padding:10px 12px; border-top:1px solid var(--gd-line); display:flex; justify-content:flex-end; gap:6px">
                        <button type="button" class="gd-secondary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px" onclick="openCategoryFormModal(${idx})">Ubah (Pop-up)</button>
                        <button type="button" class="gd-secondary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px; color:var(--gd-coral)" onclick="deleteCategoryItem(${idx})">Hapus</button>
                      </div>
                    </article>
                  `).join('')}
                </div>
              </section>
            </div>
          `;

        // ---------------------------------------------------------------------
        // 13.4 STOK DAN KONDISI BARANG (CAPACITY BARS + LIVE STOK_BARANG LOG)
        // ---------------------------------------------------------------------
        case '4. Stok dan Kondisi Barang':
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Total Stok Kondisi Baik', icon: GD_ICONS.shieldCheck, value: `${totalProductsCount} Unit`, change: '91.9% Siap', detail: 'siap disewa di semua size', tone: 'teal' })}
                ${gdMetric({ title: 'Unit Sedang Disewa', icon: GD_ICONS.clock3, value: `${activeRentals.length} Pesanan`, detail: 'tercatat aktif di lapangan' })}
                ${gdMetric({ title: 'Unit Perlu Servis', icon: GD_ICONS.triangleAlert, value: '1 Unit', change: 'Size 2P', detail: 'dikunci sementara oleh gudang', tone: 'coral' })}
                ${gdMetric({ title: 'Riwayat stok_barang', icon: GD_ICONS.listChecks, value: `${STOK_LOG.length} Log`, detail: 'audit trail perubahan stok' })}
              </div>

              <div class="gd-analytics-grid">
                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Matriks Stok per Opsi Size & Kondisi Fisik</h2>
                      <p>Klik "+ Update Stok & Kondisi" untuk mengubah stok tiap size dan mencatat ke stok_barang</p>
                    </div>
                  </header>
                  <div style="display:grid; gap:9px">
                    ${PRODUCTS.map(p => {
                      const sumStk = (p.sizeOptions || []).reduce((a, b) => a + Number(b.stock), 0);
                      const pct = Math.min(100, Math.round(sumStk / Math.max(1, sumStk + 2) * 100));
                      return `
                        <div class="gd-work-item" style="padding:11px 12px">
                          <div class="gd-work-titlerow">
                            <div>
                              <strong>${p.name}</strong>
                              <span style="font-size:10px; color:var(--gd-muted); margin-left:6px">${p.brand} · ${p.serial}</span>
                            </div>
                            ${gdBadge(p.condition)}
                          </div>
                          <div class="gd-capacity-track" style="margin:6px 0 4px">
                            <span class="gd-fill" style="width:${pct}%"></span>
                          </div>
                          <div style="display:flex; flex-wrap:wrap; align-items:center; justify-content:space-between; gap:8px; margin-top:4px">
                            <div style="display:flex; flex-wrap:wrap; gap:5px">
                              ${(p.sizeOptions || []).map(so => `
                                <span style="padding:3px 8px; border-radius:8px; border:1px solid var(--gd-line); background:var(--gd-inner); font-size:10.5px; font-weight:780">
                                  Size ${so.label}: <b style="color:var(--gd-teal)">${so.stock} Tersedia</b>
                                </span>
                              `).join('')}
                            </div>
                            <button type="button" class="gd-primary" style="min-block-size:31px; padding:4px 11px; font-size:10.5px" onclick="openStockUpdateModal(${p.id})">
                              + Update Stok & Kondisi
                            </button>
                          </div>
                        </div>
                      `;
                    }).join('')}
                  </div>
                </section>

                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Live Audit Log (stok_barang)</h2>
                      <p>Riwayat perubahan stok & pemeriksaan fisik real-time</p>
                    </div>
                    <span class="gd-unit">${STOK_LOG.length} ENT</span>
                  </header>
                  <div style="display:grid; gap:8px; max-height:480px; overflow-y:auto">
                    ${STOK_LOG.map(lg => `
                      <div class="gd-work-item" style="padding:10px">
                        <div class="gd-work-titlerow">
                          ${gdBadge(lg.tag)}
                          <span style="font-size:10px; color:var(--gd-muted)">${lg.time}</span>
                        </div>
                        <p class="gd-work-detail" style="margin-top:4px; color:var(--gd-ink); font-weight:680">${lg.text}</p>
                      </div>
                    `).join('')}
                  </div>
                </section>
              </div>
            </div>
          `;

        // ---------------------------------------------------------------------
        // 13.5 DATA PELANGGAN (GLASSY MASTER-DETAIL DIRECTORY)
        // ---------------------------------------------------------------------
        case '5. Data Pelanggan': {
          const filteredCusts = ADMIN_CUSTOMERS.filter(c =>
            !state.adminCustSearch ||
            c.name.toLowerCase().includes(state.adminCustSearch.toLowerCase()) ||
            c.email.toLowerCase().includes(state.adminCustSearch.toLowerCase())
          );
          const selCust = ADMIN_CUSTOMERS.find(c => c.id === state.selectedCustomerId) || filteredCusts[0] || ADMIN_CUSTOMERS[0];
          const custOrders = ADMIN_ORDERS.filter(o => o.customerId === selCust.id);
          const custTotalSpend = custOrders.reduce((a, b) => a + b.total, 0);

          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Pelanggan Terverifikasi', icon: GD_ICONS.users, value: `${ADMIN_CUSTOMERS.length} Akun`, change: '100% Valid', detail: 'KTP / SIM / Kartu Pelajar', tone: 'teal' })}
                ${gdMetric({ title: 'Pelanggan Aktif Menyewa', icon: GD_ICONS.shoppingBag, value: `${activeRentals.length} Penyewa`, detail: 'sedang memegang unit di lapangan' })}
                ${gdMetric({ title: 'Jaminan 50% Terkumpul', icon: GD_ICONS.circleDollarSign, value: formatRp(sumDp), detail: 'dari pesanan pelanggan aktif' })}
                ${gdMetric({ title: 'Kepatuhan Pengembalian', icon: GD_ICONS.shieldCheck, value: '94.2%', detail: 'pengembalian tepat jadwal' })}
              </div>

              <div class="gd-analytics-grid" style="grid-template-columns: minmax(0, 1fr) minmax(0, 1.45fr)">
                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Direktori Pelanggan (${filteredCusts.length})</h2>
                      <p>Klik nama pelanggan untuk membuka profil & riwayat sewa</p>
                    </div>
                  </header>
                  <label class="gd-search" style="width:100%; margin-bottom:10px">
                    ${GD_ICONS.search}
                    <input id="gd-cust-search" type="search" placeholder="Cari nama atau email pelanggan..." value="${state.adminCustSearch}"
                      oninput="state.adminCustSearch=this.value; renderViewport()" style="width:100%" />
                  </label>
                  <div style="display:grid; gap:7px">
                    ${filteredCusts.map(c => {
                      const isAct = c.id === selCust.id;
                      const cnt = ADMIN_ORDERS.filter(o => o.customerId === c.id).length;
                      return `
                        <button type="button" class="gd-work-item"
                          style="${isAct ? 'background:var(--gd-primary); color:var(--gd-primary-ink); border-color:var(--gd-primary)' : ''}"
                          onclick="state.selectedCustomerId=${c.id}; renderViewport()">
                          <div class="gd-work-titlerow">
                            <strong>${c.name}</strong>
                            <span class="gd-unit" style="${isAct ? 'background:rgba(255,255,255,.18); color:inherit' : ''}">${cnt} Pesanan</span>
                          </div>
                          <span class="gd-work-detail" style="${isAct ? 'color:inherit; opacity:.82' : ''}">${c.email} · ${c.hp}</span>
                        </button>
                      `;
                    }).join('')}
                  </div>
                </section>

                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Profil & Riwayat: ${selCust.name}</h2>
                      <p>${selCust.address}</p>
                    </div>
                    ${gdBadge(selCust.ktpStatus)}
                  </header>

                  <dl class="gd-work-facts" style="margin-bottom:14px">
                    <div><dt>Kontak WhatsApp</dt><dd>${selCust.hp}</dd></div>
                    <div><dt>Total Transaksi</dt><dd>${custOrders.length} Pesanan (${formatRp(custTotalSpend)})</dd></div>
                    <div><dt>Jaminan Awal 50%</dt><dd>${formatRp(Math.round(custTotalSpend * 0.5))}</dd></div>
                  </dl>

                  <div class="gd-table-scroll">
                    <table>
                      <thead>
                        <tr>
                          <th>No. Pesanan (Klik Detail)</th>
                          <th>Periode</th>
                          <th>Perlengkapan & Size</th>
                          <th>Total & DP 50%</th>
                          <th>Status</th>
                        </tr>
                      </thead>
                      <tbody>
                        ${custOrders.map(co => `
                          <tr>
                            <td><button type="button" onclick="openGdWorkItemModal(${co.id})" style="background:transparent; border:0; padding:0; font-weight:820; text-decoration:underline; text-underline-offset:3px">${co.no}</button></td>
                            <td>${co.dates} (${co.days} Hr)</td>
                            <td style="max-width:220px; overflow:hidden; text-overflow:ellipsis">${co.items}</td>
                            <td>
                              <strong>${formatRp(co.total)}</strong>
                              <div style="font-size:10px; color:var(--gd-coral); font-weight:800">DP 50%: ${formatRp(co.dp50)}</div>
                            </td>
                            <td>${gdBadge(co.status)}</td>
                          </tr>
                        `).join('')}
                      </tbody>
                    </table>
                  </div>
                </section>
              </div>
            </div>
          `;
        }

        // ---------------------------------------------------------------------
        // 13.6 PEMESANAN (OPERATIONS VIEW — 4-LANE KANBAN WORK BOARD + TABLE)
        // ---------------------------------------------------------------------
        case '6. Pemesanan': {
          const laneDefs = [
            { id: 'Perlu Konfirmasi', statuses: ['Diajukan'], tone: 'coral', icon: GD_ICONS.listChecks },
            { id: 'Disiapkan Gudang', statuses: ['Dikonfirmasi', 'Disiapkan'], tone: 'ochre', icon: GD_ICONS.clock3 },
            { id: 'Sedang Disewa', statuses: ['Disewa'], tone: 'teal', icon: GD_ICONS.zap },
            { id: 'Selesai / Arsip', statuses: ['Dikembalikan', 'Selesai', 'Ditolak', 'Dibatalkan'], tone: 'ink', icon: GD_ICONS.shieldCheck },
          ];
          const activeLanes = state.adminLaneFilter === 'Semua Lane'
            ? laneDefs
            : laneDefs.filter(l => l.id === state.adminLaneFilter);
          const totalOrderValue = ADMIN_ORDERS.reduce((a, b) => a + b.total, 0);

          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Nilai Pesanan Aktif', icon: GD_ICONS.circleDollarSign, value: formatRp(totalOrderValue), change: 'DP 50% Aman', detail: 'klik tampilkan semua lane', tone: 'teal', onClick: "state.adminLaneFilter='Semua Lane'; renderViewport()" })}
                ${gdMetric({ title: 'Total Pesanan', icon: GD_ICONS.shoppingBag, value: `${ADMIN_ORDERS.length} Pesanan`, detail: 'klik tampilkan semua lane', onClick: "state.adminLaneFilter='Semua Lane'; renderViewport()" })}
                ${gdMetric({ title: 'Menunggu Konfirmasi', icon: GD_ICONS.listChecks, value: `${pendingOrders.length} Diajukan`, change: 'Perlu Cek', detail: 'klik filter lane konfirmasi', tone: 'coral', onClick: "state.adminLaneFilter='Perlu Konfirmasi'; renderViewport()" })}
                ${gdMetric({ title: 'Sedang Di Lapangan', icon: GD_ICONS.zap, value: `${activeRentals.length} Disewa`, detail: 'klik filter lane sedang disewa', onClick: "state.adminLaneFilter='Sedang Disewa'; renderViewport()" })}
              </div>

              <section class="gd-panel gd-board">
                <header class="gd-panel-head">
                  <div>
                    <h2>Papan Operasional Pemesanan & Jaminan 50%</h2>
                    <p>Klik kartu pesanan untuk inspeksi detail atau ubah status langsung dari dropdown di bawah kartu</p>
                  </div>
                  <label class="gd-filter">
                    ${GD_ICONS.filter}
                    <select onchange="state.adminLaneFilter=this.value; renderViewport()">
                      ${['Semua Lane', ...laneDefs.map(l => l.id)].map(l => `<option value="${l}" ${state.adminLaneFilter === l ? 'selected' : ''}>${l}</option>`).join('')}
                    </select>
                  </label>
                </header>

                <div class="gd-lanes" data-filtered="${state.adminLaneFilter !== 'Semua Lane'}">
                  ${activeLanes.map(lane => {
                    const items = ADMIN_ORDERS.filter(o => lane.statuses.includes(o.status));
                    return `
                      <section class="gd-lane" aria-label="${lane.id}">
                        <header>
                          <i data-tone="${lane.tone}" aria-hidden="true">${lane.icon}</i>
                          <h3>${lane.id}</h3>
                          <span>${items.length}</span>
                        </header>
                        ${items.map(o => `
                          <div class="gd-work-item">
                            <div class="gd-work-titlerow" onclick="openGdWorkItemModal(${o.id})" style="cursor:pointer">
                              <strong>${o.no} · ${o.cust}</strong>
                              ${GD_ICONS.ellipsis}
                            </div>
                            <span class="gd-work-detail" onclick="openGdWorkItemModal(${o.id})" style="cursor:pointer">${o.items}</span>
                            <div class="gd-work-meta">
                              <span>Total: <b>${formatRp(o.total)}</b></span>
                              <span style="color:var(--gd-coral); font-weight:820">DP 50%: ${formatRp(o.dp50)}</span>
                            </div>
                            <div style="display:flex; gap:5px; align-items:center; margin-top:6px; padding-top:6px; border-top:1px solid var(--gd-line)">
                              <select onchange="advanceOrderStatus(${o.id}, this.value)" class="gd-select" style="padding:4px 7px; font-size:10px; height:28px">
                                ${['Diajukan', 'Dikonfirmasi', 'Disiapkan', 'Disewa', 'Dikembalikan', 'Selesai', 'Ditolak'].map(s => `<option value="${s}" ${o.status === s ? 'selected' : ''}>${s}</option>`).join('')}
                              </select>
                              ${o.status !== 'Selesai' && o.status !== 'Ditolak' ? `
                                <button type="button" class="gd-primary" style="min-block-size:28px; padding:3px 9px; font-size:10px" onclick="advanceOrderStatus(${o.id})">Lanjut ↗</button>
                              ` : ''}
                            </div>
                          </div>
                        `).join('')}
                        ${items.length === 0 ? `<p class="gd-empty">Antrean kosong.</p>` : ''}
                      </section>
                    `;
                  }).join('')}
                </div>
              </section>
            </div>
          `;
        }

        // ---------------------------------------------------------------------
        // 13.7 PEMBAYARAN (TRENDS & ANALYTICS VIEW: SVG LINE CHART + DONUT + LEDGER)
        // ---------------------------------------------------------------------
        case '7. Pembayaran': {
          const totalCashIn = sumDp + sumPelunasan + sumDenda;
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Total Kas Masuk Tercatat', icon: GD_ICONS.circleDollarSign, value: formatRp(totalCashIn), change: pStats.revChange, detail: 'di buku besar pembayaran', tone: 'teal' })}
                ${gdMetric({ title: 'Jaminan Awal 50% Masuk', icon: GD_ICONS.shieldCheck, value: formatRp(sumDp), change: '50% Sewa', detail: 'setengah dari total biaya sewa' })}
                ${gdMetric({ title: 'Pelunasan Sisa Sewa (50%)', icon: GD_ICONS.box, value: formatRp(sumPelunasan), detail: 'dilunasi saat ambil / selesai' })}
                ${gdMetric({ title: 'Pembayaran Denda', icon: GD_ICONS.clock3, value: formatRp(sumDenda), detail: 'keterlambatan & kondisi fisik' })}
              </div>

              <div class="gd-analytics-grid">
                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Tren Pendapatan Sewa vs Jaminan Awal 50% (${state.adminPeriod})</h2>
                      <p>Arahkan kursor atau klik titik tanggal pada grafik untuk melihat rincian nominal</p>
                    </div>
                    <div class="gd-legend">
                      <span><i data-tone="coral"></i>Total Pendapatan Sewa</span>
                      <span><i data-tone="ink"></i>Jaminan Awal 50%</span>
                    </div>
                  </header>
                  ${gdRevenueChart({
                    labels: pStats.axis,
                    revenue: pStats.revSeries,
                    dp50: pStats.dpSeries
                  })}
                </section>

                <section class="gd-panel gd-device-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Komposisi Metode Pembayaran</h2>
                      <p>Klik metode untuk memfilter persentase</p>
                    </div>
                  </header>
                  ${gdDeviceChart({
                    mix: pStats.payMix,
                    labels: ['QRIS Instant', 'Transfer BCA', 'Tunai Basecamp'],
                    totalCount: ADMIN_PAYMENTS.length
                  })}
                </section>
              </div>

              <section class="gd-panel">
                <header class="gd-panel-head">
                  <div>
                    <h2>Buku Besar Pembayaran (${ADMIN_PAYMENTS.length} Transaksi)</h2>
                    <p>Mencatat Jaminan Bayar di Awal (50%), Pelunasan Sisa (50%), serta Denda</p>
                  </div>
                  <div class="gd-table-tools">
                    <button type="button" class="gd-secondary" onclick="exportAdminCsv()">${GD_ICONS.arrowDownToLine} Unduh CSV</button>
                    <button type="button" class="gd-primary" onclick="openAdminPayModal()">+ Pop-up Catat Pembayaran</button>
                  </div>
                </header>
                <div class="gd-table-scroll">
                  <table>
                    <thead>
                      <tr>
                        <th>No. Pesanan</th>
                        <th>Pelanggan</th>
                        <th>Total Biaya Sewa</th>
                        <th>Jenis Pembayaran</th>
                        <th>Nominal Dibayar</th>
                        <th>Metode & Status</th>
                      </tr>
                    </thead>
                    <tbody>
                      ${ADMIN_PAYMENTS.map(pm => `
                        <tr>
                          <td><strong>${pm.orderNo}</strong></td>
                          <td>${pm.cust}</td>
                          <td>${formatRp(pm.totalRent)}</td>
                          <td>${gdBadge(pm.type)}</td>
                          <td><strong style="font-size:12px; color:var(--gd-teal)">${formatRp(pm.amount)}</strong></td>
                          <td>${gdBadge(pm.method + ' · ' + pm.status)}</td>
                        </tr>
                      `).join('')}
                    </tbody>
                  </table>
                </div>
              </section>
            </div>
          `;
        }

        // ---------------------------------------------------------------------
        // 13.8 PENGEMBALIAN (GLASSY RETURN WORKBENCH & AUTOMATIC FINE CALCULATOR)
        // ---------------------------------------------------------------------
        case '8. Pengembalian': {
          const retOrd = ADMIN_ORDERS.find(o => o.id === state.selectedReturnOrderId) || ADMIN_ORDERS[3] || ADMIN_ORDERS[0];
          const lateFee = state.returnLateDays * retOrd.dailyRate;
          const remaining50 = Math.max(0, retOrd.total - retOrd.paidAmount);
          const grandReturnTotal = lateFee + state.returnCondFee + remaining50;

          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Sedang Disewa di Lapangan', icon: GD_ICONS.clock3, value: `${activeRentals.length} Pesanan`, change: 'Aktif', detail: 'menunggu pengembalian unit', tone: 'teal' })}
                ${gdMetric({ title: 'Terlambat Kembali', icon: GD_ICONS.triangleAlert, value: `${ADMIN_ORDERS.filter(o => o.lateDays > 0 && o.status === 'Disewa').length} Pesanan`, change: '+1 Hari', detail: 'otomatis dikenakan tarif harian', tone: 'coral' })}
                ${gdMetric({ title: 'Pesanan Selesai Kembali', icon: GD_ICONS.shieldCheck, value: `${ADMIN_ORDERS.filter(o => o.status === 'Selesai').length} Pesanan`, detail: 'stok telah kembali ke gudang' })}
                ${gdMetric({ title: 'Total Denda Tercatat', icon: GD_ICONS.circleDollarSign, value: formatRp(sumDenda), detail: 'masuk ke buku besar pembayaran' })}
              </div>

              <div class="gd-analytics-grid" style="grid-template-columns: minmax(0, 1fr) minmax(0, 1.4fr)">
                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Pilih Pesanan untuk Inspeksi Kembali</h2>
                      <p>Klik salah satu pesanan untuk memuat kalkulator denda</p>
                    </div>
                  </header>
                  <div style="display:grid; gap:7px">
                    ${ADMIN_ORDERS.map(o => {
                      const isSel = o.id === retOrd.id;
                      return `
                        <button type="button" class="gd-work-item"
                          style="${isSel ? 'background:var(--gd-primary); color:var(--gd-primary-ink); border-color:var(--gd-primary)' : ''}"
                          onclick="selectReturnOrder(${o.id})">
                          <div class="gd-work-titlerow">
                            <strong>${o.no} · ${o.cust}</strong>
                            <span class="gd-unit" style="${isSel ? 'background:rgba(255,255,255,.18); color:inherit' : ''}">${o.lateDays > 0 ? `Terlambat ${o.lateDays} Hr` : o.status}</span>
                          </div>
                          <span class="gd-work-detail" style="${isSel ? 'color:inherit; opacity:.84' : ''}">${o.items}</span>
                          <span class="gd-work-meta" style="${isSel ? 'color:inherit; opacity:.75' : ''}">
                            <span>Periode: ${o.dates}</span>
                            <span>Tarif: ${formatRp(o.dailyRate)}/hr</span>
                          </span>
                        </button>
                      `;
                    }).join('')}
                  </div>
                </section>

                <section class="gd-panel gd-balance">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Kalkulator Pengembalian: ${retOrd.no} (${retOrd.cust})</h2>
                      <p>${retOrd.items}</p>
                    </div>
                    ${gdBadge(retOrd.status)}
                  </header>

                  <div style="display:grid; gap:11px; margin-bottom:13px">
                    <div style="padding:11px; border-radius:13px; border:1px solid var(--gd-line); background:var(--gd-inner)">
                      <span style="font-size:10.5px; font-weight:820; display:block; margin-bottom:7px">1. Simulasi Hari Keterlambatan (Tarif Harian: ${formatRp(retOrd.dailyRate)}/hari)</span>
                      <div style="display:flex; flex-wrap:wrap; gap:6px">
                        ${[0, 1, 2, 3].map(d => `
                          <button type="button" class="${state.returnLateDays === d ? 'gd-primary' : 'gd-secondary'}"
                            style="min-block-size:32px; padding:5px 11px; font-size:11px"
                            onclick="state.returnLateDays=${d}; renderViewport()">
                            ${d === 0 ? 'Tepat Waktu (0 Hr)' : `Terlambat ${d} Hr (+${formatRp(d * retOrd.dailyRate)})`}
                          </button>
                        `).join('')}
                      </div>
                    </div>

                    <div style="padding:11px; border-radius:13px; border:1px solid var(--gd-line); background:var(--gd-inner)">
                      <span style="font-size:10.5px; font-weight:820; display:block; margin-bottom:7px">2. Hasil Pemeriksaan Kondisi Fisik Barang</span>
                      <div style="display:flex; flex-wrap:wrap; gap:6px">
                        ${[
                          ['Baik', 0],
                          ['Rusak Ringan', 50000],
                          ['Rusak Berat / Hilang', 250000],
                        ].map(([cLbl, cFee]) => `
                          <button type="button" class="${state.returnCondType === cLbl ? 'gd-primary' : 'gd-secondary'}"
                            style="min-block-size:32px; padding:5px 11px; font-size:11px"
                            onclick="state.returnCondType='${cLbl}'; state.returnCondFee=${cFee}; renderViewport()">
                            ${state.returnCondType === cLbl ? '●' : '○'} ${cLbl} (+${formatRp(cFee)})
                          </button>
                        `).join('')}
                      </div>
                    </div>
                  </div>

                  <div class="gd-streams" style="margin-bottom:13px">
                    <div><span>Denda Terlambat (${state.returnLateDays} Hr)</span><strong>${formatRp(lateFee)}</strong></div>
                    <div><span>Biaya Kondisi (${state.returnCondType})</span><strong>${formatRp(state.returnCondFee)}</strong></div>
                    <div><span>Sisa Pelunasan Sewa 50%</span><strong>${formatRp(remaining50)}</strong></div>
                    <div><span>Total Tagihan Akhir</span><strong style="color:var(--gd-coral); font-size:13px">${formatRp(grandReturnTotal)}</strong></div>
                  </div>

                  <button type="button" class="gd-primary" style="width:100%; min-block-size:44px; font-size:12px" onclick="completeOrderReturn(${retOrd.id})">
                    Simpan Pengembalian, Catat Denda & Pulihkan Stok (+${retOrd.qty} Unit) ${GD_ICONS.arrowRight}
                  </button>
                </section>
              </div>
            </div>
          `;
        }

        // ---------------------------------------------------------------------
        // 13.9 PANDUAN DAN REKOMENDASI (GLASSY POP-UP GUIDE & TRIP RULES MANAGER)
        // ---------------------------------------------------------------------
        case '9. Panduan dan Rekomendasi':
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Pop-up Panduan Produk', icon: GD_ICONS.bookOpen, value: `${PRODUCTS.length} Panduan`, change: 'Aktif di Katalog', detail: 'terhubung ke tombol 📖 Panduan', tone: 'teal' })}
                ${gdMetric({ title: 'Halaman Detail Panduan', icon: GD_ICONS.layers, value: '4 Langkah/Alat', detail: 'lengkap dengan protokol keamanan' })}
                ${gdMetric({ title: 'Aturan Rekomendasi Trip', icon: GD_ICONS.zap, value: `${ADMIN_REKOM_RULES.length} Paket Gunung`, detail: 'saran otomatis per tujuan & durasi' })}
                ${gdMetric({ title: 'Interaksi Panduan', icon: GD_ICONS.shieldCheck, value: '100% Sinkron', detail: 'langsung tampil di POV Pelanggan' })}
              </div>

              <div class="gd-analytics-grid">
                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Konten Pop-up & Artikel Panduan Penggunaan Alat</h2>
                      <p>Klik "Preview Pop-up ↗" untuk mencoba tampilan kartu pop-up panduan seperti di Katalog</p>
                    </div>
                  </header>
                  <div style="display:grid; gap:8px">
                    ${PRODUCTS.map(p => `
                      <div class="gd-work-item" style="display:flex; flex-wrap:wrap; align-items:center; justify-content:space-between; gap:10px">
                        <div style="display:flex; align-items:center; gap:10px">
                          <img src="${p.img}" alt="${p.name}" style="width:44px; height:44px; border-radius:10px; object-fit:cover" />
                          <div>
                            <span style="font-size:10px; color:var(--gd-muted); font-weight:800">${p.serial} · ${p.name}</span>
                            <strong style="display:block; font-size:12px">${p.guideTitle}</strong>
                          </div>
                        </div>
                        <div style="display:flex; gap:6px">
                          <button type="button" class="gd-secondary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px" onclick="openEditGuideModal(${p.id})">Ubah Panduan</button>
                          <button type="button" class="gd-primary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px" onclick="openProductGuideModal(${p.id})">Preview Pop-up ↗</button>
                        </div>
                      </div>
                    `).join('')}
                  </div>
                </section>

                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Aturan Paket Rekomendasi Trip (${ADMIN_REKOM_RULES.length})</h2>
                      <p>Kombinasi saran gear otomatis berdasarkan gunung & durasi</p>
                    </div>
                    <button type="button" class="gd-primary" onclick="openAddRekomRuleModal()">+ Tambah Aturan</button>
                  </header>
                  <div style="display:grid; gap:8px">
                    ${ADMIN_REKOM_RULES.map((r) => `
                      <div class="gd-work-item">
                        <div class="gd-work-titlerow">
                          <strong>${r.title}</strong>
                          <button type="button" class="gd-secondary" style="min-block-size:24px; padding:2px 8px; font-size:10px; color:var(--gd-coral)"
                            onclick="deleteRekomRule(${r.id})">Hapus</button>
                        </div>
                        <p class="gd-work-detail" style="margin-top:4px">Saran Gear: <b style="color:var(--gd-ink)">${r.gear}</b></p>
                      </div>
                    `).join('')}
                  </div>
                </section>
              </div>
            </div>
          `;

        // ---------------------------------------------------------------------
        // 13.10 DATA PENGGUNA (GLASSY RBAC & USER MANAGEMENT)
        // ---------------------------------------------------------------------
        case '10. Data Pengguna':
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Aktor Admin', icon: GD_ICONS.userCog, value: `${ADMIN_USERS.filter(u => u.role === 'admin').length} Akun`, change: 'Full Access', detail: 'akses penuh 10 menu operasional', tone: 'teal' })}
                ${gdMetric({ title: 'Petugas Gudang', icon: GD_ICONS.box, value: `${ADMIN_USERS.filter(u => u.role === 'petugas_gudang').length} Akun`, detail: '5 menu persiapan fisik & stok' })}
                ${gdMetric({ title: 'Pemilik Usaha (Owner)', icon: GD_ICONS.circleDollarSign, value: `${ADMIN_USERS.filter(u => u.role === 'pemilik_usaha').length} Akun`, detail: 'mode Read-Only laporan PDF/Excel' })}
                ${gdMetric({ title: 'Akun Pelanggan', icon: GD_ICONS.users, value: `${ADMIN_USERS.filter(u => u.role === 'pelanggan').length} Akun`, detail: 'sewa gear, opsi size & DP 50%' })}
              </div>

              <section class="gd-panel">
                <header class="gd-panel-head">
                  <div>
                    <h2>Manajemen Akun Staf & Hak Akses Peran (users.role)</h2>
                    <p>Kelola peran pengguna, status aktif akun, atau tambahkan staf baru</p>
                  </div>
                  <button type="button" class="gd-primary" onclick="openAddUserModal()">+ Pop-up Tambah Pengguna</button>
                </header>

                <div class="gd-table-scroll">
                  <table>
                    <thead>
                      <tr>
                        <th>Nama Pengguna</th>
                        <th>Alamat Email</th>
                        <th>Peran Sistem (users.role)</th>
                        <th>Status Akun (Klik Toggle)</th>
                        <th>Aksi</th>
                      </tr>
                    </thead>
                    <tbody>
                      ${ADMIN_USERS.map((u) => `
                        <tr>
                          <td><strong>${u.name}</strong></td>
                          <td>${u.email}</td>
                          <td>
                            <select onchange="updateAdminUserRole(${u.id}, this.value)" class="gd-select" style="width:auto; padding:5px 10px">
                              ${['admin', 'petugas_gudang', 'pemilik_usaha', 'pelanggan'].map(r => `<option value="${r}" ${u.role === r ? 'selected' : ''}>${r}</option>`).join('')}
                            </select>
                          </td>
                          <td>
                            <button type="button" onclick="toggleAdminUserActive(${u.id}, ${!u.active})"
                              style="background:transparent; border:0; padding:0">
                              ${gdBadge(u.active ? 'Aktif (Klik Nonaktifkan)' : 'Nonaktif (Klik Aktifkan)')}
                            </button>
                          </td>
                          <td>
                            <button type="button" class="gd-secondary" style="min-block-size:28px; padding:3px 10px; font-size:10px; color:var(--gd-coral)"
                              onclick="deleteAdminUser(${u.id})">Hapus</button>
                          </td>
                        </tr>
                      `).join('')}
                    </tbody>
                  </table>
                </div>
              </section>
            </div>
          `;
      }
    }

    function renderAdmin() {
      const currentMeta = ADMIN_MENU_META.find(m => m.id === state.adminMenu) || ADMIN_MENU_META[0];
      const pendingCount = ADMIN_ORDERS.filter(o => o.status === 'Diajukan').length;
      const isDark = state.adminTheme === 'dark';

      return `
        <div class="gd-app" data-theme="${state.adminTheme}" style="--gd-panel-frost: 14px">
          <img class="gd-background" src="/images/editorial/hero-mountain.jpg" alt="" aria-hidden="true" />
          <div class="gd-surround">
            <!-- TOP FLOATING FROSTED PILL BAR (.gd-top) -->
            <header class="gd-top">
              <div class="gd-brand">
                <span class="gd-logo" aria-hidden="true">
                  <img src="/images/gearora-logo.png" alt="GEARORA" style="width:100%; height:100%; object-fit:cover" />
                </span>
                <div>
                  <strong>GEARORA</strong>
                  <small>Admin Workspace · Kiandra Gagah</small>
                </div>
              </div>

              <!-- Center Iridescent Orb Command Prompt Button (.gd-ask) -->
              <button type="button" class="gd-ask" aria-label="Cari menu dan laporan GEARORA" onclick="openGdSearchModal()">
                <span class="gd-orb" aria-hidden="true"></span>
                <span class="gd-prompt">${currentMeta.prompt}</span>
                ${GD_ICONS.search}
              </button>

              <!-- Right Theme Toggle, Notifications & Logout (.gd-top-actions) -->
              <div class="gd-top-actions">
                <button type="button" class="gd-icon-button"
                  title="${isDark ? 'Ubah ke Light Theme' : 'Ubah ke Dark Theme'}"
                  aria-label="Toggle tema Light/Dark"
                  onclick="state.adminTheme = (state.adminTheme === 'light' ? 'dark' : 'light'); renderViewport()">
                  ${isDark ? GD_ICONS.sun : GD_ICONS.moon}
                </button>
                <button type="button" class="gd-icon-button gd-notices"
                  title="Notifikasi Operasional"
                  aria-label="Notifikasi"
                  onclick="openGdNotificationsModal()">
                  ${GD_ICONS.bell}
                  ${!state.adminReadNotices && pendingCount > 0 ? `<i aria-hidden="true"></i>` : ''}
                </button>
                <button type="button" class="gd-icon-button"
                  title="Keluar ke Beranda"
                  aria-label="Keluar ke Beranda"
                  onclick="switchRole('guest')">
                  ${GD_ICONS.logOut}
                </button>
              </div>
            </header>

            <!-- MAIN FROSTED GLASS STAGE WITH FLOATING SIDE DOCK (.gd-stage-wrap) -->
            <div class="gd-stage-wrap">
              <!-- Left Floating Vertical Glass Dock (10 Admin Menus with Hover Tooltips) -->
              <nav class="gd-dock gd-dock-side" aria-label="Pintasan 10 Menu Admin">
                ${ADMIN_MENU_META.map(m => `
                  <button type="button" aria-label="${m.id}"
                    ${state.adminMenu === m.id ? 'aria-current="page"' : ''}
                    onclick="state.adminMenu='${m.id}'; state.adminProductFormOpen=false; renderViewport()">
                    ${m.icon}
                    <span class="gd-dock-tip" aria-hidden="true">${m.id}</span>
                  </button>
                `).join('')}
              </nav>

              <main class="gd-stage">
                <div class="gd-stage-scroll">
                  <!-- Top Interactive 10-Menu Pill Strip inside Stage so all 10 labels are always visible & clickable -->
                  <nav class="gd-menu-strip" aria-label="Daftar 10 Menu Admin GEARORA">
                    ${ADMIN_MENU_META.map(m => `
                      <button type="button"
                        ${state.adminMenu === m.id ? 'aria-current="page"' : ''}
                        onclick="state.adminMenu='${m.id}'; state.adminProductFormOpen=false; renderViewport()">
                        ${m.icon}
                        <span>${m.id}</span>
                      </button>
                    `).join('')}
                  </nav>

                  ${state.adminNotice ? `
                    <div class="gd-panel" style="margin-bottom:14px; padding:11px 15px; border-color:var(--gd-teal); background:color-mix(in srgb, var(--gd-teal) 16%, var(--gd-card)); display:flex; align-items:center; justify-content:space-between; gap:10px">
                      <strong style="font-size:12px">${state.adminNotice}</strong>
                      <button type="button" class="gd-secondary" style="min-block-size:26px; padding:2px 9px; font-size:10px" onclick="state.adminNotice=''; renderViewport()">Tutup ✕</button>
                    </div>
                  ` : ''}

                  <!-- Stage View Header (.gd-view-head) -->
                  <header class="gd-view-head">
                    <div>
                      <h1>${currentMeta.title}</h1>
                      <p>${currentMeta.desc}</p>
                    </div>
                    <div class="gd-view-actions">
                      <div class="gd-period" role="group" aria-label="Periode laporan">
                        ${['7 Hari', '30 Hari', '90 Hari'].map(p => `
                          <button type="button" aria-pressed="${state.adminPeriod === p}"
                            onclick="state.adminPeriod='${p}'; renderViewport()">${p}</button>
                        `).join('')}
                      </div>
                      <button type="button" class="gd-primary gd-export" onclick="exportAdminCsv()">
                        ${GD_ICONS.arrowDownToLine} Export CSV
                      </button>
                    </div>
                  </header>

                  <!-- Active Menu Content (.gd-content) -->
                  <div class="gd-content">
                    ${renderAdminSubView()}
                  </div>
                </div>
              </main>
            </div>

            <!-- Footer Metadata (.gd-footer) -->
            <footer class="gd-footer">
              <span>GEARORA Spatial Admin Workspace · 10 Modul Operasional Aktif</span>
              <span>Aturan Jaminan Bayar di Awal = 50% Total Sewa · Opsi Size Real-Time</span>
            </footer>
          </div>
        </div>
      `;
    }

    // =========================================================================
    // WORKING ADMIN ACTION FUNCTIONS & MODALS
    // =========================================================================
    function syncDraftSizeInputs() {
      if (!state.editingSizeOptions) return;
      state.editingSizeOptions.forEach((so, i) => {
        const lblEl = document.getElementById('fp-sz-lbl-' + i);
        const stkEl = document.getElementById('fp-sz-stk-' + i);
        if (lblEl) so.label = lblEl.value.trim() || so.label;
        if (stkEl && !Number.isNaN(Number(stkEl.value))) so.stock = Number(stkEl.value);
      });
    }

    async function saveAdminProductForm(editId, sizeLen) {
      const name = document.getElementById('fp-name').value.trim() || 'Gear Baru GEARORA';
      const brand = document.getElementById('fp-brand').value.trim().toUpperCase() || 'GEARORA';
      const category = document.getElementById('fp-cat').value;
      const rentPrice = Number(document.getElementById('fp-rent').value) || 50000;
      const buyPrice = Number(document.getElementById('fp-buy').value) || 950000;
      const specs = document.getElementById('fp-specs').value;
      const sizeOptions = [];
      for (let i = 0; i < sizeLen; i++) {
        const lbl = document.getElementById('fp-sz-lbl-' + i)?.value || 'All-Size';
        const stk = Number(document.getElementById('fp-sz-stk-' + i)?.value) || 0;
        sizeOptions.push({ label: lbl, stock: stk });
      }

      const url = editId ? `/webfiks/api/products/${editId}` : '/webfiks/api/products';
      const method = editId ? 'PUT' : 'POST';
      const res = await webfiksApi(url, method, {
        name,
        brand,
        category,
        rent_price: rentPrice,
        buy_price: buyPrice,
        specs,
        size_options: sizeOptions,
      });

      if (res && res.ok) {
        state.adminProductFormOpen = false;
        state.editingSizeOptions = null;
        renderViewport();
      }
    }

    async function confirmDeleteProduct(prodId) {
      closeModal();
      await webfiksApi(`/webfiks/api/products/${prodId}`, 'DELETE', {});
    }

    function openDeleteProductModal(prodId) {
      const p = PRODUCTS.find(x => x.id === prodId);
      if (!p) return;
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      mc.innerHTML = `
        <span class="text-xs font-semibold text-red-600">Hapus Produk</span>
        <h3 class="font-display font-extrabold text-xl text-ink mt-1">Hapus "${p.name}"?</h3>
        <p class="text-xs text-ink/70 mt-1">Produk ini tidak akan tampil lagi di katalog setelah dihapus.</p>
        <div class="mt-6 flex justify-end gap-2">
          <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas text-xs font-bold">Batal</button>
          <button onclick="confirmDeleteProduct(${prodId})" class="px-5 py-2.5 rounded-xl bg-red-600 text-white text-xs font-bold">Hapus</button>
        </div>
      `;
    }

    function openCategoryFormModal(editIdx = null) {
      const c = editIdx !== null ? CATEGORIES[editIdx] : { id: '', name: '', code: `GR-CAT//0${CATEGORIES.length + 1}`, tag: 'OUTDOOR GEAR', elev: 'ALL-TERRAIN', count: 0, desc: '', img: '/images/products/tenda/1-tenda-1.jpg' };
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      mc.innerHTML = `
        <span class="text-xs font-mono uppercase tracking-widest text-trail font-bold">POP-UP FORM SINGKAT · KATEGORI PRODUK</span>
        <h3 class="font-display font-extrabold text-xl text-ink mt-1">${editIdx !== null ? 'Ubah Kategori: ' + c.name : 'Tambah Kategori Baru'}</h3>
        <div class="mt-4 space-y-3 text-xs">
          <div><label class="font-bold block mb-1">Nama Kategori</label><input id="fc-name" type="text" value="${c.name}" placeholder="Mis. Hammock & Flysheet" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-semibold" /></div>
          <div class="grid grid-cols-2 gap-2.5">
            <div><label class="font-bold block mb-1">Kode Divisi</label><input id="fc-code" type="text" value="${c.code}" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-mono font-bold" /></div>
            <div><label class="font-bold block mb-1">Tag Seri</label><input id="fc-tag" type="text" value="${c.tag}" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-mono font-bold" /></div>
          </div>
          <div><label class="font-bold block mb-1">Deskripsi Singkat</label><input id="fc-desc" type="text" value="${c.desc}" placeholder="Deskripsi divisi perlengkapan..." class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line" /></div>
        </div>
        <div class="mt-6 flex justify-end gap-2">
          <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas text-xs font-bold">Batal</button>
          <button onclick="saveCategoryModal(${editIdx})" class="px-5 py-2.5 rounded-xl bg-forest text-amber-300 font-mono text-xs font-bold">Simpan Kategori</button>
        </div>
      `;
    }

    async function saveCategoryModal(editIdx) {
      const name = document.getElementById('fc-name').value.trim() || 'Kategori Baru';
      const code = document.getElementById('fc-code').value.trim() || 'GR-CAT//NEW';
      const tag = document.getElementById('fc-tag').value.trim() || 'EXPEDITION';
      const desc = document.getElementById('fc-desc').value.trim() || 'Perlengkapan ekspedisi outdoor terkurasi.';
      closeModal();

      if (editIdx !== null && CATEGORIES[editIdx] && CATEGORIES[editIdx].dbId) {
        await webfiksApi(`/webfiks/api/categories/${CATEGORIES[editIdx].dbId}`, 'PUT', { name, code, tag, desc });
      } else {
        await webfiksApi('/webfiks/api/categories', 'POST', { name, code, tag, desc });
      }
    }

    async function deleteCategoryItem(idx) {
      const c = CATEGORIES[idx];
      if (!c) return;
      if (c.dbId) {
        await webfiksApi(`/webfiks/api/categories/${c.dbId}`, 'DELETE', {});
      } else {
        CATEGORIES.splice(idx, 1);
        showAdminToast(`✓ Kategori "${c.name}" telah dihapus.`);
      }
    }

    function openStockUpdateModal(prodId) {
      const p = PRODUCTS.find(x => x.id === prodId) || PRODUCTS[0];
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      mc.innerHTML = `
        <span class="text-xs font-mono uppercase tracking-widest text-trail font-bold">POP-UP UPDATE STOK_BARANG · BAGIAN 13.4</span>
        <h3 class="font-display font-extrabold text-xl text-ink mt-1">Perbarui Stok per Size & Kondisi: ${p.name}</h3>
        <div class="mt-4 space-y-3 text-xs">
          <div>
            <label class="font-bold block mb-1">Kondisi Fisik Unit</label>
            <select id="fs-cond" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-semibold">
              <option value="${p.condition}">${p.condition}</option>
              <option value="Baik · Lulus Inspeksi Lengkap">Baik · Lulus Inspeksi Lengkap</option>
              <option value="Perlu Servis Ringan (1 Unit Dikunci)">Perlu Servis Ringan (1 Unit Dikunci)</option>
            </select>
          </div>
          <div class="grid grid-cols-3 gap-2">
            ${(p.sizeOptions || []).map((so, i) => `
              <div class="p-3 rounded-xl bg-canvas border border-sand-line">
                <span class="font-mono font-bold block">Size ${so.label}</span>
                <input id="fs-stk-${i}" type="number" value="${so.stock}" class="mt-1 w-full px-2.5 py-1.5 rounded-lg bg-white border border-sand-line font-bold" />
              </div>
            `).join('')}
          </div>
        </div>
        <div class="mt-6 flex justify-end gap-2">
          <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas text-xs font-bold">Batal</button>
          <button onclick="saveStockUpdateModal(${p.id})" class="px-5 py-2.5 rounded-xl bg-forest text-amber-300 font-mono text-xs font-bold">Simpan Perubahan</button>
        </div>
      `;
    }

    async function saveStockUpdateModal(prodId) {
      const p = PRODUCTS.find(x => x.id === prodId);
      if (!p) return;
      const condition = document.getElementById('fs-cond').value;
      const stocks = (p.sizeOptions || []).map((so, i) => {
        const val = Number(document.getElementById('fs-stk-' + i)?.value);
        return Number.isNaN(val) ? so.stock : val;
      });
      closeModal();
      await webfiksApi(`/webfiks/api/products/${prodId}/stock`, 'PUT', { condition, stocks });
    }

    function openEditGuideModal(prodId) {
      const p = PRODUCTS.find(x => x.id === prodId) || PRODUCTS[0];
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      mc.innerHTML = `
        <span class="text-xs font-mono uppercase tracking-widest text-trail font-bold">POP-UP UBAH PANDUAN ALAT · BAGIAN 13.9</span>
        <h3 class="font-display font-extrabold text-xl text-ink mt-1">Ubah Panduan: ${p.name}</h3>
        <div class="mt-4 space-y-3 text-xs">
          <div><label class="font-bold block mb-1">Judul Panduan Pop-up & Artikel</label><input id="fg-title" type="text" value="${p.guideTitle}" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-semibold" /></div>
          <div class="space-y-2">
            <label class="font-bold block">Langkah-Langkah Penggunaan (${(p.guideSteps || []).length} Langkah)</label>
            ${(p.guideSteps || []).map((gs, i) => `
              <div class="p-2.5 rounded-xl bg-canvas border border-sand-line space-y-1">
                <input id="fg-st-title-${i}" type="text" value="${gs.step}" class="w-full font-mono font-bold text-forest bg-transparent focus:outline-none" />
                <input id="fg-st-desc-${i}" type="text" value="${gs.desc}" class="w-full text-ink bg-white px-2.5 py-1.5 rounded-lg border border-sand-line" />
              </div>
            `).join('')}
          </div>
          <div><label class="font-bold block mb-1">Catatan Perawatan & Keamanan Deposit</label><input id="fg-warn" type="text" value="${p.guideWarning}" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line" /></div>
        </div>
        <div class="mt-6 flex justify-end gap-2">
          <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas text-xs font-bold">Batal</button>
          <button onclick="saveEditGuideModal(${p.id})" class="px-5 py-2.5 rounded-xl bg-forest text-amber-300 font-mono text-xs font-bold">Simpan Panduan</button>
        </div>
      `;
    }

    async function saveEditGuideModal(prodId) {
      const p = PRODUCTS.find(x => x.id === prodId);
      if (!p) return;
      const guideTitle = document.getElementById('fg-title')?.value || p.guideTitle;
      const guideWarning = document.getElementById('fg-warn')?.value || p.guideWarning;
      const guideSteps = (p.guideSteps || []).map((gs, i) => ({
        step: document.getElementById('fg-st-title-' + i)?.value || gs.step,
        desc: document.getElementById('fg-st-desc-' + i)?.value || gs.desc,
      }));
      closeModal();
      await webfiksApi(`/webfiks/api/products/${prodId}/guide`, 'PUT', {
        guide_title: guideTitle,
        guide_warning: guideWarning,
        guide_steps: guideSteps,
      });
    }

    async function saveAddRekomRule() {
      const title = document.getElementById('fr-title')?.value || 'GUNUNG SINDORO · 2H1M';
      const gear = document.getElementById('fr-gear')?.value || '1x Eiger Stormhaven (4P)';
      closeModal();
      await webfiksApi('/webfiks/api/recommendations', 'POST', { title, gear });
    }

    async function deleteRekomRule(ruleId) {
      await webfiksApi(`/webfiks/api/recommendations/${ruleId}`, 'DELETE', {});
    }

    function openAddRekomRuleModal() {
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      mc.innerHTML = `
        <span class="text-xs font-mono uppercase tracking-widest text-trail font-bold">POP-UP TAMBAH ATURAN REKOMENDASI · BAGIAN 13.9</span>
        <h3 class="font-display font-extrabold text-xl text-ink mt-1">Tambah Paket Rekomendasi Tujuan Baru</h3>
        <div class="mt-4 space-y-3 text-xs">
          <div><label class="font-bold block mb-1">Tujuan Gunung · Durasi · Jumlah Orang</label><input id="fr-title" type="text" value="GUNUNG SINDORO (3.153 MDPL) · 2H1M · 4 ORANG" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-mono font-bold" /></div>
          <div><label class="font-bold block mb-1">Paket Barang yang Disarankan</label><input id="fr-gear" type="text" value="1x Eiger Stormhaven (4P), 4x Osprey Atmos AG (65L), 4x Arc'teryx Beta AR" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line" /></div>
        </div>
        <div class="mt-6 flex justify-end gap-2">
          <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas text-xs font-bold">Batal</button>
          <button onclick="saveAddRekomRule()" class="px-5 py-2.5 rounded-xl bg-forest text-amber-300 font-mono text-xs font-bold">Simpan Aturan</button>
        </div>
      `;
    }

    async function saveAddUserModal() {
      const name = document.getElementById('fu-name')?.value || 'Staf Baru';
      const email = document.getElementById('fu-email')?.value || '';
      const role = document.getElementById('fu-role')?.value || 'pelanggan';
      closeModal();
      await webfiksApi('/webfiks/api/users', 'POST', { name, email, role });
    }

    async function updateAdminUserRole(userId, role) {
      await webfiksApi(`/webfiks/api/users/${userId}`, 'PATCH', { role });
    }

    async function toggleAdminUserActive(userId, active) {
      await webfiksApi(`/webfiks/api/users/${userId}`, 'PATCH', { active });
    }

    async function deleteAdminUser(userId) {
      await webfiksApi(`/webfiks/api/users/${userId}`, 'DELETE', {});
    }

    function openAddUserModal() {
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      mc.innerHTML = `
        <span class="text-xs font-mono uppercase tracking-widest text-trail font-bold">POP-UP TAMBAH PENGGUNA · BAGIAN 13.10</span>
        <h3 class="font-display font-extrabold text-xl text-ink mt-1">Tambah Akun Staf / Pengguna Baru</h3>
        <div class="mt-4 space-y-3 text-xs">
          <div><label class="font-bold block mb-1">Nama Lengkap</label><input id="fu-name" type="text" placeholder="Mis. Dimas Saputra" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-semibold" /></div>
          <div><label class="font-bold block mb-1">Email</label><input id="fu-email" type="email" placeholder="dimas.gudang@gearora.id" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line" /></div>
          <div>
            <label class="font-bold block mb-1">Pilih Peran (users.role)</label>
            <select id="fu-role" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-mono font-bold">
              <option value="petugas_gudang">petugas_gudang</option>
              <option value="admin">admin</option>
              <option value="pemilik_usaha">pemilik_usaha</option>
              <option value="pelanggan">pelanggan</option>
            </select>
          </div>
        </div>
        <div class="mt-6 flex justify-end gap-2">
          <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas text-xs font-bold">Batal</button>
          <button onclick="saveAddUserModal()" class="px-5 py-2.5 rounded-xl bg-forest text-amber-300 font-mono text-xs font-bold">Simpan Pengguna</button>
        </div>
      `;
    }

    function openAdminModal(title, desc) {
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden');
      bd.classList.add('flex');
      mc.innerHTML = `
        <span class="text-xs font-mono uppercase tracking-widest text-trail font-bold">POP-UP FORM SINGKAT · OPERASIONAL</span>
        <h3 class="font-display font-extrabold text-xl text-ink mt-1">${title}</h3>
        <p class="text-xs text-ink/70 mt-1">${desc}</p>
        <div class="mt-4 space-y-3 text-xs">
          <input id="generic-modal-note" type="text" value="Data Terverifikasi · Kondisi Baik" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-semibold" />
        </div>
        <div class="mt-6 flex justify-end gap-2">
          <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas text-xs font-bold">Batal</button>
          <button onclick="closeModal(); showAdminToast('✓ ' + '${title.replace(/'/g, '')}' + ' berhasil disimpan.')" class="px-5 py-2.5 rounded-xl bg-forest text-white text-xs font-bold">Simpan Perubahan</button>
        </div>
      `;
    }

    function syncPayModalAmount() {
      const ordId = Number(document.getElementById('fpm-order')?.value);
      const ord = ADMIN_ORDERS.find(o => o.id === ordId) || ADMIN_ORDERS[0];
      const type = document.getElementById('fpm-type')?.value || '';
      const amtEl = document.getElementById('fpm-amount');
      if (!amtEl || !ord) return;
      if (type.includes('Jaminan') || type.includes('Pelunasan')) {
        amtEl.value = ord.dp50;
      } else {
        amtEl.value = Math.max(50000, (ord.lateDays || 1) * ord.dailyRate);
      }
    }

    function openAdminPayModal() {
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden');
      bd.classList.add('flex');
      const firstOrd = ADMIN_ORDERS[0];
      mc.innerHTML = `
        <span class="text-xs font-mono uppercase tracking-widest text-trail font-bold">POP-UP FORM SINGKAT · BAGIAN 13.7</span>
        <h3 class="font-display font-extrabold text-xl text-ink mt-1">Catat Pembayaran Baru</h3>
        <div class="mt-4 space-y-3 text-xs">
          <div>
            <label class="font-semibold block mb-1">Pilih Pesanan</label>
            <select id="fpm-order" onchange="syncPayModalAmount()" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-semibold">
              ${ADMIN_ORDERS.map(o => `<option value="${o.id}">${o.no} · ${o.cust} (Total: ${formatRp(o.total)} · DP 50%: ${formatRp(o.dp50)})</option>`).join('')}
            </select>
          </div>
          <div>
            <label class="font-semibold block mb-1">Jenis Pembayaran</label>
            <select id="fpm-type" onchange="syncPayModalAmount()" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-semibold">
              <option value="Jaminan Awal (50%)">Jaminan Awal (50% Setengah Total Sewa)</option>
              <option value="Pelunasan Sisa (50%)">Pelunasan Sisa Sewa (50%)</option>
              <option value="Denda Keterlambatan">Denda Keterlambatan / Kerusakan</option>
            </select>
          </div>
          <div class="grid grid-cols-2 gap-2.5">
            <div>
              <label class="font-semibold block mb-1">Metode Pembayaran</label>
              <select id="fpm-method" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-semibold">
                <option value="QRIS">QRIS</option>
                <option value="Transfer BCA">Transfer BCA</option>
                <option value="Tunai di Basecamp">Tunai di Basecamp</option>
              </select>
            </div>
            <div>
              <label class="font-semibold block mb-1">Nominal Bayar (Rp · Otomatis 50%)</label>
              <input id="fpm-amount" type="number" value="${firstOrd ? firstOrd.dp50 : 500000}" class="w-full px-3.5 py-2.5 rounded-xl bg-canvas border border-sand-line font-bold" />
            </div>
          </div>
        </div>
        <div class="mt-6 flex justify-end gap-2">
          <button onclick="closeModal()" class="px-4 py-2.5 rounded-xl bg-canvas text-xs font-bold">Tutup</button>
          <button onclick="saveAdminPaymentRecord()" class="px-5 py-2.5 rounded-xl bg-forest text-amber-300 font-mono text-xs font-bold">Simpan Status Lunas</button>
        </div>
      `;
    }

    async function saveAdminPaymentRecord() {
      const ordId = Number(document.getElementById('fpm-order').value);
      const ord = ADMIN_ORDERS.find(o => o.id === ordId) || ADMIN_ORDERS[0];
      const type = document.getElementById('fpm-type').value;
      const method = document.getElementById('fpm-method').value;
      const amount = Number(document.getElementById('fpm-amount').value) || (ord ? ord.dp50 : 50000);
      closeModal();
      await webfiksApi('/webfiks/api/payments', 'POST', {
        order_id: ord ? ord.id : ordId,
        type,
        method,
        amount,
      });
    }

    // =========================================================================
    // BAGIAN 14: POV PETUGAS GUDANG (GLASSY DASHBOARD SPATIAL WORKSPACE — 5 MENU)
    // =========================================================================
    Object.assign(state, {
      gudangSelectedPrepOrderId: 1,
      gudangPrepChecks: { 0: true, 1: true, 2: true, 3: true },
      gudangSelectedReturnOrderId: 3,
      gudangReturnCond: 'Baik & Lengkap',
      gudangReturnNote: 'Seluruh unit kembali lengkap, pasak duralumin & buckle utuh, lulus sanitasi uap.',
      gudangSearch: '',
      ownerSearch: '',
      ownerTxFilter: 'Semua Transaksi',
    });

    const GUDANG_MENU_META = [
      { id: 'Dashboard', title: 'Logistics Command Center', icon: GD_ICONS.layoutDashboard, desc: 'Ringkasan antrean persiapan fisik, kesiapan rak gudang, dan jadwal pengembalian hari ini.', prompt: 'Tampilkan pesanan yang perlu disiapkan di rak gudang.' },
      { id: 'Daftar Pesanan', title: 'Antrean Pesanan Gudang', icon: GD_ICONS.shoppingBag, desc: 'Papan operasional 4-lane untuk pesanan terkonfirmasi, siap diambil di rak, sedang disewa, dan kembali.', prompt: 'Pesanan mana yang siap diserahkan ke pelanggan?' },
      { id: 'Persiapan Barang', title: 'Checklist Persiapan Fisik', icon: GD_ICONS.listChecks, desc: 'Inspeksi komponen fisik (pasak, frame, flysheet, buckle) sebelum barang ditandai Siap Diambil / Disewa.', prompt: 'Buka checklist persiapan fisik pesanan terkonfirmasi.' },
      { id: 'Data Stok', title: 'Matriks Stok & Kondisi Rak', icon: GD_ICONS.box, desc: 'Pantau jumlah unit tersedia per opsi size di rak basecamp dan catat perubahan kondisi ke stok_barang.', prompt: 'Periksa ketersediaan stok per size & kondisi fisik rak.' },
      { id: 'Pengembalian Barang', title: 'Inspeksi Fisik Pengembalian', icon: GD_ICONS.clock3, desc: 'Periksa kelengkapan dan kondisi fisik barang yang dikembalikan pelanggan serta pulihkan stok otomatis.', prompt: 'Catat hasil pemeriksaan fisik barang yang baru kembali.' },
    ];

    const OWNER_MENU_META = [
      { id: 'Dashboard', title: 'Executive Command Center', icon: GD_ICONS.layoutDashboard, desc: 'Ringkasan eksekutif pendapatan sewa, penjualan retail, jaminan 50%, dan produk terlaris (Mode Read-Only).', prompt: 'Tampilkan ringkasan pendapatan eksekutif & produk terlaris.' },
      { id: 'Laporan Penyewaan', title: 'Laporan Penyewaan & Jaminan 50%', icon: GD_ICONS.clock3, desc: 'Rekapitulasi transaksi sewa perlengkapan, jaminan awal 50%, dan denda keterlambatan (Read-Only · Cetak PDF/Excel).', prompt: 'Unduh laporan penyewaan & jaminan 50% periode ini.' },
      { id: 'Laporan Penjualan', title: 'Laporan Penjualan Retail', icon: GD_ICONS.shoppingBag, desc: 'Rekapitulasi penjualan unit baru perlengkapan ekspedisi per nota dan opsi size (Read-Only · Cetak PDF/Excel).', prompt: 'Lihat rekapitulasi penjualan unit baru periode ini.' },
      { id: 'Data Stok', title: 'Aset Stok & Kondisi (Read-Only)', icon: GD_ICONS.shieldCheck, desc: 'Monitoring ketersediaan aset fisik per opsi size dan status kelayakan unit tanpa tombol ubah/hapus.', prompt: 'Pantau kesehatan aset inventaris gudang secara read-only.' },
      { id: 'Riwayat Transaksi', title: 'Buku Besar Riwayat Transaksi', icon: GD_ICONS.circleDollarSign, desc: 'Gabungan seluruh arus kas masuk dari sewa gear, jaminan 50%, pelunasan, dan penjualan unit baru.', prompt: 'Cari riwayat transaksi sewa dan penjualan retail.' },
    ];

    const OWNER_SALES_DATA = [
      { no: '#SL-2026-0019', date: '25 Nov 2026', buyer: 'Salman', item: '1x Eiger Stormhaven (Size 4P)', brand: 'EIGER', qty: 1, total: 1250000, method: 'Transfer BCA', status: 'Lunas' },
      { no: '#SL-2026-0018', date: '20 Nov 2026', buyer: 'Bima Sakti', item: '1x Salomon Quest 4 GTX (Size 42)', brand: 'SALOMON', qty: 1, total: 1120000, method: 'QRIS Instant', status: 'Lunas' },
      { no: '#SL-2026-0017', date: '15 Nov 2026', buyer: 'Heikmatiar Rabbaniy', item: "2x Arc'teryx Beta AR (Size L)", brand: "ARC'TERYX", qty: 2, total: 2900000, method: 'Transfer BCA', status: 'Lunas' },
      { no: '#SL-2026-0016', date: '09 Nov 2026', buyer: 'Raka Pratama', item: '1x Osprey Atmos AG (Size 65L) + 1x Naturehike Polar', brand: 'OSPREY', qty: 2, total: 1580000, method: 'QRIS Instant', status: 'Lunas' },
    ];

    function openGudangSearchModal() {
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      mc.innerHTML = `
        <div class="flex items-center justify-between pb-3 border-b border-sand-line">
          <div>
            <span class="text-[10px] font-mono uppercase tracking-widest text-trail font-bold">GUDANG COMMAND PALETTE</span>
            <h3 class="font-display font-extrabold text-xl text-ink">Pilih Modul Operasional Petugas Gudang (5 Menu)</h3>
          </div>
          <button onclick="closeModal()" class="w-9 h-9 rounded-full bg-canvas border border-sand-line font-bold">✕</button>
        </div>
        <div class="mt-3 space-y-2">
          ${GUDANG_MENU_META.map(m => `
            <button type="button"
              onclick="state.gudangMenu='${m.id}'; closeModal(); renderViewport()"
              class="w-full text-left p-3.5 rounded-2xl bg-canvas hover:bg-forest hover:text-white border border-sand-line transition flex items-center justify-between gap-3">
              <div class="flex items-center gap-3">
                <span class="w-8 h-8 rounded-xl bg-white text-ink grid place-items-center shrink-0">${m.icon}</span>
                <div>
                  <strong class="text-xs font-extrabold block">${m.id} · ${m.title}</strong>
                  <small class="text-[11px] opacity-75 block">${m.desc}</small>
                </div>
              </div>
              <span class="font-mono text-xs font-bold">→</span>
            </button>
          `).join('')}
        </div>
      `;
    }

    function openOwnerSearchModal() {
      const bd = document.getElementById('modal-backdrop');
      const mc = document.getElementById('modal-content');
      bd.classList.remove('hidden'); bd.classList.add('flex');
      mc.innerHTML = `
        <div class="flex items-center justify-between pb-3 border-b border-sand-line">
          <div>
            <span class="text-[10px] font-mono uppercase tracking-widest text-trail font-bold">EXECUTIVE OWNER COMMAND PALETTE</span>
            <h3 class="font-display font-extrabold text-xl text-ink">Pilih Modul Laporan Pemilik Usaha (Read-Only)</h3>
          </div>
          <button onclick="closeModal()" class="w-9 h-9 rounded-full bg-canvas border border-sand-line font-bold">✕</button>
        </div>
        <div class="mt-3 space-y-2">
          ${OWNER_MENU_META.map(m => `
            <button type="button"
              onclick="state.ownerMenu='${m.id}'; closeModal(); renderViewport()"
              class="w-full text-left p-3.5 rounded-2xl bg-canvas hover:bg-forest hover:text-white border border-sand-line transition flex items-center justify-between gap-3">
              <div class="flex items-center gap-3">
                <span class="w-8 h-8 rounded-xl bg-white text-ink grid place-items-center shrink-0">${m.icon}</span>
                <div>
                  <strong class="text-xs font-extrabold block">${m.id} · ${m.title}</strong>
                  <small class="text-[11px] opacity-75 block">${m.desc}</small>
                </div>
              </div>
              <span class="font-mono text-xs font-bold">→</span>
            </button>
          `).join('')}
        </div>
      `;
    }

    function exportGudangCsv() {
      const filename = `gearora-gudang-${state.gudangMenu.toLowerCase().replace(/\s+/g, '-')}.csv`;
      const rows = [
        ['No. Pesanan', 'Pelanggan', 'Periode Sewa', 'Perlengkapan & Size', 'Status Operasional'],
        ...ADMIN_ORDERS.map(o => [o.no, o.cust, o.dates, o.items, o.status])
      ];
      const csv = rows.map(r => r.map(c => `"${String(c).replace(/"/g, '""')}"`).join(',')).join('\r\n');
      const url = URL.createObjectURL(new Blob([csv], { type: 'text/csv;charset=utf-8' }));
      const a = document.createElement('a');
      a.href = url;
      a.download = filename;
      a.click();
      setTimeout(() => URL.revokeObjectURL(url), 100);
      showAdminToast(`✓ Manifest logistik gudang "${filename}" berhasil diunduh.`);
    }

    function exportOwnerCsv(type = 'all') {
      let filename = `gearora-owner-${state.ownerMenu.toLowerCase().replace(/\s+/g, '-')}.csv`;
      let rows = [];
      if (type === 'sales' || state.ownerMenu === 'Laporan Penjualan') {
        filename = 'gearora-owner-laporan-penjualan.csv';
        rows = [
          ['No. Nota', 'Tanggal', 'Pembeli', 'Produk & Size Dibeli', 'Total Penjualan (Rp)', 'Metode', 'Status'],
          ...OWNER_SALES_DATA.map(s => [s.no, s.date, s.buyer, s.item, s.total, s.method, s.status])
        ];
      } else if (type === 'rental' || state.ownerMenu === 'Laporan Penyewaan') {
        filename = 'gearora-owner-laporan-penyewaan-dp50.csv';
        rows = [
          ['No. Sewa', 'Periode', 'Penyewa', 'Barang & Size', 'Total Sewa (Rp)', 'Jaminan Awal 50% (Rp)', 'Denda (Rp)', 'Status'],
          ...ADMIN_ORDERS.map(o => [o.no, o.dates, o.cust, o.items, o.total, o.dp50, o.lateDays * o.dailyRate, o.status])
        ];
      } else {
        rows = [
          ['Serial', 'Brand', 'Produk', 'Kategori', 'Opsi Size & Stok', 'Kondisi Fisik'],
          ...PRODUCTS.map(p => [p.serial, p.brand, p.name, p.category, p.size, p.condition])
        ];
      }
      const csv = rows.map(r => r.map(c => `"${String(c).replace(/"/g, '""')}"`).join(',')).join('\r\n');
      const url = URL.createObjectURL(new Blob([csv], { type: 'text/csv;charset=utf-8' }));
      const a = document.createElement('a');
      a.href = url;
      a.download = filename;
      a.click();
      setTimeout(() => URL.revokeObjectURL(url), 100);
      showAdminToast(`✓ File Laporan Eksekutif "${filename}" berhasil diunduh.`);
    }

    async function completeGudangReturnInspection(orderId) {
      const ord = ADMIN_ORDERS.find(o => o.id === orderId) || ADMIN_ORDERS[0];
      if (!ord) return;
      const noteEl = document.getElementById('gd-gudang-ret-note');
      if (noteEl) state.gudangReturnNote = noteEl.value;
      await webfiksApi(`/webfiks/api/orders/${ord.id}/return`, 'POST', {
        stage: 'gudang',
        cond_type: state.gudangReturnCond || 'Baik & Lengkap',
        note: state.gudangReturnNote || '',
      });
    }

    function renderGudangSubView() {
      const totalProductsCount = PRODUCTS.reduce((acc, p) => acc + (p.sizeOptions ? p.sizeOptions.reduce((s, o) => s + Number(o.stock), 0) : p.stock), 0);
      const toPrepareOrders = ADMIN_ORDERS.filter(o => ['Dikonfirmasi', 'Diajukan'].includes(o.status));
      const readyPickupOrders = ADMIN_ORDERS.filter(o => o.status === 'Disiapkan');
      const activeRentals = ADMIN_ORDERS.filter(o => o.status === 'Disewa');
      const returnedOrders = ADMIN_ORDERS.filter(o => ['Dikembalikan', 'Selesai'].includes(o.status));

      switch (state.gudangMenu) {
        // ---------------------------------------------------------------------
        // 14.2 DAFTAR PESANAN GUDANG (4-LANE LOGISTICS KANBAN WORK BOARD)
        // ---------------------------------------------------------------------
        case 'Daftar Pesanan': {
          const laneDefs = [
            { id: 'Perlu Disiapkan', statuses: ['Dikonfirmasi', 'Diajukan'], tone: 'coral', icon: GD_ICONS.listChecks },
            { id: 'Siap Diambil di Rak', statuses: ['Disiapkan'], tone: 'ochre', icon: GD_ICONS.box },
            { id: 'Sedang Disewa', statuses: ['Disewa'], tone: 'teal', icon: GD_ICONS.zap },
            { id: 'Dikembalikan / Selesai', statuses: ['Dikembalikan', 'Selesai'], tone: 'ink', icon: GD_ICONS.shieldCheck },
          ];
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Perlu Disiapkan Fisik', icon: GD_ICONS.listChecks, value: `${toPrepareOrders.length} Pesanan`, change: 'DP 50% Lunas', detail: 'klik untuk buka checklist', tone: 'coral', onClick: "state.gudangMenu='Persiapan Barang'; renderViewport()" })}
                ${gdMetric({ title: 'Siap Diambil di Rak', icon: GD_ICONS.box, value: `${readyPickupOrders.length} Pesanan`, change: 'Rak A-02', detail: 'siap diserahkan ke pelanggan', tone: 'teal' })}
                ${gdMetric({ title: 'Sedang Di Lapangan', icon: GD_ICONS.zap, value: `${activeRentals.length} Pesanan`, detail: 'menunggu jadwal kembali', onClick: "state.gudangMenu='Pengembalian Barang'; renderViewport()" })}
                ${gdMetric({ title: 'Selesai Diinspeksi', icon: GD_ICONS.shieldCheck, value: `${returnedOrders.length} Pesanan`, detail: 'stok telah kembali ke rak' })}
              </div>

              <section class="gd-panel gd-board">
                <header class="gd-panel-head">
                  <div>
                    <h2>Papan Tugas Logistik & Penanganan Fisik Gudang</h2>
                    <p>Klik tombol pada kartu pesanan untuk memulai checklist persiapan atau menyerahkan barang ke penyewa</p>
                  </div>
                </header>

                <div class="gd-lanes">
                  ${laneDefs.map(lane => {
                    const items = ADMIN_ORDERS.filter(o => lane.statuses.includes(o.status));
                    return `
                      <section class="gd-lane" aria-label="${lane.id}">
                        <header>
                          <i data-tone="${lane.tone}" aria-hidden="true">${lane.icon}</i>
                          <h3>${lane.id}</h3>
                          <span>${items.length}</span>
                        </header>
                        ${items.map(o => `
                          <div class="gd-work-item">
                            <div class="gd-work-titlerow">
                              <strong>${o.no} · ${o.cust}</strong>
                              ${gdBadge(o.status)}
                            </div>
                            <span class="gd-work-detail">${o.items}</span>
                            <div class="gd-work-meta">
                              <span>Jadwal: ${o.dates}</span>
                              <span>${o.payStatus}</span>
                            </div>
                            <div style="display:flex; flex-wrap:wrap; gap:5px; margin-top:7px; padding-top:7px; border-top:1px solid var(--gd-line)">
                              ${['Diajukan', 'Dikonfirmasi'].includes(o.status) ? `
                                <button type="button" class="gd-primary" style="width:100%; min-block-size:30px; font-size:10.5px"
                                  onclick="state.gudangSelectedPrepOrderId=${o.id}; state.gudangMenu='Persiapan Barang'; renderViewport()">
                                  Mulai Checklist Persiapan →
                                </button>
                              ` : o.status === 'Disiapkan' ? `
                                <button type="button" class="gd-primary" style="width:100%; min-block-size:30px; font-size:10.5px"
                                  onclick="advanceOrderStatus(${o.id}, 'Disewa')">
                                  Serahkan ke Pelanggan (→ Disewa)
                                </button>
                              ` : o.status === 'Disewa' ? `
                                <button type="button" class="gd-secondary" style="width:100%; min-block-size:30px; font-size:10.5px"
                                  onclick="state.gudangSelectedReturnOrderId=${o.id}; state.gudangMenu='Pengembalian Barang'; renderViewport()">
                                  Inspeksi Barang Kembali →
                                </button>
                              ` : `<span style="font-size:10px; color:var(--gd-muted)">✓ Penanganan Fisik Selesai</span>`}
                            </div>
                          </div>
                        `).join('')}
                        ${items.length === 0 ? `<p class="gd-empty">Tidak ada pesanan di kolom ini.</p>` : ''}
                      </section>
                    `;
                  }).join('')}
                </div>
              </section>
            </div>
          `;
        }

        // ---------------------------------------------------------------------
        // 14.3 PERSIAPAN BARANG (INTERACTIVE PACKING & COMPONENT CHECKLIST)
        // ---------------------------------------------------------------------
        case 'Persiapan Barang': {
          const prepOrd = ADMIN_ORDERS.find(o => o.id === state.gudangSelectedPrepOrderId) || ADMIN_ORDERS[0];
          const checklistItems = [
            { title: `Unit Utama: ${prepOrd.items}`, sub: 'Pastikan ukuran (size) dan jumlah unit sesuai manifest pesanan' },
            { title: 'Kelengkapan Komponen & Pasak / Frame', sub: '14 pcs pasak duralumin, batang frame alloy, tali badai (guyline), & buckle utuh' },
            { title: 'Uji Fungsi Waterproof & Ritsleting', sub: 'Seam-seal rapat, ritsleting utama & ventilasi pit-zip berjalan lancar' },
            { title: 'Sanitasi Uap & Kemas Stuff-Sack Rak A-02', sub: 'Unit telah disterilisasi, kering 100%, dan ditempel label kode pesanan' },
          ];
          const checkedCount = [0, 1, 2, 3].filter(i => state.gudangPrepChecks[i]).length;

          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Pesanan Sedang Disiapkan', icon: GD_ICONS.listChecks, value: prepOrd.no, change: prepOrd.status, detail: prepOrd.cust, tone: 'teal' })}
                ${gdMetric({ title: 'Progress Checklist Fisik', icon: GD_ICONS.shieldCheck, value: `${checkedCount} / 4 Item`, change: `${checkedCount * 25}%`, detail: 'komponen lulus inspeksi' })}
                ${gdMetric({ title: 'Status Jaminan Awal 50%', icon: GD_ICONS.circleDollarSign, value: formatRp(prepOrd.dp50), detail: prepOrd.payStatus })}
                ${gdMetric({ title: 'Jadwal Pengambilan', icon: GD_ICONS.clock3, value: prepOrd.dates.split('–')[0].trim(), detail: `Durasi sewa ${prepOrd.days} hari` })}
              </div>

              <div class="gd-analytics-grid" style="grid-template-columns: minmax(0, 1fr) minmax(0, 1.55fr)">
                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Pilih Pesanan untuk Disiapkan</h2>
                      <p>Klik pesanan di bawah untuk memuat daftar komponennya</p>
                    </div>
                  </header>
                  <div style="display:grid; gap:7px">
                    ${ADMIN_ORDERS.map(o => {
                      const isSel = o.id === prepOrd.id;
                      return `
                        <button type="button" class="gd-work-item"
                          style="${isSel ? 'background:var(--gd-primary); color:var(--gd-primary-ink); border-color:var(--gd-primary)' : ''}"
                          onclick="state.gudangSelectedPrepOrderId=${o.id}; renderViewport()">
                          <div class="gd-work-titlerow">
                            <strong>${o.no} · ${o.cust}</strong>
                            <span class="gd-unit" style="${isSel ? 'background:rgba(255,255,255,.18); color:inherit' : ''}">${o.status}</span>
                          </div>
                          <span class="gd-work-detail" style="${isSel ? 'color:inherit; opacity:.84' : ''}">${o.items}</span>
                        </button>
                      `;
                    }).join('')}
                  </div>
                </section>

                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Checklist Persiapan Fisik: ${prepOrd.no} (${prepOrd.cust})</h2>
                      <p>Klik baris komponen untuk menandai lulus pemeriksaan fisik gudang</p>
                    </div>
                    ${gdBadge(prepOrd.status)}
                  </header>

                  <div style="display:grid; gap:8px; margin-bottom:16px">
                    ${checklistItems.map((ci, idx) => {
                      const isChk = !!state.gudangPrepChecks[idx];
                      return `
                        <button type="button" class="gd-work-item"
                          onclick="state.gudangPrepChecks[${idx}] = !state.gudangPrepChecks[${idx}]; renderViewport()"
                          style="display:flex; align-items:center; justify-content:space-between; gap:12px">
                          <div style="display:flex; align-items:flex-start; gap:10px">
                            <span class="gd-metric-icon" style="background:${isChk ? 'var(--gd-teal)' : 'var(--gd-inner)'}; color:${isChk ? '#fff' : 'inherit'}">
                              ${isChk ? '✓' : (idx + 1)}
                            </span>
                            <div>
                              <strong style="font-size:12.5px; display:block">${ci.title}</strong>
                              <span class="gd-work-detail">${ci.sub}</span>
                            </div>
                          </div>
                          ${gdBadge(isChk ? 'Baik · Lulus' : 'Belum Dicek')}
                        </button>
                      `;
                    }).join('')}
                  </div>

                  <div style="display:grid; grid-template-columns: repeat(auto-fit, minmax(210px, 1fr)); gap:9px">
                    <button type="button" class="gd-secondary" style="min-block-size:44px; font-size:12px"
                      onclick="advanceOrderStatus(${prepOrd.id}, 'Disiapkan')">
                      1. Tandai "Disiapkan" (Siap Diambil di Rak)
                    </button>
                    <button type="button" class="gd-primary" style="min-block-size:44px; font-size:12px"
                      onclick="advanceOrderStatus(${prepOrd.id}, 'Disewa')">
                      2. Serahkan ke Pelanggan (→ Status "Disewa") ${GD_ICONS.arrowRight}
                    </button>
                  </div>
                </section>
              </div>
            </div>
          `;
        }

        // ---------------------------------------------------------------------
        // 14.4 DATA STOK GUDANG (PHYSICAL RACK MATRIX & STOK_BARANG LOG)
        // ---------------------------------------------------------------------
        case 'Data Stok':
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Unit Siap di Rak Gudang', icon: GD_ICONS.box, value: `${totalProductsCount} Unit`, change: 'Lulus Uji', detail: 'siap disewa di seluruh size', tone: 'teal' })}
                ${gdMetric({ title: 'Unit Sedang Disewa', icon: GD_ICONS.zap, value: `${activeRentals.length} Pesanan`, detail: 'dibawa pelanggan di lapangan' })}
                ${gdMetric({ title: 'Perlu Servis / Perbaikan', icon: GD_ICONS.triangleAlert, value: '1 Unit', change: 'Size 2P', detail: 'pasak/frame sedang diservis', tone: 'coral' })}
                ${gdMetric({ title: 'Log Audit stok_barang', icon: GD_ICONS.listChecks, value: `${STOK_LOG.length} Entri`, detail: 'tercatat otomatis saat update' })}
              </div>

              <div class="gd-analytics-grid">
                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Inspeksi Stok Fisik Rak per Opsi Size</h2>
                      <p>Petugas gudang dapat memperbarui jumlah stok fisik per size & kondisi kelayakan unit</p>
                    </div>
                  </header>
                  <div style="display:grid; gap:9px">
                    ${PRODUCTS.map(p => {
                      const sumStk = (p.sizeOptions || []).reduce((a, b) => a + Number(b.stock), 0);
                      const pct = Math.min(100, Math.round(sumStk / Math.max(1, sumStk + 2) * 100));
                      return `
                        <div class="gd-work-item">
                          <div class="gd-work-titlerow">
                            <div>
                              <strong>${p.name}</strong>
                              <span style="font-size:10.5px; color:var(--gd-muted); margin-left:6px">${p.brand} · ${p.serial}</span>
                            </div>
                            ${gdBadge(p.condition)}
                          </div>
                          <div class="gd-capacity-track" style="margin:5px 0 4px">
                            <span class="gd-fill" style="width:${pct}%"></span>
                          </div>
                          <div style="display:flex; flex-wrap:wrap; align-items:center; justify-content:space-between; gap:8px; margin-top:4px">
                            <div style="display:flex; flex-wrap:wrap; gap:5px">
                              ${(p.sizeOptions || []).map(so => `
                                <span style="padding:3px 8px; border-radius:8px; border:1px solid var(--gd-line); background:var(--gd-inner); font-size:10.5px; font-weight:780">
                                  Size ${so.label}: <b style="color:var(--gd-teal)">${so.stock} Unit</b>
                                </span>
                              `).join('')}
                            </div>
                            <button type="button" class="gd-primary" style="min-block-size:31px; padding:4px 11px; font-size:10.5px" onclick="openStockUpdateModal(${p.id})">
                              Ubah Stok & Kondisi Rak
                            </button>
                          </div>
                        </div>
                      `;
                    }).join('')}
                  </div>
                </section>

                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Riwayat Log Gudang (stok_barang)</h2>
                      <p>Catatan keluar-masuk unit & hasil pemeriksaan fisik</p>
                    </div>
                    <span class="gd-unit">${STOK_LOG.length} LOG</span>
                  </header>
                  <div style="display:grid; gap:8px; max-height:480px; overflow-y:auto">
                    ${STOK_LOG.map(lg => `
                      <div class="gd-work-item">
                        <div class="gd-work-titlerow">
                          ${gdBadge(lg.tag)}
                          <span style="font-size:10.5px; color:var(--gd-muted)">${lg.time}</span>
                        </div>
                        <p class="gd-work-detail" style="margin-top:4px; color:var(--gd-ink); font-weight:680">${lg.text}</p>
                      </div>
                    `).join('')}
                  </div>
                </section>
              </div>
            </div>
          `;

        // ---------------------------------------------------------------------
        // 14.5 PENGEMBALIAN BARANG (PHYSICAL RETURN INSPECTION WORKBENCH)
        // ---------------------------------------------------------------------
        case 'Pengembalian Barang': {
          const retOrd = ADMIN_ORDERS.find(o => o.id === state.gudangSelectedReturnOrderId) || ADMIN_ORDERS[2] || ADMIN_ORDERS[0];
          const condChoices = [
            'Baik & Lengkap',
            'Rusak Ringan (Perlu Servis)',
            'Rusak Berat / Komponen Hilang',
          ];
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Pesanan Diinspeksi', icon: GD_ICONS.clock3, value: retOrd.no, change: retOrd.status, detail: retOrd.cust, tone: 'teal' })}
                ${gdMetric({ title: 'Unit Kembali ke Gudang', icon: GD_ICONS.box, value: `+${retOrd.qty} Unit`, detail: `Size ${retOrd.sizeLabel}` })}
                ${gdMetric({ title: 'Status Keterlambatan', icon: GD_ICONS.triangleAlert, value: retOrd.lateDays > 0 ? `${retOrd.lateDays} Hari` : 'Tepat Waktu', tone: retOrd.lateDays > 0 ? 'coral' : '', detail: retOrd.lateDays > 0 ? 'teruskan ke Admin untuk denda' : 'tidak ada keterlambatan' })}
                ${gdMetric({ title: 'Kondisi Terpilih', icon: GD_ICONS.shieldCheck, value: state.gudangReturnCond.split(' ')[0], detail: state.gudangReturnCond })}
              </div>

              <div class="gd-analytics-grid" style="grid-template-columns: minmax(0, 1fr) minmax(0, 1.45fr)">
                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Pilih Pesanan yang Dikembalikan</h2>
                      <p>Klik pesanan untuk mencatat hasil pemeriksaan fisik</p>
                    </div>
                  </header>
                  <div style="display:grid; gap:7px">
                    ${ADMIN_ORDERS.map(o => {
                      const isSel = o.id === retOrd.id;
                      return `
                        <button type="button" class="gd-work-item"
                          style="${isSel ? 'background:var(--gd-primary); color:var(--gd-primary-ink); border-color:var(--gd-primary)' : ''}"
                          onclick="state.gudangSelectedReturnOrderId=${o.id}; renderViewport()">
                          <div class="gd-work-titlerow">
                            <strong>${o.no} · ${o.cust}</strong>
                            <span class="gd-unit" style="${isSel ? 'background:rgba(255,255,255,.18); color:inherit' : ''}">${o.status}</span>
                          </div>
                          <span class="gd-work-detail" style="${isSel ? 'color:inherit; opacity:.84' : ''}">${o.items}</span>
                        </button>
                      `;
                    }).join('')}
                  </div>
                </section>

                <section class="gd-panel">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Form Pemeriksaan Fisik Barang Kembali: ${retOrd.no}</h2>
                      <p>Penyewa: ${retOrd.cust} · ${retOrd.items}</p>
                    </div>
                    ${gdBadge(retOrd.status)}
                  </header>

                  <div style="display:grid; gap:12px; margin-bottom:14px">
                    <div style="padding:12px; border-radius:13px; border:1px solid var(--gd-line); background:var(--gd-inner)">
                      <span style="font-size:11px; font-weight:820; display:block; margin-bottom:8px">1. Pilih Hasil Pemeriksaan Kondisi Fisik Unit</span>
                      <div style="display:flex; flex-wrap:wrap; gap:6px">
                        ${condChoices.map(c => `
                          <button type="button" class="${state.gudangReturnCond === c ? 'gd-primary' : 'gd-secondary'}"
                            style="min-block-size:34px; padding:5px 12px; font-size:11.5px"
                            onclick="state.gudangReturnCond='${c}'; renderViewport()">
                            ${state.gudangReturnCond === c ? '●' : '○'} ${c}
                          </button>
                        `).join('')}
                      </div>
                    </div>

                    <div style="padding:12px; border-radius:13px; border:1px solid var(--gd-line); background:var(--gd-inner)">
                      <label style="font-size:11px; font-weight:820; display:block; margin-bottom:6px">2. Catatan Inspeksi Petugas Gudang (Salman)</label>
                      <textarea id="gd-gudang-ret-note" rows="2" class="gd-textarea">${state.gudangReturnNote}</textarea>
                    </div>
                  </div>

                  <button type="button" class="gd-primary" style="width:100%; min-block-size:44px; font-size:12px"
                    onclick="completeGudangReturnInspection(${retOrd.id})">
                    Simpan Pemeriksaan Fisik & Tambah Stok Kembali (+${retOrd.qty} Unit ke stok_barang) ${GD_ICONS.arrowRight}
                  </button>
                </section>
              </div>
            </div>
          `;
        }

        // ---------------------------------------------------------------------
        // 14.1 DASHBOARD PETUGAS GUDANG (LOGISTICS COMMAND CENTER)
        // ---------------------------------------------------------------------
        case 'Dashboard':
        default: {
          const stackData = [
            { label: 'Sel', lower: 12, upper: 4 },
            { label: 'Rab', lower: 16, upper: 5 },
            { label: 'Kam', lower: 15, upper: 3 },
            { label: 'Jum', lower: 24, upper: 7 },
            { label: 'Sab', lower: 29, upper: 8 },
            { label: 'Min', lower: 21, upper: 6 },
            { label: 'Sen', lower: 18, upper: 5 },
          ];
          return `
            <div class="gd-command-grid">
              <section class="gd-panel gd-balance">
                <header class="gd-panel-head">
                  <div>
                    <h2>Kesiapan Inventaris Fisik Gudang</h2>
                    <p>Total unit perlengkapan ekspedisi siap sewa di rak basecamp</p>
                  </div>
                  <span class="gd-unit">GUDANG</span>
                </header>
                <div class="gd-balance-number">${totalProductsCount} Unit Siap</div>
                <div class="gd-balance-change">
                  <span class="gd-delta">${GD_ICONS.arrowUpRight}100% Steril</span>
                  <span>Lulus uji waterproof & sanitasi uap</span>
                </div>
                <div class="gd-balance-actions">
                  <button type="button" class="gd-primary" onclick="state.gudangMenu='Persiapan Barang'; renderViewport()">
                    Checklist Persiapan ${GD_ICONS.arrowUpRight}
                  </button>
                  <button type="button" class="gd-secondary" onclick="state.gudangMenu='Pengembalian Barang'; renderViewport()">
                    Inspeksi Kembali ${GD_ICONS.arrowRight}
                  </button>
                </div>
                <div class="gd-streams">
                  <div><span>Perlu Disiapkan</span><strong>${toPrepareOrders.length} Pesanan</strong></div>
                  <div><span>Siap Diambil</span><strong>${readyPickupOrders.length} Pesanan</strong></div>
                  <div><span>Sedang Disewa</span><strong>${activeRentals.length} Pesanan</strong></div>
                </div>
              </section>

              <div class="gd-summary">
                ${gdMetric({
                  title: 'Perlu Disiapkan Fisik',
                  icon: GD_ICONS.listChecks,
                  value: `${toPrepareOrders.length} Pesanan`,
                  change: 'Prioritas',
                  detail: 'klik untuk mulai checklist',
                  tone: 'teal',
                  onClick: "state.gudangMenu='Persiapan Barang'; renderViewport()"
                })}
                ${gdMetric({
                  title: 'Siap Diambil di Rak',
                  icon: GD_ICONS.box,
                  value: `${readyPickupOrders.length} Pesanan`,
                  change: 'Rak A-02',
                  detail: 'klik untuk serahkan barang',
                  onClick: "state.gudangMenu='Daftar Pesanan'; renderViewport()"
                })}
                ${gdMetric({
                  title: 'Jadwal Kembali Hari Ini',
                  icon: GD_ICONS.clock3,
                  value: `${activeRentals.length} Pesanan`,
                  change: 'Inspeksi',
                  detail: 'klik untuk cek barang kembali',
                  tone: 'coral',
                  onClick: "state.gudangMenu='Pengembalian Barang'; renderViewport()"
                })}
                ${gdMetric({
                  title: 'Total Seri & Opsi Size',
                  icon: GD_ICONS.shieldCheck,
                  value: `${PRODUCTS.length} Seri`,
                  change: `${totalProductsCount} Unit`,
                  detail: 'klik untuk matriks stok rak',
                  onClick: "state.gudangMenu='Data Stok'; renderViewport()"
                })}
              </div>

              <section class="gd-panel gd-command-chart">
                <header class="gd-panel-head">
                  <div>
                    <h2>Throughput Fisik Gudang</h2>
                    <p>Unit disiapkan vs unit diinspeksi kembali · 7 hari terakhir</p>
                  </div>
                </header>
                ${gdStackChart({
                  items: stackData,
                  labels: ['Unit Disiapkan', 'Diinspeksi Kembali'],
                  tones: ['ink', 'teal'],
                  title: 'Throughput logistik mingguan'
                })}
              </section>

              <div class="gd-command-side">
                <section class="gd-panel gd-capacity">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Kapasitas Rak & Sanitasi Uap Basecamp</h2>
                      <p>Ketersediaan unit kondisi baik dibanding total aset</p>
                    </div>
                  </header>
                  <div class="gd-capacity-track">
                    <span class="gd-fill" style="width: ${Math.min(100, Math.round(totalProductsCount / (totalProductsCount + 5) * 100))}%"></span>
                  </div>
                  <div class="gd-capacity-label">
                    <span><strong>${totalProductsCount} unit</strong> siap di rak</span>
                    <span>1 unit sedang servis ringan</span>
                  </div>
                </section>

                <section class="gd-panel gd-approvals">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Pintasan Tugas Gudang Prioritas</h2>
                      <p>Siapkan pesanan #GR-2026-0041 (Heikmatiar Rabbaniy)</p>
                    </div>
                  </header>
                  <div class="gd-approval-content">
                    <span class="gd-list-icon">${GD_ICONS.listChecks}</span>
                    <div>
                      <strong>2x Eiger Stormhaven (4P) · 4x Arc'teryx (L)</strong>
                      <small>Cek pasak duralumin, frame alloy & seam-seal</small>
                    </div>
                    <button type="button" class="gd-icon-button" onclick="state.gudangSelectedPrepOrderId=1; state.gudangMenu='Persiapan Barang'; renderViewport()">
                      ${GD_ICONS.arrowUpRight}
                    </button>
                  </div>
                </section>
              </div>

              <section class="gd-panel gd-activity">
                <header class="gd-panel-head">
                  <div>
                    <h2>Daftar Tugas Penanganan Fisik Hari Ini</h2>
                    <p>Klik tombol aksi di kanan untuk langsung memproses persiapan atau pengembalian</p>
                  </div>
                </header>
                <div class="gd-table-scroll">
                  <table>
                    <thead>
                      <tr>
                        <th>No. Pesanan & Penyewa</th>
                        <th>Perlengkapan & Opsi Size</th>
                        <th>Jadwal Sewa</th>
                        <th>Status</th>
                        <th>Tindakan Gudang</th>
                      </tr>
                    </thead>
                    <tbody>
                      ${ADMIN_ORDERS.map(o => `
                        <tr>
                          <td><strong>${o.no}</strong><div style="font-size:10.5px; color:var(--gd-muted)">${o.cust}</div></td>
                          <td style="max-width:250px; overflow:hidden; text-overflow:ellipsis">${o.items}</td>
                          <td>${o.dates}</td>
                          <td>${gdBadge(o.status)}</td>
                          <td>
                            ${['Diajukan', 'Dikonfirmasi'].includes(o.status) ? `
                              <button type="button" class="gd-primary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px"
                                onclick="state.gudangSelectedPrepOrderId=${o.id}; state.gudangMenu='Persiapan Barang'; renderViewport()">Checklist Persiapan →</button>
                            ` : o.status === 'Disiapkan' ? `
                              <button type="button" class="gd-primary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px"
                                onclick="advanceOrderStatus(${o.id}, 'Disewa')">Serahkan (→ Disewa)</button>
                            ` : o.status === 'Disewa' ? `
                              <button type="button" class="gd-secondary" style="min-block-size:30px; padding:4px 10px; font-size:10.5px"
                                onclick="state.gudangSelectedReturnOrderId=${o.id}; state.gudangMenu='Pengembalian Barang'; renderViewport()">Inspeksi Kembali →</button>
                            ` : `<span style="font-size:10.5px; color:var(--gd-muted)">Selesai</span>`}
                          </td>
                        </tr>
                      `).join('')}
                    </tbody>
                  </table>
                </div>
              </section>
            </div>
          `;
        }
      }
    }

    function renderGudang() {
      const currentMeta = GUDANG_MENU_META.find(m => m.id === state.gudangMenu) || GUDANG_MENU_META[0];
      const isDark = state.adminTheme === 'dark';
      const prepCount = ADMIN_ORDERS.filter(o => ['Diajukan', 'Dikonfirmasi'].includes(o.status)).length;

      return `
        <div class="gd-app" data-theme="${state.adminTheme}" style="--gd-panel-frost: 14px">
          <img class="gd-background" src="/images/editorial/hero-mountain.jpg" alt="" aria-hidden="true" />
          <div class="gd-surround">
            <!-- TOP FLOATING FROSTED PILL BAR (.gd-top) -->
            <header class="gd-top">
              <div class="gd-brand">
                <span class="gd-logo" aria-hidden="true">
                  <img src="/images/gearora-logo.png" alt="GEARORA" style="width:100%; height:100%; object-fit:cover" />
                </span>
                <div>
                  <strong>GEARORA // GUDANG</strong>
                  <small>Field Logistics Workspace · Petugas: Salman</small>
                </div>
              </div>

              <button type="button" class="gd-ask" aria-label="Cari menu operasional gudang" onclick="openGudangSearchModal()">
                <span class="gd-orb" aria-hidden="true"></span>
                <span class="gd-prompt">${currentMeta.prompt}</span>
                ${GD_ICONS.search}
              </button>

              <div class="gd-top-actions">
                <button type="button" class="gd-icon-button"
                  title="${isDark ? 'Ubah ke Light Theme' : 'Ubah ke Dark Theme'}"
                  aria-label="Toggle tema Light/Dark"
                  onclick="state.adminTheme = (state.adminTheme === 'light' ? 'dark' : 'light'); renderViewport()">
                  ${isDark ? GD_ICONS.sun : GD_ICONS.moon}
                </button>
                <button type="button" class="gd-icon-button gd-notices"
                  title="Antrean Persiapan Fisik Gudang"
                  onclick="state.gudangMenu='Persiapan Barang'; renderViewport()">
                  ${GD_ICONS.bell}
                  ${prepCount > 0 ? `<i aria-hidden="true"></i>` : ''}
                </button>
                <button type="button" class="gd-icon-button"
                  title="Keluar ke Beranda"
                  onclick="switchRole('guest')">
                  ${GD_ICONS.logOut}
                </button>
              </div>
            </header>

            <div class="gd-stage-wrap">
              <!-- Left Floating Vertical Glass Dock (5 Gudang Menus) -->
              <nav class="gd-dock gd-dock-side" aria-label="Pintasan 5 Menu Petugas Gudang">
                ${GUDANG_MENU_META.map(m => `
                  <button type="button" aria-label="${m.id}"
                    ${state.gudangMenu === m.id ? 'aria-current="page"' : ''}
                    onclick="state.gudangMenu='${m.id}'; renderViewport()">
                    ${m.icon}
                    <span class="gd-dock-tip" aria-hidden="true">${m.id}</span>
                  </button>
                `).join('')}
              </nav>

              <main class="gd-stage">
                <div class="gd-stage-scroll">
                  <nav class="gd-menu-strip" aria-label="Daftar 5 Menu Petugas Gudang">
                    ${GUDANG_MENU_META.map(m => `
                      <button type="button"
                        ${state.gudangMenu === m.id ? 'aria-current="page"' : ''}
                        onclick="state.gudangMenu='${m.id}'; renderViewport()">
                        ${m.icon}
                        <span>${m.id}</span>
                      </button>
                    `).join('')}
                  </nav>

                  ${state.adminNotice ? `
                    <div class="gd-panel" style="margin-bottom:14px; padding:11px 15px; border-color:var(--gd-teal); background:color-mix(in srgb, var(--gd-teal) 16%, var(--gd-card)); display:flex; align-items:center; justify-content:space-between; gap:10px">
                      <strong style="font-size:12px">${state.adminNotice}</strong>
                      <button type="button" class="gd-secondary" style="min-block-size:26px; padding:2px 9px; font-size:10px" onclick="state.adminNotice=''; renderViewport()">Tutup ✕</button>
                    </div>
                  ` : ''}

                  <header class="gd-view-head">
                    <div>
                      <h1>${currentMeta.title}</h1>
                      <p>${currentMeta.desc}</p>
                    </div>
                    <div class="gd-view-actions">
                      <button type="button" class="gd-primary gd-export" onclick="exportGudangCsv()">
                        ${GD_ICONS.arrowDownToLine} Unduh Manifest CSV
                      </button>
                    </div>
                  </header>

                  <div class="gd-content">
                    ${renderGudangSubView()}
                  </div>
                </div>
              </main>
            </div>

            <footer class="gd-footer">
              <span>GEARORA Field Logistics Workspace · Petugas Gudang: Salman</span>
              <span>Inspeksi Fisik Opsi Size & Pemulihan Otomatis stok_barang</span>
            </footer>
          </div>
        </div>
      `;
    }

    // =========================================================================
    // BAGIAN 15: POV PEMILIK USAHA / OWNER (GLASSY DASHBOARD READ-ONLY — 5 MENU)
    // =========================================================================
    function renderOwnerSubView() {
      const totalProductsCount = PRODUCTS.reduce((acc, p) => acc + (p.sizeOptions ? p.sizeOptions.reduce((s, o) => s + Number(o.stock), 0) : p.stock), 0);
      const pStats = GD_PERIOD_STATS[state.adminPeriod] || GD_PERIOD_STATS['30 Hari'];
      const totalSalesRp = OWNER_SALES_DATA.reduce((a, b) => a + b.total, 0);
      const totalRentRp = ADMIN_ORDERS.reduce((a, b) => a + b.total, 0);
      const totalDp50Rp = ADMIN_ORDERS.reduce((a, b) => a + b.dp50, 0);

      switch (state.ownerMenu) {
        // ---------------------------------------------------------------------
        // 15.2A LAPORAN PENJUALAN RETAIL (READ-ONLY + CETAK PDF / EXCEL / CSV)
        // ---------------------------------------------------------------------
        case 'Laporan Penjualan':
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Total Penjualan Retail', icon: GD_ICONS.circleDollarSign, value: formatRp(totalSalesRp), change: '+14.2%', detail: 'penjualan unit baru lunas', tone: 'teal' })}
                ${gdMetric({ title: 'Jumlah Nota Penjualan', icon: GD_ICONS.shoppingBag, value: `${OWNER_SALES_DATA.length} Transaksi`, detail: 'tercatat di buku penjualan' })}
                ${gdMetric({ title: 'Unit Baru Terjual', icon: GD_ICONS.box, value: `${OWNER_SALES_DATA.reduce((a, b) => a + b.qty, 0)} Unit`, detail: 'Eiger, Salomon, Arc\'teryx, Osprey' })}
                ${gdMetric({ title: 'Mode Akses Owner', icon: GD_ICONS.shieldCheck, value: 'Read-Only', detail: 'khusus monitoring & unduh laporan' })}
              </div>

              <section class="gd-panel">
                <header class="gd-panel-head">
                  <div>
                    <h2>Rekapitulasi Laporan Penjualan Unit Baru (Mode Read-Only)</h2>
                    <p>Pemilik usaha dapat mencetak laporan ke PDF atau mengunduh file Excel / CSV</p>
                  </div>
                  <div class="gd-table-tools">
                    <button type="button" class="gd-secondary" onclick="window.print()">🖨️ Cetak / Simpan PDF</button>
                    <button type="button" class="gd-primary" onclick="exportOwnerCsv('sales')">${GD_ICONS.arrowDownToLine} Unduh Excel / CSV</button>
                  </div>
                </header>

                <div class="gd-table-scroll">
                  <table>
                    <thead>
                      <tr>
                        <th>No. Nota</th>
                        <th>Tanggal</th>
                        <th>Nama Pembeli</th>
                        <th>Produk Bermerk & Opsi Size Dibeli</th>
                        <th>Metode Bayar</th>
                        <th>Total Penjualan</th>
                      </tr>
                    </thead>
                    <tbody>
                      ${OWNER_SALES_DATA.map(s => `
                        <tr>
                          <td><strong>${s.no}</strong></td>
                          <td>${s.date}</td>
                          <td>${s.buyer}</td>
                          <td>${s.item}</td>
                          <td>${gdBadge(s.method + ' · ' + s.status)}</td>
                          <td><strong style="color:var(--gd-teal); font-size:12.5px">${formatRp(s.total)}</strong></td>
                        </tr>
                      `).join('')}
                    </tbody>
                  </table>
                </div>
              </section>
            </div>
          `;

        // ---------------------------------------------------------------------
        // 15.2B LAPORAN PENYEWAAN & JAMINAN 50% (READ-ONLY + CETAK PDF / EXCEL)
        // ---------------------------------------------------------------------
        case 'Laporan Penyewaan':
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Total Nilai Penyewaan', icon: GD_ICONS.circleDollarSign, value: formatRp(pStats.revenue - pStats.retailSales), change: pStats.revChange, detail: `periode ${state.adminPeriod}`, tone: 'teal' })}
                ${gdMetric({ title: 'Jaminan Awal 50% Masuk', icon: GD_ICONS.shieldCheck, value: formatRp(pStats.dpCollected), change: '50% Total', detail: 'dibayar di awal oleh penyewa' })}
                ${gdMetric({ title: 'Total Transaksi Sewa', icon: GD_ICONS.shoppingBag, value: `${ADMIN_ORDERS.length} Kontrak`, detail: 'tercatat beserta opsi size' })}
                ${gdMetric({ title: 'Pendapatan Denda', icon: GD_ICONS.clock3, value: formatRp(ADMIN_ORDERS.reduce((a, b) => a + b.lateDays * b.dailyRate, 0)), detail: 'keterlambatan pengembalian' })}
              </div>

              <section class="gd-panel">
                <header class="gd-panel-head">
                  <div>
                    <h2>Rekapitulasi Laporan Penyewaan & Jaminan Awal 50% (Read-Only)</h2>
                    <p>Menampilkan nilai total sewa, pembayaran jaminan 50% di awal, serta denda keterlambatan</p>
                  </div>
                  <div class="gd-table-tools">
                    <button type="button" class="gd-secondary" onclick="window.print()">🖨️ Cetak / Simpan PDF</button>
                    <button type="button" class="gd-primary" onclick="exportOwnerCsv('rental')">${GD_ICONS.arrowDownToLine} Unduh Excel / CSV</button>
                  </div>
                </header>

                <div class="gd-table-scroll">
                  <table>
                    <thead>
                      <tr>
                        <th>No. Sewa</th>
                        <th>Periode</th>
                        <th>Nama Penyewa</th>
                        <th>Perlengkapan & Opsi Size</th>
                        <th>Total Sewa</th>
                        <th>Jaminan Awal (50%)</th>
                        <th>Denda</th>
                        <th>Status</th>
                      </tr>
                    </thead>
                    <tbody>
                      ${ADMIN_ORDERS.map(o => `
                        <tr>
                          <td><strong>${o.no}</strong></td>
                          <td>${o.dates}</td>
                          <td>${o.cust}</td>
                          <td style="max-width:230px; overflow:hidden; text-overflow:ellipsis">${o.items}</td>
                          <td><strong>${formatRp(o.total)}</strong></td>
                          <td><strong style="color:var(--gd-coral)">${formatRp(o.dp50)}</strong></td>
                          <td>${formatRp(o.lateDays * o.dailyRate)}</td>
                          <td>${gdBadge(o.status)}</td>
                        </tr>
                      `).join('')}
                    </tbody>
                  </table>
                </div>
              </section>
            </div>
          `;

        // ---------------------------------------------------------------------
        // 15.3 DATA STOK ASET (100% READ-ONLY — TANPA TOMBOL UBAH/HAPUS)
        // ---------------------------------------------------------------------
        case 'Data Stok':
          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Total Unit Aset Fisik', icon: GD_ICONS.box, value: `${totalProductsCount} Unit`, change: `${PRODUCTS.length} Seri`, detail: 'tersebar di seluruh opsi size', tone: 'teal' })}
                ${gdMetric({ title: 'Nilai Inventaris Retail', icon: GD_ICONS.circleDollarSign, value: formatRp(PRODUCTS.reduce((a, b) => a + b.buyPrice * b.stock, 0)), detail: 'estimasi nilai aset unit siap' })}
                ${gdMetric({ title: 'Kelayakan Fisik Aset', icon: GD_ICONS.shieldCheck, value: '91.9% Baik', detail: 'lulus inspeksi basecamp' })}
                ${gdMetric({ title: 'Otorisasi Pemilik Usaha', icon: GD_ICONS.users, value: 'Read-Only', detail: 'tanpa tombol ubah/hapus stok' })}
              </div>

              <section class="gd-panel">
                <header class="gd-panel-head">
                  <div>
                    <h2>Ringkasan Aset Barang, Opsi Size & Kondisi Fisik (Mode Read-Only)</h2>
                    <p>Tampilan khusus Pemilik Usaha untuk memantau ketersediaan aset tanpa risiko mengubah data operasional</p>
                  </div>
                  <button type="button" class="gd-secondary" onclick="exportOwnerCsv('stock')">${GD_ICONS.arrowDownToLine} Unduh CSV Aset</button>
                </header>

                <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-3.5">
                  ${PRODUCTS.map(p => `
                    <article class="gd-work-item" style="padding:13px">
                      <div style="display:flex; gap:11px; align-items:center">
                        <img src="${p.img}" alt="${p.name}" style="width:58px; height:58px; border-radius:12px; object-fit:cover; border:1px solid var(--gd-rim)" />
                        <div style="min-width:0; flex:1">
                          <span style="font-size:10px; color:var(--gd-muted); font-weight:800">${p.brand} · ${p.serial}</span>
                          <strong style="display:block; font-size:14px">${p.name}</strong>
                          <span style="font-size:11px; color:var(--gd-teal); font-weight:800">Sewa ${formatRp(p.rentPrice)}/hr · DP 50%: ${formatRp(Math.round(p.rentPrice * 0.5))}</span>
                        </div>
                      </div>
                      <div style="display:flex; flex-wrap:wrap; gap:4px; margin-top:6px">
                        ${(p.sizeOptions || []).map(so => `
                          <span style="padding:2px 7px; border-radius:7px; border:1px solid var(--gd-line); background:var(--gd-inner); font-size:10.5px; font-weight:780">
                            Size ${so.label}: <b>${so.stock}</b>
                          </span>
                        `).join('')}
                      </div>
                      <div style="margin-top:6px; padding-top:6px; border-top:1px solid var(--gd-line); display:flex; justify-content:space-between; align-items:center">
                        ${gdBadge(p.condition)}
                        <span style="font-size:10px; color:var(--gd-muted); font-weight:780">READ-ONLY</span>
                      </div>
                    </article>
                  `).join('')}
                </div>
              </section>
            </div>
          `;

        // ---------------------------------------------------------------------
        // 15.4 RIWAYAT TRANSAKSI GABUNGAN (SEWA + JAMINAN 50% + PENJUALAN)
        // ---------------------------------------------------------------------
        case 'Riwayat Transaksi': {
          const combinedTx = [
            ...ADMIN_PAYMENTS.map(pm => ({ code: pm.orderNo, actor: pm.cust, kind: 'Penyewaan (' + pm.type + ')', amount: pm.amount, method: pm.method, status: pm.status })),
            ...OWNER_SALES_DATA.map(sl => ({ code: sl.no, actor: sl.buyer, kind: 'Penjualan Retail (' + sl.item + ')', amount: sl.total, method: sl.method, status: sl.status })),
          ].filter(tx => {
            const mQ = !state.ownerSearch || `${tx.code} ${tx.actor} ${tx.kind}`.toLowerCase().includes(state.ownerSearch.toLowerCase());
            const mF = state.ownerTxFilter === 'Semua Transaksi'
              || (state.ownerTxFilter === 'Penyewaan & DP 50%' && tx.kind.startsWith('Penyewaan'))
              || (state.ownerTxFilter === 'Penjualan Retail' && tx.kind.startsWith('Penjualan'));
            return mQ && mF;
          });

          return `
            <div class="gd-analytics">
              <div class="gd-metric-grid">
                ${gdMetric({ title: 'Total Arus Kas Masuk', icon: GD_ICONS.circleDollarSign, value: formatRp(pStats.revenue), change: pStats.revChange, detail: 'gabungan sewa & retail', tone: 'teal' })}
                ${gdMetric({ title: 'Kas Jaminan Awal 50%', icon: GD_ICONS.shieldCheck, value: formatRp(totalDp50Rp), detail: '50% dari total kontrak sewa' })}
                ${gdMetric({ title: 'Kas Penjualan Retail', icon: GD_ICONS.shoppingBag, value: formatRp(totalSalesRp), detail: 'penjualan unit baru lunas' })}
                ${gdMetric({ title: 'Total Entri Transaksi', icon: GD_ICONS.listChecks, value: `${combinedTx.length} Entri`, detail: 'tercatat di buku besar owner' })}
              </div>

              <section class="gd-panel">
                <header class="gd-panel-head">
                  <div>
                    <h2>Buku Besar Gabungan Riwayat Transaksi (Mode Read-Only)</h2>
                    <p>Saring berdasarkan kategori transaksi atau cari nama pelanggan / nomor nota</p>
                  </div>
                  <div class="gd-table-tools">
                    <label class="gd-search">
                      ${GD_ICONS.search}
                      <input id="gd-owner-search" type="search" placeholder="Cari nota / pelanggan..." value="${state.ownerSearch}"
                        oninput="state.ownerSearch=this.value; renderViewport()" />
                    </label>
                    <label class="gd-filter">
                      ${GD_ICONS.filter}
                      <select onchange="state.ownerTxFilter=this.value; renderViewport()">
                        ${['Semua Transaksi', 'Penyewaan & DP 50%', 'Penjualan Retail'].map(f => `<option value="${f}" ${state.ownerTxFilter === f ? 'selected' : ''}>${f}</option>`).join('')}
                      </select>
                    </label>
                  </div>
                </header>

                <div class="gd-table-scroll">
                  <table>
                    <thead>
                      <tr>
                        <th>No. Referensi</th>
                        <th>Pelanggan / Pembeli</th>
                        <th>Kategori & Rincian Transaksi</th>
                        <th>Metode Pembayaran</th>
                        <th>Nominal Kas Masuk</th>
                      </tr>
                    </thead>
                    <tbody>
                      ${combinedTx.map(tx => `
                        <tr>
                          <td><strong>${tx.code}</strong></td>
                          <td>${tx.actor}</td>
                          <td>${tx.kind}</td>
                          <td>${gdBadge(tx.method + ' · ' + tx.status)}</td>
                          <td><strong style="color:var(--gd-teal); font-size:12.5px">${formatRp(tx.amount)}</strong></td>
                        </tr>
                      `).join('')}
                    </tbody>
                  </table>
                </div>
              </section>
            </div>
          `;
        }

        // ---------------------------------------------------------------------
        // 15.1 DASHBOARD PEMILIK USAHA (EXECUTIVE COMMAND CENTER READ-ONLY)
        // ---------------------------------------------------------------------
        case 'Dashboard':
        default: {
          const stackData = [
            { label: 'Sel', lower: 18, upper: 7 },
            { label: 'Rab', lower: 22, upper: 9 },
            { label: 'Kam', lower: 19, upper: 8 },
            { label: 'Jum', lower: 29, upper: 12 },
            { label: 'Sab', lower: 35, upper: 15 },
            { label: 'Min', lower: 27, upper: 11 },
            { label: 'Sen', lower: 24, upper: 10 },
          ];
          return `
            <div class="gd-command-grid">
              <section class="gd-panel gd-balance">
                <header class="gd-panel-head">
                  <div>
                    <h2>Total Pendapatan Eksekutif (${state.adminPeriod})</h2>
                    <p>Gabungan penyewaan gear, jaminan awal 50% & penjualan retail</p>
                  </div>
                  <span class="gd-unit">IDR · OWNER</span>
                </header>
                <div class="gd-balance-number">${formatRp(pStats.revenue)}</div>
                <div class="gd-balance-change">
                  <span class="gd-delta">${GD_ICONS.arrowUpRight}${pStats.revChange}</span>
                  <span>vs periode sebelumnya</span>
                </div>
                <div class="gd-balance-actions">
                  <button type="button" class="gd-primary" onclick="state.ownerMenu='Laporan Penyewaan'; renderViewport()">
                    Laporan Penyewaan ${GD_ICONS.arrowUpRight}
                  </button>
                  <button type="button" class="gd-secondary" onclick="state.ownerMenu='Laporan Penjualan'; renderViewport()">
                    Laporan Penjualan ${GD_ICONS.arrowRight}
                  </button>
                </div>
                <div class="gd-streams">
                  <div><span>Pendapatan Sewa</span><strong>${formatRp(pStats.revenue - pStats.retailSales)}</strong></div>
                  <div><span>Jaminan Awal 50%</span><strong>${formatRp(pStats.dpCollected)}</strong></div>
                  <div><span>Penjualan Retail</span><strong>${formatRp(pStats.retailSales)}</strong></div>
                </div>
              </section>

              <div class="gd-summary">
                ${gdMetric({
                  title: 'Produk Sewa Terlaris',
                  icon: GD_ICONS.zap,
                  value: 'Eiger Stormhaven',
                  change: 'Size 4P',
                  detail: 'disusul Arc\'teryx Beta AR',
                  tone: 'teal',
                  onClick: "state.ownerMenu='Data Stok'; renderViewport()"
                })}
                ${gdMetric({
                  title: 'Total Kontrak & Nota',
                  icon: GD_ICONS.shoppingBag,
                  value: `${pStats.ordersCount} Transaksi`,
                  change: pStats.ordChange,
                  detail: 'klik untuk riwayat transaksi',
                  onClick: "state.ownerMenu='Riwayat Transaksi'; renderViewport()"
                })}
                ${gdMetric({
                  title: 'Jaminan Awal 50% Aman',
                  icon: GD_ICONS.shieldCheck,
                  value: formatRp(pStats.dpCollected),
                  change: '100% Patuh',
                  detail: 'klik untuk laporan penyewaan',
                  tone: 'coral',
                  onClick: "state.ownerMenu='Laporan Penyewaan'; renderViewport()"
                })}
                ${gdMetric({
                  title: 'Total Aset Inventaris',
                  icon: GD_ICONS.box,
                  value: `${totalProductsCount} Unit`,
                  change: `${PRODUCTS.length} Seri`,
                  detail: 'klik untuk ringkasan stok',
                  onClick: "state.ownerMenu='Data Stok'; renderViewport()"
                })}
              </div>

              <section class="gd-panel gd-command-chart">
                <header class="gd-panel-head">
                  <div>
                    <h2>Perbandingan Transaksi Sewa vs Jual</h2>
                    <p>Kontribusi unit keluar harian · 7 hari terakhir</p>
                  </div>
                </header>
                ${gdStackChart({
                  items: stackData,
                  labels: ['Kontrak Sewa', 'Unit Terjual'],
                  tones: ['ink', 'teal'],
                  title: 'Perbandingan sewa dan jual'
                })}
              </section>

              <div class="gd-command-side">
                <section class="gd-panel gd-capacity">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Kesehatan Aset & Utilisasi Gudang</h2>
                      <p>Persentase unit layak pakai & bebas kerusakan</p>
                    </div>
                  </header>
                  <div class="gd-capacity-track">
                    <span class="gd-fill" style="width: 92%"></span>
                  </div>
                  <div class="gd-capacity-label">
                    <span><strong>91.9% aset</strong> kondisi prima</span>
                    <span>Mode Pemilik Usaha: Read-Only</span>
                  </div>
                </section>

                <section class="gd-panel gd-approvals">
                  <header class="gd-panel-head">
                    <div>
                      <h2>Ekspor Laporan Keuangan Eksekutif</h2>
                      <p>Unduh rekapitulasi PDF / Excel untuk arsip bulanan</p>
                    </div>
                  </header>
                  <div class="gd-approval-content">
                    <span class="gd-list-icon">${GD_ICONS.arrowDownToLine}</span>
                    <div>
                      <strong>Rekapitulasi Sewa, DP 50% & Penjualan</strong>
                      <small>Periode ${state.adminPeriod} · Siap Cetak</small>
                    </div>
                    <button type="button" class="gd-icon-button" title="Unduh CSV Laporan" onclick="exportOwnerCsv('rental')">
                      ${GD_ICONS.arrowDownToLine}
                    </button>
                  </div>
                </section>
              </div>

              <section class="gd-panel gd-activity">
                <header class="gd-panel-head">
                  <div>
                    <h2>Tren Pendapatan Sewa vs Jaminan Awal 50% (${state.adminPeriod})</h2>
                    <p>Klik titik tanggal pada grafik untuk memeriksa performa kas masuk</p>
                  </div>
                  <div class="gd-legend">
                    <span><i data-tone="coral"></i>Total Pendapatan Sewa</span>
                    <span><i data-tone="ink"></i>Jaminan Awal 50%</span>
                  </div>
                </header>
                ${gdRevenueChart({
                  labels: pStats.axis,
                  revenue: pStats.revSeries,
                  dp50: pStats.dpSeries
                })}
              </section>
            </div>
          `;
        }
      }
    }

    function renderOwner() {
      const currentMeta = OWNER_MENU_META.find(m => m.id === state.ownerMenu) || OWNER_MENU_META[0];
      const isDark = state.adminTheme === 'dark';

      return `
        <div class="gd-app" data-theme="${state.adminTheme}" style="--gd-panel-frost: 14px">
          <img class="gd-background" src="/images/editorial/hero-mountain.jpg" alt="" aria-hidden="true" />
          <div class="gd-surround">
            <!-- TOP FLOATING FROSTED PILL BAR (.gd-top) -->
            <header class="gd-top">
              <div class="gd-brand">
                <span class="gd-logo" aria-hidden="true">
                  <img src="/images/gearora-logo.png" alt="GEARORA" style="width:100%; height:100%; object-fit:cover" />
                </span>
                <div>
                  <strong>GEARORA // EXECUTIVE</strong>
                  <small>Pemilik Usaha (Read-Only) · Queenza</small>
                </div>
              </div>

              <button type="button" class="gd-ask" aria-label="Cari laporan pemilik usaha" onclick="openOwnerSearchModal()">
                <span class="gd-orb" aria-hidden="true"></span>
                <span class="gd-prompt">${currentMeta.prompt}</span>
                ${GD_ICONS.search}
              </button>

              <div class="gd-top-actions">
                <span class="gd-unit" style="padding:6px 10px; border-radius:999px; border:1px solid var(--gd-rim)">READ-ONLY</span>
                <button type="button" class="gd-icon-button"
                  title="${isDark ? 'Ubah ke Light Theme' : 'Ubah ke Dark Theme'}"
                  aria-label="Toggle tema Light/Dark"
                  onclick="state.adminTheme = (state.adminTheme === 'light' ? 'dark' : 'light'); renderViewport()">
                  ${isDark ? GD_ICONS.sun : GD_ICONS.moon}
                </button>
                <button type="button" class="gd-icon-button"
                  title="Keluar ke Beranda"
                  onclick="switchRole('guest')">
                  ${GD_ICONS.logOut}
                </button>
              </div>
            </header>

            <div class="gd-stage-wrap">
              <!-- Left Floating Vertical Glass Dock (5 Owner Views) -->
              <nav class="gd-dock gd-dock-side" aria-label="Pintasan 5 Menu Pemilik Usaha">
                ${OWNER_MENU_META.map(m => `
                  <button type="button" aria-label="${m.id}"
                    ${state.ownerMenu === m.id ? 'aria-current="page"' : ''}
                    onclick="state.ownerMenu='${m.id}'; renderViewport()">
                    ${m.icon}
                    <span class="gd-dock-tip" aria-hidden="true">${m.id}</span>
                  </button>
                `).join('')}
              </nav>

              <main class="gd-stage">
                <div class="gd-stage-scroll">
                  <nav class="gd-menu-strip" aria-label="Daftar Menu Pemilik Usaha">
                    ${OWNER_MENU_META.map(m => `
                      <button type="button"
                        ${state.ownerMenu === m.id ? 'aria-current="page"' : ''}
                        onclick="state.ownerMenu='${m.id}'; renderViewport()">
                        ${m.icon}
                        <span>${m.id}</span>
                      </button>
                    `).join('')}
                  </nav>

                  ${state.adminNotice ? `
                    <div class="gd-panel" style="margin-bottom:14px; padding:11px 15px; border-color:var(--gd-teal); background:color-mix(in srgb, var(--gd-teal) 16%, var(--gd-card)); display:flex; align-items:center; justify-content:space-between; gap:10px">
                      <strong style="font-size:12px">${state.adminNotice}</strong>
                      <button type="button" class="gd-secondary" style="min-block-size:26px; padding:2px 9px; font-size:10px" onclick="state.adminNotice=''; renderViewport()">Tutup ✕</button>
                    </div>
                  ` : ''}

                  <header class="gd-view-head">
                    <div>
                      <h1>${currentMeta.title}</h1>
                      <p>${currentMeta.desc}</p>
                    </div>
                    <div class="gd-view-actions">
                      <div class="gd-period" role="group" aria-label="Periode laporan eksekutif">
                        ${['7 Hari', '30 Hari', '90 Hari'].map(p => `
                          <button type="button" aria-pressed="${state.adminPeriod === p}"
                            onclick="state.adminPeriod='${p}'; renderViewport()">${p}</button>
                        `).join('')}
                      </div>
                      <button type="button" class="gd-primary gd-export" onclick="exportOwnerCsv()">
                        ${GD_ICONS.arrowDownToLine} Export CSV
                      </button>
                    </div>
                  </header>

                  <div class="gd-content">
                    ${renderOwnerSubView()}
                  </div>
                </div>
              </main>
            </div>

            <footer class="gd-footer">
              <span>GEARORA Executive Workspace · Pemilik Usaha: Queenza (Mode Read-Only)</span>
              <span>Laporan Penjualan, Penyewaan, Jaminan 50% & Aset Stok</span>
            </footer>
          </div>
        </div>
      `;
    }

    function renderViewport() {
      const activeEl = document.activeElement;
      const activeId = activeEl && activeEl.id ? activeEl.id : null;
      const selStart = activeEl && typeof activeEl.selectionStart === 'number' ? activeEl.selectionStart : null;
      const selEnd = activeEl && typeof activeEl.selectionEnd === 'number' ? activeEl.selectionEnd : null;

      const vp = document.getElementById('app-viewport');
      switch (state.page) {
        case 'beranda': vp.innerHTML = renderBeranda(); break;
        case 'masuk': vp.innerHTML = renderMasuk(); break;
        case 'daftar': vp.innerHTML = renderDaftar(); break;
        case 'katalog': vp.innerHTML = renderKatalog(); break;
        case 'detail-produk': vp.innerHTML = renderDetailProduk(); break;
        case 'cek-ketersediaan': vp.innerHTML = renderCekKetersediaan(); break;
        case 'form-pemesanan': vp.innerHTML = renderFormPemesanan(); break;
        case 'pesanan-saya': vp.innerHTML = renderPesananSaya(); break;
        case 'detail-pesanan': vp.innerHTML = renderDetailPesanan(); break;
        case 'rekomendasi': vp.innerHTML = renderRekomendasi(); break;
        case 'panduan': vp.innerHTML = renderPanduan(); break;
        case 'profil': vp.innerHTML = renderProfil(); break;
        case 'admin': vp.innerHTML = renderAdmin(); break;
        case 'gudang': vp.innerHTML = renderGudang(); break;
        case 'owner': vp.innerHTML = renderOwner(); break;
        default: vp.innerHTML = renderBeranda();
      }

      if (!['admin', 'gudang', 'owner'].includes(state.page)) {
        initFlooAnimations(Boolean(activeId));
      }
      if (['masuk', 'daftar'].includes(state.page)) {
        initLiquidGlassEffects();
      }

      if (activeId) {
        const restored = document.getElementById(activeId);
        if (restored) {
          restored.focus();
          if (selStart !== null && typeof restored.setSelectionRange === 'function') {
            try { restored.setSelectionRange(selStart, selEnd); } catch (e) {}
          }
        }
      }
    }

    function renderAll() {
      renderNavbar();
      renderViewport();
    }

    const INITIAL_LIVE_DB_STATE = @js($liveDbState ?? null);

    function showGlobalToast(msg, isError = false) {
      if (!msg) return;
      const el = document.getElementById('webfiks-toast');
      if (!el) return;
      el.textContent = String(msg).replace(/^[✓⚠️]\s*/, '');
      el.className = `fixed bottom-5 right-5 z-50 px-4 py-2.5 rounded-full shadow-lg border text-xs font-medium transition-all ${isError ? 'bg-red-600 text-white border-red-400/40' : 'bg-forest text-[#F8F6EE] border-white/20'}`;
      clearTimeout(window.__webfiksToastTimer);
      window.__webfiksToastTimer = setTimeout(() => {
        el.classList.add('hidden');
      }, 2400);
    }

    function applyLiveDbState(live) {
      if (!live) return;
      if (Array.isArray(live.categories)) CATEGORIES.splice(0, CATEGORIES.length, ...live.categories);
      if (Array.isArray(live.products)) PRODUCTS.splice(0, PRODUCTS.length, ...live.products);
      if (Array.isArray(live.customers)) ADMIN_CUSTOMERS.splice(0, ADMIN_CUSTOMERS.length, ...live.customers);
      if (Array.isArray(live.orders)) ADMIN_ORDERS.splice(0, ADMIN_ORDERS.length, ...live.orders);
      if (Array.isArray(live.payments)) ADMIN_PAYMENTS.splice(0, ADMIN_PAYMENTS.length, ...live.payments);
      if (Array.isArray(live.sales)) OWNER_SALES_DATA.splice(0, OWNER_SALES_DATA.length, ...live.sales);
      if (Array.isArray(live.stockLogs)) STOK_LOG.splice(0, STOK_LOG.length, ...live.stockLogs);
      if (Array.isArray(live.rekomRules)) ADMIN_REKOM_RULES.splice(0, ADMIN_REKOM_RULES.length, ...live.rekomRules);
      if (Array.isArray(live.users)) ADMIN_USERS.splice(0, ADMIN_USERS.length, ...live.users);
      if (live.currentProfile) state.currentProfile = live.currentProfile;
      if (!state.selectedOrderId && ADMIN_ORDERS[0]) state.selectedOrderId = ADMIN_ORDERS[0].id;
    }

    async function refreshCsrfToken() {
      try {
        const resp = await fetch('/webfiks/api/state', {
          method: 'GET',
          headers: { 'Accept': 'application/json', 'X-Requested-With': 'XMLHttpRequest' },
          credentials: 'same-origin',
        });
        const rawText = await resp.text();
        const data = rawText ? JSON.parse(rawText) : null;
        if (data && data.csrfToken) {
          const meta = document.querySelector('meta[name="csrf-token"]');
          if (meta) meta.setAttribute('content', data.csrfToken);
          return data.csrfToken;
        }
      } catch (e) {}
      return null;
    }

    async function webfiksApi(url, method = 'POST', payload = null, silentToast = false, _retried = false) {
      try {
        const csrf = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content') || '';
        const opts = {
          method,
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
            'X-CSRF-TOKEN': csrf,
            'X-Requested-With': 'XMLHttpRequest',
          },
          credentials: 'same-origin',
        };
        if (payload && method !== 'GET') {
          opts.body = JSON.stringify(payload);
        }
        const resp = await fetch(url, opts);
        if (resp.status === 419 && !_retried) {
          const fresh = await refreshCsrfToken();
          if (fresh) {
            return await webfiksApi(url, method, payload, silentToast, true);
          }
        }
        const rawText = await resp.text();
        let data = null;
        try {
          data = rawText ? JSON.parse(rawText) : null;
        } catch (parseErr) {
          const isChallenge = /aes\.js|__test=/i.test(rawText);
          const msg = isChallenge
            ? 'Verifikasi browser diperlukan. Muat ulang halaman lalu coba lagi.'
            : (resp.status >= 500
                ? `Server sedang sibuk (${resp.status}). Coba beberapa detik lagi.`
                : `Sesi halaman perlu dimuat ulang (HTTP ${resp.status}).`);
          if (!silentToast) showGlobalToast(msg, true);
          return { ok: false, message: msg };
        }
        if (data && data.state) {
          applyLiveDbState(data.state);
        }
        if (!resp.ok || (data && data.ok === false)) {
          if (!silentToast) showGlobalToast((data && data.message) || 'Permintaan belum dapat diproses.', true);
          return data || { ok: false };
        }
        if (!silentToast && data && data.message) {
          showGlobalToast(data.message, false);
        }
        renderAll();
        return data;
      } catch (err) {
        const msg = 'Koneksi bermasalah. Pastikan memakai alamat https://gearora.hstn.me dan coba lagi.';
        if (!silentToast) showGlobalToast(msg, true);
        return { ok: false, message: msg };
      }
    }

    window.addEventListener('popstate', (evt) => {
      const st = evt.state || {};
      const mappedPage = st.page || URL_TO_PAGE[window.location.pathname] || 'beranda';
      goPage(mappedPage, { _fromPopState: true, currentProductId: st.currentProductId || state.currentProductId });
    });
    applyLiveDbState(INITIAL_LIVE_DB_STATE);
    renderAll();
  </script>
</body>
</html>
