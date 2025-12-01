@extends('layouts.app')

@section('content')
{{-- PERBAIKAN: Wrapper diubah ke dark mode monokrom --}}
<div class="max-w-xl mx-auto my-10 bg-gray-900 p-6 shadow-xl rounded-lg border border-gray-700">
    <h2 class="text-2xl font-bold text-white mb-4">Tambah Barang</h2>

    @if (session('success'))
    {{-- PERBAIKAN: Notifikasi diubah ke dark mode --}}
    <div class="bg-green-900 border border-green-700 text-green-300 px-4 py-2 rounded mb-4">
        {{ session('success') }}
    </div>
    @endif

    @if ($errors->any())
    {{-- PERBAIKAN: Notifikasi diubah ke dark mode --}}
    <div class="bg-red-900 border border-red-700 text-red-300 px-4 py-2 rounded mb-4">
        <ul class="list-disc list-inside text-sm">
            @foreach ($errors->all() as $error)
            <li>{{ $error }}</li>
            @endforeach
        </ul>
    </div>
    @endif

    <form action="{{ route('barang.store') }}" method="POST" class="space-y-4" autocomplete="off">
        @csrf
        <div>
            <label for="nama_barang" class="block font-semibold mb-1 text-gray-300">Nama Barang</label>
            {{-- PERBAIKAN: Input diubah ke dark mode --}}
            <input type="text" name="nama_barang" id="nama_barang"
                   class="w-full border border-gray-700 bg-gray-800 text-white p-2 rounded-lg focus:outline-none focus:ring-2 focus:ring-gray-500"
                   placeholder="Contoh: Buku Tulis"
                   value="{{ old('nama_barang') }}" required>
        </div>

        {{-- PERBAIKAN: Tombol diubah ke monokrom --}}
        <div class="flex justify-end space-x-2 pt-4 border-t border-gray-700">
            <a href="{{ route('barang.index') }}"
               class="px-4 py-2 bg-gray-700 text-gray-300 rounded-md hover:bg-gray-600 transition font-medium">
                Batal
            </a>
            <button type="submit" name="action" value="save_and_continue"
                    class="px-4 py-2 bg-gray-200 text-gray-900 rounded-md hover:bg-gray-300 transition font-medium">
                Tambah dan Lanjut
            </button>
            <button type="submit" name="action" value="save"
                    class="px-4 py-2 bg-gray-200 text-gray-900 rounded-md hover:bg-gray-300 transition font-medium">
                Simpan
            </button>
        </div>

    </form>
</div>
@endsection