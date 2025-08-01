

# Youtell 开源项目文档

## 项目简介

Youtell 是一个基于 Spring Boot 的管理信息系统，主要用于管理机构中的教师、学生、行政人员等信息。系统包括用户登录、信息管理、考勤、工资管理、日历等功能模块。该项目使用了 MyBatis Plus、MySQL、Redis、HTML、CSS、JS 等技术栈。

## 功能模块

### 用户管理
- �
- 登录和权限验证
- 用户状态变更（如离职、重新注册）

### 教师管理
- 教师信息的增删改查
- 教师考勤记录
- 教师工资计算

### 学生管理
- 学生信息的增删改查
- 学生缴费管理
- 学生考勤记录

### 考勤系统
- 教师和学生的考勤签到
- 考勤记录修复

### 工资管理
- 教师工资的增删改查
- 工资计算逻辑

### 日历与数据统计
- 使用日历管理日期
- 统计教师、学生、缴费数据

## 项目结构

- `com.youtellv1`
  - `controller`：处理 RESTful API 请求
  - `entity`：数据模型
  - `mapper`：MyBatis 数据库映射
  - `service`：业务逻辑接口
  - `service/impl`：业务逻辑实现
  - `config`：配置类
  - `utils`：通用工具类
  - `dto`：数据传输对象

## 技术栈

- **后端**
  - Spring Boot
  - MyBatis Plus
  - Redis
  - MySQL
- **前端**
  - Bootstrap
  - Semantic UI
  - jQuery
  - Calendar UI（FullCalendar 和 Pignose Calendar）
- **其他**
  - HTML
  - CSS
  - JS

## 安装与部署

### 环境要求

- JDK 1.8 或更高版本
- Maven 3.x
- MySQL 5.x 或更高版本
- Redis
- Node.js（用于前端构建）

### 安装步骤

1. **克隆项目**

   ```bash
   git clone https://gitee.com/Strange_Java/youtell.git
   ```

2. **配置数据库**

   修改 `application.properties` 或 `application.yml` 文件中的数据库连接信息，确保连接到你的 MySQL 数据库。

3. **初始化数据库**

   运行 SQL 文件或使用 MyBatis Plus 进行数据库表的自动创建。

4. **构建与启动后端**

   ```bash
   cd youtellv1
   mvn clean install
   mvn spring-boot:run
   ```

5. **构建前端**

   ```bash
   npm install
   npm run build
   ```

6. **运行项目**

   启动 Spring Boot 项目后，默认访问端口为 `8080`。

## 使用示例

### 登录系统

访问 `/admin/` 接口，使用管理员账号登录。

### 获取教师列表

发送 GET 请求到 `/api/v1/manager/teacher/list` 接口，参数为 `page` 和 `size`。

### 获取学生缴费信息

发送 GET 请求到 `/api/v1/manager/childPay/list` 接口，参数为 `cid`、`month`、`page` 和 `size`。

### 教师工资计算

发送 POST 请求到 `/api/v1/manager/ysal/add` 接口，参数包括基本工资、补贴、出勤等信息。

### 考勤签到

发送 POST 请求到 `/api/v1/manager/child/sign_in` 接口，参数为学生 ID。

## 贡献指南

欢迎提交 Pull Request 和 Issue，贡献代码请遵循以下步骤：
1. Fork 项目
2. 创建新分支 (`git checkout -b feature/your-feature`)
3. 提交更改 (`git commit -am 'Add some feature'`)
4. 推送分支 (`git push origin feature/your-feature`)
5. 创建新的 Pull Request

## 开源协议

该项目使用 MIT 开源协议，请确保在使用或二次分发时保留协议声明。

## 项目联系

如需联系作者，请通过 Gitee 提交 Issues 或私信。