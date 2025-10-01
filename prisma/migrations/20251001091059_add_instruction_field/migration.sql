/*
  Warnings:

  - Added the required column `instruction` to the `courses` table without a default value. This is not possible if the table is not empty.
  - Made the column `instructorId` on table `courses` required. This step will fail if there are existing NULL values in that column.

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
    "instruction" TEXT NOT NULL,
    "thumbnail" TEXT,
    "duration" INTEGER NOT NULL,
    "lessonsCount" INTEGER NOT NULL,
    "studentsEnrolled" INTEGER NOT NULL DEFAULT 0,
    "rating" REAL DEFAULT 0,
    "totalReviews" INTEGER NOT NULL DEFAULT 0,
    "category" TEXT NOT NULL,
    "isPublished" BOOLEAN NOT NULL DEFAULT false,
    "instructorId" INTEGER NOT NULL,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" DATETIME NOT NULL,
    CONSTRAINT "courses_instructorId_fkey" FOREIGN KEY ("instructorId") REFERENCES "users" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_courses" ("category", "createdAt", "descriptions", "duration", "id", "instructorId", "isPublished", "lessonsCount", "level", "price", "rating", "studentsEnrolled", "tags", "thumbnail", "title", "totalReviews", "updatedAt") SELECT "category", "createdAt", "descriptions", "duration", "id", "instructorId", "isPublished", "lessonsCount", "level", "price", "rating", "studentsEnrolled", "tags", "thumbnail", "title", "totalReviews", "updatedAt" FROM "courses";
DROP TABLE "courses";
ALTER TABLE "new_courses" RENAME TO "courses";
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
