using cinema.Models;                // Import các model Combo và ComboDetail
using System.Linq;                   // Cho LINQ như Where, Select, FirstOrDefault

namespace cinema.Services
{
    /// <summary>
    /// Triển khai nghiệp vụ cho ComboService: CRUD combo và chi tiết combo
    /// </summary>
    public class ComboServiceImpl : ComboService
    {
        private readonly MyDbContext db; // DbContext chứa DbSet<Combo> và DbSet<ComboDetail>

        /// <summary>
        /// Constructor: Dependency Injection để nhận instance MyDbContext
        /// </summary>
        public ComboServiceImpl(MyDbContext _db)
        {
            db = _db;
        }

        /// <summary>
        /// Thêm chi tiết combo (liên quan đến số lượng, giá, ...)
        /// </summary>
        /// <param name="comboDetail">Đối tượng ComboDetail cần lưu</param>
        /// <returns>true nếu lưu thành công, false nếu thất bại</returns>
        public bool createComboDetails(ComboDetail comboDetail)
        {
            db.ComboDetails.Add(comboDetail);           // Thêm record ComboDetail
            return db.SaveChanges() > 0;                // Lưu thay đổi và trả về kết quả
        }

        /// <summary>
        /// Lấy danh sách combo active (Status == true)
        /// </summary>
        /// <returns>List dynamic chứa các trường Id, Name, Price, Status</returns>
        public dynamic findAll()
        {
            return db.Combos
                .Where(c => c.Status == true)          // Lọc chỉ combo còn active
                .Select(c => new
                {
                    Id = c.Id,                          // Mã combo
                    Name = c.Name,                      // Tên combo
                    Price = c.Price,                    // Giá combo
                    Status = c.Status                   // Trạng thái combo
                })
                .ToList();                             // Thực thi truy vấn và trả về List
        }

        /// <summary>
        /// Tạo mới một combo
        /// </summary>
        /// <param name="combo">Đối tượng Combo chứa thông tin cần lưu</param>
        /// <returns>true nếu tạo thành công, false nếu thất bại</returns>
        public bool create(Combo combo)
        {
            if (db.Combos.Any(c => c.Name == combo.Name && c.Status))
            {
                throw new InvalidOperationException("Combo đã tồn tại");
            }
            db.Combos.Add(combo);                       // Thêm Combo vào DbSet
            return db.SaveChanges() > 0;                // Lưu và trả về kết quả
        }

        /// <summary>
        /// Lấy thông tin combo theo Id (dynamic projection)
        /// </summary>
        /// <param name="id">Mã combo cần tìm</param>
        /// <returns>Đối tượng dynamic chứa Id, Name, Price, Status hoặc null nếu không tìm thấy</returns>
        public dynamic findById1(int id)
        {
            return db.Combos
                .Where(c => c.Id == id)               // Lọc theo Id
                .Select(c => new
                {
                    Id = c.Id,
                    Name = c.Name,
                    Price = c.Price,
                    Status = c.Status
                })
                .FirstOrDefault();                     // Lấy phần tử đầu hoặc null
        }

        /// <summary>
        /// Lấy đối tượng Combo theo Id (để update nguyên model)
        /// </summary>
        /// <param name="id">Mã combo cần tìm</param>
        /// <returns>Đối tượng Combo hoặc null</returns>
        public Combo findById(int id)
        {
            return db.Combos
                .Where(c => c.Id == id)               // Lọc theo Id
                .FirstOrDefault();                     // Trả về Combo hoặc null
        }

        /// <summary>
        /// Cập nhật một combo (toàn bộ model)
        /// </summary>
        /// <param name="combo">Đối tượng Combo đã chỉnh sửa</param>
        /// <returns>true nếu cập nhật thành công, false nếu thất bại</returns>
        public bool update(Combo combo)
        {
            var existing = db.Combos.FirstOrDefault(c => c.Id == combo.Id);
            if (existing == null) throw new InvalidOperationException("Combo không tồn tại");

            // Kiểm tra trùng tên (cho combo active khác)
            if (db.Combos.Any(c => c.Id != combo.Id && c.Name == combo.Name && c.Status))
            {
                throw new InvalidOperationException("Combo đã tồn tại");
            }

            existing.Name = combo.Name;
            existing.Price = combo.Price;
            existing.Status = combo.Status;

            db.Combos.Update(existing);                  // Đánh dấu entity để update
            return db.SaveChanges() > 0;              // Lưu và trả về kết quả
        }
    }
}
