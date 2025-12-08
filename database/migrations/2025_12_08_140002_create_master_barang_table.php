<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('master_barang', function (Blueprint $table) {
            $table->id();
            $table->string('nama_barang')->unique();
            $table->string('kode_barang')->nullable();
            $table->integer('jumlah')->default(0);
            $table->string('status')->default('progress');
            $table->timestamps();
        });

        // Add CHECK constraint for status using raw SQL (PostgreSQL)
        DB::statement("ALTER TABLE master_barang ADD CONSTRAINT master_barang_status_check CHECK (status IN ('progress', 'completed'))");
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('master_barang');
    }
};
