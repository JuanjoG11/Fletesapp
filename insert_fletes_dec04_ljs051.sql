/* ==========================================================
   🚛 INSERT URGENTE — LJS051 fecha 4 Dic 2026
   ========================================================== */

INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES
  ('2026-12-04','Viernes','ALPINA','ANDRES GOMEZ','LJS051','26201','9560','RIOSUCIO-SUPIA SUPERMERCADO','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,60000,'LJS051 EXTRA $60.000',
   10406346,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO-SUPIA SUPERMERCADO' LIMIT 1) + 60000,
   10,NULL,'TYM');
