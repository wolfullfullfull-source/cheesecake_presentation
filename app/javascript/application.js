// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

// 変更：DOMContentLoaded から turbo:load に変える
document.addEventListener("turbo:load", () => {
  const menuToggle = document.getElementById("menu-toggle");
  const sidebar = document.querySelector(".sidebar");

  if (menuToggle && sidebar) {
    // 1. ボタンをクリックしたときの出し入れ
    menuToggle.addEventListener("click", (e) => {
      e.preventDefault();
      menuToggle.classList.toggle("is-active");
      sidebar.classList.toggle("is-open");
    });

    // 2. メニュー内のリンクをクリックしたとき
    const sidebarLinks = sidebar.querySelectorAll("a");
    sidebarLinks.forEach(link => {
      link.addEventListener("click", () => {
        menuToggle.classList.remove("is-active");
        sidebar.classList.remove("is-open");
      });
    });
  }
});