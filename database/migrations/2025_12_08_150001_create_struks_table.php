<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Migration for: INVENTORY APP
     * Table: struks
     * Description: Menyimpan data struk pembelian barang
     * 
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('struks', function (Blueprint $table) {
            $table->id();
            $table->string('nama_toko');
            $table->string('nomor_struk')->unique();
            $table->json('items'); // Array of items dalam struk
            $table->decimal('total_harga', 15, 2);
            $table->string('status')->default('progress');
            $table->date('tanggal_struk')->nullable();
            $table->date('tanggal_keluar')->nullable();
            $table->string('foto_struk')->nullable();
            $table->timestamps();
        });

        // Add CHECK constraint for status
        DB::statement("ALTER TABLE struks ADD CONSTRAINT struks_status_check CHECK (status IN ('progress', 'completed'))");
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('struks');
    }
};
