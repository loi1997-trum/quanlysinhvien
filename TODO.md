# Hướng dẫn sử dụng dự án Quản Lý Sinh Viên

## 🎯 Mục đích dự án
Xây dựng ứng dụng web quản lý sinh viên, cho phép thêm, sửa, xóa và tìm kiếm thông tin sinh viên.

## 📦 Cài đặt ban đầu

### 1️⃣ Tải Maven (lần đầu)
**PowerShell (Windows):**
```powershell
powershell -ExecutionPolicy Bypass -File .\download-maven.ps1
```

### 2️⃣ Cấu hình Database
Mở file `src/main/resources/application.properties` và sửa:
```properties
# Đổi YOUR_SERVER thành server name của bạn
# Ví dụ: LAPTOP-ABC123, SERVER1, etc.
spring.datasource.url=jdbc:sqlserver://YOUR_SERVER:1433;databaseName=school

# Đổi username/password
spring.datasource.username=sa
spring.datasource.password=YOUR_PASSWORD
```

### 3️⃣ Chạy ứng dụng
```batch
start.bat
```

Ứng dụng sẽ mở tại: **http://localhost:8080**

## 📂 Cấu trúc thư mục

```
buivanloi/
│
├── src/
│   ├── main/
│   │   ├── java/com/example/buivanloi/
│   │   │   ├── BuivanloiApplication.java     ← Main Application
│   │   │   │
│   │   │   ├── controller/
│   │   │   │   ├── HomeController.java       ← Trang chủ
│   │   │   │   └── StudentController.java    ← Xử lý sinh viên
│   │   │   │
│   │   │   ├── service/
│   │   │   │   └── StudentService.java       ← Business logic
│   │   │   │
│   │   │   ├── repository/
│   │   │   │   └── StudentRepository.java    ← Database access
│   │   │   │
│   │   │   └── model/
│   │   │       └── Student.java              ← Entity model
│   │   │
│   │   └── resources/
│   │       ├── application.properties        ← Cấu hình
│   │       ├── templates/                    ← HTML files
│   │       │   ├── students.html             ← Danh sách
│   │       │   └── student-form.html         ← Form
│   │       └── static/
│   │           └── css/                      ← Stylesheets
│   │
│   └── test/
│       └── java/...                          ← Test files
│
├── pom.xml                                   ← Maven config
├── start.bat                                 ← Khởi động
├── download-maven.ps1                        ← Tải Maven
├── README.md                                 ← Tài liệu
└── TODO.md                                   ← Danh sách việc

```

## 🔄 Quy trình làm việc

### Thêm sinh viên
1. Nhấp **➕ Thêm Mới**
2. Điền thông tin
3. Nhấp **Thêm Sinh Viên**

### Sửa sinh viên
1. Tìm sinh viên trong danh sách
2. Nhấp **✏️ Sửa**
3. Chỉnh sửa thông tin
4. Nhấp **💾 Cập Nhật**

### Xóa sinh viên
1. Tìm sinh viên
2. Nhấp **🗑️ Xóa**
3. Xác nhận xóa

### Tìm kiếm
1. Nhập tên sinh viên vào ô tìm kiếm
2. Nhấp **Tìm**

## 🛠️ Các lệnh Maven hữu ích

```bash
# Chạy ứng dụng
mvn spring-boot:run

# Compile
mvn clean compile

# Build JAR
mvn clean package

# Run Tests
mvn test

# Clean target folder
mvn clean
```

## 📊 Database Schema

```sql
CREATE TABLE students (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    age INT,
    email NVARCHAR(100),
    phone NVARCHAR(20),
    address NVARCHAR(255),
    class_name NVARCHAR(50)
);
```

## 🔐 Cần lưu ý

### Database Connection
- SQL Server phải chạy và accessible
- Credentials (username/password) phải chính xác
- Database `school` phải tồn tại hoặc Hibernate sẽ tự tạo

### Java Version
- **Cần Java 21 trở lên**
- Kiểm tra: `java -version`

### Maven
- **Maven phải tải về lần đầu** - chạy `download-maven.ps1`
- Hoặc cài Maven riêng và thêm vào PATH

## ❌ Lỗi phổ biến

### "Cannot start maven from wrapper"
**Giải pháp:** Chạy lại `download-maven.ps1`

### "JAVA_HOME không được định nghĩa"
**Giải pháp:** Cài Java 21 tại `C:\Program Files\Java\jdk-21.0.10`

### "Connection refused" (Port 8080)
**Giải pháp:**
1. Port 8080 đang bị dùng → đổi port trong `application.properties`
2. Hoặc kill process: `netstat -ano | findstr :8080` → `taskkill /PID [PID] /F`

### "Login failed for user"
**Giải pháp:**
1. Kiểm tra username/password trong `application.properties`
2. Reset password SQL Server
3. Bật SQL Server Authentication

## 📞 Hỗ trợ & Liên lạc

Nếu gặp vấn đề:
1. Kiểm tra log trong console
2. Xem lại file `application.properties`
3. Verify SQL Server connection
4. Xóa folder `target/` và rebuild

---

**Chúc bạn thành công! 🎉**
