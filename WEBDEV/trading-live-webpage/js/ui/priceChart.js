import Chart from 'chart.js/auto';

export default function initPriceChart() {
  const ctx = document.getElementById('price-chart').getContext('2d');
  const chart = new Chart(ctx, {
    type: 'line',
    data: {
      labels: [],
      datasets: [{
        label: 'Price',
        data: [],
        borderColor: 'lime',
        tension: 0.1,
      }]
    },
    options: {
      scales: {
        x: { display: false },
        y: { beginAtZero: false }
      }
    }
  });

  document.addEventListener('market-update', (e) => {
    const { price, time } = e.detail;
    chart.data.labels.push(time);
    chart.data.datasets[0].data.push(price);
    chart.update();
  });
}
