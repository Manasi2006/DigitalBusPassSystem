let currentIndex = 0;
    const totalImages = 6;
    const carousel = document.getElementById("carousel");
    const dots = document.querySelectorAll(".dot");

    function moveCarousel(direction) {
        currentIndex = (currentIndex + direction + totalImages) % totalImages;
        updateCarousel();
    }

    function setPosition(index) {
        currentIndex = index;
        updateCarousel();
    }

    function updateCarousel() {
        const offset = currentIndex * -220; // Each image width + margin (200px + 20px)
        carousel.style.transform = `translateX(${offset}px)`;
        dots.forEach((dot, index) => {
            dot.classList.toggle("active", index === currentIndex);
        });
    }

    // Initialize the first dot as active
    updateCarousel();