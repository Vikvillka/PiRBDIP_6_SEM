-- 1  успеваемости дл€ каждого студента на следующий год с учетом успеваемости за предыдущие годы 
WITH StudentGrades AS (
    SELECT 
        s.Id AS StudentId,
        u.FirstName || ' ' || u.LastName AS StudentName,
        g.GroupNumber,
        ROUND(AVG(a.Grade), 2) AS CurrentAvgGrade
    FROM 
        Attestations a
    JOIN 
        Students s ON a.StudentId = s.Id
    JOIN 
        Users u ON s.UserId = u.Id
    JOIN 
        Groups g ON s.GroupId = g.Id
    GROUP BY 
        s.Id, u.FirstName, u.LastName, g.GroupNumber
)
SELECT 
    StudentId,
    StudentName,
    GroupNumber,
    CurrentAvgGrade,
    NextYearPrediction1,
    NextYearPrediction2
FROM StudentGrades
MODEL --измерение 
    DIMENSION BY (StudentId)
    MEASURES (StudentName, GroupNumber, CurrentAvgGrade, --меры
              0 AS NextYearPrediction1,
              0 AS NextYearPrediction2)
    RULES (
        NextYearPrediction1[ANY] = ROUND(CurrentAvgGrade[CV()] * 0.95, 2),
        NextYearPrediction2[ANY] = CASE 
            WHEN CurrentAvgGrade[CV()] = 10 THEN CurrentAvgGrade[CV()]
            ELSE ROUND(CurrentAvgGrade[CV()] * 1.05, 2) 
        END
    )
ORDER BY 
    CurrentAvgGrade DESC;

-- 2	”ниверситет	ѕадение, рост, падение успеваемости дл€ каждой группы
WITH GroupGrades AS (
    SELECT 
        g.GroupNumber,
        TRUNC(a.AttestationDate, 'MONTH') AS MonthDate,
        AVG(a.Grade) AS AvgGrade
    FROM 
        Attestations a
    JOIN 
        Students s ON a.StudentId = s.Id
    JOIN 
        Groups g ON s.GroupId = g.Id
    GROUP BY 
        g.GroupNumber, TRUNC(a.AttestationDate, 'MONTH')
)
SELECT 
    GroupNumber,
    StartMonth,
    EndMonth,
    FirstDropGrade,
    RiseGrade,
    FinalDropGrade
FROM 
    GroupGrades
MATCH_RECOGNIZE (
        PARTITION BY GroupNumber
        ORDER BY MonthDate
        MEASURES
            FIRST(STRT.MonthDate) AS StartMonth,
            LAST(DOWN.MonthDate) AS EndMonth,
            FIRST(STRT.AvgGrade) AS FirstDropGrade,
            FIRST(UP.AvgGrade) AS RiseGrade,
            LAST(DOWN.AvgGrade) AS FinalDropGrade
        ONE ROW PER MATCH
        AFTER MATCH SKIP TO LAST DOWN
        PATTERN (STRT DOWN UP DOWN)
        DEFINE
            DOWN AS AvgGrade < PREV(AvgGrade),
            UP AS AvgGrade > PREV(AvgGrade)
    )
ORDER BY 
    GroupNumber, StartMonth;