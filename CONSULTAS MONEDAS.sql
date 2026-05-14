--Buscar el numero de monedas registradas--

SELECT COUNT(*) AS total_monedas
FROM Moneda;

--Buscar el numero de cambios de moneda a dolar registrados--

SELECT COUNT(*) AS total_cambios
FROM CambioMoneda;

--Buscar datos de las monedas que tienen cambios de moneda registrados--

SELECT 
    M.Id,
    M.Moneda,
    M.Sigla,
    COUNT(C.Id) AS cantidad_cambios
FROM Moneda M
JOIN CambioMoneda C 
    ON M.Id = C.IdMoneda
GROUP BY M.Id, M.Moneda, M.Sigla
ORDER BY M.Sigla;


--Buscar las monedas registradas que no tienen cambios cargados--

SELECT 
    M.Id,
    M.Moneda,
    M.Sigla,
    M.Simbolo,
    M.Emisor
FROM Moneda M
LEFT JOIN CambioMoneda C
    ON M.Id = C.IdMoneda
WHERE C.Id IS NULL
ORDER BY M.Sigla;

--Buscar la información del real brasileño y verificar si tiene cambios cargados--

SELECT 
    M.Id,
    M.Moneda,
    M.Sigla,
    M.Simbolo,
    M.Emisor,
    COUNT(C.Id) AS cantidad_cambios
FROM Moneda M
LEFT JOIN CambioMoneda C
    ON M.Id = C.IdMoneda
WHERE M.Sigla = 'BRL'
GROUP BY M.Id, M.Moneda, M.Sigla, M.Simbolo, M.Emisor;

--Buscar la información de las monedas seleccionadas para resolver el taller--

SELECT 
    M.Id,
    M.Moneda,
    M.Sigla,
    M.Simbolo,
    M.Emisor,
    COUNT(C.Id) AS cantidad_cambios
FROM Moneda M
LEFT JOIN CambioMoneda C
    ON M.Id = C.IdMoneda
WHERE M.Sigla IN ('BRL', 'CHF', 'COP', 'MXN')
GROUP BY M.Id, M.Moneda, M.Sigla, M.Simbolo, M.Emisor
ORDER BY M.Sigla;

--Buscar la moneda registrada actualmente para Croacia (antes era HRK, pero debe quedar EUR)--

SELECT 
    P.Id,
    P.Pais,
    M.Id AS id_moneda,
    M.Moneda,
    M.Sigla
FROM Pais P
JOIN Moneda M
    ON P.IdMoneda = M.Id
WHERE P.Pais ILIKE '%croacia%'

--Buscar la información del euro en la tabla Moneda--

SELECT 
    Id,
    Moneda,
    Sigla
FROM Moneda
WHERE Sigla = 'EUR';

--Buscar los cambios de moneda registrados para una fecha específica #1--

select M.moneda, C.cambio
from cambiomoneda C
join moneda M on C.idmoneda = M.id
where fecha = '2025-02-12'

--Buscar los países que usan una moneda específica--

select P.pais
from pais P
join moneda M on P.idmoneda = M.id
where M.Sigla = 'COP'

--Verificar los cambios cargados para la fecha de hoy (prueba)--

SELECT 
    M.Sigla,
    M.Moneda,
    C.Fecha,
    C.Cambio
FROM CambioMoneda C
JOIN Moneda M
    ON C.IdMoneda = M.Id
WHERE M.Sigla IN ('BRL', 'CHF', 'COP', 'MXN')
  AND C.Fecha = '2026-05-11'
ORDER BY M.Sigla;

--Verificar que no existan duplicados para la fecha de hoy (prueba para ver que si lo vuelvo a correr, no duplique)--

SELECT 
    M.Sigla,
    C.Fecha,
    COUNT(*) AS cantidad_registros
FROM CambioMoneda C
JOIN Moneda M
    ON C.IdMoneda = M.Id
WHERE M.Sigla IN ('BRL', 'CHF', 'COP', 'MXN')
  AND C.Fecha = '2026-05-11'
GROUP BY M.Sigla, C.Fecha
HAVING COUNT(*) > 1;

--Verificar los cambios cargados entre marzo y mayo para todas las monedas

SELECT 
    Moneda.Sigla,
    COUNT(*) AS CantidadCambios

FROM CambioMoneda, Moneda

WHERE CambioMoneda.IdMoneda = Moneda.Id
AND Moneda.Sigla IN ('BRL', 'CHF', 'COP', 'MXN')
AND CambioMoneda.Fecha BETWEEN '2026-03-01' AND '2026-05-11'

GROUP BY Moneda.Sigla

ORDER BY Moneda.Sigla;

--Verificar que no existan duplicados en el rango de fechas--

SELECT 
    M.Sigla,
    C.Fecha,
    COUNT(*) AS cantidad_registros
FROM CambioMoneda C
JOIN Moneda M
    ON C.IdMoneda = M.Id
WHERE M.Sigla IN ('BRL', 'CHF', 'COP', 'MXN')
  AND C.Fecha BETWEEN '2026-03-01' AND '2026-05-11'
GROUP BY M.Sigla, C.Fecha
HAVING COUNT(*) > 1
ORDER BY M.Sigla, C.Fecha;

--Consultar los cambios a dolar para el real brasileño en las fechas que se agregaron--

SELECT 
    M.Sigla,
    M.Moneda,
    C.Fecha,
    C.Cambio
FROM CambioMoneda C
JOIN Moneda M
    ON C.IdMoneda = M.Id
WHERE M.Sigla = 'BRL'
  AND C.Fecha BETWEEN '2026-03-01' AND '2026-05-11'
ORDER BY C.Fecha;

--Consultar los cambios a dolar para el franco suizo en las fechas que se agregaron--

SELECT 
    M.Sigla,
    M.Moneda,
    C.Fecha,
    C.Cambio
FROM CambioMoneda C
JOIN Moneda M
    ON C.IdMoneda = M.Id
WHERE M.Sigla = 'CHF'
  AND C.Fecha BETWEEN '2026-03-01' AND '2026-05-11'
ORDER BY C.Fecha;

--Consultar los cambios a dolar para el peso colombiano en las fechas que se agregaron--

SELECT 
    M.Sigla,
    M.Moneda,
    C.Fecha,
    C.Cambio
FROM CambioMoneda C
JOIN Moneda M
    ON C.IdMoneda = M.Id
WHERE M.Sigla = 'COP'
  AND C.Fecha BETWEEN '2026-03-01' AND '2026-05-11'
ORDER BY C.Fecha;

--Consultar los cambios a dolar para el peso mexicano en las fechas que se agregaron--

SELECT 
    M.Sigla,
    M.Moneda,
    C.Fecha,
    C.Cambio
FROM CambioMoneda C
JOIN Moneda M
    ON C.IdMoneda = M.Id
WHERE M.Sigla = 'MXN'
  AND C.Fecha BETWEEN '2026-03-01' AND '2026-05-11'
ORDER BY C.Fecha;

--Consultar el país, su moneda registrada y los cambios cargados para esa moneda (Caso croacia que se actualizo a Euro)--

SELECT 
    P.Pais,
    M.Moneda,
    M.Sigla,
    C.Fecha,
    C.Cambio
FROM Pais P
JOIN Moneda M
    ON P.IdMoneda = M.Id
LEFT JOIN CambioMoneda C
    ON M.Id = C.IdMoneda
WHERE P.Pais ILIKE '%croacia%'
  AND C.Fecha BETWEEN '2026-03-01' AND '2026-05-11'
ORDER BY C.Fecha;