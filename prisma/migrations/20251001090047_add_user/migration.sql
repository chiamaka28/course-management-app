/*
  Warnings:

  - You are about to drop the column `instruction` on the `courses` table. All the data in the column will be lost.

*/
-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_courses" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "title" TEXT NOT NULL,
    "price" REAL,
    "tags" TEXT NOT NULL,
    "descriptions" TEXT,
    "level" TEXT NOT NULL,
    "thumbnail" TEXT,
    "duration" INTEGER NOT NULL,
    "lessonsCount" INTEGER NOT NULL,
    "studentsEnrolled" INTEGER NOT NULL DEFAULT 0,
    "rating" REAL DEFAULT 0,
    "totalReviews" INTEGER NOT NULL DEFAULT 0,
    "category" TEXT NOT NULL,
    "isPublished" BOOLEAN NOT NULL DEFAULT false,
    "instructorId" INTEGER,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" DATETIME NOT NULL,
    CONSTRAINT "courses_instructorId_fkey" FOREIGN KEY ("instructorId") REFERENCES "users" ("id") ON DELETE SET NULL ON UPDATE CASCADE
);
INSERT INTO "new_courses" ("category", "createdAt", "descriptions", "duration", "id", "instructorId", "isPublished", "lessonsCount", "level", "price", "rating", "studentsEnrolled", "tags", "thumbnail", "title", "totalReviews", "updatedAt") SELECT "category", "createdAt", "descriptions", "duration", "id", "instructorId", "isPublished", "lessonsCount", "level", "price", "rating", "studentsEnrolled", "tags", "thumbnail", "title", "totalReviews", "updatedAt" FROM "courses";
DROP TABLE "courses";
ALTER TABLE "new_courses" RENAME TO "courses";
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
