/*
  Warnings:

  - Made the column `slug` on table `blog` required. This step will fail if there are existing NULL values in that column.

*/
-- AlterTable
ALTER TABLE `blog` MODIFY `slug` VARCHAR(191) NOT NULL;
