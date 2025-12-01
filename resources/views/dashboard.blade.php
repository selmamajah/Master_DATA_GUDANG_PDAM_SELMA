@extends('layouts.app')

@section('content')
@push('styles')
<style>
/* Hilangkan scroll horizontal halaman */
html, body {
    overflow-x: hidden;
}
/* Style scrollbar dark mode */
::-webkit-scrollbar {
    width: 8px;
    height: 8px;
}
::-webkit-scrollbar-track {
    background: #1f2937; /* bg-gray-800 */
}
::-webkit-scrollbar-thumb {
    background: #4B5563; /* bg-gray-600 */
    border-radius: 4px;
}
::-webkit-scrollbar-thumb:hover {
    background: #6B7280; /* bg-gray-500 */
}
</style>
@endpush

<div class="overflow-x-hidden">
    
    {{-- PERBAIKAN: Layout Header & Filter --}}
    <div class="flex flex-col md:flex-row justify-between items-start gap-4 mb-6">
        <div>
            <h1 class="text-2xl font-bold text-white">
                Selamat Datang di Sistem Master Data
            </h1>
            <p class="text-sm text-gray-400">Ikhtisar data master Anda.</p>
        </div>
        <div class="flex-shrink-0 w-full md:w-auto">
            <form action="{{ route('dashboard.filter') }}" method="GET" class="flex gap-2 w-full md:w-auto">
                <select name="time" id="timeFilter" class="flex-1 rounded-md border-gray-700 bg-gray-800 text-white shadow-sm focus:border-gray-500 focus:ring focus:ring-gray-500 focus:ring-opacity-50">
                    <option value="today" {{ (isset($time) && $time == 'today') ? 'selected' : '' }}>Hari Ini</option>
                    <option value="week" {{ (isset($time) && $time == 'week') ? 'selected' : '' }}>Minggu Ini</option>
                    <option value="month" {{ (isset($time) && $time == 'month') ? 'selected' : '' }}>Bulan Ini</option>
                    <option value="all" {{ (isset($time) && $time == 'all') ? 'selected' : '' }}>Semua Data</option>
                </select>
                <button type="submit" class="px-4 py-2 bg-gray-200 text-gray-900 rounded-md hover:bg-gray-300 font-medium focus:outline-none focus:ring-2 focus:ring-gray-400 focus:ring-offset-2 focus:ring-offset-gray-900">
                    Filter
                </button>
            </form>
        </div>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        {{-- PERBAIKAN: 'max-w-md mx-auto' dihapus agar kartu mengisi grid --}}
        <div class="bg-gray-900 shadow rounded-xl p-5 w-full transition-all hover:shadow-lg border border-gray-700">
            <div class="flex justify-between mb-3">
                <h2 class="text-lg font-semibold text-gray-300">Total Barang</h2>
                <a href="{{ route('barang.index') }}" class="text-gray-400 text-sm hover:text-white hover:underline">Lihat Detail</a>
            </div>
            <div class="flex items-end justify-between">
                <div class="text-4xl font-bold text-white">{{ $totalBarang }}</div>
                <div class="text-sm text-gray-400">
                    @if($lastBarangUpdate)
                        Diperbarui {{ $lastBarangUpdate->diffForHumans() }}
                    @else
                        Belum ada data
                    @endif
                </div>
            </div>
            <div class="mt-3 h-2 bg-gray-800 rounded-full overflow-hidden">
                <div class="h-full bg-green-500" style="width: 100%"></div>
            </div>
        </div>

        {{-- PERBAIKAN: 'max-w-md mx-auto' dihapus agar kartu mengisi grid --}}
        <div class="bg-gray-900 shadow rounded-xl p-5 w-full transition-all hover:shadow-lg border border-gray-700">
            <div class="flex justify-between mb-3">
                <h2 class="text-lg font-semibold text-gray-300">Total Pegawai</h2>
                <a href="{{ route('pegawai.index') }}" class="text-gray-400 text-sm hover:text-white hover:underline">Lihat Detail</a>
            </div>
            <div class="flex items-end justify-between">
                <div class="text-4xl font-bold text-white">{{ $totalPegawai }}</div>
                <div class="text-sm text-gray-400">
                    @if($lastPegawaiUpdate)
                        Diperbarui {{ $lastPegawaiUpdate->diffForHumans() }}
                    @else
                        Belum ada data
                    @endif
                </div>
            </div>
            <div class="mt-3 h-2 bg-gray-800 rounded-full overflow-hidden">
                <div class="h-full bg-blue-500" style="width: 100%"></div>
            </div>
        </div>
    </div>

    <div class="mt-10 grid grid-cols-1 md:grid-cols-2 gap-6">
        {{-- PERBAIKAN: 'max-w-md mx-auto' dihapus dan p-4 diubah ke p-5 --}}
        <div class="bg-gray-900 shadow rounded-xl p-5 w-full transition-all hover:shadow-lg border border-gray-700">
            <div class="flex justify-between items-center mb-4">
                <h4 class="font-semibold text-gray-200">Barang Terbaru</h4>
                <span class="text-xs text-gray-400">Terakhir ditambahkan</span>
            </div>
            
            {{-- PERBAIKAN: Tampilan Mobile (List) --}}
            <ul class="divide-y divide-gray-800 md:hidden">
                @forelse ($recentBarang as $barang)
                <li class="py-3 flex justify-between items-center">
                    <div>
                        <p class="text-sm font-medium text-gray-100">{{ $barang->nama_barang }}</p>
                        <p class="text-xs text-gray-400">Kode: {{ $barang->kode_barang }}</p>
                        <p class="text-xs text-gray-400 mt-1">
                            @if($barang->status === 'masuk')
                                Ditambahkan {{ $barang->created_at->diffForHumans() }}
                            @elseif($barang->status === 'keluar')
                                Dikeluarkan {{ $barang->updated_at->diffForHumans() }}
                            @else
                                {{ $barang->created_at->diffForHumans() }}
                            @endif
                        </p>
                    </div>
                    <span class="px-2 py-1 text-xs font-semibold rounded-full {{ $barang->jumlah > 0 ? 'bg-green-900 text-green-300' : 'bg-red-900 text-red-300' }}">
                        Stok: {{ $barang->jumlah }}
                    </span>
                </li>
                @empty
                <li class="py-3 text-gray-500 text-sm">Tidak ada data barang terbaru.</li>
                @endforelse
            </ul>

            {{-- PERBAIKAN: Tampilan Desktop (Tabel) --}}
            <div class="hidden md:block border border-gray-700 rounded-lg overflow-x-auto">
                <table class="w-full min-w-full text-sm">
                    <thead class="bg-gray-800">
                        <tr>
                            <th class="px-4 py-3 text-left font-medium text-gray-400 uppercase tracking-wider">Nama Barang</th>
                            <th class="px-4 py-3 text-left font-medium text-gray-400 uppercase tracking-wider">Stok</th>
                            <th class="px-4 py-3 text-left font-medium text-gray-400 uppercase tracking-wider">Waktu</th>
                        </tr>
                    </thead>
                    <tbody class="bg-gray-900 divide-y divide-gray-700">
                        @forelse ($recentBarang as $barang)
                            <tr class="even:bg-gray-800 hover:bg-gray-700 transition-colors">
                                <td class="px-4 py-3">
                                    <p class="font-medium text-gray-100">{{ $barang->nama_barang }}</p>
                                    <p class="text-xs text-gray-400 font-mono">Kode: {{ $barang->kode_barang }}</p>
                                </td>
                                <td class="px-4 py-3">
                                    <span class="px-2 py-1 text-xs font-semibold rounded-full {{ $barang->jumlah > 0 ? 'bg-green-900 text-green-300' : 'bg-red-900 text-red-300' }}">
                                        {{ $barang->jumlah }}
                                    </span>
                                </td>
                                <td class="px-4 py-3 text-gray-400">
                                    @if($barang->status === 'masuk')
                                        Ditambahkan {{ $barang->created_at->diffForHumans() }}
                                    @elseif($barang->status === 'keluar')
                                        Dikeluarkan {{ $barang->updated_at->diffForHumans() }}
                                    @else
                                        {{ $barang->created_at->diffForHumans() }}
                                    @endif
                                </td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="3" class="px-4 py-5 text-center text-gray-500">Tidak ada data barang terbaru.</td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>

        {{-- PERBAIKAN: 'max-w-md mx-auto' dihapus dan p-4 diubah ke p-5 --}}
        <div class="bg-gray-900 shadow rounded-xl p-5 w-full transition-all hover:shadow-lg border border-gray-700">
            <div class="flex justify-between items-center mb-4">
                <h4 class="font-semibold text-gray-200">Pegawai Terbaru</h4>
                <span class="text-xs text-gray-400">Terakhir ditambahkan</span>
            </div>
            
            {{-- PERBAIKAN: Tampilan Mobile (List) --}}
            <ul class="divide-y divide-gray-800 md:hidden">
                @forelse ($recentPegawai as $pegawai)
                <li class="py-3">
                    <p class="text-sm font-medium text-gray-100">{{ $pegawai->nama }}</p>
                    <p class="text-xs text-gray-400">NIP: {{ $pegawai->nip }}</p>
                    <p class="text-xs text-gray-400 mt-1">Bergabung {{ $pegawai->created_at->diffForHumans() }}</p>
                </li>
                @empty
                <li class="py-3 text-gray-500 text-sm">Tidak ada data pegawai terbaru.</li>
                @endforelse
            </ul>

            {{-- PERBAIKAN: Tampilan Desktop (Tabel) --}}
            <div class="hidden md:block border border-gray-700 rounded-lg overflow-x-auto">
                <table class="w-full min-w-full text-sm">
                    <thead class="bg-gray-800">
                        <tr>
                            <th class="px-4 py-3 text-left font-medium text-gray-400 uppercase tracking-wider">Nama Pegawai</th>
                            <th class="px-4 py-3 text-left font-medium text-gray-400 uppercase tracking-wider">NIP</th>
                            <th class="px-4 py-3 text-left font-medium text-gray-400 uppercase tracking-wider">Bergabung</th>
                        </tr>
                    </thead>
                    <tbody class="bg-gray-900 divide-y divide-gray-700">
                        @forelse ($recentPegawai as $pegawai)
                            <tr class="even:bg-gray-800 hover:bg-gray-700 transition-colors">
                                <td class="px-4 py-3 font-medium text-gray-100">{{ $pegawai->nama }}</td>
                                <td class="px-4 py-3 text-gray-400 font-mono">{{ $pegawai->nip }}</td>
                                <td class="px-4 py-3 text-gray-400">{{ $pegawai->created_at->diffForHumans() }}</td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="3" class="px-4 py-5 text-center text-gray-500">Tidak ada data pegawai terbaru.</td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
@endsection