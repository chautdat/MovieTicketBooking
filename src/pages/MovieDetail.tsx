import React, { useState, useEffect } from "react";
import { useParams, useNavigate } from "react-router-dom";
import { Play, Clock, Calendar, Star, X, Ticket } from "lucide-react";
import axios from "axios";

interface Movie {
  id: number;
  title: string;
  description: string;
  poster: string;
  trailer: string;
  duration: number;
  releaseDate: string;
  genre: string;
  director: string;
  actors: string;
  rating: number;
  ageRating: string;
}

// Hàm chuyển đổi URL YouTube sang dạng embed
const getYouTubeEmbedUrl = (url: string): string => {
  if (!url) return "";

  if (url.includes("youtube.com/embed/")) {
    return url + "?autoplay=1&rel=0";
  }

  let videoId = "";

  if (url.includes("watch?v=")) {
    const urlParams = new URLSearchParams(url.split("?")[1]);
    videoId = urlParams.get("v") || "";
  } else if (url.includes("youtu.be/")) {
    videoId = url.split("youtu.be/")[1]?.split("?")[0] || "";
  } else if (url.includes("youtube.com/v/")) {
    videoId = url.split("youtube.com/v/")[1]?.split("?")[0] || "";
  }

  if (videoId) {
    return `https://www.youtube.com/embed/${videoId}?autoplay=1&rel=0`;
  }

  return url;
};

const MovieDetail: React.FC = () => {
  const { id } = useParams<{ id: string }>();
  const navigate = useNavigate();
  const [movie, setMovie] = useState<Movie | null>(null);
  const [loading, setLoading] = useState(true);
  const [showTrailer, setShowTrailer] = useState(false);

  useEffect(() => {
    const fetchMovie = async () => {
      try {
        const response = await axios.get(
          `http://localhost:8080/api/movies/${id}`
        );
        setMovie(response.data);
      } catch (error) {
        console.error("Error fetching movie:", error);
      } finally {
        setLoading(false);
      }
    };

    if (id) {
      fetchMovie();
    }
  }, [id]);

  if (loading) {
    return (
      <div className="min-h-screen bg-gray-900 flex items-center justify-center">
        <div className="animate-spin rounded-full h-16 w-16 border-t-2 border-b-2 border-red-500"></div>
      </div>
    );
  }

  if (!movie) {
    return (
      <div className="min-h-screen bg-gray-900 flex items-center justify-center">
        <p className="text-white text-xl">Không tìm thấy phim</p>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gray-900">
      {/* Hero Section với Backdrop */}
      <div className="relative">
        {/* Background Image với Blur */}
        <div
          className="absolute inset-0 bg-cover bg-center"
          style={{
            backgroundImage: `url(${movie.poster})`,
            filter: "blur(20px)",
            transform: "scale(1.1)",
          }}
        />
        <div className="absolute inset-0 bg-gradient-to-b from-gray-900/70 via-gray-900/80 to-gray-900" />

        {/* Content */}
        <div className="relative container mx-auto px-4 py-12 lg:py-20">
          <div className="flex flex-col lg:flex-row gap-8 lg:gap-12">
            {/* Poster */}
            <div className="flex-shrink-0 mx-auto lg:mx-0">
              <div className="relative group">
                <img
                  src={movie.poster}
                  alt={movie.title}
                  className="w-64 lg:w-80 rounded-2xl shadow-2xl shadow-black/50 transition-transform duration-300 group-hover:scale-105"
                />
                {/* Play Button Overlay */}
                <button
                  onClick={() => setShowTrailer(true)}
                  className="absolute inset-0 flex items-center justify-center bg-black/40 opacity-0 group-hover:opacity-100 transition-opacity duration-300 rounded-2xl"
                >
                  <div className="w-16 h-16 bg-red-600 rounded-full flex items-center justify-center transform hover:scale-110 transition-transform">
                    <Play className="w-8 h-8 text-white ml-1" fill="white" />
                  </div>
                </button>
                {/* Age Rating Badge */}
                {movie.ageRating && (
                  <span className="absolute top-4 right-4 bg-red-600 text-white px-3 py-1 rounded-full text-sm font-bold">
                    {movie.ageRating}
                  </span>
                )}
              </div>
            </div>

            {/* Movie Info */}
            <div className="flex-1 text-white">
              {/* Title */}
              <h1 className="text-3xl lg:text-5xl font-bold mb-4">
                {movie.title}
              </h1>

              {/* Meta Info */}
              <div className="flex flex-wrap items-center gap-4 mb-6 text-gray-300">
                {movie.duration && (
                  <div className="flex items-center gap-2">
                    <Clock className="w-5 h-5 text-red-500" />
                    <span>{movie.duration} phút</span>
                  </div>
                )}
                {movie.releaseDate && (
                  <div className="flex items-center gap-2">
                    <Calendar className="w-5 h-5 text-red-500" />
                    <span>
                      {new Date(movie.releaseDate).toLocaleDateString("vi-VN")}
                    </span>
                  </div>
                )}
                {movie.rating && (
                  <div className="flex items-center gap-2">
                    <Star className="w-5 h-5 text-yellow-500" fill="#eab308" />
                    <span className="font-semibold">{movie.rating}/10</span>
                  </div>
                )}
              </div>

              {/* Genre */}
              {movie.genre && (
                <div className="flex flex-wrap gap-2 mb-6">
                  {movie.genre.split(",").map((g, index) => (
                    <span
                      key={index}
                      className="px-4 py-1.5 bg-gray-800/80 rounded-full text-sm border border-gray-700"
                    >
                      {g.trim()}
                    </span>
                  ))}
                </div>
              )}

              {/* Description */}
              <div className="mb-8">
                <h3 className="text-lg font-semibold mb-2 text-gray-200">
                  Nội dung phim
                </h3>
                <p className="text-gray-400 leading-relaxed">
                  {movie.description}
                </p>
              </div>

              {/* Director & Actors */}
              <div className="grid grid-cols-1 md:grid-cols-2 gap-4 mb-8">
                {movie.director && (
                  <div>
                    <h4 className="text-gray-500 text-sm uppercase tracking-wider mb-1">
                      Đạo diễn
                    </h4>
                    <p className="text-white">{movie.director}</p>
                  </div>
                )}
                {movie.actors && (
                  <div>
                    <h4 className="text-gray-500 text-sm uppercase tracking-wider mb-1">
                      Diễn viên
                    </h4>
                    <p className="text-white">{movie.actors}</p>
                  </div>
                )}
              </div>

              {/* Action Buttons */}
              <div className="flex flex-wrap gap-4">
                <button
                  onClick={() => setShowTrailer(true)}
                  className="flex items-center gap-2 px-6 py-3 bg-transparent border-2 border-red-600 text-red-500 rounded-xl hover:bg-red-600 hover:text-white transition-all duration-300 font-semibold"
                >
                  <Play className="w-5 h-5" />
                  Xem Trailer
                </button>
                <button
                  onClick={() => navigate(`/booking/${movie.id}`)}
                  className="flex items-center gap-2 px-8 py-3 bg-gradient-to-r from-red-600 to-red-700 text-white rounded-xl hover:from-red-700 hover:to-red-800 transition-all duration-300 font-semibold shadow-lg shadow-red-600/30"
                >
                  <Ticket className="w-5 h-5" />
                  Đặt Vé Ngay
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>

      {/* Trailer Modal */}
      {showTrailer && movie.trailer && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/90 p-4"
          onClick={(e) => e.target === e.currentTarget && setShowTrailer(false)}
        >
          <div className="relative w-full max-w-5xl">
            {/* Close Button */}
            <button
              onClick={() => setShowTrailer(false)}
              className="absolute -top-12 right-0 text-white hover:text-red-500 transition-colors"
            >
              <X className="w-8 h-8" />
            </button>

            {/* Video Container - 16:9 ratio */}
            <div
              className="relative w-full"
              style={{ paddingBottom: "56.25%" }}
            >
              <iframe
                className="absolute top-0 left-0 w-full h-full rounded-xl"
                src={getYouTubeEmbedUrl(movie.trailer)}
                title={`${movie.title} - Trailer`}
                frameBorder="0"
                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
                allowFullScreen
              />
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

export default MovieDetail;
