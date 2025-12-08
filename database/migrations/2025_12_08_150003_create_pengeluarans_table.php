<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Migration for: INVENTORY APP
     * Table: pengeluarans
     * Description: Menyimpan data pengeluaran/distribusi barang
     * 
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('pengeluarans', function (Blueprint $table) {
            $table->id();
            $table->string('nama_toko');
            $table->string('nomor_struk');
            $table->date('tanggal');
            $table->json('daftar_barang'); // Array of items yang dikeluarkan
            $table->decimal('total', 15, 2)->nullable();
            $table->integer('jumlah_item');
            $table->string('bukti_pembayaran')->nullable();

            // Foreign key ke pegawais (siapa yang handle pengeluaran)
            $table->foreignId('pegawai_id')->nullable()->constrained('pegawais')->onDelete('set null');

            // Flags dan relasi tambahan
            $table->boolean('from_income')->default(false);
            $table->foreignId('struk_id')->nullable()->constrained('struks')->onDelete('set null');
            $table->foreignId('income_id')->nullable()->constrained('incomes')->onDelete('set null');
            $table->date('tanggal_struk')->nullable();
            $table->string('status')->default('progress');

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('pengeluarans');
    }
};
