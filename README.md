<div align="center">

# BÀI TẬP LỚN

### HỌC PHẦN: PHÁT TRIỂN ỨNG DỤNG TRÊN NỀN WEB

**ĐỀ TÀI:**  
**XÂY DỰNG HẠ TẦNG MÁY CHỦ ĐA TÊN MIỀN (MULTI-DOMAIN HOSTING) VỚI DOCKER COMPOSE, NGINX, CLOUDFLARE TUNNEL VÀ PHÁT TRIỂN TÍCH HỢP DỊCH VỤ RESTFUL API TRÊN NODE-RED**

---

**Sinh viên thực hiện:** Dương Thị Anh Phương  
**Mã sinh viên:** K235480106056  
**Lớp:** K59 KMT  
**Giảng viên hướng dẫn:** Đỗ Duy Cốp  
**Năm học:** 2026

</div>

<div style="page-break-after: always;"></div>

## THÔNG TIN CÁ NHÂN VÀ ĐỊNH DANH DỰ ÁN

| Tiêu chí định danh | Thông tin chi tiết |
| :--- | :--- |
| **Họ và tên sinh viên** | **Dương Thị Anh Phương** |
| **Mã sinh viên (MSSV)** | **K235480106056** |
| **Lớp chuyên ngành** | **K59 KMT** |
| **Tên học phần** | **Phát triển ứng dụng trên nền web** |
| **Giảng viên hướng dẫn** | **Đỗ Duy Cốp** |
| **Tên dự án & Thư mục gốc** | `BTL_WEB_DuongThiAnhPhuong_K235480106056` |
| **Tên miền thực tế Website 1** | https://web1.phuongkmt.id.vn |
| **Tên miền thực tế Website 2** | https://web2.phuongkmt.id.vn |
| **Endpoint RESTful API thực tế** | https://web1.phuongkmt.id.vn/api/bang-diem |
| **Kho lưu trữ mã nguồn (GitHub)** | https://github.com/dg-phg/BTL_WEB_DuongThiAnhPhuong_K235480106056 |

---

## MỤC LỤC

- [BÀI TẬP 1: XÂY DỰNG HẠ TẦNG MÁY CHỦ VÀ TRIỂN KHAI ĐA TÊN MIỀN (MULTI-DOMAIN HOSTING)](#bài-tập-1-xây-dựng-hạ-tầng-máy-chủ-và-triển-khai-đa-tên-miền-multi-domain-hosting)
  - [1.1. Thiết lập môi trường hệ điều hành ảo hóa Linux OS](#11-thiết-lập-môi-trường-hệ-điều-hành-ảo-hóa-linux-os)
  - [1.2. Cài đặt và cấu hình công cụ điều phối container (Docker & Docker Compose)](#12-cài-đặt-và-cấu-hình-công-cụ-điều-phối-container-docker--docker-compose)
  - [1.3. Kiến trúc hệ thống Microservices và cấu trúc dự án định danh](#13-kiến-trúc-hệ-thống-microservices-và-cấu-trúc-dự-án-định-danh)
  - [1.4. Cấu hình Web Server Nginx vận hành độc lập 02 Website (Virtual Host)](#14-cấu-hình-web-server-nginx-vận-hành-độc-lập-02-website-virtual-host)
  - [1.5. Triển khai đa tên miền thực tế qua Cloudflare Tunnel](#15-triển-khai-đa-tên-miền-thực-tế-qua-cloudflare-tunnel)
  - [1.6. Tổng kết và bài học kinh nghiệm (Bài tập 1)](#16-tổng-kết-và-bài-học-kinh-nghiệm-bài-tập-1)
- [BÀI TẬP 2: XÂY DỰNG VÀ TÍCH HỢP DỊCH VỤ RESTFUL API](#bài-tập-2-xây-dựng-và-tích-hợp-dịch-vụ-restful-api)
  - [2.1. Phát triển Backend RESTful API và thuật toán xử lý trên Node-RED](#21-phát-triển-backend-restful-api-và-thuật-toán-xử-lý-trên-node-red)
  - [2.2. Định tuyến API qua Nginx Reverse Proxy (Xử lý CORS & Mixed Content)](#22-định-tuyến-api-qua-nginx-reverse-proxy-xử-lý-cors--mixed-content)
  - [2.3. Lập trình tích hợp Frontend HTML5 / JavaScript Fetch API](#23-lập-trình-tích-hợp-frontend-html5--javascript-fetch-api)
  - [2.4. Kết quả vận hành thực tế trên trình duyệt](#24-kết-quả-vận-hành-thực-tế-trên-trình-duyệt)
  - [2.5. Tổng kết và bài học kinh nghiệm (Bài tập 2)](#25-tổng-kết-và-bài-học-kinh-nghiệm-bài-tập-2)

<div style="page-break-after: always;"></div>

---

# BÀI TẬP 1: XÂY DỰNG HẠ TẦNG MÁY CHỦ VÀ TRIỂN KHAI ĐA TÊN MIỀN (MULTI-DOMAIN HOSTING)

## 1.1. Thiết lập môi trường hệ điều hành ảo hóa Linux OS

### Phân tích và lựa chọn nền tảng ảo hóa

Trước khi triển khai hạ tầng máy chủ, em tiến hành khảo sát 04 nền tảng ảo hóa Linux phổ biến trên hệ điều hành Windows:

| Nền tảng ảo hóa | Ưu điểm nổi bật | Hạn chế | Mức độ phù hợp |
| :--- | :--- | :--- | :--- |
| **VMware Workstation** | Cô lập hoàn toàn nhân hệ điều hành Linux (Ubuntu), quản lý card mạng (Bridged/NAT) ổn định, mô phỏng sát môi trường máy chủ vật lý thực tế. | Tiêu tốn RAM/CPU cố định khi cấp phát cho máy ảo. | **Rất cao (Sử dụng triển khai chính)** |
| **WSL 2** | Khởi động nhanh, chia sẻ tài nguyên động và tích hợp trực tiếp với hệ thống tệp Windows. | Phụ thuộc dịch vụ ảo hóa nền của Windows, cấu hình mạng nội bộ khác máy chủ độc lập. | Cao |
| **VirtualBox** | Mã nguồn mở hoàn toàn miễn phí, hỗ trợ Snapshot trực quan. | Hiệu năng I/O ổ cứng và mạng thấp hơn VMware/WSL 2. | Trung bình |
| **Hyper-V** | Tích hợp sẵn trong nhân Windows Pro/Enterprise, hiệu năng tốt. | Dễ xung đột khi dùng song song với VMware hoặc VirtualBox. | Trung bình |

Trong bài tập lớn này, em triển khai máy chủ **Ubuntu 26.04.1 LTS (64-bit, Kernel `7.0.0-34-generic`)** trên nền tảng **VMware Workstation** với thông số cấu hình máy ảo thực tế:
- **Tên máy ảo (`displayName`):** `Ubuntu 64-bit`
- **Vi xử lý ảo (`numvcpus`):** `2 vCPU`
- **Bộ nhớ RAM (`memsize`):** `4096 MB (4 GB)`
- **Chế độ card mạng (`ethernet0`):** `NAT (Intel e1000)` — vừa cách ly an toàn máy ảo trong lớp mạng riêng, vừa cho phép `cloudflared` thiết lập đường hầm ra Internet mà không cần mở port trên Router vật lý.

### Cập nhật hệ điều hành sau khi khởi tạo

```bash
# Cập nhật danh sách gói phần mềm và nâng cấp hệ thống Ubuntu
sudo apt update && sudo apt upgrade -y

# Cài đặt các gói công cụ mạng và tiện ích cơ bản
sudo apt install -y curl wget git ca-certificates gnupg lsb-release psmisc
```

**Minh chứng khởi tạo nền tảng ảo hóa VMware Workstation Pro và hệ điều hành Ubuntu 64-bit:**

![Nền tảng ảo hóa VMware Workstation Pro 25H2](./images/1.1.JPG)

![Hệ điều hành Ubuntu 26.04.1 LTS chạy trên VMware Workstation](./images/1.2.JPG)

---

## 1.2. Cài đặt và cấu hình công cụ điều phối container (Docker & Docker Compose)

Thực hiện cài đặt **Docker Engine** và **Docker Compose Plugin (v2)** chính thức trên Ubuntu Linux theo từng bước:

```bash
# Bước 1: Tải và thực thi kịch bản cài đặt Docker chính thức từ trang chủ Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
rm -f get-docker.sh

# Bước 2: Kích hoạt dịch vụ Docker tự động khởi chạy cùng hệ điều hành
sudo systemctl enable docker
sudo systemctl start docker

# Bước 3: Thêm tài khoản người dùng hiện tại vào nhóm docker để chạy không cần sudo
sudo usermod -aG docker $USER
newgrp docker

# Bước 4: Kiểm tra phiên bản Docker và Docker Compose sau khi cài đặt
docker --version
docker compose version
```

---

## 1.3. Kiến trúc hệ thống Microservices và cấu trúc dự án định danh

### Sơ đồ kiến trúc tổng thể hệ thống

```mermaid
flowchart LR
    User["Trình duyệt người dùng<br/>(Internet HTTPS)"] --> CF["Cloudflare Edge<br/>(*.phuongkmt.id.vn)"]
    CF <== "Cloudflare Tunnel" ==> CFD["Container: cloudflared"]
    CFD -- "http://nginx:80" --> NGX["Container: nginx<br/>(Reverse Proxy & Virtual Host)"]
    NGX -- "web1.phuongkmt.id.vn /" --> W1["Website 1 (site1)<br/>Tra cứu & Phân tích GPA"]
    NGX -- "web2.phuongkmt.id.vn /" --> W2["Website 2 (site2)<br/>Cổng thông tin hạ tầng"]
    NGX -- "web1.../api/*" --> NR["Container: nodered<br/>(Port 1880 - RESTful API)"]
    PMA["Container: phpmyadmin<br/>(Port 8080)"] -- "Port 3306" --> DB["Container: mariadb<br/>(Database Server)"]
```

### Vai trò của 05 dịch vụ Container trong hệ thống

| STT | Tên dịch vụ | Docker Image | Cổng | Chức năng chuyên môn |
| :-: | :--- | :--- | :-: | :--- |
| 1 | `nginx` | `nginx:alpine` | `80` | **Web Server & Reverse Proxy:** Phân tách luồng truy cập theo `server_name` cho 02 website độc lập (`web1`, `web2`) và định tuyến yêu cầu `/api/` sang Node-RED. |
| 2 | `nodered` | `nodered/node-red:latest` | `1880` | **Backend API Server:** Xây dựng luồng xử lý RESTful API tính toán điểm trung bình tích lũy (GPA) và trả về dữ liệu JSON. |
| 3 | `mariadb` | `mariadb:11` | `3306` | **Database Server:** Hệ quản trị cơ sở dữ liệu quan hệ SQL lưu trữ dữ liệu bền vững qua Volume `./mariadb_data`. |
| 4 | `phpmyadmin` | `phpmyadmin:latest` | `8080` | **Database Web GUI:** Công cụ quản trị cơ sở dữ liệu MariaDB trực quan trên trình duyệt. |
| 5 | `cloudflared` | `cloudflare/cloudflared:latest` | Tunnel | **Zero Trust Tunnel:** Thiết lập đường hầm bảo mật định tuyến tên miền thật `*.phuongkmt.id.vn` từ Internet vào mạng nội bộ Docker mà không cần mở cổng Router (NAT/Port Forwarding). |

### Cấu trúc cây thư mục dự án (Đảm bảo tính định danh)

Toàn bộ dự án và thư mục gốc làm việc được đặt tên chứa đầy đủ họ tên và mã sinh viên **`BTL_WEB_DuongThiAnhPhuong_K235480106056`**:

```text
BTL_WEB_DuongThiAnhPhuong_K235480106056/      # Thư mục gốc dự án & Kho lưu trữ GitHub
├── README.md                                 # Báo cáo chi tiết Bài tập lớn (Markdown)
├── .gitignore                                # Loại trừ dữ liệu runtime & tệp nhạy cảm (.env)
├── .gitattributes                            # Chuẩn hóa xuống dòng LF cho script Linux
├── .env.example                              # Tệp mẫu khai báo biến môi trường & Tunnel Token
├── deploy_ubuntu.sh                          # Script tự động phân quyền, nạp Flow & khởi chạy 5 dịch vụ
├── docker-compose.yml                        # Tệp điều phối đồng thời 05 dịch vụ container
├── nodered_flow_api.json                     # Tệp xuất luồng Node-RED API (Import trực tiếp)
├── images/                                   # Thư mục lưu trữ toàn bộ ảnh chụp minh chứng Full-screen
│   ├── 1.1.JPG                               # Minh chứng phần mềm ảo hóa VMware Workstation Pro 25H2
│   ├── 1.2.JPG                               # Minh chứng hệ điều hành Ubuntu 64-bit trên VMware
│   ├── 3.2_lay_ip_may_ao.JPG                 # Minh chứng Docker Compose ps, nginx -t & IP máy ảo
│   ├── 11.JPG                                # Minh chứng phpMyAdmin kết nối MariaDB thành công
│   ├── 3.JPG                                 # Minh chứng Cloudflare Tunnel Healthy & 2 Routes (web1, web2)
│   ├── 4.JPG                                 # Minh chứng Website 1 chạy trên web1.phuongkmt.id.vn
│   ├── 6.JPG                                 # Minh chứng Website 2 chạy trên web2.phuongkmt.id.vn
│   ├── 9.JPG                                 # Minh chứng luồng Node-RED API đã Deploy
│   ├── 10.JPG                                # Minh chứng gọi trực tiếp API trả về JSON trên trình duyệt
│   └── 5.JPG                                 # Minh chứng Frontend Web 1 gọi API và hiển thị kết quả
├── nginx/
│   └── conf.d/
│       ├── web1.conf                         # Virtual Host cho web1.phuongkmt.id.vn & Proxy /api/
│       └── web2.conf                         # Virtual Host cho web2.phuongkmt.id.vn
├── web/
│   ├── site1/
│   │   └── index.html                        # Giao diện Website 1 (Định danh SV + Tích hợp API)
│   └── site2/
│       └── index.html                        # Giao diện Website 2 (Định danh SV + Hồ sơ hạ tầng)
├── nodered_data/                             # Volume lưu trữ bền vững của Node-RED (UID 1000, gitignore)
└── mariadb_data/                             # Volume lưu trữ bền vững của MariaDB (gitignore)
```

### Khởi tạo cấu trúc và biến môi trường bảo mật

Để đảm bảo an toàn khi đẩy mã nguồn lên GitHub ở chế độ Công khai (Public), thông tin `CLOUDFLARE_TUNNEL_TOKEN` và mật khẩu cơ sở dữ liệu được tách sang tệp `.env` (đã loại trừ trong `.gitignore`), đi kèm tệp mẫu [`.env.example`](./.env.example).

**Nội dung tệp [`docker-compose.yml`](./docker-compose.yml):**

```yaml
name: btl_web_duongthianhphuong_k235480106056

services:
  nginx:
    image: nginx:alpine
    container_name: nginx
    ports:
      - "80:80"
    volumes:
      - ./nginx/conf.d:/etc/nginx/conf.d:ro
      - ./web:/usr/share/nginx/html:ro
    depends_on:
      - nodered
    networks:
      - btl_web_net
    restart: unless-stopped

  nodered:
    image: nodered/node-red:latest
    container_name: nodered
    ports:
      - "1880:1880"
    environment:
      - TZ=Asia/Ho_Chi_Minh
      - FLOWS=flows.json
    volumes:
      - ./nodered_data:/data
    networks:
      - btl_web_net
    restart: unless-stopped

  mariadb:
    image: mariadb:11
    container_name: mariadb
    environment:
      MYSQL_ROOT_PASSWORD: ${MYSQL_ROOT_PASSWORD:-root123456}
      MYSQL_DATABASE: ${MYSQL_DATABASE:-web_k235480106056}
      MYSQL_USER: ${MYSQL_USER:-phuongkmt}
      MYSQL_PASSWORD: ${MYSQL_PASSWORD:-web123456}
      TZ: Asia/Ho_Chi_Minh
    volumes:
      - ./mariadb_data:/var/lib/mysql
    networks:
      - btl_web_net
    restart: unless-stopped

  phpmyadmin:
    image: phpmyadmin:latest
    container_name: phpmyadmin
    ports:
      - "8080:80"
    environment:
      PMA_HOST: mariadb
      PMA_PORT: 3306
    depends_on:
      - mariadb
    networks:
      - btl_web_net
    restart: unless-stopped

  cloudflared:
    image: cloudflare/cloudflared:latest
    container_name: cloudflared
    command: tunnel --no-autoupdate run --token ${CLOUDFLARE_TUNNEL_TOKEN}
    depends_on:
      - nginx
    networks:
      - btl_web_net
    restart: unless-stopped

networks:
  btl_web_net:
    name: btl_web_k235480106056_net
    driver: bridge
```

---

## 1.4. Cấu hình Web Server Nginx vận hành độc lập 02 Website (Virtual Host)

Nginx lắng nghe duy nhất trên cổng `80`, phân tích HTTP Header `Host` để định tuyến chính xác từng tên miền phụ về thư mục gốc (`root`) tương ứng:

- **[`nginx/conf.d/web1.conf`](./nginx/conf.d/web1.conf)** — Phục vụ `web1.phuongkmt.id.vn` từ `/usr/share/nginx/html/site1` (kèm proxy `/api/` cho Bài tập 2):

```nginx
server {
    listen 80;
    server_name web1.phuongkmt.id.vn;
    charset utf-8;

    location / {
        root /usr/share/nginx/html/site1;
        index index.html index.htm;
        try_files $uri $uri/ =404;
    }

    location /api/ {
        rewrite ^/api/(.*)$ /$1 break;
        proxy_pass http://nodered:1880;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

- **[`nginx/conf.d/web2.conf`](./nginx/conf.d/web2.conf)** — Phục vụ độc lập `web2.phuongkmt.id.vn` từ `/usr/share/nginx/html/site2`:

```nginx
server {
    listen 80;
    server_name web2.phuongkmt.id.vn;
    charset utf-8;

    location / {
        root /usr/share/nginx/html/site2;
        index index.html index.htm;
        try_files $uri $uri/ =404;
    }
}
```

Cả 02 giao diện [`web/site1/index.html`](./web/site1/index.html) và [`web/site2/index.html`](./web/site2/index.html) đều hiển thị cố định đầy đủ thông tin cá nhân sinh viên thực hiện:
- **Họ và tên:** Dương Thị Anh Phương
- **Mã sinh viên:** K235480106056
- **Lớp:** K59 KMT
- **Học phần:** Phát triển ứng dụng trên nền web

### Khởi chạy và kiểm tra 05 dịch vụ trên Ubuntu

```bash
# Chạy script triển khai tự động (phân quyền UID 1000, nạp flow Node-RED và docker compose up -d)
bash deploy_ubuntu.sh

# Hoặc chạy thủ công từng bước:
docker compose up -d
docker compose ps
docker compose exec nginx nginx -t
curl -I -H "Host: web1.phuongkmt.id.vn" http://localhost
curl -I -H "Host: web2.phuongkmt.id.vn" http://localhost
```

**1. Minh chứng kiểm tra môi trường Ubuntu, trạng thái 05 container đang chạy (`docker compose ps`) và cấu hình Nginx (`nginx -t`):**

![Trạng thái hoạt động 5 container Docker Compose và kiểm tra Nginx](./images/3.2_lay_ip_may_ao.JPG)

**2. Minh chứng giao diện quản trị cơ sở dữ liệu MariaDB thông qua phpMyAdmin (`port 8080`):**

![Giao diện quản trị MariaDB trên phpMyAdmin](./images/11.JPG)

---

## 1.5. Triển khai đa tên miền thực tế qua Cloudflare Tunnel

1. Đăng ký tên miền thực tế `phuongkmt.id.vn` và trỏ Nameservers về hệ thống quản lý DNS của **Cloudflare**.
2. Truy cập **Cloudflare Zero Trust Dashboard** $\rightarrow$ **Networks** $\rightarrow$ **Tunnels**, tạo đường hầm `linux_tunnel` và đưa Token vào tệp `.env` (`CLOUDFLARE_TUNNEL_TOKEN`).
3. Tại mục **Routes / Published application routes**, khai báo 02 tên miền phụ trỏ về dịch vụ `nginx` trong mạng Docker:
   - **`web1.phuongkmt.id.vn`** $\rightarrow$ Type: `HTTP` | Service: `http://nginx:80`
   - **`web2.phuongkmt.id.vn`** $\rightarrow$ Type: `HTTP` | Service: `http://nginx:80`

**3. Minh chứng đường hầm Cloudflare Tunnel `linux_tunnel` hoạt động ổn định (`Healthy`) và cấu hình 02 tên miền phụ:**

![Trạng thái Cloudflare Tunnel Healthy và Routes cho web1, web2](./images/3.JPG)

**4. Kết quả vận hành độc lập 02 Website trên 02 tên miền phụ thực tế:**

- **Website 1 (`https://web1.phuongkmt.id.vn`):**

![Giao diện Website 1 vận hành thực tế trên tên miền web1.phuongkmt.id.vn](./images/4.JPG)

- **Website 2 (`https://web2.phuongkmt.id.vn`):**

![Giao diện Website 2 vận hành độc lập trên tên miền web2.phuongkmt.id.vn](./images/6.JPG)

---

## 1.6. Tổng kết và bài học kinh nghiệm (Bài tập 1)

Qua quá trình xây dựng hạ tầng máy chủ ảo hóa Linux và triển khai đa tên miền với 05 dịch vụ container, em đã xử lý các lỗi kỹ thuật thực tế và rút ra các bài học sau:

1. **Lỗi từ chối quyền ghi dữ liệu của Node-RED (`EACCES: permission denied` tại `/data`):**
   - *Nguyên nhân:* Tiến trình bên trong container `nodered/node-red` chạy với người dùng `node-red` (`UID = 1000`), trong khi thư mục `./nodered_data` do Docker tạo tự động thường thuộc quyền `root:root`.
   - *Cách khắc phục:* Tạo thư mục trước và cấp quyền `sudo chown -R 1000:1000 ./nodered_data` trước khi khởi động stack.
2. **Lỗi `502 Bad Gateway` khi Cloudflare Tunnel trỏ về `localhost:80`:**
   - *Nguyên nhân:* Container `cloudflared` có network namespace độc lập; `localhost` bên trong container là chính nó chứ không phải container `nginx`.
   - *Cách khắc phục:* Gom toàn bộ 05 container vào chung mạng bridge `btl_web_net` và trỏ Service URL của Tunnel sang `http://nginx:80` theo tên service Docker DNS.
3. **Lỗi xung đột cổng (`port is already allocated`) hoặc lỗi phân giải DNS `nodered could not be resolved (2: Server failure)` trong Nginx:**
   - *Nguyên nhân:* Container/tiến trình cũ chưa tắt hẳn chiếm cổng `80/1880/8080`, hoặc khi dùng chỉ thị `resolver 127.0.0.11` trên Nginx bản mới không tắt `ipv6=off` gây lỗi truy vấn DNS nội bộ `SERVFAIL` (`HTTP 502`).
   - *Cách khắc phục:* Giải phóng tiến trình/container cũ trước khi `docker compose up -d`, dùng trực tiếp `proxy_pass http://nodered:1880;` kết hợp `depends_on: - nodered` để Nginx phân giải tên miền container ngay khi khởi động.
4. **Bài học về quản trị bảo mật mã nguồn trên Git:**
   - Không lưu trữ trực tiếp mật khẩu DB hoặc `CLOUDFLARE_TUNNEL_TOKEN` trong `docker-compose.yml` khi đẩy lên GitHub Public; tách toàn bộ bí mật vào `.env` và loại trừ bằng `.gitignore`.

<div style="page-break-after: always;"></div>

---

# BÀI TẬP 2: XÂY DỰNG VÀ TÍCH HỢP DỊCH VỤ RESTFUL API

## 2.1. Phát triển Backend RESTful API và thuật toán xử lý trên Node-RED

### Thiết kế luồng (Flow) trên Node-RED

Tại giao diện Node-RED (`http://<IP-Ubuntu>:1880`), luồng xử lý RESTful API gồm 03 node liên kết tuần tự (được xuất sẵn trong tệp [`nodered_flow_api.json`](./nodered_flow_api.json)):

1. **Node `http in`:** Method = `GET`, URL = `/bang-diem` tiếp nhận yêu cầu HTTP từ Nginx Reverse Proxy.
2. **Node `function` (`Tính GPA & Xếp loại học lực`):** Thực thi thuật toán tính điểm và lọc học phần.
3. **Node `http response`:** Trả về mã trạng thái `200 OK` kèm dữ liệu JSON chuẩn UTF-8.

**5. Minh chứng luồng xử lý API đã triển khai (`Deploy`) trên Node-RED:**

![Luồng cấu hình các node HTTP In, Function và HTTP Response trên Node-RED](./images/9.JPG)

### Thuật toán xử lý dữ liệu trong Node `function`

- **Bước 1 — Tính điểm tổng kết hệ 10 & quy đổi hệ 4:** Tính $D_{10} = \text{round}(0.1 \times CC + 0.3 \times GK + 0.6 \times CK,\ 1)$, sau đó quy đổi sang điểm hệ 4 ($4.0, 3.5, 3.0, \dots$) và điểm chữ (`A`, `B+`, `B`, ...).
- **Bước 2 — Lọc động theo Query Parameters:** Đọc `msg.req.query.q` (tìm theo mã/tên môn học) và `msg.req.query.min` (điểm tối thiểu).
- **Bước 3 — Tính GPA có trọng số tín chỉ & xếp loại học lực:**
  $$\text{GPA}_{4} = \frac{\sum_{i=1}^{n} \left(D_{4,i} \times TC_i\right)}{\sum_{i=1}^{n} TC_i}$$
- **Bước 4 — Đóng gói JSON phản hồi:** Chuẩn hóa JSON gồm `"ok": 1`, `"msg": "thành công"`, `student_info` (`K235480106056`), `summary` và `ds_diem`.

**Mã nguồn JavaScript trong Node `function`:**

```javascript
// Thiết lập Header trả về JSON chuẩn UTF-8
msg.headers = {
    'Content-Type': 'application/json; charset=utf-8'
};

// Dữ liệu điểm thành phần của sinh viên Dương Thị Anh Phương (MSSV: K235480106056)
const dsHocPhanGoc = [
    { ma_mon: 'INT1001', ten_mon: 'Mạng máy tính', tin_chi: 3, cc: 9.0, gk: 8.0, ck: 8.5 },
    { ma_mon: 'INT1002', ten_mon: 'Phát triển ứng dụng trên nền web', tin_chi: 3, cc: 9.5, gk: 9.0, ck: 9.0 },
    { ma_mon: 'INT1003', ten_mon: 'Hệ quản trị cơ sở dữ liệu', tin_chi: 4, cc: 8.5, gk: 8.0, ck: 8.0 },
    { ma_mon: 'INT1004', ten_mon: 'Kiến trúc máy tính & Hệ điều hành Linux', tin_chi: 3, cc: 9.0, gk: 8.5, ck: 8.5 }
];

function quyDoiDiem(d10) {
    if (d10 >= 8.5) return { he4: 4.0, chu: 'A' };
    if (d10 >= 8.0) return { he4: 3.5, chu: 'B+' };
    if (d10 >= 7.0) return { he4: 3.0, chu: 'B' };
    if (d10 >= 6.5) return { he4: 2.5, chu: 'C+' };
    if (d10 >= 5.5) return { he4: 2.0, chu: 'C' };
    if (d10 >= 5.0) return { he4: 1.5, chu: 'D+' };
    if (d10 >= 4.0) return { he4: 1.0, chu: 'D' };
    return { he4: 0.0, chu: 'F' };
}

let dsKetQua = dsHocPhanGoc.map(mh => {
    const diem10 = Math.round((0.1 * mh.cc + 0.3 * mh.gk + 0.6 * mh.ck) * 10) / 10;
    const qd = quyDoiDiem(diem10);
    return {
        ma_mon: mh.ma_mon,
        ten_mon: mh.ten_mon,
        tin_chi: mh.tin_chi,
        diem_so: diem10,
        diem_he10: diem10,
        diem_he4: qd.he4,
        diem_chu: qd.chu
    };
});

const tuKhoa = (msg.req.query.q || '').trim().toLowerCase();
const diemToiThieu = parseFloat(msg.req.query.min || '0');

if (tuKhoa) {
    dsKetQua = dsKetQua.filter(item =>
        item.ma_mon.toLowerCase().includes(tuKhoa) ||
        item.ten_mon.toLowerCase().includes(tuKhoa)
    );
}
if (!isNaN(diemToiThieu) && diemToiThieu > 0) {
    dsKetQua = dsKetQua.filter(item => item.diem_he10 >= diemToiThieu);
}

let tongTinChi = 0;
let tongDiem10NhanTC = 0;
let tongDiem4NhanTC = 0;

for (const item of dsKetQua) {
    tongTinChi += item.tin_chi;
    tongDiem10NhanTC += item.diem_he10 * item.tin_chi;
    tongDiem4NhanTC += item.diem_he4 * item.tin_chi;
}

const gpaHe10 = tongTinChi > 0 ? Number((tongDiem10NhanTC / tongTinChi).toFixed(2)) : 0;
const gpaHe4 = tongTinChi > 0 ? Number((tongDiem4NhanTC / tongTinChi).toFixed(2)) : 0;

let xepLoai = 'Chưa xếp loại';
if (tongTinChi > 0) {
    if (gpaHe4 >= 3.6) xepLoai = 'Xuất sắc';
    else if (gpaHe4 >= 3.2) xepLoai = 'Giỏi';
    else if (gpaHe4 >= 2.5) xepLoai = 'Khá';
    else if (gpaHe4 >= 2.0) xepLoai = 'Trung bình';
    else xepLoai = 'Yếu';
}

msg.payload = {
    ok: 1,
    msg: 'thành công',
    student_info: {
        ho_ten: 'Dương Thị Anh Phương',
        mssv: 'K235480106056',
        lop: 'K59 KMT',
        hoc_phan: 'Phát triển ứng dụng trên nền web'
    },
    summary: {
        tong_tin_chi: tongTinChi,
        gpa_he10: gpaHe10.toFixed(2),
        gpa_he4: gpaHe4.toFixed(2),
        xep_loai: xepLoai
    },
    ds_diem: dsKetQua
};

return msg;
```

### Mẫu dữ liệu JSON phản hồi tại `https://web1.phuongkmt.id.vn/api/bang-diem`

```json
{
  "ok": 1,
  "msg": "thành công",
  "student_info": {
    "ho_ten": "Dương Thị Anh Phương",
    "mssv": "K235480106056",
    "lop": "K59 KMT",
    "hoc_phan": "Phát triển ứng dụng trên nền web"
  },
  "summary": {
    "tong_tin_chi": 13,
    "gpa_he10": "8.47",
    "gpa_he4": "3.73",
    "xep_loai": "Xuất sắc"
  },
  "ds_diem": [
    { "ma_mon": "INT1001", "ten_mon": "Mạng máy tính", "tin_chi": 3, "diem_so": 8.4, "diem_he10": 8.4, "diem_he4": 3.5, "diem_chu": "B+" },
    { "ma_mon": "INT1002", "ten_mon": "Phát triển ứng dụng trên nền web", "tin_chi": 3, "diem_so": 9, "diem_he10": 9, "diem_he4": 4, "diem_chu": "A" },
    { "ma_mon": "INT1003", "ten_mon": "Hệ quản trị cơ sở dữ liệu", "tin_chi": 4, "diem_so": 8.1, "diem_he10": 8.1, "diem_he4": 3.5, "diem_chu": "B+" },
    { "ma_mon": "INT1004", "ten_mon": "Kiến trúc máy tính & Hệ điều hành Linux", "tin_chi": 3, "diem_so": 8.5, "diem_he10": 8.5, "diem_he4": 4, "diem_chu": "A" }
  ]
}
```

**6. Minh chứng gọi trực tiếp Endpoint `https://web1.phuongkmt.id.vn/api/bang-diem` trên trình duyệt:**

![Kết quả phản hồi JSON trực tiếp từ Endpoint API qua tên miền thật](./images/10.JPG)

---

## 2.2. Định tuyến API qua Nginx Reverse Proxy (Xử lý CORS & Mixed Content)

Khi Website 1 phục vụ qua HTTPS (`https://web1.phuongkmt.id.vn`), việc gọi thẳng vào `http://<IP>:1880/bang-diem` sẽ bị trình duyệt chặn bởi **Mixed Content** (HTTPS gọi HTTP) và **CORS** (khác cổng/giao thức).

Bằng cách cấu hình khối `location /api/` trong [`nginx/conf.d/web1.conf`](./nginx/conf.d/web1.conf):
- Trình duyệt gửi yêu cầu tới đường dẫn cùng nguồn gốc `/api/bang-diem` (cùng giao thức `https`, cùng tên miền `web1.phuongkmt.id.vn`, cùng cổng `443`) nên tuân thủ tuyệt đối **Same-Origin Policy**.
- Nginx dùng `rewrite ^/api/(.*)$ /$1 break;` cắt tiền tố `/api` rồi chuyển tiếp nội bộ qua `http://nodered:1880` mà không cần mở cổng `1880` ra Internet.

---

## 2.3. Lập trình tích hợp Frontend HTML5 / JavaScript Fetch API

Trong tệp [`web/site1/index.html`](./web/site1/index.html), nút bấm kích hoạt hàm bất đồng bộ `xemBangDiem()` sử dụng `fetch()` gửi yêu cầu tới `/api/bang-diem` và hiển thị kết quả lên giao diện:

```javascript
async function xemBangDiem() {
    const statusMsg = document.getElementById('status-msg');
    const resultSection = document.getElementById('result-section');
    const bodyDiem = document.getElementById('body-diem');
    const keyword = document.getElementById('keyword').value.trim();
    const minScore = document.getElementById('minScore').value;

    const params = new URLSearchParams();
    if (keyword) params.set('q', keyword);
    if (Number(minScore) > 0) params.set('min', minScore);
    const endpoint = '/api/bang-diem' + (params.toString() ? `?${params.toString()}` : '');

    statusMsg.innerHTML = `Đang gửi yêu cầu <code>GET ${endpoint}</code> tới Backend Node-RED...`;

    try {
        const response = await fetch(endpoint, { headers: { 'Accept': 'application/json' } });
        if (!response.ok) throw new Error(`HTTP ${response.status}`);
        const result = await response.json();

        if (result.ok === 1) {
            bodyDiem.innerHTML = '';
            result.ds_diem.forEach(item => {
                bodyDiem.innerHTML += `<tr>
                    <td class="ps-4"><span class="badge bg-secondary">${item.ma_mon}</span></td>
                    <td class="fw-semibold">${item.ten_mon}</td>
                    <td class="text-center">${item.tin_chi}</td>
                    <td class="text-center"><span class="badge bg-success fs-6">${Number(item.diem_he10 ?? item.diem_so).toFixed(1)}</span></td>
                    <td class="text-center fw-semibold">${Number(item.diem_he4).toFixed(1)}</td>
                    <td class="text-center pe-4"><span class="badge bg-primary">${item.diem_chu}</span></td>
                </tr>`;
            });
            document.getElementById('sum-tc').innerText = result.summary.tong_tin_chi;
            document.getElementById('gpa-10').innerText = result.summary.gpa_he10;
            document.getElementById('gpa-4').innerText = result.summary.gpa_he4;
            document.getElementById('xep-loai').innerText = result.summary.xep_loai;
            resultSection.style.display = 'block';
        }
    } catch (error) {
        statusMsg.innerHTML = `<span class="text-danger">Không thể kết nối tới API: ${error.message}</span>`;
    }
}
```

---

## 2.4. Kết quả vận hành thực tế trên trình duyệt

**7. Minh chứng giao diện Website 1 sau khi bấm gọi API Node-RED qua Nginx Reverse Proxy và hiển thị bảng điểm, GPA, thông tin sinh viên `K235480106056`:**

![Kết quả nhận dữ liệu JSON từ API Node-RED và hiển thị bảng điểm trên trình duyệt](./images/5.JPG)

---

## 2.5. Tổng kết và bài học kinh nghiệm (Bài tập 2)

Sau khi hoàn thiện quy trình xây dựng Backend API trên Node-RED, định tuyến qua Nginx Reverse Proxy và tích hợp Frontend JavaScript, em rút ra các bài học kinh nghiệm sau:

1. **Lỗi lệch đường dẫn URI gây phản hồi `404 Cannot GET /api/bang-diem`:**
   - *Nguyên nhân:* Node `http in` trong Node-RED lắng nghe `/bang-diem`, nếu `proxy_pass http://nodered:1880;` thiếu quy tắc cắt tiền tố `/api/` thì đường dẫn chuyển sang Node-RED vẫn còn `/api/bang-diem` nên không khớp.
   - *Cách khắc phục:* Dùng `rewrite ^/api/(.*)$ /$1 break;` trước `proxy_pass` và kiểm tra lại cấu hình bằng `docker compose exec nginx nginx -t && docker compose exec nginx nginx -s reload`.
2. **Xử lý triệt để lỗi CORS & Mixed Content:**
   - Khi phục vụ Web qua HTTPS (Cloudflare Tunnel), Frontend chỉ gọi đường dẫn tương đối `/api/bang-diem` trên cùng tên miền thay vì gọi trực tiếp `:1880`. Nhờ đó loại bỏ hoàn toàn CORS và Mixed Content, đồng thời không cần mở cổng Backend ra Internet.
3. **Đồng bộ mã nguồn Flow Node-RED và chuẩn hóa UTF-8:**
   - Luôn xuất luồng Node-RED thành tệp `nodered_flow_api.json` lưu trong Git repository (do `nodered_data/` bị gitignore) và đặt header `'Content-Type': 'application/json; charset=utf-8'` để hiển thị chuẩn tiếng Việt có dấu.
