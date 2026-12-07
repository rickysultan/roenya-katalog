-- ★ Jalankan SEKALI di Supabase SQL Editor bila database SUDAH berisi data lama.
-- (schema.sql hanya mengisi data awal untuk database baru; data yang sudah ada tidak ditimpa.)
-- Alternatif tanpa SQL: ubah semuanya lewat admin (#admin).

UPDATE public.profile SET
    name = 'Katalog Roenya',
    bio  = 'aneka macam sambal, cocok untuk teman makan. order sekarang sebelum kehabisan'
WHERE id = 1;

UPDATE public.links SET
    title    = 'Explore Roenya on Google Maps',
    subtitle = 'Jl. Sanimbar selatan, RT.04/RW.RT 07, Bohar, Kec. Taman, Kabupaten Sidoarjo, Jawa Timur 61257',
    url      = 'https://www.google.com/maps/place/Sambal+Roenya/data=!4m2!3m1!1s0x0:0xbb16b1dd8164aa?sa=X&ved=1t:2428&ictx=111'
WHERE title ILIKE '%Google Maps%';

-- Nama koleksi lama -> baru (urutan sort 1, 2, 3). Produk di dalamnya tetap ikut.
UPDATE public.collections SET title = 'Sambal'         WHERE sort = 1;
UPDATE public.collections SET title = 'Sambal'       WHERE sort = 2;
UPDATE public.collections SET title = 'Sambal' WHERE sort = 3;
