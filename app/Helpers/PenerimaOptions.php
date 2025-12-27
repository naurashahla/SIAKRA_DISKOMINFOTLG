<?php

namespace App\Helpers;

class PenerimaOptions
{
    protected static $path = null;

    protected static function filePath()
    {
        if (self::$path) return self::$path;
        self::$path = storage_path('app/penerima_options.json');
        return self::$path;
    }

    protected static function readAll()
    {
        $file = self::filePath();
        if (!file_exists($file)) {
            // create default
            $defaults = [
                'bidang' => [
                    'Aplikasi Informatika',
                    'Komunikasi dan Informasi',
                    'Pimpinan',
                    'Sekretariat',
                    'Statistik Persandian',
                ],
                'jabatan' => [
                    'KEPALA DINAS KOMUNIKASI DAN INFORMATIKA',
                    'SEKRETARIS',
                    'KEPALA BIDANG APLIKASI INFORMATIKA',
                    'KEPALA BIDANG KOMUNIKASI DAN INFORMASI',
                    'STAFF',
                    'INTERNSHIP',
                ],
            ];
            file_put_contents($file, json_encode($defaults, JSON_PRETTY_PRINT|JSON_UNESCAPED_UNICODE));
            return $defaults;
        }

        $contents = file_get_contents($file);
        $data = json_decode($contents, true);
        if (!is_array($data)) {
            return ['bidang' => [], 'jabatan' => []];
        }
        // normalize keys
        $data['bidang'] = $data['bidang'] ?? [];
        $data['jabatan'] = $data['jabatan'] ?? [];
        return $data;
    }

    protected static function writeAll(array $data)
    {
        $file = self::filePath();
        file_put_contents($file, json_encode($data, JSON_PRETTY_PRINT|JSON_UNESCAPED_UNICODE));
    }

    public static function get(string $type)
    {
        $all = self::readAll();
        return collect($all[$type] ?? [])->values();
    }

    public static function add(string $type, string $value)
    {
        $all = self::readAll();
        $all[$type] = array_values($all[$type] ?? []);
        // avoid duplicates
        if (!in_array($value, $all[$type])) {
            $all[$type][] = $value;
            self::writeAll($all);
        }
        return true;
    }

    public static function update(string $type, int $index, string $value)
    {
        $all = self::readAll();
        $arr = array_values($all[$type] ?? []);
        if (!isset($arr[$index])) return false;
        $arr[$index] = $value;
        $all[$type] = $arr;
        self::writeAll($all);
        return true;
    }

    public static function remove(string $type, int $index)
    {
        $all = self::readAll();
        $arr = array_values($all[$type] ?? []);
        if (!isset($arr[$index])) return false;
        array_splice($arr, $index, 1);
        $all[$type] = $arr;
        self::writeAll($all);
        return true;
    }
}
