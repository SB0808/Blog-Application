-- CreateTable
CREATE TABLE `admin` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `firstname` VARCHAR(191) NOT NULL,
    `lastname` VARCHAR(191) NOT NULL,
    `email` VARCHAR(191) NOT NULL,
    `profile_image` VARCHAR(191) NULL,
    `status` ENUM('active') NOT NULL DEFAULT 'active',
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL,

    UNIQUE INDEX `admin_email_key`(`email`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `admin_meta` (
    `password_salt` VARCHAR(191) NULL,
    `password_hash` VARCHAR(191) NULL,
    `admin_id` INTEGER NOT NULL,

    UNIQUE INDEX `admin_meta_admin_id_key`(`admin_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `user` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `firstname` VARCHAR(191) NOT NULL,
    `lastname` VARCHAR(191) NOT NULL,
    `username` VARCHAR(191) NULL,
    `email` VARCHAR(191) NOT NULL,
    `dial_code` VARCHAR(191) NULL,
    `mobile` VARCHAR(191) NULL,
    `profile_image` VARCHAR(191) NULL,
    `is_verified` BOOLEAN NOT NULL DEFAULT false,
    `country` VARCHAR(191) NULL,
    `status` ENUM('active', 'blocked') NOT NULL DEFAULT 'active',
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL,

    UNIQUE INDEX `user_username_key`(`username`),
    UNIQUE INDEX `user_email_key`(`email`),
    UNIQUE INDEX `user_mobile_key`(`mobile`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `user_meta` (
    `google_id` VARCHAR(191) NULL,
    `password_salt` VARCHAR(191) NULL,
    `password_hash` VARCHAR(191) NULL,
    `user_id` INTEGER NOT NULL,

    UNIQUE INDEX `user_meta_google_id_key`(`google_id`),
    UNIQUE INDEX `user_meta_user_id_key`(`user_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `otp` (
    `code` VARCHAR(191) NOT NULL,
    `attempt` SMALLINT NOT NULL DEFAULT 1,
    `last_sent_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `retries` SMALLINT NOT NULL DEFAULT 0,
    `transport` ENUM('email', 'mobile') NOT NULL,
    `target` VARCHAR(191) NOT NULL,
    `last_code_verified` BOOLEAN NOT NULL DEFAULT false,
    `blocked` BOOLEAN NOT NULL DEFAULT false,

    UNIQUE INDEX `otp_transport_target_key`(`transport`, `target`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `setting` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `mapped_to` VARCHAR(191) NOT NULL,
    `text` VARCHAR(191) NOT NULL DEFAULT '',
    `description` VARCHAR(191) NOT NULL DEFAULT '',
    `type` ENUM('binary', 'multi_select', 'single_select') NOT NULL,
    `context` ENUM('user', 'System') NOT NULL,
    `default` JSON NOT NULL,
    `is_defined_options` BOOLEAN NOT NULL,
    `parent_id` INTEGER NULL,

    UNIQUE INDEX `setting_context_mapped_to_key`(`context`, `mapped_to`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `setting_option` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `text` VARCHAR(191) NOT NULL DEFAULT '',
    `value` VARCHAR(191) NOT NULL,
    `setting_id` INTEGER NOT NULL,

    UNIQUE INDEX `setting_option_setting_id_value_key`(`setting_id`, `value`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `user_setting` (
    `selection` JSON NOT NULL,
    `user_id` INTEGER NOT NULL,
    `setting_id` INTEGER NOT NULL,

    PRIMARY KEY (`user_id`, `setting_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `system_setting` (
    `selection` JSON NOT NULL,
    `setting_id` INTEGER NOT NULL,

    PRIMARY KEY (`setting_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `admin_meta` ADD CONSTRAINT `admin_meta_admin_id_fkey` FOREIGN KEY (`admin_id`) REFERENCES `admin`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `user_meta` ADD CONSTRAINT `user_meta_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `setting` ADD CONSTRAINT `setting_parent_id_fkey` FOREIGN KEY (`parent_id`) REFERENCES `setting`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `setting_option` ADD CONSTRAINT `setting_option_setting_id_fkey` FOREIGN KEY (`setting_id`) REFERENCES `setting`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `user_setting` ADD CONSTRAINT `user_setting_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `user_setting` ADD CONSTRAINT `user_setting_setting_id_fkey` FOREIGN KEY (`setting_id`) REFERENCES `setting`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `system_setting` ADD CONSTRAINT `system_setting_setting_id_fkey` FOREIGN KEY (`setting_id`) REFERENCES `setting`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
