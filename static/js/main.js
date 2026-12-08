/* ============================================================
   示例科技 · 企业官网交互脚本
   功能：
     1. 轮播图（自动播放 + 左右切换 + 圆点指示）
     2. 导航栏（滚动阴影 + 移动端菜单）
     3. 联系表单验证
   ============================================================ */

document.addEventListener("DOMContentLoaded", function () {
  /* ============ 1. 轮播图 ============ */
  var carousel = document.getElementById("carousel");
  if (carousel) {
    var track = document.getElementById("carouselTrack");
    var slides = track.querySelectorAll(".carousel-slide");
    var dots = document.querySelectorAll("#carouselDots .dot");
    var prevBtn = document.getElementById("carouselPrev");
    var nextBtn = document.getElementById("carouselNext");

    var current = 0;
    var total = slides.length;
    var timer = null;

    function goTo(index) {
      // 循环切换（首尾相连）
      current = (index + total) % total;
      track.style.transform = "translateX(-" + current * 100 + "%)";

      // 更新圆点高亮
      dots.forEach(function (dot, i) {
        dot.classList.toggle("active", i === current);
      });
    }

    function next() {
      goTo(current + 1);
    }
    function prev() {
      goTo(current - 1);
    }

    // 自动播放
    function startAuto() {
      stopAuto();
      timer = setInterval(next, 4500);
    }
    function stopAuto() {
      if (timer) clearInterval(timer);
    }

    // 绑定事件
    nextBtn.addEventListener("click", function () {
      next();
      startAuto();
    });
    prevBtn.addEventListener("click", function () {
      prev();
      startAuto();
    });

    dots.forEach(function (dot, i) {
      dot.addEventListener("click", function () {
        goTo(i);
        startAuto();
      });
    });

    // 鼠标悬停暂停自动播放
    carousel.addEventListener("mouseenter", stopAuto);
    carousel.addEventListener("mouseleave", startAuto);

    // 键盘左右键切换
    document.addEventListener("keydown", function (e) {
      if (e.key === "ArrowRight") {
        next();
        startAuto();
      }
      if (e.key === "ArrowLeft") {
        prev();
        startAuto();
      }
    });

    // 启动自动播放
    startAuto();
  }

  /* ============ 2. 导航栏 ============ */
  var navbar = document.getElementById("navbar");
  var navToggle = document.getElementById("navToggle");
  var navLinks = document.getElementById("navLinks");

  // 滚动时给导航栏加阴影
  window.addEventListener("scroll", function () {
    if (window.scrollY > 40) {
      navbar.classList.add("scrolled");
    } else {
      navbar.classList.remove("scrolled");
    }
  });

  // 移动端菜单开合
  if (navToggle) {
    navToggle.addEventListener("click", function () {
      navLinks.classList.toggle("open");
    });
  }
});
