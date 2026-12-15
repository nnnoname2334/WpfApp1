USE [master];
GO

IF DB_ID(N'PObuv') IS NULL
BEGIN
    CREATE DATABASE [PObuv];
END
GO

ALTER DATABASE [PObuv] SET COMPATIBILITY_LEVEL = 150;
ALTER DATABASE [PObuv] SET RECOVERY SIMPLE;
GO

USE [PObuv];
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

-- Очистка при повторном запуске (в обратном порядке зависимостей)
IF OBJECT_ID(N'dbo.OrdersProducts', N'U') IS NOT NULL DROP TABLE [dbo].[OrdersProducts];
IF OBJECT_ID(N'dbo.[Order]', N'U') IS NOT NULL DROP TABLE [dbo].[Order];
IF OBJECT_ID(N'dbo.Product', N'U') IS NOT NULL DROP TABLE [dbo].[Product];
IF OBJECT_ID(N'dbo.[User]', N'U') IS NOT NULL DROP TABLE [dbo].[User];
IF OBJECT_ID(N'dbo.Category', N'U') IS NOT NULL DROP TABLE [dbo].[Category];
IF OBJECT_ID(N'dbo.OrderStatus', N'U') IS NOT NULL DROP TABLE [dbo].[OrderStatus];
IF OBJECT_ID(N'dbo.PickupPoint', N'U') IS NOT NULL DROP TABLE [dbo].[PickupPoint];
IF OBJECT_ID(N'dbo.Producer', N'U') IS NOT NULL DROP TABLE [dbo].[Producer];
IF OBJECT_ID(N'dbo.Role', N'U') IS NOT NULL DROP TABLE [dbo].[Role];
IF OBJECT_ID(N'dbo.Seller', N'U') IS NOT NULL DROP TABLE [dbo].[Seller];
GO

CREATE TABLE [dbo].[Category](
	[Id] [int] NOT NULL,
	[Name] [nvarchar](255) NOT NULL,
 CONSTRAINT [PK_Category] PRIMARY KEY CLUSTERED ([Id] ASC)
);

CREATE TABLE [dbo].[OrderStatus](
	[Id] [int] NOT NULL,
	[Name] [nvarchar](255) NOT NULL,
 CONSTRAINT [PK_OrderStatus] PRIMARY KEY CLUSTERED ([Id] ASC)
);

CREATE TABLE [dbo].[PickupPoint](
	[Id] [int] NOT NULL,
	[Name] [nvarchar](255) NOT NULL,
 CONSTRAINT [PK_PickupPoint] PRIMARY KEY CLUSTERED ([Id] ASC)
);

CREATE TABLE [dbo].[Producer](
	[Id] [int] NOT NULL,
	[Name] [nvarchar](255) NOT NULL,
 CONSTRAINT [PK_Producer] PRIMARY KEY CLUSTERED ([Id] ASC)
);

CREATE TABLE [dbo].[Seller](
	[Id] [int] NOT NULL,
	[Name] [nvarchar](255) NOT NULL,
 CONSTRAINT [PK_Seller] PRIMARY KEY CLUSTERED ([Id] ASC)
);

CREATE TABLE [dbo].[Role](
	[Id] [int] NOT NULL,
	[Name] [nvarchar](255) NOT NULL,
 CONSTRAINT [PK_Role] PRIMARY KEY CLUSTERED ([Id] ASC)
);

CREATE TABLE [dbo].[User](
	[Id] [int] NOT NULL,
	[Role] [int] NOT NULL,
	[FullName] [nvarchar](255) NOT NULL,
	[Login] [nvarchar](255) NOT NULL,
	[Password] [nvarchar](255) NOT NULL,
 CONSTRAINT [PK_User] PRIMARY KEY CLUSTERED ([Id] ASC)
);

CREATE TABLE [dbo].[Product](
	[Art] [nvarchar](255) NOT NULL,
	[Name] [nvarchar](255) NOT NULL,
	[MeasuringUnit] [nvarchar](50) NOT NULL,
	[Price] [decimal](10, 2) NOT NULL,
	[Seller] [int] NOT NULL,
	[Producer] [int] NOT NULL,
	[Category] [int] NOT NULL,
	[Discount] [int] NOT NULL,
	[Remaining] [int] NOT NULL,
	[Description] [nvarchar](max) NOT NULL,
	[Photo] [nvarchar](255) NULL,
	[Id] [int] NOT NULL,
 CONSTRAINT [PK_Product_1] PRIMARY KEY CLUSTERED ([Id] ASC)
);

CREATE TABLE [dbo].[Order](
	[Id] [int] NOT NULL,
	[OrderedAt] [datetime] NOT NULL,
	[DeliveryAt] [datetime] NOT NULL,
	[PickupPoint] [int] NOT NULL,
	[User] [int] NOT NULL,
	[Code] [int] NOT NULL,
	[Status] [int] NOT NULL,
 CONSTRAINT [PK_Order] PRIMARY KEY CLUSTERED ([Id] ASC)
);

CREATE TABLE [dbo].[OrdersProducts](
	[Order] [int] NOT NULL,
	[Count] [int] NOT NULL,
	[Product] [int] NOT NULL,
 CONSTRAINT [PK_OrdersProducts] PRIMARY KEY CLUSTERED ([Order] ASC, [Product] ASC)
);
GO

INSERT [dbo].[Category] ([Id], [Name]) VALUES
(1, N'Женская обувь'),
(2, N'Мужская обувь');

INSERT [dbo].[OrderStatus] ([Id], [Name]) VALUES
(1, N'Новый'),
(2, N'Завершен');

INSERT [dbo].[PickupPoint] ([Id], [Name]) VALUES
(1, N'420151, г. Лесной, ул. Вишневая, 32'),
(2, N'125061, г. Лесной, ул. Подгорная, 8'),
(3, N'630370, г. Лесной, ул. Шоссейная, 24'),
(4, N'400562, г. Лесной, ул. Зеленая, 32'),
(5, N'614510, г. Лесной, ул. Маяковского, 47'),
(6, N'410542, г. Лесной, ул. Светлая, 46'),
(7, N'620839, г. Лесной, ул. Цветочная, 8'),
(8, N'443890, г. Лесной, ул. Коммунистическая, 1'),
(9, N'603379, г. Лесной, ул. Спортивная, 46'),
(10, N'603721, г. Лесной, ул. Гоголя, 41'),
(11, N'410172, г. Лесной, ул. Северная, 13'),
(12, N'614611, г. Лесной, ул. Молодежная, 50'),
(13, N'454311, г.Лесной, ул. Новая, 19'),
(14, N'660007, г.Лесной, ул. Октябрьская, 19'),
(15, N'603036, г. Лесной, ул. Садовая, 4'),
(16, N'394060, г.Лесной, ул. Фрунзе, 43'),
(17, N'410661, г. Лесной, ул. Школьная, 50'),
(18, N'625590, г. Лесной, ул. Коммунистическая, 20'),
(19, N'625683, г. Лесной, ул. 8 Марта'),
(20, N'450983, г.Лесной, ул. Комсомольская, 26'),
(21, N'394782, г. Лесной, ул. Чехова, 3'),
(22, N'603002, г. Лесной, ул. Дзержинского, 28'),
(23, N'450558, г. Лесной, ул. Набережная, 30'),
(24, N'344288, г. Лесной, ул. Чехова, 1'),
(25, N'614164, г.Лесной,  ул. Степная, 30'),
(26, N'394242, г. Лесной, ул. Коммунистическая, 43'),
(27, N'660540, г. Лесной, ул. Солнечная, 25'),
(28, N'125837, г. Лесной, ул. Шоссейная, 40'),
(29, N'125703, г. Лесной, ул. Партизанская, 49'),
(30, N'625283, г. Лесной, ул. Победы, 46'),
(31, N'614753, г. Лесной, ул. Полевая, 35'),
(32, N'426030, г. Лесной, ул. Маяковского, 44'),
(33, N'450375, г. Лесной ул. Клубная, 44'),
(34, N'625560, г. Лесной, ул. Некрасова, 12'),
(35, N'630201, г. Лесной, ул. Комсомольская, 17'),
(36, N'190949, г. Лесной, ул. Мичурина, 26');

INSERT [dbo].[Producer] ([Id], [Name]) VALUES
(1, N'Kari'),
(2, N'Marco Tozzi'),
(3, N'Рос'),
(4, N'Rieker'),
(5, N'Alessio Nesca'),
(6, N'CROSBY');

INSERT [dbo].[Role] ([Id], [Name]) VALUES
(1, N'Администратор'),
(2, N'Менеджер'),
(3, N'Авторизированный клиент');

INSERT [dbo].[Seller] ([Id], [Name]) VALUES
(1, N'Kari'),
(2, N'Обувь для вас');

INSERT [dbo].[User] ([Id], [Role], [FullName], [Login], [Password]) VALUES
(1, 1, N'Никифорова Весения Николаевна', N'94d5ous@gmail.com', N'uzWC67'),
(2, 1, N'Сазонов Руслан Германович', N'uth4iz@mail.com', N'2L6KZG'),
(3, 1, N'Одинцов Серафим Артёмович', N'yzls62@outlook.com', N'JlFRCZ'),
(4, 2, N'Степанов Михаил Артёмович', N'1diph5e@tutanota.com', N'8ntwUp'),
(5, 2, N'Ворсин Петр Евгеньевич', N'tjde7c@yahoo.com', N'YOyhfR'),
(6, 2, N'Старикова Елена Павловна', N'wpmrc3do@tutanota.com', N'RSbvHv'),
(7, 3, N'Михайлюк Анна Вячеславовна', N'5d4zbu@tutanota.com', N'rwVDh9'),
(8, 3, N'Ситдикова Елена Анатольевна', N'ptec8ym@yahoo.com', N'LdNyos'),
(9, 3, N'Ворсин Петр Евгеньевич', N'1qz4kw@mail.com', N'gynQMT'),
(10, 3, N'Старикова Елена Павловна', N'4np6se@mail.com', N'AtnDjr');

INSERT [dbo].[Product] ([Art], [Name], [MeasuringUnit], [Price], [Seller], [Producer], [Category], [Discount], [Remaining], [Description], [Photo], [Id]) VALUES
(N'А112Т4', N'Ботинки', N'шт.', 4990, 1, 1, 1, 3, 6, N'Женские Ботинки демисезонные kari', N'1.jpg', 1),
(N'F635R4', N'Ботинки', N'шт.', 3244, 2, 2, 1, 2, 13, N'Ботинки Marco Tozzi женские демисезонные, размер 39, цвет бежевый', N'2.jpg', 2),
(N'H782T5', N'Туфли', N'шт.', 4499, 1, 1, 2, 4, 5, N'Туфли kari мужские классика MYZ21AW-450A, размер 43, цвет: черный', N'3.jpg', 3),
(N'G783F5', N'Ботинки', N'шт.', 5900, 1, 3, 2, 2, 8, N'Мужские ботинки Рос-Обувь кожаные с натуральным мехом', N'4.jpg', 4),
(N'J384T6', N'Ботинки', N'шт.', 3800, 2, 4, 2, 2, 16, N'B3430/14 Полуботинки мужские Rieker', N'5.jpg', 5),
(N'D572U8', N'Кроссовки', N'шт.', 4100, 2, 3, 2, 3, 6, N'129615-4 Кроссовки мужские', N'6.jpg', 6),
(N'F572H7', N'Туфли', N'шт.', 2700, 1, 2, 1, 2, 14, N'Туфли Marco Tozzi женские летние, размер 39, цвет черный', N'7.jpg', 7),
(N'D329H3', N'Полуботинки', N'шт.', 1890, 2, 5, 1, 4, 4, N'Полуботинки Alessio Nesca женские 3-30797-47, размер 37, цвет: бордовый', N'8.jpg', 8),
(N'B320R5', N'Туфли', N'шт.', 4300, 1, 4, 1, 2, 6, N'Туфли Rieker женские демисезонные, размер 41, цвет коричневый', N'9.jpg', 9),
(N'G432E4', N'Туфли', N'шт.', 2800, 1, 1, 1, 3, 15, N'Туфли kari женские TR-YR-413017, размер 37, цвет: черный', N'10.jpg', 10),
(N'S213E3', N'Полуботинки', N'шт.', 2156, 2, 6, 2, 3, 6, N'407700/01-01 Полуботинки мужские CROSBY', NULL, 11),
(N'E482R4', N'Полуботинки', N'шт.', 1800, 1, 1, 1, 2, 14, N'Полуботинки kari женские MYZ20S-149, размер 41, цвет: черный', NULL, 12),
(N'S634B5', N'Кеды', N'шт.', 5500, 2, 6, 2, 3, 0, N'Кеды Caprice мужские демисезонные, размер 42, цвет черный', NULL, 13),
(N'K345R4', N'Полуботинки', N'шт.', 2100, 2, 6, 2, 2, 3, N'407700/01-02 Полуботинки мужские CROSBY', NULL, 14),
(N'O754F4', N'Туфли', N'шт.', 5400, 2, 4, 1, 4, 18, N'Туфли женские демисезонные Rieker артикул 55073-68/37', NULL, 15),
(N'G531F4', N'Ботинки', N'шт.', 6600, 1, 1, 1, 12, 9, N'Ботинки женские зимние ROMER арт. 893167-01 Черный', NULL, 16),
(N'J542F5', N'Тапочки', N'шт.', 500, 1, 1, 2, 13, 0, N'Тапочки мужские Арт.70701-55-67син р.41', NULL, 17),
(N'B431R5', N'Ботинки', N'шт.', 2700, 2, 4, 2, 2, 5, N'Мужские кожаные ботинки/мужские ботинки', NULL, 18),
(N'P764G4', N'Туфли', N'шт.', 6800, 1, 6, 1, 15, 15, N'Туфли женские, ARGO, размер 38', NULL, 19),
(N'C436G5', N'Ботинки', N'шт.', 10200, 1, 5, 1, 15, 9, N'Ботинки женские, ARGO, размер 40', NULL, 20),
(N'F427R5', N'Ботинки', N'шт.', 11800, 2, 4, 1, 15, 11, N'Ботинки на молнии с декоративной пряжкой FRAU', NULL, 21),
(N'N457T5', N'Полуботинки', N'шт.', 4600, 1, 6, 1, 3, 13, N'Полуботинки Ботинки черные зимние, мех', NULL, 22),
(N'D364R4', N'Туфли', N'шт.', 12400, 1, 1, 1, 16, 5, N'Туфли Luiza Belly женские Kate-lazo черные из натуральной замши', NULL, 23),
(N'S326R5', N'Тапочки', N'шт.', 9900, 2, 6, 2, 17, 15, N'Мужские кожаные тапочки "Профиль С.Дали"', NULL, 24),
(N'L754R4', N'Полуботинки', N'шт.', 1700, 1, 1, 1, 2, 7, N'Полуботинки kari женские WB2020SS-26, размер 38, цвет: черный', NULL, 25),
(N'M542T5', N'Кроссовки', N'шт.', 2800, 2, 4, 2, 18, 3, N'Кроссовки мужские TOFA', NULL, 26),
(N'D268G5', N'Туфли', N'шт.', 4399, 2, 4, 1, 3, 12, N'Туфли Rieker женские демисезонные, размер 36, цвет коричневый', NULL, 27),
(N'T324F5', N'Сапоги', N'шт.', 4699, 1, 6, 1, 2, 5, N'Сапоги замша Цвет: синий', NULL, 28),
(N'K358H6', N'Тапочки', N'шт.', 599, 1, 4, 2, 20, 2, N'Тапочки мужские син р.41', NULL, 29),
(N'H535R5', N'Ботинки', N'шт.', 2300, 2, 4, 1, 2, 7, N'Женские Ботинки демисезонные', NULL, 30);

INSERT [dbo].[Order] ([Id], [OrderedAt], [DeliveryAt], [PickupPoint], [User], [Code], [Status]) VALUES
(1, CAST(N'2025-02-27T00:00:00.000' AS DateTime), CAST(N'2025-04-20T00:00:00.000' AS DateTime), 1, 4, 901, 2),
(2, CAST(N'2022-09-28T00:00:00.000' AS DateTime), CAST(N'2025-04-21T00:00:00.000' AS DateTime), 11, 1, 902, 2),
(3, CAST(N'2025-03-21T00:00:00.000' AS DateTime), CAST(N'2025-04-22T00:00:00.000' AS DateTime), 2, 2, 903, 2),
(4, CAST(N'2025-02-20T00:00:00.000' AS DateTime), CAST(N'2025-04-23T00:00:00.000' AS DateTime), 11, 3, 904, 2),
(5, CAST(N'2025-03-17T00:00:00.000' AS DateTime), CAST(N'2025-04-24T00:00:00.000' AS DateTime), 2, 4, 905, 2),
(6, CAST(N'2025-03-01T00:00:00.000' AS DateTime), CAST(N'2025-04-25T00:00:00.000' AS DateTime), 15, 1, 906, 2),
(7, CAST(N'2025-02-28T00:00:00.000' AS DateTime), CAST(N'2025-04-26T00:00:00.000' AS DateTime), 3, 2, 907, 2),
(8, CAST(N'2025-03-31T00:00:00.000' AS DateTime), CAST(N'2025-04-27T00:00:00.000' AS DateTime), 19, 3, 908, 1),
(9, CAST(N'2025-04-02T00:00:00.000' AS DateTime), CAST(N'2025-04-28T00:00:00.000' AS DateTime), 5, 4, 909, 1),
(10, CAST(N'2025-04-03T00:00:00.000' AS DateTime), CAST(N'2025-04-29T00:00:00.000' AS DateTime), 19, 4, 910, 1);

INSERT [dbo].[OrdersProducts] ([Order], [Count], [Product]) VALUES
(1, 2, 1), (1, 2, 2), (2, 1, 3), (2, 1, 4),
(3, 10, 5), (3, 10, 6), (4, 5, 7), (4, 4, 8),
(5, 2, 1), (5, 2, 2), (6, 1, 3), (6, 1, 4),
(7, 10, 5), (7, 10, 6), (8, 5, 7), (8, 4, 8),
(9, 5, 9), (9, 1, 10), (10, 5, 11), (10, 5, 12);
GO

ALTER TABLE [dbo].[Order] WITH CHECK ADD CONSTRAINT [FK_Order_OrderStatus]
    FOREIGN KEY([Status]) REFERENCES [dbo].[OrderStatus] ([Id]);
ALTER TABLE [dbo].[Order] WITH CHECK ADD CONSTRAINT [FK_Order_PickupPoint]
    FOREIGN KEY([PickupPoint]) REFERENCES [dbo].[PickupPoint] ([Id]);
ALTER TABLE [dbo].[Order] WITH CHECK ADD CONSTRAINT [FK_Order_User]
    FOREIGN KEY([User]) REFERENCES [dbo].[User] ([Id]);
ALTER TABLE [dbo].[OrdersProducts] WITH CHECK ADD CONSTRAINT [FK_OrdersProducts_Order]
    FOREIGN KEY([Order]) REFERENCES [dbo].[Order] ([Id]);
ALTER TABLE [dbo].[OrdersProducts] WITH CHECK ADD CONSTRAINT [FK_OrdersProducts_Product]
    FOREIGN KEY([Product]) REFERENCES [dbo].[Product] ([Id]);
ALTER TABLE [dbo].[Product] WITH CHECK ADD CONSTRAINT [FK_Product_Category]
    FOREIGN KEY([Category]) REFERENCES [dbo].[Category] ([Id]);
ALTER TABLE [dbo].[Product] WITH CHECK ADD CONSTRAINT [FK_Product_Producer]
    FOREIGN KEY([Producer]) REFERENCES [dbo].[Producer] ([Id]);
ALTER TABLE [dbo].[Product] WITH CHECK ADD CONSTRAINT [FK_Product_Seller]
    FOREIGN KEY([Seller]) REFERENCES [dbo].[Seller] ([Id]);
ALTER TABLE [dbo].[User] WITH CHECK ADD CONSTRAINT [FK_User_Role]
    FOREIGN KEY([Role]) REFERENCES [dbo].[Role] ([Id]);
GO