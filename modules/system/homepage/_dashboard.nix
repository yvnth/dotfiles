''
  @import url('https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;500;600;700&display=swap');

  :root {
    --ctp-crust: #232634;
    --ctp-base: #303446;
    --ctp-mantle: #292c3c;
    --ctp-surface0: #414559;
    --ctp-surface1: #51576d;
    --ctp-text: #c6d0f5;
    --ctp-subtext: #a5adce;
    --ctp-pink: #f4b8e4;
    --ctp-mauve: #ca9ee6;
    --ctp-blue: #8caaee;
    --ctp-green: #a6d189;
  }

  html,
  body,
  button,
  input {
    font-family: 'JetBrains Mono', monospace !important;
  }

  html,
  body {
    min-height: 100%;
    color: var(--ctp-text) !important;
    background: var(--ctp-crust) !important;
    background-image: none !important;
    backdrop-filter: none !important;
  }

  #__next,
  #page_container {
    background: transparent !important;
    backdrop-filter: none !important;
  }

  .service-group-name {
    display: none !important;
  }

  .services-group ul {
    display: grid !important;
    grid-template-columns: repeat(3, minmax(0, 1fr)) !important;
    grid-auto-rows: min-content !important;
    align-items: start !important;
    column-gap: 14px !important;
    row-gap: 14px !important;
    max-width: 1400px !important;
    margin: 0 auto !important;
    padding: 0 !important;
  }

  .services-group ul > li {
    width: 100% !important;
    min-width: 0 !important;
    max-width: none !important;
    height: fit-content !important;
    min-height: 0 !important;
    margin: 0 !important;
    padding: 0 !important;
    align-self: start !important;
  }

  .service-card {
    height: auto !important;
    min-height: 0 !important;
    margin: 0 !important;
    padding: 0 !important;
    border-radius: 0 !important;
    background: var(--ctp-surface0) !important;
    border: 1px solid var(--ctp-surface1) !important;
    box-shadow: none !important;
    backdrop-filter: none !important;
    -webkit-backdrop-filter: none !important;
    transition: background 0.2s ease, border-color 0.2s ease !important;
  }

  .service-card:hover {
    background: var(--ctp-surface1) !important;
    border-color: var(--ctp-pink) !important;
    transform: none !important;
  }

  .service-card > a {
    min-height: 100px !important;
    height: auto !important;
    padding: 18px !important;
    display: flex !important;
    align-items: center !important;
    gap: 18px !important;
  }

  .service-icon {
    width: 52px !important;
    height: 52px !important;
    max-width: 52px !important;
    max-height: 52px !important;
    object-fit: contain !important;
    flex-shrink: 0 !important;
  }

  .service-name {
    color: var(--ctp-text) !important;
    font-size: 23px !important;
    font-weight: 700 !important;
  }

  .service-description {
    color: var(--ctp-subtext) !important;
    font-size: 15px !important;
  }

  .service-ping .ping-status {
    border-radius: 0 !important;
    background: var(--ctp-mantle) !important;
    border: 1px solid var(--ctp-surface1) !important;
    box-shadow: none !important;
  }

  .service-ping .ping-status div {
    font-size: 13px !important;
    font-weight: 700 !important;
  }

  .widget-container,
  .information-widget-resource,
  .information-widget-datetime,
  .information-widget-logo,
  [class*="information-widget-glances"] {
    border-radius: 0 !important;
    background: var(--ctp-surface0) !important;
    border: 1px solid var(--ctp-surface1) !important;
    box-shadow: none !important;
    backdrop-filter: none !important;
    -webkit-backdrop-filter: none !important;
  }

  .information-widget-resource div[style*="width"] {
    opacity: 0.5 !important;
  }

  .information-widget-resource:nth-of-type(1) svg {
    color: var(--ctp-pink) !important;
  }

  .information-widget-resource:nth-of-type(2) svg {
    color: var(--ctp-mauve) !important;
  }

  .information-widget-resource:nth-of-type(3) svg {
    color: var(--ctp-blue) !important;
  }

  .information-widget-resource:nth-of-type(4) svg {
    color: var(--ctp-green) !important;
  }

  @media (max-width: 900px) {
    .services-group ul {
      grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
    }
  }

  @media (max-width: 600px) {
    .services-group ul {
      grid-template-columns: 1fr !important;
    }
  }
''
