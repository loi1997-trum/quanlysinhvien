# Quản Lý Sinh Viên - Student Management System

Ứng dụng quản lý sinh viên được xây dựng với Spring Boot 3.2.2, Thymeleaf, JPA/Hibernate và SQL Server.

## 📋 Yêu Cầu Hệ Thống

- **Java**: JDK 21 hoặc cao hơn
- **Maven**: 3.9+ (sẽ được tải về tự động)
- **SQL Server**: 2019 hoặc cao hơn
- **Database**: `school`

## 🚀 Cài Đặt & Khởi Chạy

### 1. Chuẩn Bị Database

```sql
CREATE DATABASE school;

-- Atau sử dụng Hibernate auto-create (mặc định)
```

### 2. Cấu Hình Kết Nối Database

Chỉnh sửa file `src/main/resources/application.properties`:

```properties
spring.datasource.url=jdbc:sqlserver://YOUR_SERVER:1433;databaseName=school
spring.datasource.username=sa
spring.datasource.password=YOUR_PASSWORD
```

### 3. Tải Maven (Lần đầu tiên)

```powershell
powershell -ExecutionPolicy Bypass -File download-maven.ps1
```

Hoặc chỉ cần chạy `start.bat` lần đầu sẽ tự tải Maven.

### 4. Khởi Động Ứng Dụng

**Trên Windows:**
```batch
start.bat
```

**Trên Linux/Mac:**
```bash
chmod +x mvnw
./mvnw spring-boot:run
```

**Sử dụng Maven trực tiếp:**
```bash
mvn clean spring-boot:run
```

## 📱 Truy Cập Ứng Dụng

- **URL**: http://localhost:8080
- **Sinh Viên**: http://localhost:8080/students

## 🏗️ Cấu Trúc Dự Án

```
buivanloi/
├── src/
│   ├── main/
│   │   ├── java/com/example/buivanloi/
│   │   │   ├── controller/          # Controllers
│   │   │   ├── service/            # Business Logic
│   │   │   ├── repository/         # Data Access
│   │   │   ├── model/              # Entity Classes
│   │   │   └── BuivanloiApplication.java
│   │   └── resources/
│   │       ├── application.properties
│   │       ├── templates/          # HTML Templates
│   │       └── static/            # CSS, JS, Images
│   └── test/
├── pom.xml
└── start.bat
```

## 🔧 Công Nghệ Sử Dụng

- **Spring Boot 3.2.2** - Framework chính
- **Spring Data JPA** - ORM
- **Thymeleaf** - Template Engine
- **SQL Server** - Database
- **Maven** - Build Tool
- **Java 21** - Ngôn ngữ lập trình

## 📝 Chức Năng

✅ Xem danh sách sinh viên
✅ Thêm sinh viên mới
✅ Sửa thông tin sinh viên
✅ Xóa sinh viên
✅ Tìm kiếm sinh viên
✅ Responsive UI

## ⚙️ File Cấu Hình Chính

### pom.xml
- Quản lý dependencies
- Cấu hình build process

### application.properties
- Cấu hình database
- Cấu hình JPA/Hibernate
- Cấu hình server

### start.bat
- Script khởi động ứng dụng trên Windows

## 🐛 Troubleshooting

### Lỗi: "Cannot start maven from wrapper"
Chạy: `powershell -ExecutionPolicy Bypass -File download-maven.ps1`

### Lỗi: "JAVA_HOME environment variable is not defined"
Đảm bảo Java 21 được cài đặt tại:
`C:\Program Files\Java\jdk-21.0.10`

### Lỗi: "jdbc:sqlserver connection refused"
- Kiểm tra SQL Server service đang chạy
- Kiểm tra credentials (username/password)
- Bật TCP/IP trong SQL Server Configuration Manager

## 📧 Support

Nếu gặp vấn đề, hãy kiểm tra:
1. Log output trong terminal
2. File `application.properties` có chính xác không
3. Database connection settings
4. Firewall settings

## 📄 License

MIT
