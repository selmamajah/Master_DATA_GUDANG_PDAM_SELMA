@extends('layouts.app')

@section('title', 'Master Pegawai - Sistem Master Data')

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

/* Checkbox dark mode monokrom */
.checkbox-style {
    appearance: none;
    -webkit-appearance: none;
    -moz-appearance: none;
    width: 18px;
    height: 18px;
    border: 2px solid #4B5563; /* border-gray-600 */
    border-radius: 0.25rem;
    outline: none;
    cursor: pointer;
    position: relative;
    transition: all 0.2s;
    background-color: #1F2937; /* bg-gray-800 */
}

.checkbox-style:checked {
    background-color: #9CA3AF; /* bg-gray-400 */
    border-color: #9CA3AF; /* border-gray-400 */
}

.checkbox-style:checked::after {
    content: '✓';
    position: absolute;
    color: #111827; /* text-gray-900 */
    font-size: 12px;
    font-weight: 900;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
}

.animate-fadeIn {
    animation: fadeIn 0.3s ease-out forwards;
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(10px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}
/* Style tabel responsif dark mode */
@media (max-width: 639px) { /* sm: breakpoint */
    .responsive-table thead {
        display: none;
    }
    .responsive-table tr {
        display: block;
        margin-bottom: 1rem;
        border: 1px solid #374151;  /* border-gray-700 */
        border-radius: 0.5rem;
        background: #1F2937; /* bg-gray-800 */
        box-shadow: 0 1px 2px rgba(0,0,0,0.05);
    }
    .responsive-table td {
        display: flex;
        justify-content: space-between;
        align-items: center;
        border: none;
        border-bottom: 1px solid #374151; /* border-gray-700 */
        padding: 0.75rem 1rem;
        font-size: 0.875rem; /* 14px */
    }
    .responsive-table td:last-child {
        border-bottom: none;
    }
    .responsive-table td::before {
        content: attr(data-label);
        font-weight: 600;
        color: #9ca3af; /* text-gray-400 */
        text-transform: capitalize;
        margin-right: 1rem;
    }
}
</style>
@endpush

{{-- PERBAIKAN: Wrapper layout yang salah DIHAPUS --}}

    @if (session('success') || session('deleted') || session('error'))
        {{-- Notifikasi akan ditangani oleh layouts.app.php --}}
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                @if(session('success'))
                    showActionNotification('create', '{{ session('success') }}');
                @elseif(session('deleted'))
                    showActionNotification('delete', '{{ session('deleted') }}');
                @elseif(session('error'))
                    showActionNotification('error', '{{ session('error') }}');
                @endif
            });
        </script>
    @endif

    <form id="bulkDeleteForm" method="POST" action="{{ route('pegawai.bulk-delete') }}">
        @csrf
        @method('DELETE')
        <input type="hidden" id="bulk-ids-input" name="ids" value="">
    </form>

    {{-- PERBAIKAN: Kartu utama diubah ke dark mode --}}
    <div class="bg-gray-900 shadow-md rounded-lg overflow-hidden border border-gray-700">
        {{-- PERBAIKAN: Header diubah untuk memuat search bar --}}
        <div class="px-6 py-4 border-b border-gray-700 flex flex-col md:flex-row md:items-center md:justify-between gap-4">
            <div>
                <h2 class="text-xl font-semibold text-white">Master Pegawai</h2>
                <p class="text-sm text-gray-400 mt-1">Kelola daftar pegawai yang tersedia</p>
            </div>
            
            <div class="flex flex-col sm:flex-row sm:items-center gap-2 w-full md:w-auto">
                {{-- PERBAIKAN: Form pencarian dipindah ke sini --}}
                <form method="GET" action="{{ route('pegawai.index') }}" class="w-full sm:w-auto flex gap-2">
                    <input type="text" id="search-input" name="q" value="{{ request('q') }}"
                           placeholder="Cari nama pegawai atau NIP..." class="w-full sm:w-auto border border-gray-600 bg-gray-800 text-white rounded-md px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-gray-500">
                    <button type="submit" class="px-4 py-2 bg-gray-200 text-gray-900 rounded-md text-sm font-medium hover:bg-gray-300">
                        Cari
                    </button>
                    @if(request('q'))
                    <a href="{{ route('pegawai.index') }}" class="flex items-center px-3 py-2 bg-gray-700 rounded-md text-sm text-gray-300 hover:bg-gray-600">x</a>
                    @endif
                </form>

                {{-- PERBAIKAN: Tombol Tambah diubah ke monokrom --}}
                <a href="{{ route('pegawai.create') }}"
                   class="inline-flex items-center justify-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-gray-900 bg-gray-200 hover:bg-gray-300 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-400 focus:ring-offset-gray-900 w-full sm:w-auto">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4 mr-1" viewBox="0 0 20 20" fill="currentColor">
                        <path fill-rule="evenodd" d="M10 3a1 1 0 011 1v5h5a1 1 0 110 2h-5v5a1 1 0 11-2 0v-5H4a1 1 0 110-2h5V4a1 1 0 011-1z" clip-rule="evenodd" />
                    </svg>
                    Tambah Pegawai
                </a>
            </div>
        </div>

        <div class="px-6 py-4">
            <div id="bulk-actions" class="flex items-center justify-between mb-4 p-3 bg-red-900 bg-opacity-50 border border-red-700 rounded-lg hidden">
                <span id="selected-count" class="text-sm text-red-200 font-medium">
                    <span id="count">0</span> pegawai dipilih
                </span>
                <button type="button" id="bulk-delete-btn" onclick="openBulkDeleteModal()"
                        class="inline-flex items-center px-4 py-2 text-sm font-medium rounded-md shadow-sm text-white bg-red-600 hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                    </svg>
                    Hapus Terpilih
                </button>
            </div>

            <div class="w-full">
                <div class="hidden sm:block overflow-x-auto border border-gray-700 rounded-lg">
                    <table class="min-w-full divide-y divide-gray-700 responsive-table">
                        <thead class="bg-gray-800">
                            <tr>
                                <th class="px-4 py-3 text-left text-xs font-medium text-gray-400 uppercase tracking-wider">
                                    <div class="flex items-center space-x-2">
                                        <input type="checkbox" id="select-all" class="h-4 w-4 text-gray-400 focus:ring-gray-500 border-gray-600 bg-gray-700 rounded checkbox-style">
                                        <span>No</span>
                                    </div>
                                </th>
                                <th class="px-4 py-3 text-left text-xs font-medium text-gray-400 uppercase tracking-wider">NAMA PEGAWAI</th>
                                <th class="px-4 py-3 text-left text-xs font-medium text-gray-400 uppercase tracking-wider">NIP</th>
                                <th class="px-4 py-3 text-left text-xs font-medium text-gray-400 uppercase tracking-wider">DIVISI</th>
                                <th class="px-4 py-3 text-center text-xs font-medium text-gray-400 uppercase tracking-wider">AKSI</th>
                            </tr>
                        </thead>
                        <tbody class="bg-gray-900 divide-y divide-gray-700">
                            @php $isPaginator = $pegawais instanceof \Illuminate\Pagination\LengthAwarePaginator; @endphp
                            @forelse ($pegawais as $index => $pegawai)
                            <tr class="even:bg-gray-800 hover:bg-gray-700 transition-colors duration-150">
                                <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-400">
                                    <div class="flex items-center space-x-2">
                                        <input type="checkbox" name="ids[]" value="{{ $pegawai->id }}"
                                               class="h-4 w-4 text-gray-400 focus:ring-gray-500 border-gray-600 bg-gray-700 rounded row-checkbox checkbox-style">
                                        {{-- PERBAIKAN: Cek apakah $pegawais Paginator atau Collection --}}
                                        <span>{{ $isPaginator ? $pegawais->firstItem() + $index : $loop->iteration }}</span>
                                    </div>
                                </td>
                                <td class="px-4 py-3 whitespace-nowrap text-sm font-medium text-white">{{ $pegawai->nama }}</td>
                                <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-400 font-mono">{{ $pegawai->nip }}</td>
                                <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-300">{{ $pegawai->division->name ?? '-' }}</td>
                                <td class="px-4 py-3 whitespace-nowrap text-sm text-center">
                                    <div class="flex items-center justify-center space-x-2">
                                        <a href="{{ route('pegawai.edit', $pegawai->id) }}"
                                           class="inline-flex items-center justify-center w-8 h-8 text-gray-400 hover:text-white hover:bg-gray-700 rounded-full transition-colors duration-150"
                                           title="Edit pegawai">
                                            <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                                            </svg>
                                        </a>
                                        <button type="button"
                                                onclick="openDeleteModal('{{ route('pegawai.destroy', $pegawai->id) }}', '{{ $pegawai->nama }}', '{{ $pegawai->id }}')"
                                                class="inline-flex items-center justify-center w-8 h-8 text-gray-400 hover:text-red-500 hover:bg-red-900 hover:bg-opacity-30 rounded-full transition-colors duration-150"
                                                title="Hapus pegawai {{ $pegawai->nama }}">
                                            <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                                      d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                                            </svg>
                                        </button>
                                    </div>
                                </td>
                            </tr>
                            @empty
                            <tr>
                                <td colspan="5" class="px-4 py-12 text-center text-sm text-gray-500">
                                    <div class="flex flex-col items-center justify-center">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-12 w-12 text-gray-600 mb-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M9.172 16.172a4 4 0 015.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                                        </svg>
                                        <p class="text-gray-500 font-medium">Belum ada pegawai yang ditambahkan.</p>
                                        <p class="text-gray-500 text-xs mt-1">Klik "Tambah Pegawai" untuk menambahkan data pertama</p>
                                    </div>
                                </td>
                            </tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>

                <div class="sm:hidden flex flex-col items-center gap-4 w-full">
                    @forelse ($pegawais as $index => $pegawai)
                    <div class="bg-gray-800 rounded-lg shadow p-4 w-full max-w-[340px] flex flex-col gap-2 mx-auto border border-gray-700" data-label="Entry">
                        <div class="flex items-center justify-between">
                            <div class="flex items-center gap-2">
                                <input type="checkbox" name="ids[]" value="{{ $pegawai->id }}"
                                       class="h-4 w-4 text-gray-400 focus:ring-gray-500 border-gray-600 bg-gray-700 rounded row-checkbox checkbox-style">
                                <span class="text-xs font-semibold text-gray-400">No: {{ $isPaginator ? $pegawais->firstItem() + $index : $loop->iteration }}</span>
                            </div>
                            <div class="flex items-center gap-2">
                                <a href="{{ route('pegawai.edit', $pegawai->id) }}"
                                   class="text-gray-400 hover:text-white" title="Edit pegawai">
                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                                    </svg>
                                </a>
                                <button type="button"
                                        onclick="openDeleteModal('{{ route('pegawai.destroy', $pegawai->id) }}', '{{ $pegawai->nama }}', '{{ $pegawai->id }}')"
                                        class="text-gray-400 hover:text-red-500" title="Hapus pegawai">
                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                              d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                                    </svg>
                                </button>
                            </div>
                        </div>
                        <div>
                            <div class="text-sm font-medium text-white">{{ $pegawai->nama }}</div>
                            <div class="text-xs text-gray-400">NIP: {{ $pegawai->nip }}</div>
                            <div class="text-xs text-gray-400">Divisi: {{ $pegawai->division->name ?? '-' }}</div>
                        </div>
                    </div>
                    @empty
                    <div class="bg-gray-800 rounded-lg shadow p-6 text-center text-gray-500 w-full max-w-[340px] mx-auto border border-gray-700">
                        Belum ada pegawai yang ditambahkan.
                    </div>
                    @endforelse
                </div>
            </div>
        </div>

        {{-- PERBAIKAN: Blok Paginasi diubah total --}}
        <div class="px-6 py-4 border-t border-gray-700">
            @if ($pegawais instanceof \Illuminate\Pagination\LengthAwarePaginator && $pegawais->hasPages())
                {{-- Jika ada Paginasi --}}
                <div class="flex items-center justify-between">
                    <div class="text-sm text-gray-400">
                        Menampilkan {{ $pegawais->firstItem() }} sampai {{ $pegawais->lastItem() }} dari {{ $pegawais->total() }} hasil
                    </div>
                    <div class="flex space-x-1">
                        @if ($pegawais->onFirstPage())
                        <span class="px-3 py-1 rounded-lg border border-gray-700 text-gray-600 cursor-not-allowed">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
                        </span>
                        @else
                        <a href="{{ $pegawais->previousPageUrl() }}" class="px-3 py-1 rounded-lg border border-gray-700 text-gray-300 hover:bg-gray-800 transition-colors">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
                        </a>
                        @endif
                        
                        @if ($pegawais->hasMorePages())
                        <a href="{{ $pegawais->nextPageUrl() }}" class="px-3 py-1 rounded-lg border border-gray-700 text-gray-300 hover:bg-gray-800 transition-colors">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" /></svg>
                        </a>
                        @else
                        <span class="px-3 py-1 rounded-lg border border-gray-700 text-gray-600 cursor-not-allowed">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" /></svg>
                        </span>
                        @endif
                    </div>
                </div>
            @elseif (count($pegawais) > 0)
                {{-- Jika TIDAK ada paginasi (hanya 1 halaman) --}}
                <p class="text-sm text-gray-400 text-center">Menampilkan {{ count($pegawais) }} hasil</p>
            @endif
        </div>

    </div>

<div id="deleteModal" class="fixed inset-0 z-50 hidden overflow-y-auto">
    <div class="flex items-center justify-center min-h-screen pt-4 px-4 pb-20 text-center sm:block sm:p-0">
        <div class="fixed inset-0 transition-opacity" aria-hidden="true">
            <div class="absolute inset-0 bg-black opacity-75"></div>
        </div>
        <span class="hidden sm:inline-block sm:align-middle sm:h-screen" aria-hidden="true">&#8203;</span>
        <div class="inline-block align-bottom bg-gray-800 rounded-lg text-left overflow-hidden shadow-xl transform transition-all sm:my-8 sm:align-middle sm:max-w-lg sm:w-full border border-gray-700">
            <div class="bg-gray-800 px-4 pt-5 pb-4 sm:p-6 sm:pb-4">
                <div class="sm:flex sm:items-start">
                    <div class="mx-auto flex-shrink-0 flex items-center justify-center h-12 w-12 rounded-full bg-red-900 sm:mx-0 sm:h-10 sm:w-10">
                        <svg class="h-6 w-6 text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"></path>
                        </svg>
                    </div>
                    <div class="mt-3 text-center sm:mt-0 sm:ml-4 sm:text-left">
                        <h3 class="text-lg leading-6 font-medium text-white">Konfirmasi Penghapusan</h3>
                        <div class="mt-2">
                            <p id="deleteItemText" class="text-sm text-gray-400"></p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="bg-gray-800 px-4 py-3 sm:px-6 sm:flex sm:flex-row-reverse border-t border-gray-700">
                <form id="deleteForm" method="POST">
                    @csrf
                    @method('DELETE')
                    <input type="hidden" name="id" id="deleteIdInput">
                    <button type="submit" class="w-full inline-flex justify-center rounded-md border border-transparent shadow-sm px-4 py-2 bg-red-600 text-base font-medium text-white hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500 sm:ml-3 sm:w-auto sm:text-sm">
                        Hapus
                    </button>
                </form>
                <button type="button" onclick="closeDeleteModal()" class="mt-3 w-full inline-flex justify-center rounded-md border border-gray-600 shadow-sm px-4 py-2 bg-gray-700 text-base font-medium text-gray-200 hover:bg-gray-600 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-500 sm:mt-0 sm:ml-3 sm:w-auto sm:text-sm">
                    Batal
                </button>
            </div>
        </div>
    </div>
</div>

<div id="bulkDeleteModal" class="fixed inset-0 z-50 hidden overflow-y-auto">
    <div class="flex items-center justify-center min-h-screen pt-4 px-4 pb-20 text-center sm:block sm:p-0">
        <div class="fixed inset-0 transition-opacity" aria-hidden="true">
            <div class="absolute inset-0 bg-black opacity-75"></div>
        </div>
        <span class="hidden sm:inline-block sm:align-middle sm:h-screen" aria-hidden="true">&#8203;</span>
        <div class="inline-block align-bottom bg-gray-800 rounded-lg text-left overflow-hidden shadow-xl transform transition-all sm:my-8 sm:align-middle sm:max-w-lg sm:w-full border border-gray-700">
            <div class="bg-gray-800 px-4 pt-5 pb-4 sm:p-6 sm:pb-4">
                <div class="sm:flex sm:items-start">
                    <div class="mx-auto flex-shrink-0 flex items-center justify-center h-12 w-12 rounded-full bg-red-900 sm:mx-0 sm:h-10 sm:w-10">
                        <svg class="h-6 w-6 text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"></path>
                        </svg>
                    </div>
                    <div class="mt-3 text-center sm:mt-0 sm:ml-4 sm:text-left">
                        <h3 class="text-lg leading-6 font-medium text-white">Konfirmasi Penghapusan Massal</h3>
                        <div class="mt-2">
                            <p id="bulkDeleteItemText" class="text-sm text-gray-400">Apakah Anda yakin ingin menghapus <span id="selectedItemsCount" class="font-bold text-gray-200">0</span> pegawai yang dipilih?</p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="bg-gray-800 px-4 py-3 sm:px-6 sm:flex sm:flex-row-reverse border-t border-gray-700">
                <form id="bulkDeleteForm" action="{{ route('pegawai.bulk-delete') }}" method="POST">
                    @csrf
                    @method('DELETE')
                    <input type="hidden" id="bulk-ids-input" name="ids" value="">
                </form>
                <button type="button" onclick="document.getElementById('bulkDeleteForm').submit()" class="w-full inline-flex justify-center rounded-md border border-transparent shadow-sm px-4 py-2 bg-red-600 text-base font-medium text-white hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500 sm:ml-3 sm:w-auto sm:text-sm">
                    Hapus
                </button>
                <button type="button" onclick="closeBulkDeleteModal()" class="mt-3 w-full inline-flex justify-center rounded-md border border-gray-600 shadow-sm px-4 py-2 bg-gray-700 text-base font-medium text-gray-200 hover:bg-gray-600 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-500 sm:mt-0 sm:ml-3 sm:w-auto sm:text-sm">
                    Batal
                </button>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.getElementById('search-input');
        let searchTimeout;

        if (searchInput) {
             searchInput.form.addEventListener('submit', function() {
                clearTimeout(searchTimeout);
            });
            
            searchInput.addEventListener('input', function() {
                clearTimeout(searchTimeout);
                searchTimeout = setTimeout(() => {
                    searchInput.form.submit(); 
                }, 500); // Penundaan 500ms
            });
        }
    });

    document.addEventListener('DOMContentLoaded', function() {
        const selectAll = document.getElementById('select-all');
        const rowCheckboxes = document.querySelectorAll('.row-checkbox');
        const bulkActions = document.getElementById('bulk-actions');
        const countSpan = document.getElementById('count');
        const bulkIdsInput = document.getElementById('bulk-ids-input');

        function updateBulkActions() {
            if (!bulkActions || !countSpan) return;
            const checkedBoxes = document.querySelectorAll('.row-checkbox:checked');
            const hasSelected = checkedBoxes.length > 0;
            const selectedIds = Array.from(checkedBoxes).map(cb => cb.value);

            if (hasSelected) {
                bulkActions.classList.remove('hidden');
                countSpan.textContent = checkedBoxes.length;
                if (bulkIdsInput) {
                    bulkIdsInput.value = selectedIds.join(',');
                }
            } else {
                bulkActions.classList.add('hidden');
            }

            if (selectAll) {
                if (checkedBoxes.length === rowCheckboxes.length && rowCheckboxes.length > 0) {
                    selectAll.checked = true;
                    selectAll.indeterminate = false;
                } else if (checkedBoxes.length > 0) {
                    selectAll.checked = false;
                    selectAll.indeterminate = true;
                } else {
                    selectAll.checked = false;
                    selectAll.indeterminate = false;
                }
            }
        }

        if (selectAll) {
            selectAll.addEventListener('change', function() {
                rowCheckboxes.forEach(checkbox => checkbox.checked = this.checked);
                updateBulkActions();
            });
        }

        rowCheckboxes.forEach(checkbox => checkbox.addEventListener('change', updateBulkActions));
        updateBulkActions();
        
        // PERBAIKAN: Gunakan 'showActionNotification' dari layout
        const deleteForm = document.getElementById('deleteForm');
        if (deleteForm) {
            deleteForm.addEventListener('submit', function(e) {
                e.preventDefault(); 
                
                const form = this;
                const action = form.getAttribute('action');
                const token = document.querySelector('meta[name="csrf-token"]').getAttribute('content');

                fetch(action, {
                    method: 'POST', 
                    headers: {
                        'X-CSRF-TOKEN': token,
                        'X-Requested-With': 'XMLHttpRequest',
                        'Accept': 'application/json',
                    },
                    body: new FormData(form) 
                })
                .then(response => {
                    if (!response.ok) {
                        return response.json().then(err => { throw err; });
                    }
                    return response.json();
                })
                .then(data => {
                    closeDeleteModal();
                    if (data.success) {
                        if(typeof showActionNotification === 'function') {
                            showActionNotification('delete', data.message || 'Data berhasil dihapus.');
                        }
                        setTimeout(() => location.reload(), 1500); 
                    } else {
                        if(typeof showActionNotification === 'function') {
                            showActionNotification('error', data.message || 'Gagal menghapus data.');
                        } else {
                            alert(data.message || 'Gagal menghapus data.');
                        }
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    closeDeleteModal();
                    let errorMsg = error.message || 'Terjadi kesalahan. Silakan coba lagi.';
                    if(typeof showActionNotification === 'function') {
                        showActionNotification('error', errorMsg);
                    } else {
                        alert(errorMsg);
                    }
                });
            });
        }
    });

    function openDeleteModal(url, namaPegawai, id) {
        const modal = document.getElementById('deleteModal');
        if (!modal) return;
        const form = document.getElementById('deleteForm');
        const textElement = document.getElementById('deleteItemText');
        const idInput = document.getElementById('deleteIdInput');

        form.action = url;
        if(idInput) idInput.value = id; // Pastikan input hidden ada jika diperlukan
        textElement.textContent = `Apakah Anda yakin ingin menghapus pegawai "${namaPegawai}"?`;
        modal.classList.remove('hidden');
        document.body.classList.add('overflow-hidden');
    }

    function closeDeleteModal() {
        const modal = document.getElementById('deleteModal');
        if (modal) modal.classList.add('hidden');
        document.body.classList.remove('overflow-hidden');
    }

    function openBulkDeleteModal() {
        const modal = document.getElementById('bulkDeleteModal');
        if (!modal) return;
        
        const checkedBoxes = document.querySelectorAll('.row-checkbox:checked');
        const selectedCount = checkedBoxes.length;
        const selectedIds = Array.from(checkedBoxes).map(cb => cb.value);

        document.getElementById('selectedItemsCount').textContent = selectedCount;
        document.getElementById('bulk-ids-input').value = selectedIds.join(',');

        modal.classList.remove('hidden');
        document.body.classList.add('overflow-hidden');
    }

    function closeBulkDeleteModal() {
        const modal = document.getElementById('bulkDeleteModal');
        if (modal) modal.classList.add('hidden');
        document.body.classList.remove('overflow-hidden');
    }

    if(document.getElementById('deleteModal')) {
        document.getElementById('deleteModal').addEventListener('click', function(e) {
            if (e.target === this) closeDeleteModal();
        });
    }
    if(document.getElementById('bulkDeleteModal')) {
        document.getElementById('bulkDeleteModal').addEventListener('click', function(e) {
            if (e.target === this) closeBulkDeleteModal();
        });
    }

    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            if (document.getElementById('deleteModal') && !document.getElementById('deleteModal').classList.contains('hidden')) closeDeleteModal();
            if (document.getElementById('bulkDeleteModal') && !document.getElementById('bulkDeleteModal').classList.contains('hidden')) closeBulkDeleteModal();
        }
    });
</script>
@endsection