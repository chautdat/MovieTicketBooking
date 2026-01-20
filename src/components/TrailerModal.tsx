import React from "react";
import { X } from "lucide-react";

interface TrailerModalProps {
  isOpen: boolean;
  onClose: () => void;
  trailerUrl: string;
  movieTitle?: string;
}

// Hàm chuyển đổi URL YouTube sang dạng embed
const getYouTubeEmbedUrl = (url: string): string => {
  if (!url) return "";

  // Nếu đã là embed URL
  if (url.includes("youtube.com/embed/")) {
    return url;
  }

  // Xử lý các dạng URL YouTube khác nhau
  let videoId = "";

  // Dạng: https://www.youtube.com/watch?v=VIDEO_ID
  if (url.includes("watch?v=")) {
    const urlParams = new URLSearchParams(url.split("?")[1]);
    videoId = urlParams.get("v") || "";
  }
  // Dạng: https://youtu.be/VIDEO_ID
  else if (url.includes("youtu.be/")) {
    videoId = url.split("youtu.be/")[1]?.split("?")[0] || "";
  }
  // Dạng: https://www.youtube.com/v/VIDEO_ID
  else if (url.includes("youtube.com/v/")) {
    videoId = url.split("youtube.com/v/")[1]?.split("?")[0] || "";
  }

  if (videoId) {
    return `https://www.youtube.com/embed/${videoId}?autoplay=1&rel=0`;
  }

  return url;
};

const TrailerModal: React.FC<TrailerModalProps> = ({
  isOpen,
  onClose,
  trailerUrl,
  movieTitle = "Trailer",
}) => {
  if (!isOpen) return null;

  const embedUrl = getYouTubeEmbedUrl(trailerUrl);

  const handleBackdropClick = (e: React.MouseEvent) => {
    if (e.target === e.currentTarget) {
      onClose();
    }
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-black bg-opacity-80"
      onClick={handleBackdropClick}
    >
      <div className="relative w-full max-w-4xl mx-4">
        {/* Close button */}
        <button
          onClick={onClose}
          className="absolute -top-10 right-0 text-white hover:text-gray-300 transition-colors"
        >
          <X size={32} />
        </button>

        {/* Title */}
        <h3 className="text-white text-xl mb-4">{movieTitle}</h3>

        {/* Video container với tỉ lệ 16:9 */}
        <div className="relative w-full" style={{ paddingBottom: "56.25%" }}>
          {embedUrl ? (
            <iframe
              className="absolute top-0 left-0 w-full h-full rounded-lg"
              src={embedUrl}
              title={movieTitle}
              frameBorder="0"
              allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
              allowFullScreen
            />
          ) : (
            <div className="absolute top-0 left-0 w-full h-full flex items-center justify-center bg-gray-800 rounded-lg">
              <p className="text-white">Trailer không khả dụng</p>
            </div>
          )}
        </div>
      </div>
    </div>
  );
};

export default TrailerModal;
