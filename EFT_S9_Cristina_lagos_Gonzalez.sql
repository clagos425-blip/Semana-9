SELECT 
    d.numrun || '-' || d.dvrun AS rut_deudor,
    INITCAP(d.pnombre || ' ' || d.snombre || ' ' || d.appaterno || ' ' || d.apmaterno) AS nombre_deudor,
    COUNT(ct.nro_cuota) AS total_cuotas,
    ROUND(AVG(ct.valor_cuota)) AS promedio_valor_cuotas
FROM DEUDOR d
JOIN TARJETA_DEUDOR td
    ON d.numrun = td.numrun
JOIN CUOTA_TARJETAS ct
    ON td.nro_tarjeta = ct.nro_tarjeta
GROUP BY 
    d.numrun,
    d.dvrun,
    d.pnombre,
    d.snombre,
    d.appaterno,
    d.apmaterno
ORDER BY total_cuotas;