<!DOCTYPE html>
<html lang="id" class="dark">

<head>
    <meta charset="UTF-8">
    <title>Lupa Password - Inventaris Barang</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <script src="https://cdn.tailwindcss.com"></script>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* Paksa background gelap untuk cegah "white flash" */
        html, body {
            background-color: #030712; /* bg-gray-950 */
        }
        body {
            font-family: 'Inter', sans-serif;
        }

        /* Animasi Sederhana (Opsional, tapi bagus) */
        @keyframes scaleIn {
            from { transform: scale(0.97); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }
        .animate-scaleIn { animation: scaleIn 0.4s ease-out forwards; }
    </style>
</head>

{{-- PERBAIKAN: Layout diubah ke dark mode monokrom --}}
<body class="flex items-center justify-center min-h-screen px-4 py-12 bg-gray-950">

    <div class="w-full max-w-md bg-gray-900 rounded-2xl shadow-2xl p-8 border border-gray-700 animate-scaleIn">
        <div class="text-center mb-8">
            {{-- PERBAIKAN: Header ikon diubah ke monokrom --}}
            <div class="w-20 h-20 bg-gray-800 rounded-2xl flex items-center justify-center mx-auto mb-4 border border-gray-700">
                <i class="fas fa-key text-gray-400 text-3xl"></i>
            </div>
            <h1 class="text-2xl font-bold text-white mb-1"> Lupa Password</h1>
            <p class="text-sm text-gray-400">Masukkan NIP Anda untuk menerima link reset password.</p>
        </div>

        @if (session('status'))
            {{-- PERBAIKAN: Notifikasi diubah ke dark mode --}}
            <div class="bg-green-900 border border-green-700 text-green-300 px-4 py-3 rounded-lg mb-6 text-sm text-left">
                {{ session('status') }}
            </div>
        @endif

        @if ($errors->any())
            <div class="bg-red-900 border border-red-700 text-red-300 px-4 py-3 rounded-lg mb-6 text-sm text-left">
                <ul class="list-disc list-inside">
                    @foreach ($errors->all() as $error)
                        <li>{{ $error }}</li>
                    @endforeach
                </ul>
            </div>
        @endif

        <form action="{{ route('password.email') }}" method="POST" class="space-y-5">
            @csrf
            <div>
                {{-- PERBAIKAN: Input diubah ke NIP agar konsisten dengan Login --}}
                <label for="nip" class="block text-sm font-medium text-gray-300 mb-1">NIP</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                        <i class="fas fa-id-card text-gray-500"></i>
                    </div>
                    <input type="text" id="nip" name="nip"
                        class="w-full pl-10 pr-4 py-3 border border-gray-700 bg-gray-800 text-white rounded-xl focus:ring-2 focus:ring-gray-500 focus:outline-none"
                        placeholder="Masukkan NIP Anda" value="{{ old('nip') }}" required autofocus
                        pattern="\d{8}" oninput="this.value = this.value.replace(/[^0-9]/g, '').slice(0, 8)">
                </div>
            </div>

            {{-- PERBAIKAN: Tombol diubah ke monokrom --}}
            <button type="submit"
                class="w-full bg-gray-200 hover:bg-gray-300 text-gray-900 font-semibold py-3 rounded-xl transition duration-200 focus:outline-none focus:ring-2 focus:ring-gray-400 focus:ring-offset-2 focus:ring-offset-gray-900">
                Kirim Link Reset
            </button>
        </form>

        <div class="text-center text-sm text-gray-400 mt-6">
            {{-- PERBAIKAN: Link diubah ke monokrom --}}
            <a href="{{ route('login') }}" class="hover:text-white hover:underline">← Kembali ke login</a>
        </div>
    </div>

</body>
</html>