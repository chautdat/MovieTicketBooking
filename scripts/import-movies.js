/**
 * Script import phim từ TMDB API vào database
 *
 * Cách dùng:
 * 1. Đăng ký TMDB API key (miễn phí) tại: https://www.themoviedb.org/settings/api
 * 2. Chạy: TMDB_API_KEY=your_api_key node import-movies.js
 *
 * Hoặc chạy không có API key để import phim mẫu:
 * node import-movies.js
 */

const https = require("https");
const mysql = require("mysql2/promise");

// TMDB API Key - Đăng ký miễn phí tại themoviedb.org
const TMDB_API_KEY = process.env.TMDB_API_KEY || "YOUR_API_KEY_HERE";
const TMDB_BASE_URL = "https://api.themoviedb.org/3";
const TMDB_IMAGE_BASE = "https://image.tmdb.org/t/p/w500";

// Database config
const DB_CONFIG = {
  host: "localhost",
  port: 3307,
  user: "root",
  password: "cinema123",
  database: "cinema",
};

// Fetch JSON từ URL
function fetchJson(url) {
  return new Promise((resolve, reject) => {
    https
      .get(url, (res) => {
        let data = "";
        res.on("data", (chunk) => (data += chunk));
        res.on("end", () => {
          try {
            resolve(JSON.parse(data));
          } catch (e) {
            reject(e);
          }
        });
      })
      .on("error", reject);
  });
}

// Lấy danh sách phim đang chiếu từ TMDB
async function getNowPlayingMovies() {
  const url = `${TMDB_BASE_URL}/movie/now_playing?api_key=${TMDB_API_KEY}&language=vi-VN&region=VN&page=1`;
  const data = await fetchJson(url);
  return data.results || [];
}

// Lấy chi tiết phim (bao gồm cast, crew, videos)
async function getMovieDetails(movieId) {
  const url = `${TMDB_BASE_URL}/movie/${movieId}?api_key=${TMDB_API_KEY}&language=vi-VN&append_to_response=credits,videos`;
  return await fetchJson(url);
}

// Chuyển đổi genre IDs sang tên
function getGenreNames(genres) {
  if (!genres || !Array.isArray(genres)) return "Phim";
  return genres
    .map((g) => g.name)
    .slice(0, 3)
    .join(", ");
}

// Lấy trailer YouTube
function getTrailerUrl(videos) {
  if (!videos || !videos.results) return "";
  const trailer = videos.results.find(
    (v) => v.type === "Trailer" && v.site === "YouTube"
  );
  return trailer ? `https://www.youtube.com/watch?v=${trailer.key}` : "";
}

// Lấy đạo diễn
function getDirector(credits) {
  if (!credits || !credits.crew) return "Đang cập nhật";
  const director = credits.crew.find((c) => c.job === "Director");
  return director ? director.name : "Đang cập nhật";
}

// Lấy diễn viên chính (top 5)
function getActors(credits) {
  if (!credits || !credits.cast) return "Đang cập nhật";
  return (
    credits.cast
      .slice(0, 5)
      .map((a) => a.name)
      .join(", ") || "Đang cập nhật"
  );
}

// Import phim vào database
async function importMovies() {
  console.log("🎬 Bắt đầu import phim...\n");

  if (TMDB_API_KEY === "YOUR_API_KEY_HERE") {
    console.log("❌ Chưa có TMDB API key");
    console.log(
      "   Đăng ký miễn phí tại: https://www.themoviedb.org/settings/api"
    );
    console.log("   Sau đó chạy: TMDB_API_KEY=your_key node import-movies.js");

    // Fallback: Import phim mẫu không cần API
    console.log("\n📌 Đang import phim mẫu (không cần API key)...\n");
    await importSampleMovies();
    return;
  }

  const connection = await mysql.createConnection(DB_CONFIG);

  try {
    // Lấy danh sách phim đang chiếu
    console.log("📥 Đang lấy danh sách phim từ TMDB...");
    const movies = await getNowPlayingMovies();
    console.log(`   Tìm thấy ${movies.length} phim\n`);

    // Xóa phim cũ
    await connection.execute("DELETE FROM showtime");
    await connection.execute("DELETE FROM movie_language");
    await connection.execute("DELETE FROM rating");
    await connection.execute("DELETE FROM movie");
    console.log("🗑️  Đã xóa phim cũ\n");

    let imported = 0;
    for (const movie of movies.slice(0, 15)) {
      try {
        console.log(`📽️  Đang xử lý: ${movie.title}...`);

        const details = await getMovieDetails(movie.id);

        await connection.execute(
          `INSERT INTO movie (title, photo, description, director, actor, publisher, genre, releaseDate, duration, trailer, age, status) 
                     VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
          [
            details.title || movie.title,
            movie.poster_path ? `${TMDB_IMAGE_BASE}${movie.poster_path}` : "",
            details.overview || movie.overview || "Đang cập nhật",
            getDirector(details.credits),
            getActors(details.credits),
            "Đang cập nhật",
            getGenreNames(details.genres),
            movie.release_date || new Date().toISOString().split("T")[0],
            details.runtime || 120,
            getTrailerUrl(details.videos),
            movie.adult ? 18 : 13,
            1,
          ]
        );

        imported++;
        console.log(`   ✅ Đã import: ${details.title || movie.title}`);

        await new Promise((r) => setTimeout(r, 250));
      } catch (err) {
        console.log(`   ❌ Lỗi: ${err.message}`);
      }
    }

    console.log(`\n🎉 Hoàn tất! Đã import ${imported} phim.`);
  } finally {
    await connection.end();
  }
}

// Import phim mẫu (không cần API key)
async function importSampleMovies() {
  const connection = await mysql.createConnection(DB_CONFIG);

  try {
    // Xóa phim cũ
    await connection.execute("DELETE FROM showtime");
    await connection.execute("DELETE FROM movie_language");
    await connection.execute("DELETE FROM rating");
    await connection.execute("DELETE FROM movie");

    // Danh sách phim hot 2024-2025
    const sampleMovies = [
      {
        title: "Quật Mộ Trùng Ma",
        photo:
          "https://image.tmdb.org/t/p/w500/7lGK4EhLn1YEgE1jPz0bWf4i8yt.jpg",
        description:
          "Câu chuyện kinh dị về một gia đình bị ám ảnh bởi linh hồn từ một ngôi mộ cổ. Phim kinh dị Việt Nam đạt doanh thu kỷ lục.",
        duration: 106,
        genre: "Kinh Dị, Bí Ẩn",
        premiere: "2024-04-18",
        age: 18,
        trailer: "https://www.youtube.com/watch?v=0VH9WCFV6XQ",
        director: "Trần Hữu Tấn",
        actor: "Quốc Cường, Đinh Ngọc Diệp, NSUT Hồng Đào",
      },
      {
        title: "Deadpool & Wolverine",
        photo:
          "https://image.tmdb.org/t/p/w500/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg",
        description:
          "Deadpool được TVA tuyển dụng để giúp bảo vệ đa vũ trụ. Anh phải hợp tác với kẻ thù cũ Wolverine.",
        duration: 127,
        genre: "Hành Động, Hài Hước",
        premiere: "2024-07-26",
        age: 18,
        trailer: "https://www.youtube.com/watch?v=73_1biulkYk",
        director: "Shawn Levy",
        actor: "Ryan Reynolds, Hugh Jackman, Emma Corrin",
      },
      {
        title: "Inside Out 2",
        photo:
          "https://image.tmdb.org/t/p/w500/vpnVM9B6NMmQpWeZvzLvDESb2QY.jpg",
        description:
          "Riley bước vào tuổi thiếu niên và các cảm xúc mới xuất hiện: Lo Âu, Ghen Tị, Chán Nản và Xấu Hổ.",
        duration: 96,
        genre: "Hoạt Hình, Gia Đình",
        premiere: "2024-06-14",
        age: 0,
        trailer: "https://www.youtube.com/watch?v=LEjhY15eCx0",
        director: "Kelsey Mann",
        actor: "Amy Poehler, Maya Hawke, Kensington Tallman",
      },
      {
        title: "Godzilla x Kong: Đế Chế Mới",
        photo:
          "https://image.tmdb.org/t/p/w500/z1p34vh7dEOnLDmyCrlUVLuoDzd.jpg",
        description:
          "Hai titan huyền thoại hợp sức chống lại mối đe dọa chưa từng có từ lòng đất.",
        duration: 115,
        genre: "Hành Động, Khoa Học Viễn Tưởng",
        premiere: "2024-03-29",
        age: 13,
        trailer: "https://www.youtube.com/watch?v=lV1OOlGwExM",
        director: "Adam Wingard",
        actor: "Rebecca Hall, Brian Tyree Henry, Dan Stevens",
      },
      {
        title: "Kung Fu Panda 4",
        photo:
          "https://image.tmdb.org/t/p/w500/kDp1vUBnMpe8ak4rjgl3cLELqjU.jpg",
        description:
          "Po được chọn trở thành Lãnh đạo Tinh thần và phải tìm Chiến binh Rồng mới thay thế.",
        duration: 94,
        genre: "Hoạt Hình, Hài Hước",
        premiere: "2024-03-08",
        age: 0,
        trailer: "https://www.youtube.com/watch?v=_inKs4eeHiI",
        director: "Mike Mitchell",
        actor: "Jack Black, Awkwafina, Viola Davis",
      },
      {
        title: "Dune: Hành Tinh Cát - Phần 2",
        photo:
          "https://image.tmdb.org/t/p/w500/8b8R8l88Qje9dn9OE8PY05Nxl1X.jpg",
        description:
          "Paul Atreides hợp nhất với người Fremen để trả thù những kẻ đã phá hủy gia đình anh.",
        duration: 166,
        genre: "Khoa Học Viễn Tưởng, Phiêu Lưu",
        premiere: "2024-03-01",
        age: 13,
        trailer: "https://www.youtube.com/watch?v=Way9Dexny3w",
        director: "Denis Villeneuve",
        actor: "Timothée Chalamet, Zendaya, Rebecca Ferguson",
      },
      {
        title: "Lật Mặt 7: Một Điều Ước",
        photo:
          "https://image.tmdb.org/t/p/w500/btxhVBIjWP7HsyBsyzdH8vPB7Ts.jpg",
        description:
          "Câu chuyện cảm động về tình cảm gia đình qua ba thế hệ. Bộ phim Việt đạt doanh thu cao nhất lịch sử.",
        duration: 138,
        genre: "Gia Đình, Tâm Lý",
        premiere: "2024-04-26",
        age: 13,
        trailer: "https://www.youtube.com/watch?v=ksHpYvnWmHs",
        director: "Lý Hải",
        actor: "Trấn Thành, Lý Hải, Quốc Cường",
      },
      {
        title: "Furiosa: Câu Chuyện Từ Max Điên",
        photo:
          "https://image.tmdb.org/t/p/w500/iADOJ8Zymht2JPMoy3R7xceZprc.jpg",
        description:
          "Câu chuyện nguồn gốc của Furiosa trước khi cô gặp Max trong Mad Max: Fury Road.",
        duration: 148,
        genre: "Hành Động, Phiêu Lưu",
        premiere: "2024-05-24",
        age: 16,
        trailer: "https://www.youtube.com/watch?v=XJMuhwVlca4",
        director: "George Miller",
        actor: "Anya Taylor-Joy, Chris Hemsworth, Tom Burke",
      },
      {
        title: "Venom: Kèo Cuối",
        photo:
          "https://image.tmdb.org/t/p/w500/k42Owka8v91Yw8eXiFSYuRF9PAW.jpg",
        description:
          "Chương cuối trong bộ ba phim Venom. Eddie và Venom đối mặt kẻ thù cuối cùng.",
        duration: 109,
        genre: "Hành Động, Khoa Học Viễn Tưởng",
        premiere: "2024-10-25",
        age: 13,
        trailer: "https://www.youtube.com/watch?v=__2bjWbetsA",
        director: "Kelly Marcel",
        actor: "Tom Hardy, Chiwetel Ejiofor, Juno Temple",
      },
      {
        title: "Joker: Folie à Deux",
        photo:
          "https://image.tmdb.org/t/p/w500/if8QiqCI7WAGImKcJCfzp6VTyKA.jpg",
        description:
          "Arthur Fleck gặp Harley Quinn trong bệnh viện Arkham. Họ bắt đầu mối quan hệ điên loạn.",
        duration: 138,
        genre: "Tâm Lý, Nhạc Kịch",
        premiere: "2024-10-04",
        age: 18,
        trailer: "https://www.youtube.com/watch?v=_OKAwz2MsJs",
        director: "Todd Phillips",
        actor: "Joaquin Phoenix, Lady Gaga, Brendan Gleeson",
      },
      {
        title: "Moana 2",
        photo:
          "https://image.tmdb.org/t/p/w500/yh64qw9mgXBvlaWDi7Q9tpUBAvH.jpg",
        description:
          "Moana nhận lời kêu gọi bí ẩn từ tổ tiên và đi đến vùng biển xa xôi của Châu Đại Dương.",
        duration: 100,
        genre: "Hoạt Hình, Phiêu Lưu",
        premiere: "2024-11-27",
        age: 0,
        trailer: "https://www.youtube.com/watch?v=hDZ7y8RP5HE",
        director: "David Derrick Jr.",
        actor: "Auliʻi Cravalho, Dwayne Johnson, Alan Tudyk",
      },
      {
        title: "Mufasa: Vua Sư Tử",
        photo:
          "https://image.tmdb.org/t/p/w500/lurEK87kukWNaHd0zYnsi3yzJrs.jpg",
        description:
          "Hành trình từ chú sư tử mồ côi trở thành vị vua huyền thoại của Pride Lands.",
        duration: 118,
        genre: "Hoạt Hình, Phiêu Lưu",
        premiere: "2024-12-20",
        age: 0,
        trailer: "https://www.youtube.com/watch?v=o17MF9vnabg",
        director: "Barry Jenkins",
        actor: "Aaron Pierre, Kelvin Harrison Jr., John Kani",
      },
      {
        title: "Wicked",
        photo:
          "https://image.tmdb.org/t/p/w500/c5Tqxeo1UpBvnAc3csUm7j3hlQl.jpg",
        description:
          "Câu chuyện chưa kể về những phù thủy xứ Oz. Elphaba và Glinda tại trường phù thủy Shiz.",
        duration: 160,
        genre: "Nhạc Kịch, Giả Tưởng",
        premiere: "2024-11-22",
        age: 0,
        trailer: "https://www.youtube.com/watch?v=6COmYeLsz4c",
        director: "Jon M. Chu",
        actor: "Cynthia Erivo, Ariana Grande, Michelle Yeoh",
      },
      {
        title: "Gladiator II",
        photo:
          "https://image.tmdb.org/t/p/w500/2cxhvwyEwRlysAmRH4iodkvo0z5.jpg",
        description:
          "Lucius bị bắt làm nô lệ và chiến đấu trong đấu trường La Mã để trả thù cho gia đình.",
        duration: 148,
        genre: "Hành Động, Lịch Sử",
        premiere: "2024-11-15",
        age: 18,
        trailer: "https://www.youtube.com/watch?v=4rgYUipGJNo",
        director: "Ridley Scott",
        actor: "Paul Mescal, Denzel Washington, Pedro Pascal",
      },
      {
        title: "Cô Dâu Hào Môn",
        photo:
          "https://image.tmdb.org/t/p/w500/dPmPn7wPbC0WVh57xTJMV1HE7vL.jpg",
        description:
          "Câu chuyện hài hước về cô gái nghèo yêu chàng trai nhà giàu và những rắc rối gia đình.",
        duration: 112,
        genre: "Hài Hước, Tình Cảm",
        premiere: "2024-12-06",
        age: 13,
        trailer: "https://www.youtube.com/watch?v=example",
        director: "Vũ Ngọc Đãng",
        actor: "Lan Ngọc, Kaity Nguyễn, Thu Trang",
      },
    ];

    console.log(`📥 Đang import ${sampleMovies.length} phim...\n`);

    for (const movie of sampleMovies) {
      await connection.execute(
        `INSERT INTO movie (title, photo, description, duration, genre, premiere, age, trailer, director, actor, status) 
                 VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [
          movie.title,
          movie.photo,
          movie.description,
          movie.duration,
          movie.genre,
          movie.premiere,
          movie.age,
          movie.trailer,
          movie.director,
          movie.actor,
          1,
        ]
      );
      console.log(`   ✅ ${movie.title}`);
    }

    console.log(`\n🎉 Hoàn tất! Đã import ${sampleMovies.length} phim.`);
  } finally {
    await connection.end();
  }
}

// Chạy
importMovies().catch(console.error);
