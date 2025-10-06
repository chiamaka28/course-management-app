import express from 'express';
import type { Request, Response } from 'express';
import { PrismaClient } from "@prisma/client";




const app = express();
app.use(express.json());

const cors = require('cors');
app.use(cors());

const prisma = new PrismaClient();

app.get('/', (req: Request, res: Response) => {
  res.send('Server is running just fine!');
});


app.post("/api/courses", async (req: Request, res: Response): Promise<void> => {
  const { title, price, tags, descriptions, level, thumbnail, duration, lessonsCount, studentsEnrolled, rating, totalReviews, category, isPublished, instruction, instructorId } = req.body;

  try {
    const course = await prisma.course.create({
        data: {
            title, 
            price, 
            tags, 
            descriptions, 
            level, 
            thumbnail, 
            duration, 
            lessonsCount, 
            studentsEnrolled, 
            rating, 
            totalReviews, 
            category, 
            isPublished, 
            instruction,
            ...(instructorId && { instructorId }) 
        }
    });
    res.status(201).json(course);
  } catch (err) {
    res.status(400).json(err);
  }
});

app.get("/api/courses", async (req: Request, res: Response): Promise<void> => {


  const page = Number(req.query.page) || 1;
  const limit = Number(req.query.limit) || 20;
  const skip = (page - 1) * limit;


  try {
    const totalCourses = await prisma.course.count();

    const courses = await prisma.course.findMany({
      skip: skip,
      take: limit
    });
    res.status(200).json({
      courses: courses,
      pagination: {
        currentPage: page,
        totalPages: Math.ceil(totalCourses / limit),
        totalCourses: totalCourses,
        coursesPerPage: limit
      }});
  } catch (err) {
    res.status(400).json(err);
  }
});

app.get("/api/courses/:id", async (req: Request, res: Response): Promise<void> => {
  const { id } = req.params;
  try {
    const course = await prisma.course.findUnique({
      where: { id: Number(id) },
      include: {
        instructor: true
      }
    });
    if (course) {
      res.json(course);
    } else {
      res.status(404).json({ message: "Course not found" });
    }
  } catch (err) {
   res.status(500).json({ error: "Internal server error" });
  }
});

app.patch("/api/courses/:id", async (req: Request, res: Response): Promise<void> => {
  const { id } = req.params;

  if (isNaN(Number(id))) {
    res.status(400).json({ message: "Invalid course ID" });
    return;
  }

  try {
    const course = await prisma.course.update({
      where: { id: Number(id) },
      data: req.body 
    });

    res.status(200).json(course);
  } catch (err: any) {
    if (err.code === 'P2025') {
      res.status(404).json({ message: 'Course not found' });
      return;
    }

    console.error(err);
    res.status(500).json({ 
      message: err instanceof Error ? err.message : 'An unknown error occurred' 
    });
  }
});

app.delete("/api/courses/:id", async (req: Request, res: Response): Promise<void> => {
  const { id } = req.params;

  if (isNaN(Number(id))) {
    res.status(400).json({ message: "Invalid course ID" });
    return;
  }

  try {
    const course = await prisma.course.delete({
      where: { id: Number(id) }
    });
    
    res.status(200).json({ 
      message: 'Course deleted successfully',
      course 
    });
  } catch (err: any) {
    
    if (err.code === 'P2025') {
      res.status(404).json({ message: 'Course not found' });
      return;
    }
    
    console.error(err);
    res.status(500).json({ 
      message: err instanceof Error ? err.message : 'An unknown error occurred' 
    });
  }
});
export default app;