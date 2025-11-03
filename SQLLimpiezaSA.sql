-- Consultas sobre BD Limpieza:

--Total facturado por cliente.
SELECT c.IdCliente, c.Nombre, c.Apellidos, COUNT(*)
FROM Factura f
INNER JOIN Cliente c
	ON c.IdCliente = f.FKIdCliente
GROUP BY c.Nombre, c.Apellidos ,c.IdCliente

--Número de visitas por limpiador.
SELECT Limpiador.IdLimpiador, Limpiador.Nombre, Limpiador.Apellido, COUNT (*)
FROM Visita
INNER JOIN Limpiador
	ON Visita.FKIdLimpiador = Limpiador.IdLimpiador
GROUP BY Limpiador.Nombre, Limpiador.Apellido, Limpiador.IdLimpiador

--Clientes con más de 2 servicios contratados.
SELECT c.IdCliente, c.Nombre, c.Apellidos, COUNT(*) ServiciosContratados
FROM Factura f
INNER JOIN Cliente c
	ON c.IdCliente = f.FKIdCliente
GROUP BY c.Nombre, c.Apellidos ,c.IdCliente
HAVING COUNT(*) > 2

--Facturación mensual (importe total por mes).
SELECT 
    YEAR(FechaEmision) AS Año,
    MONTH(FechaEmision) AS Mes,
    SUM(Importe) AS FacturacionTotal
FROM Factura
GROUP BY 
    YEAR(FechaEmision),
    MONTH(FechaEmision)
ORDER BY 
    Año, Mes

--¿Cuáles son los servicios más frecuentes?
SELECT 
    sd.IdServicioDisponible,
    sd.NombreServicio AS Servicio,
    COUNT(*) AS VecesContratado
FROM ServicioContratado sc
INNER JOIN ServicioDisponible sd
    ON sc.FkIdServicioDisponible = sd.IdServicioDisponible
GROUP BY 
    sd.IdServicioDisponible, sd.NombreServicio
ORDER BY 
    VecesContratado DESC;
