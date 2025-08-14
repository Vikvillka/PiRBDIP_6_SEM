const { MongoClient } = require('mongodb');
const express = require('express');
const app = express();
const port = 3000;

const url = 'mongodb://localhost:27017';
const client = new MongoClient(url);

const dbName = 'UniversityDB';

async function main() {
  await client.connect();
  console.log('Connected successfully to server');
  const db = client.db(dbName);
  const students = db.collection('Students');
  const groups = db.collection('Groups');

  await initializeData(students, groups);


  app.get('/students', async (req, res) => {
    try {
      const result = await students.find({}).toArray();
      res.json(result);
    } catch (err) {
      res.status(500).json({ error: err.message });
    }
  });

async function updateStudent(studentId, updateData) {
  try {
    const result = await students.updateOne(
      { _id: studentId },  
      { $set: updateData }
    );
  } catch (err) {
    console.error('Ошибка:', err);
    throw err;
  }
}

const studentId = 1; 
const updateFields = {
  age: 19,
  hasScholarship: true,
};

updateStudent(studentId, updateFields)
  .then(() => console.log('Обновление'))
  .catch(console.error);
  

  // 4.
  app.get('/students/conditional', async (req, res) => {
    try {
      // больше 19
      const ageQuery = await students.find({ age: { $gt: 19 } }).toArray();
      
      // $all for arrays
      const arrayQuery = await students.find({ subjects: { $in: ["Математика"] } }).toArray();
      
      const existsQuery = await students.find({ hasScholarship: { $exists: true } }).toArray();
      
      const typeQuery = await students.find({ age: { $type: "number" } }).toArray();
      
      const regexQuery = await students.find({ name: { $regex: "^Ив" } }).toArray();

      res.json({
        ageQuery,
        arrayQuery,
        existsQuery,
        typeQuery,
        regexQuery
      });
    } catch (err) {
      res.status(500).json({ error: err.message });
    }
  });

  // 5. Проекции
  app.get('/students/projections', async (req, res) => {
    try {

      const projection1 = await students.find({}, { projection: { name: 1, age: 1, _id: 0 } }).toArray();
       // Фильтрация + проекция
      const projection2 = await students.find(
        { hasScholarship: true }, 
        { projection: { name: 1, group_id: 1, _id: 0 } }
      ).toArray();

      res.json({ projection1, projection2 });
    } catch (err) {
      res.status(500).json({ error: err.message });
    }
  });

  // 6. подсчет документов
  app.get('/students/count', async (req, res) => {
    try {
      const totalCount = await students.countDocuments();

      const filteredCount = await students.countDocuments({ hasScholarship: true });
      
      res.json({ totalCount, filteredCount });
    } catch (err) {
      res.status(500).json({ error: err.message });
    }
  });

  // 7. Пагинация (limit/skip)
  app.get('/students/pagination', async (req, res) => {
    try {
      const page = parseInt(req.query.page) || 1;
      const limit = parseInt(req.query.limit) || 2;
      const skip = (page - 1) * limit;
      
      const result = await students.find()
        .skip(skip)
        .limit(limit)
        .toArray();
      
      res.json({ page, limit, result });
    } catch (err) {
      res.status(500).json({ error: err.message });
    }
  });

  // 8. Уникальные значения
  app.get('/groups/distinct', async (req, res) => {
    try {
      const distinctFaculties = await groups.distinct("faculty");
      const distinctYears = await groups.distinct("year");
      
      res.json({ distinctFaculties, distinctYears });
    } catch (err) {
      res.status(500).json({ error: err.message });
    }
  });

  // 9. Агрегации
  app.get('/students/aggregate', async (req, res) => {
    try {
        // Соединение с коллекцией Groups
      const pipeline = [
        {
          $lookup: {
            from: "Groups",
            localField: "group_id",
            foreignField: "_id",
            as: "group_info"
          }
        },
         // Разворачиваем массив
        {
          $unwind: "$group_info"
        },
        {
            // Группировка по году
          $group: {
            _id: "$group_info.year",
            totalStudents: { $sum: 1 },
            averageAge: { $avg: "$age" }
          }
        }
      ];
      
      const result = await students.aggregate(pipeline).toArray();
      res.json(result);
    } catch (err) {
      res.status(500).json({ error: err.message });
    }
  });

  // 10.
  app.get('/students/advanced-aggregate', async (req, res) => {
    try {
      // Пустой фильтр (все документы)
      const emptyMatch = await students.aggregate([
        { $match: {} },
        { $count: "total" }
      ]).toArray();

      /// Непустой фильтр
      const nonEmptyMatch = await students.aggregate([
        { $match: { hasScholarship: true } },
        { $count: "with_scholarship" }
      ]).toArray();

      // Группировка по нескольким ключам
      const multiKeyGroup = await students.aggregate([
        {
          $lookup: {
            from: "Groups",
            localField: "group_id",
            foreignField: "_id",
            as: "group_info"
          }
        },
        { $unwind: "$group_info" },
        {
          $group: {
            _id: {
              faculty: "$group_info.faculty",
              year: "$group_info.year"
            },
            count: { $sum: 1 }
          }
        }
      ]).toArray();

      res.json({ emptyMatch, nonEmptyMatch, multiKeyGroup });
    } catch (err) {
      res.status(500).json({ error: err.message });
    }
  });

  app.listen(port, () => {
    console.log(`App listening at http://localhost:${port}`);
  });
}

async function initializeData(students, groups) {
  const studentsCount = await students.countDocuments();
  const groupsCount = await groups.countDocuments();

  if (groupsCount === 0) {
    await groups.insertMany([
      { _id: 1, name: "ИВТ-21", faculty: "Информатика", year: 2 },
      { _id: 2, name: "ПИ-22", faculty: "Программирование", year: 1 },
      { _id: 3, name: "ИВТ-22", faculty: "Информатика", year: 1 }
    ]);
  }

  if (studentsCount === 0) {
    await students.insertMany([
      { 
        _id: 1, 
        name: "Иванов Иван", 
        age: 20, 
        group_id: 1, 
        subjects: ["Базы данных", "Программирование"],
        hasScholarship: true
      },
      { 
        _id: 2, 
        name: "Петрова Анна", 
        age: 19, 
        group_id: 2,
        subjects: ["Математика", "Физика"],
        hasScholarship: false
      },
      { 
        _id: 3, 
        name: "Сидоров Петр", 
        age: 21, 
        group_id: 1,
        subjects: ["Базы данных", "Математика"],
        hasScholarship: true
      },
      { 
        _id: 4, 
        name: "Иванова Мария", 
        age: 20, 
        group_id: 3,
        subjects: ["Физика", "История"],
        hasScholarship: false
      }
    ]);
  }
}

main()
  .then(() => console.log('Application ready'))
  .catch(err => console.error('Application error:', err));

process.on('SIGINT', async () => {
  await client.close();
  process.exit();
});