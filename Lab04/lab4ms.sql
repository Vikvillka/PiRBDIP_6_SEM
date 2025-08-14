use Lab04;

select * from ne_50m_geography_regions_polys;

-- 6 --

SELECT DISTINCT geom.STGeometryType() as GeometryType
FROM ne_50m_geography_regions_polys

-- 7 --

SELECT DISTINCT geom.STSrid as SRID
FROM ne_50m_geography_regions_polys;

-- 8 --

SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'ne_50m_geography_regions_polys';

-- 9 -- 

SELECT geom.STAsText() AS WKT
FROM ne_50m_geography_regions_polys;

-- 10.1 --

SELECT A.geom.STIntersection(B.geom) AS intersection_geom
FROM (SELECT qgs_fid, geom.MakeValid() AS geom FROM ne_50m_geography_regions_polys) A,
     (SELECT qgs_fid, geom.MakeValid() AS geom FROM ne_50m_geography_regions_polys) B
WHERE A.qgs_fid != B.qgs_fid AND A.geom.STIntersects(B.geom) = 1;

-- 10.2 --

DECLARE @geom geometry, @id int = 20;
SET @geom = (SELECT geom.STAsText() AS vertice FROM ne_50m_geography_regions_polys
             WHERE qgs_fid = @id);
SELECT @geom.STAsText() AS vertices;

-- 10.3 --

SELECT qgs_fid, geom.STArea() AS area
FROM ne_50m_geography_regions_polys;

-- 12 --
-- 11 --
DECLARE @point geometry = geometry::STPointFromText('POINT(-50 -15)', 4326);
DECLARE @line geometry = geometry::STLineFromText('LINESTRING(0 0, 10 10, 10 25)', 4326);
DECLARE @polygon geometry = geometry::STPolyFromText('POLYGON((100 100, 122 123, 150 50, 100 30, 100 100))', 4326);

SELECT 'Point' AS GeometryType, region 
FROM ne_50m_geography_regions_polys 
WHERE geom.STIntersects(@point) = 1
UNION
SELECT 'Line' AS GeometryType, region 
FROM ne_50m_geography_regions_polys 
WHERE geom.STIntersects(@line) = 1
UNION
SELECT 'Polygon' AS GeometryType, region 
FROM ne_50m_geography_regions_polys 
WHERE geom.STIntersects(@polygon) = 1;


-- 13 --

DROP INDEX index_region ON ne_50m_geography_regions_polys


CREATE SPATIAL INDEX idx_geom ON ne_50m_geography_regions_polys(geom);

CREATE SPATIAL INDEX index_region
    ON ne_50m_geography_regions_polys (geom)
    USING GEOMETRY_GRID
    WITH ( BOUNDING_BOX = (-150, -150, 150, 150));

DECLARE @rect geometry = geometry::STGeomFromText('POLYGON((-100 -100, 100 -10, 100 100, -100 100, -100 -100))', 4326);
SELECT @rect;
SELECT geom
FROM ne_50m_geography_regions_polys WITH (INDEX(index_region))
WHERE geom.STIntersects(@rect) = 1;

SELECT 
    name, type_desc, is_primary_key, is_unique
FROM sys.indexes
WHERE object_id = OBJECT_ID('ne_50m_geography_regions_polys');

-- 14 --

CREATE OR ALTER PROCEDURE GetObjectFromPoint @X FLOAT, @Y FLOAT, @p_Polygon INT OUTPUT
AS
BEGIN
    DECLARE @v_Point geometry;
    SET @v_Point = geometry::STPointFromText('POINT(' + CAST(@X AS VARCHAR(20)) + ' ' + CAST(@Y AS VARCHAR(20)) + ')', 4326);

    SELECT TOP 1 @p_Polygon = qgs_fid
    FROM ne_50m_geography_regions_polys
    WHERE geom.MakeValid().STIntersects(@v_Point) = 1;
END;
GO

BEGIN
    DECLARE @v_polygon INT;
    EXEC GetObjectFromPoint 3,20, @v_polygon OUTPUT;
    SELECT geom.MakeValid(), region FROM ne_50m_geography_regions_polys where qgs_fid = @v_polygon;
END

