/* ==========================================================
   🚛 FLETE PUNTUAL: TJR835 – JUEVES 26 NOVIEMBRE 2026
   RDA S JOSE BELALCAZAR | 2 aux | AP 25936 + FEP 21356
   T VALOR: 11.981.350
   ========================================================== */

INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'TJR835','25936 21356','9559 F','RDA S JOSE BELALCAZAR','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       11981350,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RDA S JOSE BELALCAZAR' LIMIT 1),
       62,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJR835' AND v.razon_social='TYM' LIMIT 1;

/* Verificación */
SELECT fecha, placa, contratista, auxiliares, poblacion, valor_ruta, precio, no_pedidos
FROM fletes
WHERE fecha = '2026-11-26'
  AND placa = 'TJR835';
