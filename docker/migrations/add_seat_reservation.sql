-- Migration: Add seat_reservation table for realtime seat locking
-- Run this SQL to add the seat reservation feature

USE cinema;

-- Tạo bảng seat_reservation để lưu trữ tạm thời các ghế đang được giữ
CREATE TABLE IF NOT EXISTS `seat_reservation` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `seat_name` varchar(20) NOT NULL COMMENT 'Tên ghế (VD: A1, H1-H2)',
  `showtime_id` int(11) NOT NULL COMMENT 'ID suất chiếu',
  `session_id` varchar(100) NOT NULL COMMENT 'Session ID của user đang giữ ghế',
  `reserved_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Thời điểm bắt đầu giữ ghế',
  `expires_at` datetime NOT NULL COMMENT 'Thời điểm hết hạn giữ ghế (mặc định 5 phút)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_seat_showtime` (`seat_name`, `showtime_id`),
  KEY `idx_showtime` (`showtime_id`),
  KEY `idx_session` (`session_id`),
  KEY `idx_expires` (`expires_at`),
  KEY `idx_cleanup` (`expires_at`, `showtime_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Bảng lưu trữ ghế đang được giữ tạm thời';
