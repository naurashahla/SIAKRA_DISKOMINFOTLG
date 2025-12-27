<?php /* blade view for penerima options */ ?>
@extends('layouts.app')

@section('content')
<div class="container py-4">
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <strong>Opsi Penerima (Bidang & Jabatan)</strong>
            <a href="{{ route('pegawai.index') }}" class="btn btn-sm btn-secondary">Kembali</a>
        </div>
        <div class="card-body">
            @if(session('success'))
                <div class="alert alert-success">{{ session('success') }}</div>
            @endif

            <div class="row">
                <div class="col-md-6">
                    <h5>Bidang</h5>
                    <ul class="list-group mb-3">
                        @foreach($bidang as $i => $b)
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <span style="flex:1">{{ $b }}</span>
                                <div class="btn-group">
                                    <form method="POST" action="{{ route('pegawai.options.update', ['type' => 'bidang', 'index' => $i]) }}" class="d-inline">
                                        @csrf
                                        @method('PUT')
                                        <input name="value" value="{{ $b }}" class="form-control form-control-sm me-2" style="width:260px; display:inline-block;" />
                                        <button class="btn btn-sm btn-outline-primary">Simpan</button>
                                    </form>
                                    <form method="POST" action="{{ route('pegawai.options.destroy', ['type' => 'bidang', 'index' => $i]) }}" class="d-inline ms-2" onsubmit="return confirm('Hapus opsi ini?')">
                                        @csrf
                                        @method('DELETE')
                                        <button class="btn btn-sm btn-outline-danger">Hapus</button>
                                    </form>
                                </div>
                            </li>
                        @endforeach
                    </ul>
                    <form method="POST" action="{{ route('pegawai.options.store') }}">
                        @csrf
                        <input type="hidden" name="type" value="bidang">
                        <div class="input-group">
                            <input name="value" class="form-control" placeholder="Tambah bidang baru">
                            <button class="btn btn-primary">Tambah</button>
                        </div>
                    </form>
                </div>

                <div class="col-md-6">
                    <h5>Jabatan</h5>
                    <ul class="list-group mb-3">
                        @foreach($jabatan as $i => $j)
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <span style="flex:1">{{ $j }}</span>
                                <div class="btn-group">
                                    <form method="POST" action="{{ route('pegawai.options.update', ['type' => 'jabatan', 'index' => $i]) }}" class="d-inline">
                                        @csrf
                                        @method('PUT')
                                        <input name="value" value="{{ $j }}" class="form-control form-control-sm me-2" style="width:260px; display:inline-block;" />
                                        <button class="btn btn-sm btn-outline-primary">Simpan</button>
                                    </form>
                                    <form method="POST" action="{{ route('pegawai.options.destroy', ['type' => 'jabatan', 'index' => $i]) }}" class="d-inline ms-2" onsubmit="return confirm('Hapus opsi ini?')">
                                        @csrf
                                        @method('DELETE')
                                        <button class="btn btn-sm btn-outline-danger">Hapus</button>
                                    </form>
                                </div>
                            </li>
                        @endforeach
                    </ul>
                    <form method="POST" action="{{ route('pegawai.options.store') }}">
                        @csrf
                        <input type="hidden" name="type" value="jabatan">
                        <div class="input-group">
                            <input name="value" class="form-control" placeholder="Tambah jabatan baru">
                            <button class="btn btn-primary">Tambah</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
