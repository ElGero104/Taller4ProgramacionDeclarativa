-- ============================================================
--  Script de verificacion de monedas y cambios cargados
--  Monedas: COP, EUR, GBP, USD
--  Periodo: 11 de marzo de 2026 al 11 de mayo de 2026
-- ============================================================


-- Verificar que las 4 monedas quedaron registradas en la tabla moneda
SELECT id, moneda, sigla, simbolo, emisor
	FROM moneda
	WHERE sigla IN ('COP', 'EUR', 'GBP', 'USD')
	ORDER BY sigla;


-- Verificar el total de cambios cargados por moneda
SELECT M.sigla, M.moneda, COUNT(C.idmoneda) AS total_cambios
	FROM moneda M
		JOIN cambiomoneda C ON M.id = C.idmoneda
	WHERE M.sigla IN ('COP', 'EUR', 'GBP', 'USD')
	GROUP BY M.sigla, M.moneda
	ORDER BY M.sigla;


-- Verificar el rango de fechas cargadas por moneda
SELECT M.sigla, M.moneda,
	MIN(C.fecha) AS primera_fecha,
	MAX(C.fecha) AS ultima_fecha
	FROM moneda M
		JOIN cambiomoneda C ON M.id = C.idmoneda
	WHERE M.sigla IN ('COP', 'EUR', 'GBP', 'USD')
	GROUP BY M.sigla, M.moneda
	ORDER BY M.sigla;


-- Verificar que no existan registros duplicados por moneda y fecha
SELECT M.sigla, C.fecha, COUNT(*) AS cantidad_registros
	FROM cambiomoneda C
		JOIN moneda M ON C.idmoneda = M.id
	WHERE M.sigla IN ('COP', 'EUR', 'GBP', 'USD')
	GROUP BY M.sigla, C.fecha
	HAVING COUNT(*) > 1
	ORDER BY M.sigla, C.fecha;


-- Consultar todos los cambios cargados para el peso colombiano
SELECT M.sigla, M.moneda, C.fecha, C.cambio
	FROM cambiomoneda C
		JOIN moneda M ON C.idmoneda = M.id
	WHERE M.sigla = 'COP'
	ORDER BY C.fecha;


-- Consultar todos los cambios cargados para el euro
SELECT M.sigla, M.moneda, C.fecha, C.cambio
	FROM cambiomoneda C
		JOIN moneda M ON C.idmoneda = M.id
	WHERE M.sigla = 'EUR'
	ORDER BY C.fecha;


-- Consultar todos los cambios cargados para la libra esterlina
SELECT M.sigla, M.moneda, C.fecha, C.cambio
	FROM cambiomoneda C
		JOIN moneda M ON C.idmoneda = M.id
	WHERE M.sigla = 'GBP'
	ORDER BY C.fecha;


-- Consultar todos los cambios cargados para el dolar estadounidense
SELECT M.sigla, M.moneda, C.fecha, C.cambio
	FROM cambiomoneda C
		JOIN moneda M ON C.idmoneda = M.id
	WHERE M.sigla = 'USD'
	ORDER BY C.fecha;


-- Verificar los cambios cargados para el primer dia del periodo
SELECT M.sigla, M.moneda, C.fecha, C.cambio
	FROM cambiomoneda C
		JOIN moneda M ON C.idmoneda = M.id
	WHERE M.sigla IN ('COP', 'EUR', 'GBP', 'USD')
	  AND C.fecha = '2026-03-11'
	ORDER BY M.sigla;


-- Verificar los cambios cargados para el ultimo dia del periodo
SELECT M.sigla, M.moneda, C.fecha, C.cambio
	FROM cambiomoneda C
		JOIN moneda M ON C.idmoneda = M.id
	WHERE M.sigla IN ('COP', 'EUR', 'GBP', 'USD')
	  AND C.fecha = '2026-05-11'
	ORDER BY M.sigla;


-- Verificar los paises que usan cada una de las monedas cargadas
SELECT M.sigla, M.moneda, STRING_AGG(P.pais, ', ') AS paises
	FROM moneda M
		JOIN pais P ON P.idmoneda = M.id
	WHERE M.sigla IN ('COP', 'EUR', 'GBP', 'USD')
	GROUP BY M.sigla, M.moneda
	ORDER BY M.sigla;