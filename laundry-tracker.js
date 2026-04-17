// Demo order database
const orders = {
  'FS-2024-001': {
    name: 'Maria Santos',
    items: '3 shirts, 2 jeans, 5 socks',
    date: 'Feb 23, 2026 · 8:00 AM',
    currentStep: 0, // washing
    eta: 'Ready by 3:00 PM today'
  },
  'FS-2024-002': {
    name: 'Juan Dela Cruz',
    items: '6 polos, 2 trousers, linens',
    date: 'Feb 23, 2026 · 9:30 AM',
    currentStep: 1, // drying
    eta: 'Ready by 5:00 PM today'
  },
  'FS-2024-003': {
    name: 'Ana Reyes',
    items: '10 mixed garments, 2 dresses',
    date: 'Feb 22, 2026 · 2:00 PM',
    currentStep: 2, // folding
    eta: 'Ready in about 1 hour'
  },
  'FS-2024-004': {
    name: 'Carlos Bautista',
    items: '4 shirts, 1 suit jacket, socks',
    date: 'Feb 22, 2026 · 11:00 AM',
    currentStep: 3, // ready for pickup
    eta: 'Ready now — please collect anytime!'
  }
};

const steps = [
  { label: 'Washing', icon: '🫧', times: ['', '~45 min', '~30 min', 'Done'] },
  { label: 'Drying',  icon: '💨', times: ['Waiting', '', '~30 min', 'Done'] },
  { label: 'Folding', icon: '👕', times: ['Waiting', 'Waiting', '', 'Done'] },
  { label: 'Ready!',  icon: '✅', times: ['Waiting', 'Waiting', 'Waiting', ''] }
];

const statusMessages = [
  '🫧 <strong>Currently washing</strong> your clothes. We\'re using our premium, fabric-safe detergents right now.',
  '💨 <strong>Drying in progress!</strong> Your garments are in our temperature-controlled dryers — no shrinkage, guaranteed.',
  '👕 <strong>Almost done!</strong> Our team is carefully folding and packaging your clothes right now.',
  '🎉 <strong>Your order is ready for pickup!</strong> Come visit us anytime at your convenience.'
];

function demoTrack(code) {
  document.getElementById('tracking-input').value = code;
  trackOrder();
}

function trackOrder() {
  const input = document.getElementById('tracking-input');
  const resultArea = document.getElementById('result-area');
  const code = input.value.trim().toUpperCase();

  resultArea.style.display = 'block';
  resultArea.innerHTML = `<div style="text-align:center; padding:20px; color:var(--text-mid); font-size:0.9rem;"><span class="spin"></span> Looking up your order…</div>`;

  setTimeout(() => {
    if (!orders[code]) {
      resultArea.innerHTML = `
        <div class="error-box">
          ⚠️ No order found for <strong>${code}</strong>. Please double-check your tracking number.
        </div>`;
      return;
    }

    const order = orders[code];
    const step = order.currentStep;
    const isReady = step === 3;

    let stepsHTML = steps.map((s, i) => {
      const cls = i < step ? 'done' : i === step ? 'active' : '';
      const timeLabel = step === 3 && i < 3 ? '✓ Done' : (i < step ? '✓ Done' : i === step ? 'In progress' : 'Waiting');
      return `
        <div class="step-item ${cls}">
          <div class="step-icon">${s.icon}</div>
          <div class="step-label">${s.label}</div>
          <div class="step-time">${timeLabel}</div>
        </div>`;
    }).join('');

    resultArea.innerHTML = `
      <div class="order-header">
        <div class="order-meta">
          <div>
            <div class="order-id">Order #${code}</div>
            <div class="order-date">${order.date} · ${order.items}</div>
          </div>
          <div class="status-badge ${isReady ? 'ready' : 'active'}">${isReady ? '✓ Ready' : 'In Progress'}</div>
        </div>
      </div>
      <div class="progress-steps">${stepsHTML}</div>
      <div class="status-message">
        ${statusMessages[step]}<br>
        <span style="display:inline-block; margin-top:6px; font-size:0.82rem;">🕐 ${order.eta}</span>
      </div>
    `;

    resultArea.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
  }, 900);
}

// Allow Enter key to trigger tracking
document.getElementById('tracking-input').addEventListener('keydown', function(e) {
  if (e.key === 'Enter') trackOrder();
});
