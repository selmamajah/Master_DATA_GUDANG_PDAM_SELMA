@extends('layouts.app')

@section('content')
{{-- PERBAIKAN: Wrapper diubah ke dark mode monokrom --}}
<div class="max-w-lg mx-auto my-10 bg-gray-900 p-6 shadow-xl rounded-lg border border-gray-700">
    <h2 class="text-2xl font-semibold text-white mb-6 flex items-center">
        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 mr-2 text-gray-400" viewBox="0 0 20 20" fill="currentColor">
            <path d="M13.586 3.586a2 2 0 112.828 2.828l-.793.793-2.828-2.828.793-.793zM11.379 5.793L3 14.172V17h2.828l8.38-8.379-2.83-2.828z" />
        </svg>
        Edit Barang
    </h2>

    {{-- PERBAIKAN: Notifikasi Error diubah ke dark mode --}}
    @if ($errors->any())
    <div class="bg-red-900 border border-red-700 text-red-300 px-4 py-2 rounded mb-6">
        <ul class="list-disc list-inside text-sm">
            @foreach ($errors->all() as $error)
            <li>{{ $error }}</li>
            @endforeach
        </ul>
    </div>
    @endif

    <form action="{{ route('barang.update', $barang->id) }}" method="POST" class="space-y-4">
        @csrf
        @method('PUT')

        <div>
            <label for="nama_barang" class="block text-sm font-medium text-gray-300 mb-1">Nama Barang</label>
            {{-- PERBAIKAN: Input diubah ke dark mode --}}
            <input type="text" name="nama_barang" id="nama_barang"
                   value="{{ old('nama_barang', $barang->nama_barang) }}"
                   placeholder="Contoh: Bolpoin Hitam"
                   class="w-full px-3 py-2 border border-gray-700 bg-gray-800 text-white rounded-md focus:outline-none focus:ring-1 focus:ring-gray-500 focus:border-gray-500">
        </div>

        <div>
            <label for="kode_barang" class="block text-sm font-medium text-gray-300 mb-1">Kode Barang (otomatis diubah)</label>
            {{-- PERBAIKAN: Input readonly diubah ke dark mode --}}
            <input type="text" id="kode_barang" value="{{ $barang->kode_barang }}"
                   class="w-full px-3 py-2 border border-gray-600 rounded-md bg-gray-700 text-gray-400 cursor-not-allowed" readonly>
        </div>

        <div class="flex justify-end gap-2 pt-4 border-t border-gray-700">
            {{-- PERBAIKAN: Tombol diubah ke monokrom --}}
            <a href="{{ route('barang.index') }}"
               class="inline-flex items-center px-4 py-2 border border-gray-600 text-sm font-medium rounded-md text-gray-300 bg-gray-700 hover:bg-gray-600 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-500">
                Batal
            </a>
            <button type="submit"
                    class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-gray-900 bg-gray-200 hover:bg-gray-300 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-400 focus:ring-offset-gray-900">
                Simpan
            </button>
        </div>
    </form>
</div>
@endsection