<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Helpers\PenerimaOptions;

class PenerimaOptionsController extends Controller
{
    // list options and management UI
    public function index()
    {
        $bidang = PenerimaOptions::get('bidang');
        $jabatan = PenerimaOptions::get('jabatan');
        return view('pegawai.options', compact('bidang', 'jabatan'));
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'type' => 'required|in:bidang,jabatan',
            'value' => 'required|string|max:255',
        ]);

        PenerimaOptions::add($data['type'], $data['value']);
        return redirect()->route('pegawai.options.index')->with('success', 'Opsi berhasil ditambahkan.');
    }

    public function update(Request $request, $type, $index)
    {
        $data = $request->validate([
            'value' => 'required|string|max:255',
        ]);
        $index = intval($index);
        if (!in_array($type, ['bidang','jabatan'])) abort(404);
        PenerimaOptions::update($type, $index, $data['value']);
        return redirect()->route('pegawai.options.index')->with('success', 'Opsi berhasil diperbarui.');
    }

    public function destroy($type, $index)
    {
        $index = intval($index);
        if (!in_array($type, ['bidang','jabatan'])) abort(404);
        PenerimaOptions::remove($type, $index);
        return redirect()->route('pegawai.options.index')->with('success', 'Opsi berhasil dihapus.');
    }
}
