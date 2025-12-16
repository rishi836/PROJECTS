export default function initmarketdata() {
    setInterval(() => { 
      const fakeData = {
        price: (100 + Math.random() * 10).toFixed(2),
        time: new Date().toLocaleTimeString()
      };
      document.dispatchEvent(new CustomEvent('market-update', { detail: fakeData }));
    }, 1000);
  }
  