<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Марк & Бальжин ❤️</title>
<style>
  /* ===== БАЗОВЫЕ СТИЛИ ===== */
  * { margin: 0; padding: 0; box-sizing: border-box; }
  html { scroll-behavior: smooth; }
  body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: #0f0c29;
    background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
    color: #fff;
    overflow-x: hidden;
  }

  /* ===== АНИМИРОВАННЫЙ ФОН ===== */
  .bg-animate {
    position: fixed;
    top: 0; left: 0; width: 100%; height: 100%;
    z-index: -1;
    background: radial-gradient(circle at 15% 50%, rgba(255, 65, 108, 0.15), transparent 50%),
                radial-gradient(circle at 85% 30%, rgba(255, 75, 43, 0.15), transparent 50%);
    animation: pulseBg 8s ease-in-out infinite alternate;
  }
  @keyframes pulseBg {
    0% { transform: scale(1); }
    100% { transform: scale(1.1); }
  }

  /* ===== ТИТУЛЬНЫЙ ЭКРАН ===== */
  .hero {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 20px;
    position: relative;
  }
  
  .hero h1 {
    font-size: clamp(3rem, 8vw, 6rem);
    font-weight: 900;
    line-height: 1.2;
    margin-bottom: 20px;
    background: linear-gradient(to right, #ff416c, #ff4b2b, #ff416c);
    background-size: 200% auto;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: gradientText 3s linear infinite;
    text-shadow: 0 0 40px rgba(255, 65, 108, 0.3);
  }
  @keyframes gradientText {
    to { background-position: 200% center; }
  }

  .hero h1 .amp {
    font-size: 0.8em;
    display: inline-block;
    animation: pulse 2s infinite;
  }
  @keyframes pulse {
    0%, 100% { transform: scale(1); }
    50% { transform: scale(1.2); color: #fff; }
  }

  .hero p {
    font-size: clamp(1.1rem, 3vw, 1.5rem);
    max-width: 600px;
    line-height: 1.6;
    color: rgba(255, 255, 255, 0.8);
    margin-bottom: 40px;
    animation: fadeIn 2s ease-out;
  }

  .scroll-btn {
    padding: 15px 40px;
    border: 2px solid #ff416c;
    border-radius: 50px;
    color: #fff;
    text-decoration: none;
    font-weight: 600;
    font-size: 1.1rem;
    transition: all 0.3s;
    box-shadow: 0 0 20px rgba(255, 65, 108, 0.4);
    background: rgba(255, 65, 108, 0.1);
    backdrop-filter: blur(5px);
  }
  .scroll-btn:hover {
    background: #ff416c;
    box-shadow: 0 0 40px rgba(255, 65, 108, 0.8);
    transform: translateY(-3px);
  }

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  /* ===== СЕКЦИЯ ФАКТОВ ===== */
  .facts-section {
    padding: 100px 20px;
    max-width: 1200px;
    margin: 0 auto;
  }

  .section-title {
    text-align: center;
    font-size: clamp(2rem, 5vw, 3.5rem);
    margin-bottom: 60px;
    color: #fff;
    position: relative;
    display: inline-block;
    left: 50%;
    transform: translateX(-50%);
  }
  .section-title::after {
    content: '';
    position: absolute;
    bottom: -15px;
    left: 50%;
    transform: translateX(-50%);
    width: 80px;
    height: 4px;
    background: #ff416c;
    border-radius: 2px;
    box-shadow: 0 0 15px #ff416c;
  }

  .cards-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 30px;
  }

  .fact-card {
    background: rgba(255, 255, 255, 0.05);
    border: 1px solid rgba(255, 255, 255, 0.1);
    border-radius: 20px;
    padding: 30px;
    backdrop-filter: blur(10px);
    transition: all 0.4s ease;
    position: relative;
    overflow: hidden;
  }
  .fact-card::before {
    content: '';
    position: absolute;
    top: 0; left: -100%;
    width: 100%; height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.05), transparent);
    transition: left 0.5s ease;
  }
  .fact-card:hover::before { left: 100%; }
  .fact-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 20px 40px rgba(255, 65, 108, 0.2);
    border-color: rgba(255, 65, 108, 0.4);
  }

  .fact-icon {
    font-size: 3rem;
    margin-bottom: 20px;
    display: inline-block;
    filter: drop-shadow(0 0 15px rgba(255, 65, 108, 0.5));
  }

  .fact-card h3 {
    font-size: 1.4rem;
    margin-bottom: 15px;
    color: #ffb8c6;
  }

  .fact-card p {
    color: rgba(255, 255, 255, 0.75);
    line-height: 1.6;
    font-size: 1rem;
  }

  /* ===== ПОДВАЛ / ФИНАЛ ===== */
  .final-section {
    padding: 100px 20px 150px;
    text-align: center;
    position: relative;
  }

  .final-section h2 {
    font-size: clamp(2rem, 4vw, 3rem);
    margin-bottom: 20px;
    background: linear-gradient(to right, #ff416c, #ff4b2b);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
  }

  .final-section p {
    font-size: 1.2rem;
    color: rgba(255, 255, 255, 0.8);
    max-width: 600px;
    margin: 0 auto 40px;
    line-height: 1.7;
  }

  .love-btn {
    padding: 18px 50px;
    background: linear-gradient(45deg, #ff416c, #ff4b2b);
    border: none;
    border-radius: 50px;
    color: #fff;
    font-size: 1.2rem;
    font-weight: 700;
    cursor: pointer;
    box-shadow: 0 10px 30px rgba(255, 65, 108, 0.4);
    transition: all 0.3s;
    position: relative;
    overflow: hidden;
  }
  .love-btn:hover {
    transform: scale(1.05);
    box-shadow: 0 15px 40px rgba(255, 65, 108, 0.7);
  }

  /* Сердечки при клике */
  .heart-particle {
    position: fixed;
    pointer-events: none;
    font-size: 2rem;
    z-index: 9999;
    animation: flyUp 2s ease-out forwards;
  }
  @keyframes flyUp {
    0% { transform: translateY(0) scale(1); opacity: 1; }
    100% { transform: translateY(-100vh) scale(0) rotate(360deg); opacity: 0; }
  }

  /* ===== АДАПТИВ ===== */
  @media (max-width: 768px) {
    .hero h1 { font-size: 3rem; }
    .cards-grid { grid-template-columns: 1fr; }
  }
</style>
</head>
<body>

<div class="bg-animate"></div>

<!-- ТИТУЛЬНЫЙ ЭКРАН -->
<header class="hero">
  <h1>
    Марк <span class="amp">❤</span> Бальжин
  </h1>
  <p>История о самой идеальной, красивой и невероятной паре на свете. Два сердца, которые бьются в унисон.</p>
  <a href="#facts" class="scroll-btn">Узнать наши секреты ↓</a>
</header>

<!-- СЕКЦИЯ ФАКТОВ -->
<section class="facts-section" id="facts">
  <h2 class="section-title">Почему мы — лучшая пара?</h2>
  
  <div class="cards-grid">
    
    <div class="fact-card">
      <span class="fact-icon">🧠</span>
      <h3>Телепатия на расстоянии</h3>
      <p>Факт: Марк и Бальжин могут одновременно написать друг другу одно и то же слово с вероятностью 99%. Ученые в шоке, мы просто любим друг друга.</p>
    </div>

    <div class="fact-card">
      <span class="fact-icon">☕</span>
      <h3>Идеальный баланс</h3>
      <p>Марк знает, сколько сахара Бальжин кладет в кофе, а Бальжин всегда угадывает настроение Марка по одному лишь взгляду. Идеальная команда.</p>
    </div>

    <div class="fact-card">
      <span class="fact-icon">😂</span>
      <h3>Смех до упаду</h3>
      <p>По статистике, 90% шуток Марка кажутся смешными только Бальжин. И это взаимно. В их вселенной шутки про "курочку" — это высший юмор.</p>
    </div>

    <div class="fact-card">
      <span class="fact-icon">🧲</span>
      <h3>Магнитная сила</h3>
      <p>Куда бы они ни пошли, они всегда идут рядом, держась за руки. Расстояние между ними не превышает 50 сантиметров. Проверено.</p>
    </div>

    <div class="fact-card">
      <span class="fact-icon">🛡️</span>
      <h3>Непробиваемая броня</h3>
      <p>Любые проблемы, ссоры или плохая погода разбиваются об их взаимную поддержку. Вместе они могут свернуть горы (или съесть три пиццы за вечер).</p>
    </div>

    <div class="fact-card">
      <span class="fact-icon">✨</span>
      <h3>Звездная совместимость</h3>
      <p>Астрологи подтверждают: их союз — это 100% попадание. А мы и без астрологов знаем, что Марк и Бальжин созданы друг для друга.</p>
    </div>

  </div>
</section>

<!-- ФИНАЛЬНАЯ СЕКЦИЯ -->
<section class="final-section">
  <h2>Самые лучшие. Навсегда.</h2>
  <p>Марк, Бальжин — вы пример того, как должна выглядеть настоящая любовь. Берегите друг друга и свои чувства!</p>
  <button class="love-btn" onclick="createHearts()">Нажми для любви ❤️</button>
</section>

<script>
  // Функция для создания летящих сердечек при клике на кнопку
  function createHearts() {
    for (let i = 0; i < 15; i++) {
      setTimeout(() => {
        const heart = document.createElement('div');
        heart.classList.add('heart-particle');
        
        // Разные эмодзи для разнообразия
        const emojis = ['❤️', '💖', '💘', '💝', '💕'];
        heart.innerText = emojis[Math.floor(Math.random() * emojis.length)];
        
        // Случайная позиция по горизонтали
        heart.style.left = Math.random() * 100 + 'vw';
        heart.style.bottom = '-50px';
        
        // Случайный размер
        const size = Math.random() * 2 + 1;
        heart.style.fontSize = size + 'rem';

        document.body.appendChild(heart);

        // Удаляем сердечко после завершения анимации
        setTimeout(() => {
          heart.remove();
        }, 2000);
      }, i * 100); // Задержка для эффекта "очереди"
    }
  }
</script>

</body>
</html>
