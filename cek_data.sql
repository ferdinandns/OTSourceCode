SELECT 
    rm.nomor_rm, 
    rm.rm_status AS analisa_rm, 
    rm.scale_up_status AS scale_up,
    (SELECT string_agg(COALESCE(p.stabtest_status, 'KOSONG'), ', ') FROM diversifikasi_produk p WHERE p.diversifikasi_rm_id = rm.id) AS produk_labscale
FROM diversifikasi_rm rm
WHERE rm.deleted_at IS NULL AND rm.parent_id IS NULL;
