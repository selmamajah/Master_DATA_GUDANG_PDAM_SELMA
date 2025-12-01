<!DOCTYPE html>
<html lang="id" class="dark">

<head>
    <meta charset="UTF-8">
    <title>Masuk - Sistem Master Data</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    {{-- PERBAIKAN: Style diganti total agar konsisten dengan tema dark mode monokrom --}}
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #030712; /* bg-gray-950 */
            color: #E5E7EB;
            overflow: hidden; /* Mencegah scroll di body */
        }

        :root {
            --dark-bg-main: #030712;
            --dark-bg-container: #111827; /* bg-gray-900 */
            --dark-bg-card-left: #1F2937; /* bg-gray-800 */
            --dark-bg-card-right: #111827; /* bg-gray-900 */
            --dark-bg-input: #1F2937; /* bg-gray-800 */
            --text-light: #F9FAFB;
            --text-medium: #D1D5DB;
            --text-dark: #9CA3AF;
            --border-gray: #374151; /* border-gray-700 */
            --accent-gray-light: #E5E7EB; /* gray-200 */
            --accent-gray-hover: #F3F4F6; /* gray-100 */
            --focus-ring-gray: rgba(156, 163, 175, 0.4);
            --highlight-gray: #F9FAFB; /* gray-50 */
            --error-bg-dark: rgba(220, 38, 38, 0.1);
            --error-text-dark: #f87171;
        }
        
        .bg-main { background-color: var(--dark-bg-main); }
        .bg-container-dark { background-color: var(--dark-bg-container); }
        .bg-card-left { background-color: var(--dark-bg-card-left); }
        .bg-card-right { background-color: var(--dark-bg-card-right); }
        .text-light { color: var(--text-light); }
        .text-medium { color: var(--text-medium); }
        .text-dark { color: var(--text-dark); }
        .border-gray { border-color: var(--border-gray); }
        .bg-accent-light { background-color: var(--accent-gray-light); }
        .hover\:bg-accent-hover:hover { background-color: var(--accent-gray-hover); }
        .text-accent-light { color: var(--text-dark); } /* Link abu-abu */
        .hover\:text-light:hover { color: var(--text-light); }
        
        @keyframes fadeInSlideUp {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes scaleIn {
            from { transform: scale(0.98); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }
        @keyframes subtleBgShift {
            0% { background-color: #1F2937; } /* gray-800 */
            50% { background-color: #2b3546; } /* sedikit lebih terang */
            100% { background-color: #1F2937; } /* gray-800 */
        }
        @keyframes slowRotate {
            from { transform: rotate(-10deg); }
            to { transform: rotate(10deg); }
        }

        .animate-fadeInSlideUp { animation: fadeInSlideUp 0.6s ease-out forwards; }
        .animate-scaleIn { animation: scaleIn 0.5s ease-out forwards; }

        .input-field {
            background-color: var(--dark-bg-input);
            color: var(--text-light);
            border: 1px solid var(--border-gray);
            transition: border-color 0.2s ease, box-shadow 0.2s ease, background-color 0.2s ease;
        }
        .input-field::placeholder { color: var(--text-dark); }
        .input-field:focus {
            border-color: var(--border-gray);
            box-shadow: 0 0 0 2px var(--focus-ring-gray);
            background-color: #374151; /* gray-700 */
            outline: none;
        }

        .left-col-bg {
            animation: subtleBgShift 15s ease infinite alternate;
        }

        .floating-watermark {
            position: absolute;
            bottom: -50px;
            right: -50px;
            opacity: 0.03;
            font-size: 18rem;
            color: var(--text-dark);
            z-index: 0;
            animation: slowRotate 25s linear infinite alternate;
        }
        
        .login-container {
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
        }
        .login-card {
            max-height: 95vh;
            height: auto;
        }
        @media (max-height: 700px) {
            .login-card { max-height: 98vh; }
            .compact-spacing { padding: 1rem !important; }
            .compact-title { font-size: 1.5rem !important; margin-bottom: 0.5rem !important; }
            .compact-form { margin-top: 1rem !important; margin-bottom: 1rem !important; }
        }

        [x-cloak] { display: none !important; }
    </style>
</head>

<body class="bg-main">

    <div class="login-container">
        <div class="relative w-full max-w-5xl bg-container-dark rounded-xl shadow-2xl overflow-hidden flex flex-col lg:flex-row login-card animate-scaleIn">

            <i class="fas fa-database floating-watermark hidden lg:block"></i>
            
            <div class="relative lg:w-1/2 p-6 lg:p-10 compact-spacing flex flex-col justify-center text-light bg-card-left overflow-hidden left-col-bg">
                <div class="relative z-10">
                    <div class="flex items-center mb-4 animate-fadeInSlideUp" style="animation-delay: 0.1s;">
                        <div class="w-10 h-10 bg-gray-800 rounded-lg flex items-center justify-center mr-3">
                             <i class="fas fa-database text-gray-300 text-xl"></i>
                        </div>
                        <span class="text-xl font-bold text-light">Master Data</span>
                    </div>
                    <h1 class="text-3xl sm:text-4xl font-extrabold leading-tight mb-3 tracking-tight animate-fadeInSlideUp compact-title" style="animation-delay: 0.2s;">
                        Pusat Data <span class="text-highlight-gray">Terintegrasi</span>
                    </h1>
                    <p class="text-base text-medium animate-fadeInSlideUp" style="animation-delay: 0.3s;">
                        Masuk untuk mengelola data master barang, pegawai, dan divisi perusahaan.
                    </p>
                </div>
            </div>

            <div class="lg:w-1/2 p-6 lg:p-10 compact-spacing flex flex-col justify-center bg-card-right relative z-10">
                <div class="text-center mb-6 compact-form animate-fadeInSlideUp" style="animation-delay: 0.4s;">
                    <h2 class="text-2xl font-bold text-light mb-2">Selamat Datang</h2>
                    <p class="text-medium text-sm">Masuk ke Sistem Master Data</p>
                </div>

                @if ($errors->any())
                <div class="bg-opacity-20 bg-red-500 border border-red-500 text-error-text-dark p-3 rounded-lg mb-4 text-sm animate-fadeInSlideUp" style="animation-delay: 0.5s;">
                    <div class="flex items-center">
                        <i class="fas fa-exclamation-circle mr-3"></i>
                        <div>
                            @foreach ($errors->all() as $error)
                                <p>{{ $error }}</p>
                            @endforeach
                        </div>
                    </div>
                </div>
                @endif

                <form method="POST" action="{{ route('login') }}" class="space-y-5">
                    @csrf

                    <div class="animate-fadeInSlideUp" style="animation-delay:0.4s;">
                        <label for="nip" class="block text-sm font-medium text-medium mb-1.5">NIP</label>
                        <div class="relative">
                            <div class="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none">
                                <i class="fas fa-id-card text-dark text-sm"></i>
                            </div>
                            <input type="text" id="nip" name="nip"
                                class="w-full pl-10 pr-4 py-3 border border-slate-200 rounded-xl input-field focus:border-primary-500 focus:ring-primary-500"
                                placeholder="Masukan NIP" value="{{ old('nip') }}" required autofocus>
                        </div>
                    </div>

                    <div class="animate-fadeInSlideUp" style="animation-delay:0.5s;">
                        <label for="password" class="block text-sm font-medium text-medium mb-1.5">Kata Sandi</label>
                        <div class="relative">
                            <div class="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none">
                                <i class="fas fa-lock text-dark text-sm"></i>
                            </div>
                            <input type="password" id="password" name="password"
                                class="w-full pl-10 pr-10 py-3 border border-slate-200 rounded-xl input-field focus:border-primary-500 focus:ring-primary-500"
                                placeholder="••••••••" required>
                            <button type="button" class="absolute inset-y-0 right-0 pr-3.5 flex items-center text-dark hover:text-medium transition-colors duration-150"
                                id="togglePassword">
                                <i class="fas fa-eye text-sm" id="toggleIcon"></i>
                            </button>
                        </div>
                    </div>

                    <div class="flex items-center justify-between text-sm animate-fadeInSlideUp" style="animation-delay:0.6s;">
                        <label class="inline-flex items-center">
                            <input type="checkbox" name="remember"
                                class="h-4 w-4 text-accent-light border-gray rounded focus:ring-gray bg-card focus:ring-opacity-50 focus:ring-offset-0">
                            <span class="ml-2 text-medium">Ingat saya</span>
                        </label>
                        <a href="{{ route('password.request') }}"
                            class="text-accent-light hover:text-light font-medium transition-colors duration-150">Lupa kata sandi?</a>
                    </div>

                    <button type="submit"
                        class="w-full bg-accent-light text-gray-900 py-3 px-4 rounded-xl font-semibold hover:bg-accent-hover transition-all duration-200 shadow-lg hover:shadow-xl focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-400 focus:ring-offset-gray-900 animate-fadeInSlideUp"
                        style="animation-delay:0.7s;">
                        Masuk
                        <i class="fas fa-arrow-right ml-2"></i>
                    </button>
                </form>

                <div class="text-center text-sm text-gray-500 mt-6 animate-fadeInSlideUp" style="animation-delay:1s;">
                    <p>Akun hanya diberikan oleh perusahaan. Silakan hubungi bagian kepegawaian terkait.</p>
                </div>
            </div>
        </div>
    </div>

    <script src="https://unpkg.com/alpinejs@3.x.x/dist/cdn.min.js" defer></script>
    <script>
        // Toggle password visibility
        const passwordInput = document.querySelector('#password');
        const toggleButton = document.querySelector('#togglePassword');
        const toggleIcon = document.querySelector('#toggleIcon');

        if (passwordInput && toggleButton) {
            toggleButton.addEventListener('click', function () {
                const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
                password.setAttribute('type', type);
                
                // Toggle icon
                if (type === 'text') {
                    toggleIcon.classList.remove('fa-eye');
                    toggleIcon.classList.add('fa-eye-slash');
                } else {
                    toggleIcon.classList.remove('fa-eye-slash');
                    toggleIcon.classList.add('fa-eye');
                }
            });
        }
    </script>
</body>
</html>