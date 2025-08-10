<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Computer and Accessories Store</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="js/tailwind-config.js"></script>
    <%-- <link rel="stylesheet" href="css/style.css"> --%>
</head>
<body class="bg-gray-50 dark:bg-gray-900 transition-colors duration-300">
    
    <%@ include file="header2.jsp" %>
    <%-- <%@include file="header.jsp" %> --%>
    
    <!-- Hero Section -->
    <section class="relative bg-gradient-to-br from-blue-600 via-purple-600 to-indigo-700 dark:from-gray-800 dark:via-gray-900 dark:to-gray-800 text-white py-20">
        <div class="absolute inset-0 bg-black opacity-10 dark:opacity-30"></div>
        <div class="relative container mx-auto px-6">
            <div class="text-center animate-fade-in">
                <div class="hidden sm:mb-8 sm:flex sm:justify-center">
                    <div class="relative rounded-full px-4 py-2 text-sm bg-white/10 backdrop-blur-sm ring-1 ring-white/20 hover:ring-white/30 transition-all duration-300">
                        🚀 New Arrivals - Latest Tech Products Available Now
                    </div>
                </div>
                <h1 class="text-5xl md:text-7xl font-bold mb-6 bg-gradient-to-r from-white to-blue-100 bg-clip-text text-transparent">
                    Your Tech Journey
                    <span class="block text-4xl md:text-6xl mt-2">Starts Here</span>
                </h1>
                <p class="text-xl md:text-2xl text-blue-100 max-w-3xl mx-auto leading-relaxed mb-8">
                    Discover premium computer components, gaming accessories, and cutting-edge technology solutions. 
                    Quality products, expert support, and competitive prices.
                </p>
                <div class="flex flex-col sm:flex-row gap-4 justify-center">
                    <a href="#products" class="bg-white text-blue-600 px-8 py-3 rounded-lg font-semibold hover:bg-gray-100 transition-colors duration-300 transform hover:scale-105">
                        Explore Products
                    </a>
                    <a href="about.jsp" class="border-2 border-white text-white px-8 py-3 rounded-lg font-semibold hover:bg-white hover:text-blue-600 transition-colors duration-300">
                        Learn More
                    </a>
                </div>
            </div>
        </div>
        <div aria-hidden="true" class="absolute inset-x-0 top-[calc(100%-13rem)] -z-10 transform-gpu overflow-hidden blur-3xl sm:top-[calc(100%-30rem)]">
            <div style="clip-path: polygon(74.1% 44.1%, 100% 61.6%, 97.5% 26.9%, 85.5% 0.1%, 80.7% 2%, 72.5% 32.5%, 60.2% 62.4%, 52.4% 68.1%, 47.5% 58.3%, 45.2% 34.5%, 27.5% 76.7%, 0.1% 64.9%, 17.9% 100%, 27.6% 76.8%, 76.1% 97.7%, 74.1% 44.1%)" class="relative left-[calc(50%+3rem)] aspect-[1155/678] w-[36.125rem] -translate-x-1/2 bg-gradient-to-tr from-[#ff80b5] to-[#9089fc] opacity-30 sm:left-[calc(50%+36rem)] sm:w-[72.1875rem]"></div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="py-16 bg-white dark:bg-gray-800">
        <div class="container mx-auto px-6">
            <div class="grid md:grid-cols-3 gap-8">
                <div class="text-center animate-slide-up">
                    <div class="w-16 h-16 bg-blue-100 dark:bg-blue-900 rounded-full flex items-center justify-center mx-auto mb-4">
                        <svg class="w-8 h-8 text-blue-600 dark:text-blue-400" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M11.3 1.046A1 1 0 0112 2v5h4a1 1 0 01.82 1.573l-7 10A1 1 0 018 18v-5H4a1 1 0 01-.82-1.573l7-10a1 1 0 011.12-.38z" clip-rule="evenodd"/>
                        </svg>
                    </div>
                    <h3 class="text-xl font-semibold text-gray-900 dark:text-white mb-2">Fast Performance</h3>
                    <p class="text-gray-600 dark:text-gray-300">High-quality components for optimal speed and reliability</p>
                </div>
                <div class="text-center animate-slide-up">
                    <div class="w-16 h-16 bg-green-100 dark:bg-green-900 rounded-full flex items-center justify-center mx-auto mb-4">
                        <svg class="w-8 h-8 text-green-600 dark:text-green-400" fill="currentColor" viewBox="0 0 20 20">
                            <path d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                        </svg>
                    </div>
                    <h3 class="text-xl font-semibold text-gray-900 dark:text-white mb-2">Quality Assured</h3>
                    <p class="text-gray-600 dark:text-gray-300">All products tested and guaranteed for quality</p>
                </div>
                <div class="text-center animate-slide-up">
                    <div class="w-16 h-16 bg-purple-100 dark:bg-purple-900 rounded-full flex items-center justify-center mx-auto mb-4">
                        <svg class="w-8 h-8 text-purple-600 dark:text-purple-400" fill="currentColor" viewBox="0 0 20 20">
                            <path d="M13 6a3 3 0 11-6 0 3 3 0 016 0zM18 8a2 2 0 11-4 0 2 2 0 014 0zM14 15a4 4 0 00-8 0v3h8v-3z"/>
                        </svg>
                    </div>
                    <h3 class="text-xl font-semibold text-gray-900 dark:text-white mb-2">Expert Support</h3>
                    <p class="text-gray-600 dark:text-gray-300">24/7 customer support for all your tech needs</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Products Section -->
    <section id="products" class="bg-gray-50 dark:bg-gray-900 py-16">
        <div class="container mx-auto px-6">
            <div class="text-center mb-12">
                <h2 class="text-4xl font-bold text-gray-900 dark:text-white mb-4">
                    Latest <span class="text-blue-600 dark:text-blue-400">Products</span>
                </h2>
                <p class="text-lg text-gray-600 dark:text-gray-300 max-w-2xl mx-auto">
                    Discover our newest arrivals featuring cutting-edge technology and premium quality components
                </p>
            </div>

            <div class="grid grid-cols-1 gap-x-6 gap-y-10 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 xl:gap-x-8">
                <!-- Product 1 -->
                <div class="group bg-white dark:bg-gray-800 rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
                    <div class="aspect-square w-full overflow-hidden rounded-t-xl bg-gray-200 dark:bg-gray-700">
                        <img src="https://images.unsplash.com/photo-1593642632823-8f785ba67e45?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" 
                             alt="Gaming Laptop" 
                             class="h-full w-full object-cover object-center group-hover:opacity-75 transition-opacity duration-300" />
                    </div>
                    <div class="p-4">
                        <h3 class="text-lg font-semibold text-gray-900 dark:text-white mb-2">Gaming Laptop Pro</h3>
                        <p class="text-sm text-gray-600 dark:text-gray-300 mb-3">High-performance gaming laptop with RTX graphics</p>
                        <div class="flex items-center justify-between">
                            <span class="text-2xl font-bold text-blue-600 dark:text-blue-400">$1,299</span>
                            <button class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm font-medium transition-colors duration-300">
                                Add to Cart
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Product 2 -->
                <div class="group bg-white dark:bg-gray-800 rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
                    <div class="aspect-square w-full overflow-hidden rounded-t-xl bg-gray-200 dark:bg-gray-700">
                        <img src="https://images.unsplash.com/photo-1547082299-de196ea013d6?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" 
                             alt="Mechanical Keyboard" 
                             class="h-full w-full object-cover object-center group-hover:opacity-75 transition-opacity duration-300" />
                    </div>
                    <div class="p-4">
                        <h3 class="text-lg font-semibold text-gray-900 dark:text-white mb-2">RGB Mechanical Keyboard</h3>
                        <p class="text-sm text-gray-600 dark:text-gray-300 mb-3">Customizable RGB backlight with tactile switches</p>
                        <div class="flex items-center justify-between">
                            <span class="text-2xl font-bold text-blue-600 dark:text-blue-400">$149</span>
                            <button class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm font-medium transition-colors duration-300">
                                Add to Cart
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Product 3 -->
                <div class="group bg-white dark:bg-gray-800 rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
                    <div class="aspect-square w-full overflow-hidden rounded-t-xl bg-gray-200 dark:bg-gray-700">
                        <img src="https://images.unsplash.com/photo-1593642634315-48f5414c3ad9?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" 
                             alt="Gaming Mouse" 
                             class="h-full w-full object-cover object-center group-hover:opacity-75 transition-opacity duration-300" />
                    </div>
                    <div class="p-4">
                        <h3 class="text-lg font-semibold text-gray-900 dark:text-white mb-2">Wireless Gaming Mouse</h3>
                        <p class="text-sm text-gray-600 dark:text-gray-300 mb-3">High-precision sensor with 25K DPI</p>
                        <div class="flex items-center justify-between">
                            <span class="text-2xl font-bold text-blue-600 dark:text-blue-400">$89</span>
                            <button class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm font-medium transition-colors duration-300">
                                Add to Cart
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Product 4 -->
                <div class="group bg-white dark:bg-gray-800 rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
                    <div class="aspect-square w-full overflow-hidden rounded-t-xl bg-gray-200 dark:bg-gray-700">
                        <img src="https://images.unsplash.com/photo-1593642634402-b0eb5e2eebc9?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" 
                             alt="Gaming Headset" 
                             class="h-full w-full object-cover object-center group-hover:opacity-75 transition-opacity duration-300" />
                    </div>
                    <div class="p-4">
                        <h3 class="text-lg font-semibold text-gray-900 dark:text-white mb-2">7.1 Gaming Headset</h3>
                        <p class="text-sm text-gray-600 dark:text-gray-300 mb-3">Surround sound with noise cancellation</p>
                        <div class="flex items-center justify-between">
                            <span class="text-2xl font-bold text-blue-600 dark:text-blue-400">$129</span>
                            <button class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm font-medium transition-colors duration-300">
                                Add to Cart
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Product 5 -->
                <div class="group bg-white dark:bg-gray-800 rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
                    <div class="aspect-square w-full overflow-hidden rounded-t-xl bg-gray-200 dark:bg-gray-700">
                        <img src="https://images.unsplash.com/photo-1593642634367-d91a135587b5?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" 
                             alt="SSD Storage" 
                             class="h-full w-full object-cover object-center group-hover:opacity-75 transition-opacity duration-300" />
                    </div>
                    <div class="p-4">
                        <h3 class="text-lg font-semibold text-gray-900 dark:text-white mb-2">NVMe SSD 1TB</h3>
                        <p class="text-sm text-gray-600 dark:text-gray-300 mb-3">Ultra-fast storage with 3500MB/s read</p>
                        <div class="flex items-center justify-between">
                            <span class="text-2xl font-bold text-blue-600 dark:text-blue-400">$99</span>
                            <button class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm font-medium transition-colors duration-300">
                                Add to Cart
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Product 6 -->
                <div class="group bg-white dark:bg-gray-800 rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
                    <div class="aspect-square w-full overflow-hidden rounded-t-xl bg-gray-200 dark:bg-gray-700">
                        <img src="https://images.unsplash.com/photo-1593642634524-b40b5baae6bb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" 
                             alt="Gaming Monitor" 
                             class="h-full w-full object-cover object-center group-hover:opacity-75 transition-opacity duration-300" />
                    </div>
                    <div class="p-4">
                        <h3 class="text-lg font-semibold text-gray-900 dark:text-white mb-2">27" Gaming Monitor</h3>
                        <p class="text-sm text-gray-600 dark:text-gray-300 mb-3">144Hz refresh rate with 1ms response</p>
                        <div class="flex items-center justify-between">
                            <span class="text-2xl font-bold text-blue-600 dark:text-blue-400">$299</span>
                            <button class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm font-medium transition-colors duration-300">
                                Add to Cart
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Product 7 -->
                <div class="group bg-white dark:bg-gray-800 rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
                    <div class="aspect-square w-full overflow-hidden rounded-t-xl bg-gray-200 dark:bg-gray-700">
                        <img src="https://images.unsplash.com/photo-1593642634443-5adaa066d2d5?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" 
                             alt="Graphics Card" 
                             class="h-full w-full object-cover object-center group-hover:opacity-75 transition-opacity duration-300" />
                    </div>
                    <div class="p-4">
                        <h3 class="text-lg font-semibold text-gray-900 dark:text-white mb-2">RTX 4070 Graphics Card</h3>
                        <p class="text-sm text-gray-600 dark:text-gray-300 mb-3">Ray tracing enabled with 12GB VRAM</p>
                        <div class="flex items-center justify-between">
                            <span class="text-2xl font-bold text-blue-600 dark:text-blue-400">$599</span>
                            <button class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm font-medium transition-colors duration-300">
                                Add to Cart
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Product 8 -->
                <div class="group bg-white dark:bg-gray-800 rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
                    <div class="aspect-square w-full overflow-hidden rounded-t-xl bg-gray-200 dark:bg-gray-700">
                        <img src="https://images.unsplash.com/photo-1593642634510-bf8f1c8b2d0b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" 
                             alt="Gaming Chair" 
                             class="h-full w-full object-cover object-center group-hover:opacity-75 transition-opacity duration-300" />
                    </div>
                    <div class="p-4">
                        <h3 class="text-lg font-semibold text-gray-900 dark:text-white mb-2">Ergonomic Gaming Chair</h3>
                        <p class="text-sm text-gray-600 dark:text-gray-300 mb-3">Lumbar support with adjustable features</p>
                        <div class="flex items-center justify-between">
                            <span class="text-2xl font-bold text-blue-600 dark:text-blue-400">$199</span>
                            <button class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm font-medium transition-colors duration-300">
                                Add to Cart
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="py-16 bg-gradient-to-r from-blue-600 to-purple-600 text-white">
        <div class="container mx-auto px-6 text-center">
            <h2 class="text-4xl font-bold mb-4">Ready to Upgrade Your Setup?</h2>
            <p class="text-xl mb-8 text-blue-100">
                Join thousands of satisfied customers who trust us for their tech needs
            </p>
            <div class="flex flex-col sm:flex-row gap-4 justify-center">
                <a href="#products" class="bg-white text-blue-600 px-8 py-3 rounded-lg font-semibold hover:bg-gray-100 transition-colors duration-300">
                    Shop Now
                </a>
                <a href="about.jsp" class="border-2 border-white text-white px-8 py-3 rounded-lg font-semibold hover:bg-white hover:text-blue-600 transition-colors duration-300">
                    Learn More
                </a>
            </div>
        </div>
    </section>

    <%@ include file="footer.jsp" %>

    <script>
        // Add scroll animations
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        };

        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.style.opacity = '1';
                    entry.target.style.transform = 'translateY(0)';
                }
            });
        }, observerOptions);

        // Observe all animated elements
        document.addEventListener('DOMContentLoaded', () => {
            const animatedElements = document.querySelectorAll('.animate-slide-up');
            animatedElements.forEach(el => {
                el.style.opacity = '0';
                el.style.transform = 'translateY(30px)';
                el.style.transition = 'opacity 0.6s ease-out, transform 0.6s ease-out';
                observer.observe(el);
            });
        });
    </script>
</body>
</html>
