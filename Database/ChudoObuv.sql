USE [ispp4110]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Category](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Category] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Manufacturer](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Manufacturer] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Order](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[OrderDate] [date] NOT NULL,
	[UserId] [int] NOT NULL,
 CONSTRAINT [PK_Order] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderItem](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[OrderId] [int] NOT NULL,
	[StockItemId] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
	[UnitPrice] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_OrderItem] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Product](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](200) NOT NULL,
	[CategoryId] [int] NOT NULL,
	[SubcategoryId] [int] NOT NULL,
	[ManufacturerId] [int] NOT NULL,
	[Description] [nvarchar](1000) NULL,
	[Composition] [nvarchar](1000) NULL,
	[Price] [decimal](10, 2) NOT NULL,
	[Image] [nvarchar](100) NULL,
 CONSTRAINT [PK_Product] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Role](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Role] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Size](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Value] [decimal](3, 1) NOT NULL,
 CONSTRAINT [PK_Size] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[StockItem](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ProductId] [int] NOT NULL,
	[SizeId] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
 CONSTRAINT [PK_StockItem] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Subcategory](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Subcategory] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[User](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[LastName] [nvarchar](50) NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[Patronymic] [nvarchar](50) NULL,
	[Login] [varchar](50) NOT NULL,
	[RoleId] [int] NOT NULL,
 CONSTRAINT [PK_User] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Category] ON 
GO
INSERT [dbo].[Category] ([Id], [Name]) VALUES (1, N'Детская обувь')
GO
INSERT [dbo].[Category] ([Id], [Name]) VALUES (2, N'Женская обувь')
GO
INSERT [dbo].[Category] ([Id], [Name]) VALUES (3, N'Мужская обувь')
GO
SET IDENTITY_INSERT [dbo].[Category] OFF
GO
SET IDENTITY_INSERT [dbo].[Manufacturer] ON 
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (15, N'Азимут')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (10, N'Барбари')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (16, N'Берестов')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (6, N'Весна')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (7, N'Здоровый шаг')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (8, N'Карапуз')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (13, N'Кожевенные традиции')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (3, N'Лапушка')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (9, N'Маленький франт')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (1, N'Малыш-Спорт')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (14, N'Модный силуэт')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (5, N'Северята')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (12, N'Стиль и комфорт')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (11, N'Твой комфорт')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (4, N'Тёплые ножки')
GO
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (2, N'Топ-Топ')
GO
SET IDENTITY_INSERT [dbo].[Manufacturer] OFF
GO
SET IDENTITY_INSERT [dbo].[Order] ON 
GO
INSERT [dbo].[Order] ([Id], [OrderDate], [UserId]) VALUES (1, CAST(N'2026-04-02' AS Date), 3)
GO
INSERT [dbo].[Order] ([Id], [OrderDate], [UserId]) VALUES (2, CAST(N'2026-04-05' AS Date), 17)
GO
INSERT [dbo].[Order] ([Id], [OrderDate], [UserId]) VALUES (3, CAST(N'2026-04-08' AS Date), 7)
GO
INSERT [dbo].[Order] ([Id], [OrderDate], [UserId]) VALUES (4, CAST(N'2026-04-12' AS Date), 15)
GO
INSERT [dbo].[Order] ([Id], [OrderDate], [UserId]) VALUES (5, CAST(N'2026-04-18' AS Date), 12)
GO
INSERT [dbo].[Order] ([Id], [OrderDate], [UserId]) VALUES (6, CAST(N'2026-04-22' AS Date), 9)
GO
INSERT [dbo].[Order] ([Id], [OrderDate], [UserId]) VALUES (7, CAST(N'2026-04-25' AS Date), 14)
GO
INSERT [dbo].[Order] ([Id], [OrderDate], [UserId]) VALUES (8, CAST(N'2026-04-28' AS Date), 20)
GO
INSERT [dbo].[Order] ([Id], [OrderDate], [UserId]) VALUES (9, CAST(N'2026-05-05' AS Date), 5)
GO
INSERT [dbo].[Order] ([Id], [OrderDate], [UserId]) VALUES (10, CAST(N'2026-05-08' AS Date), 17)
GO
SET IDENTITY_INSERT [dbo].[Order] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderItem] ON 
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (1, 1, 1, 1, CAST(2190.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (2, 1, 20, 1, CAST(2790.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (3, 2, 30, 1, CAST(25000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (4, 2, 39, 1, CAST(7500.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (5, 3, 34, 1, CAST(17000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (6, 3, 57, 1, CAST(8565.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (7, 3, 65, 1, CAST(7795.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (8, 4, 50, 1, CAST(7757.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (9, 4, 48, 1, CAST(12340.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (10, 4, 44, 1, CAST(7130.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (11, 4, 62, 1, CAST(8765.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (12, 4, 32, 1, CAST(15000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (13, 5, 77, 1, CAST(9567.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (14, 5, 87, 1, CAST(21500.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (15, 5, 73, 1, CAST(7890.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (16, 6, 80, 1, CAST(24569.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (17, 6, 89, 1, CAST(14567.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (18, 6, 91, 1, CAST(15670.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (19, 7, 16, 1, CAST(4290.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (20, 7, 2, 2, CAST(2190.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (21, 7, 24, 1, CAST(1690.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (22, 8, 86, 1, CAST(25625.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (23, 8, 75, 3, CAST(7890.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (24, 8, 70, 2, CAST(6550.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (25, 9, 7, 1, CAST(2490.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (26, 9, 14, 2, CAST(3190.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (27, 10, 53, 1, CAST(7550.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (28, 10, 43, 1, CAST(7130.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (29, 10, 46, 1, CAST(12340.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItem] ([Id], [OrderId], [StockItemId], [Quantity], [UnitPrice]) VALUES (30, 10, 61, 2, CAST(8765.00 AS Decimal(10, 2)))
GO
SET IDENTITY_INSERT [dbo].[OrderItem] OFF
GO
SET IDENTITY_INSERT [dbo].[Product] ON 
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (1, N'Кроссовки детские «Звёздочка» экокожа', 1, 1, 1, N'Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск', N'Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ', CAST(2190.00 AS Decimal(10, 2)), N'IMG_KS_195217.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (2, N'Кроссовки детские «Гонщик» экокожа', 1, 1, 2, N'Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров', N'Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)', CAST(2490.00 AS Decimal(10, 2)), N'IMG_KS_195213.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (3, N'Кроссовки детские «Радуга» экокожа перфорированная', 1, 1, 3, N'Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда', N'Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА', CAST(1990.00 AS Decimal(10, 2)), N'IMG_KS_195222.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (4, N'Сапожки детские «Снежинка» зимние на меху', 1, 2, 4, N'Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск', N'Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)', CAST(3490.00 AS Decimal(10, 2)), N'IMG_KB_185501.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (5, N'Сапожки детские «Медвежонок» демисезонные непромокаемые', 1, 2, 5, N'Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск', N'Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина', CAST(3190.00 AS Decimal(10, 2)), N'IMG_KB_164816.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (6, N'Сапожки детские «Принцесса» кожаные', 1, 2, 6, N'Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула', N'Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан', CAST(4290.00 AS Decimal(10, 2)), N'IMG_KB_164811.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (7, N'Сандалии детские «Пчёлка» ортопедические летние', 1, 3, 7, N'Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж', N'Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук', CAST(2790.00 AS Decimal(10, 2)), N'IMG_KSd_195207.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (8, N'Сандалии детские «Морячок» текстильные с фиксатором', 1, 3, 8, N'Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар', N'Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая', CAST(1690.00 AS Decimal(10, 2)), N'IMG_KSd_185508.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (9, N'Туфли детские «Бантик» лаковые праздничные', 1, 4, 9, N'Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва', N'Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан', CAST(2390.00 AS Decimal(10, 2)), N'IMG_KSho_185512.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (10, N'Сапоги зимние натуральная кожа', 2, 2, 10, N'Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск', N'Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина', CAST(25000.00 AS Decimal(10, 2)), N'IMG_WB_170905.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (11, N'Сапоги осенние натуральная кожа', 2, 2, 10, N'Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск', N'Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР', CAST(15000.00 AS Decimal(10, 2)), N'IMG_WB_170859.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (12, N'Сапоги трубы демисезонные замшевые', 2, 2, 11, N'Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль', N'Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина', CAST(17000.00 AS Decimal(10, 2)), N'IMG_WB_170906.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (13, N'Босоножки «Песчаный берег» коричневые', 2, 3, 12, N'Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', N'Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа', CAST(7500.00 AS Decimal(10, 2)), N'IMG_WSd_174332.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (14, N'Женские босоножки «Черный кофе» со скульптурным каблуком', 2, 3, 13, N'Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка', N'Верх — кожа собственного производств, подкладка — кожа; подошва: резина', CAST(5600.00 AS Decimal(10, 2)), N'IMG_WSd_185156.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (15, N'Босоножки женские «Летний бриз»', 2, 3, 14, N'Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома', N'Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа', CAST(7130.00 AS Decimal(10, 2)), N'IMG_WSd_185551.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (16, N'Демисезонные туфли натуральная кожа', 2, 4, 14, N'Комфортные лаконичные лодочки, классический дизайна с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома', N'Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина', CAST(12340.00 AS Decimal(10, 2)), N'IMG_WSho_174409.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (17, N'Туфли женские натуральная кожа с металлическими вставками', 2, 4, 13, N'Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка', N'Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина', CAST(7757.00 AS Decimal(10, 2)), N'IMG_WSho_185202.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (18, N'Туфли классические лодочки натуральная кожа', 2, 4, 12, N'Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', N'Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит', CAST(7550.00 AS Decimal(10, 2)), N'IMG_WSho_185545.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (19, N'Кроссовки белые с оранжевым и красным', 2, 1, 2, N'Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров', N'Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина', CAST(9450.00 AS Decimal(10, 2)), N'IMG_WS_174110.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (20, N'Кроссовки летние кожаные', 2, 1, 2, N'Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров', N'Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик', CAST(8565.00 AS Decimal(10, 2)), N'IMG_WS_185528.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (21, N'Кроссовки кожаные', 2, 1, 12, N'Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', N'Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан', CAST(8765.00 AS Decimal(10, 2)), N'IMG_WS_185535.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (22, N'Кроссовки «Стиль и комфорт»', 2, 1, 12, N'Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', N'Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ', CAST(7795.00 AS Decimal(10, 2)), N'IMG_WS_185538.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (23, N'Кроссовки для бега «Драйв»', 3, 1, 15, N'Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург', N'Верх — сетка, подкладка — текстиль, подошва — резина', CAST(6550.00 AS Decimal(10, 2)), N'IMG_MS_185531.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (24, N'Кроссовки «Азимут Бег»', 3, 1, 15, N'Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург', N'Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', CAST(7890.00 AS Decimal(10, 2)), N'IMG_MS_185532.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (25, N'Кроссовки', 3, 1, 2, N'Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров', N'Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', CAST(9567.00 AS Decimal(10, 2)), N'IMG_MS_185533.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (26, N'Черные туфли в классическом стиле — база для деловых образов', 3, 4, 10, N'Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск', N'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина', CAST(24569.00 AS Decimal(10, 2)), N'IMG_MSho_190514.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (27, N'Туфли мужские светлые классика демисезонные', 3, 4, 16, N'Туфли на низком каблуке кожаные', N'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП', CAST(10155.00 AS Decimal(10, 2)), N'IMG_MSho_190518.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (28, N'Туфли из натуральной кожи', 3, 4, 16, N'Модель выполнена из натуральной кожи, на резиновой подошве, поддеживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва', N'Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина', CAST(25625.00 AS Decimal(10, 2)), N'IMG_MSho_191612.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (29, N'Ботинки мужские демисезонные', 3, 5, 10, N'Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва', N'Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал', CAST(21500.00 AS Decimal(10, 2)), N'IMG_MB_174349.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (30, N'Ботинки черные из натуральной кожи', 3, 5, 13, N'Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка', N'Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит', CAST(14567.00 AS Decimal(10, 2)), N'IMG_MB_191200.png')
GO
INSERT [dbo].[Product] ([Id], [Name], [CategoryId], [SubcategoryId], [ManufacturerId], [Description], [Composition], [Price], [Image]) VALUES (31, N'Ботинки зимние классические', 3, 5, 10, N'Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск', N'Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП', CAST(15670.00 AS Decimal(10, 2)), N'IMG_MB_191205.png')
GO
SET IDENTITY_INSERT [dbo].[Product] OFF
GO
SET IDENTITY_INSERT [dbo].[Role] ON 
GO
INSERT [dbo].[Role] ([Id], [Name]) VALUES (3, N'Авторизованный пользователь')
GO
INSERT [dbo].[Role] ([Id], [Name]) VALUES (1, N'Администратор')
GO
INSERT [dbo].[Role] ([Id], [Name]) VALUES (2, N'Менеджер')
GO
SET IDENTITY_INSERT [dbo].[Role] OFF
GO
SET IDENTITY_INSERT [dbo].[Size] ON 
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (1, CAST(18.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (2, CAST(19.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (3, CAST(20.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (4, CAST(21.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (5, CAST(22.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (6, CAST(23.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (7, CAST(24.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (8, CAST(25.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (9, CAST(26.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (10, CAST(27.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (11, CAST(28.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (12, CAST(29.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (13, CAST(30.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (14, CAST(31.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (15, CAST(32.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (16, CAST(33.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (17, CAST(34.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (18, CAST(35.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (19, CAST(36.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (20, CAST(36.5 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (21, CAST(37.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (22, CAST(37.5 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (23, CAST(38.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (24, CAST(38.5 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (25, CAST(39.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (26, CAST(39.5 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (27, CAST(40.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (28, CAST(40.5 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (29, CAST(41.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (30, CAST(41.5 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (31, CAST(42.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (32, CAST(42.5 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (33, CAST(43.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (34, CAST(44.0 AS Decimal(3, 1)))
GO
INSERT [dbo].[Size] ([Id], [Value]) VALUES (35, CAST(45.0 AS Decimal(3, 1)))
GO
SET IDENTITY_INSERT [dbo].[Size] OFF
GO
SET IDENTITY_INSERT [dbo].[StockItem] ON 
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (1, 1, 3, 20)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (2, 1, 4, 20)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (3, 1, 5, 20)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (4, 1, 6, 20)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (5, 1, 7, 20)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (6, 1, 8, 20)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (7, 2, 16, 2)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (8, 2, 17, 2)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (9, 3, 2, 30)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (10, 3, 3, 30)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (11, 4, 2, 15)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (12, 4, 3, 15)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (13, 5, 4, 5)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (14, 5, 5, 5)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (15, 5, 6, 5)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (16, 6, 1, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (17, 6, 2, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (18, 6, 3, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (19, 7, 4, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (20, 7, 5, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (21, 7, 6, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (22, 7, 7, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (23, 8, 10, 7)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (24, 8, 11, 7)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (25, 8, 12, 7)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (26, 8, 13, 7)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (27, 9, 1, 7)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (28, 9, 2, 7)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (29, 9, 3, 7)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (30, 10, 19, 12)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (31, 10, 21, 12)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (32, 11, 25, 2)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (33, 11, 27, 2)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (34, 12, 21, 5)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (35, 12, 25, 5)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (36, 12, 27, 5)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (37, 13, 19, 10)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (38, 13, 21, 10)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (39, 13, 23, 10)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (40, 13, 25, 10)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (41, 13, 27, 10)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (42, 14, 18, 3)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (43, 15, 21, 23)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (44, 15, 25, 23)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (45, 15, 27, 23)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (46, 16, 19, 25)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (47, 16, 21, 25)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (48, 16, 23, 25)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (49, 17, 19, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (50, 17, 23, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (51, 17, 25, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (52, 17, 27, 4)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (53, 18, 18, 9)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (54, 18, 23, 9)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (55, 19, 18, 2)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (56, 19, 19, 2)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (57, 20, 21, 5)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (58, 20, 22, 5)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (59, 20, 23, 5)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (60, 20, 24, 5)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (61, 21, 18, 16)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (62, 21, 19, 16)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (63, 21, 23, 16)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (64, 21, 25, 16)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (65, 22, 18, 3)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (66, 22, 23, 3)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (67, 23, 30, 18)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (68, 23, 31, 18)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (69, 23, 32, 18)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (70, 23, 33, 18)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (71, 24, 23, 50)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (72, 24, 24, 50)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (73, 24, 25, 50)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (74, 24, 26, 50)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (75, 24, 27, 50)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (76, 24, 29, 50)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (77, 25, 29, 3)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (78, 25, 31, 3)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (79, 25, 34, 3)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (80, 26, 27, 23)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (81, 26, 29, 23)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (82, 26, 33, 23)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (83, 27, 31, 15)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (84, 27, 33, 15)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (85, 27, 34, 15)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (86, 28, 34, 3)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (87, 29, 29, 1)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (88, 29, 31, 1)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (89, 30, 31, 20)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (90, 30, 33, 20)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (91, 31, 29, 30)
GO
INSERT [dbo].[StockItem] ([Id], [ProductId], [SizeId], [Quantity]) VALUES (92, 31, 31, 30)
GO
SET IDENTITY_INSERT [dbo].[StockItem] OFF
GO
SET IDENTITY_INSERT [dbo].[Subcategory] ON 
GO
INSERT [dbo].[Subcategory] ([Id], [Name]) VALUES (3, N'Босоножки')
GO
INSERT [dbo].[Subcategory] ([Id], [Name]) VALUES (5, N'Ботинки')
GO
INSERT [dbo].[Subcategory] ([Id], [Name]) VALUES (1, N'Кроссовки')
GO
INSERT [dbo].[Subcategory] ([Id], [Name]) VALUES (2, N'Сапоги')
GO
INSERT [dbo].[Subcategory] ([Id], [Name]) VALUES (4, N'Туфли')
GO
SET IDENTITY_INSERT [dbo].[Subcategory] OFF
GO
SET IDENTITY_INSERT [dbo].[User] ON 
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (1, N'Иванов', N'Иван', N'Сергеевич', N'isivanov', 1)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (2, N'Петров', N'Пётр', N'Алексеевич', N'papetrov', 2)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (3, N'Сидорова', N'Анна', N'Дмитриевна', N'asidorova', 3)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (4, N'Кузнецова', N'Екатерина', N'Андреевна', N'ekuznetsova', 2)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (5, N'Смирнов', N'Дмитрий', N'Владимирович', N'dsmirnov', 3)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (6, N'Попов', N'Алексей', N'Николаевич', N'apopov', 1)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (7, N'Васильева', N'Ольга', N'Игоревна', N'ovasileva', 3)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (8, N'Соколов', N'Павел', N'Викторович', N'psokolov', 2)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (9, N'Михайлова', N'Татьяна', N'Юрьевна', N'tmikhailova', 3)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (10, N'Новикова', N'Наталья', N'Сергеевна', N'nnovikova', 2)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (11, N'Фёдоров', N'Андрей', N'Максимович', N'afedorov', 1)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (12, N'Морозов', N'Сергей', N'Павлович', N'smorozov', 3)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (13, N'Волкова', N'Юлия', N'Александровна', N'jvolkova', 2)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (14, N'Алексеев', N'Артём', N'Евгеньевич', N'aalekseev', 3)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (15, N'Лебедева', N'Ирина', N'Владимировна', N'ilebedeva', 3)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (16, N'Егоров', N'Никита', N'Денисович', N'negorov', 2)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (17, N'Павлова', N'Елена', N'Петровна', N'epavlova', 3)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (18, N'Козлов', N'Роман', N'Олегович', N'rkozlov', 1)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (19, N'Степанова', N'Виктория', N'Романовна', N'vstepanova', 2)
GO
INSERT [dbo].[User] ([Id], [LastName], [FirstName], [Patronymic], [Login], [RoleId]) VALUES (20, N'Николаев', N'Владимир', N'Иванович', N'vnikolaev', 3)
GO
SET IDENTITY_INSERT [dbo].[User] OFF
GO
SET ANSI_PADDING ON
GO
ALTER TABLE [dbo].[Category] ADD  CONSTRAINT [UQ_Category_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
ALTER TABLE [dbo].[Manufacturer] ADD  CONSTRAINT [UQ_Manufacturer_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[OrderItem] ADD  CONSTRAINT [UQ_OrderItem_Order_StockItem] UNIQUE NONCLUSTERED 
(
	[OrderId] ASC,
	[StockItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
ALTER TABLE [dbo].[Product] ADD  CONSTRAINT [UQ_Product_Name_Manufacturer] UNIQUE NONCLUSTERED 
(
	[Name] ASC,
	[ManufacturerId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
ALTER TABLE [dbo].[Role] ADD  CONSTRAINT [UQ_Role_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Size] ADD  CONSTRAINT [UQ_Size_Value] UNIQUE NONCLUSTERED 
(
	[Value] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[StockItem] ADD  CONSTRAINT [UQ_StockItem_Product_Size] UNIQUE NONCLUSTERED 
(
	[ProductId] ASC,
	[SizeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
ALTER TABLE [dbo].[Subcategory] ADD  CONSTRAINT [UQ_Subcategory_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
ALTER TABLE [dbo].[User] ADD  CONSTRAINT [UQ_User_Login] UNIQUE NONCLUSTERED 
(
	[Login] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Order] ADD  CONSTRAINT [DF_Order_OrderDate]  DEFAULT (CONVERT([date],getdate())) FOR [OrderDate]
GO
ALTER TABLE [dbo].[StockItem] ADD  CONSTRAINT [DF_StockItem_Quantity]  DEFAULT ((0)) FOR [Quantity]
GO
ALTER TABLE [dbo].[Order]  WITH CHECK ADD  CONSTRAINT [FK_Order_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[Order] CHECK CONSTRAINT [FK_Order_User]
GO
ALTER TABLE [dbo].[OrderItem]  WITH CHECK ADD  CONSTRAINT [FK_OrderItem_Order] FOREIGN KEY([OrderId])
REFERENCES [dbo].[Order] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[OrderItem] CHECK CONSTRAINT [FK_OrderItem_Order]
GO
ALTER TABLE [dbo].[OrderItem]  WITH CHECK ADD  CONSTRAINT [FK_OrderItem_StockItem] FOREIGN KEY([StockItemId])
REFERENCES [dbo].[StockItem] ([Id])
GO
ALTER TABLE [dbo].[OrderItem] CHECK CONSTRAINT [FK_OrderItem_StockItem]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Category] FOREIGN KEY([CategoryId])
REFERENCES [dbo].[Category] ([Id])
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Category]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Manufacturer] FOREIGN KEY([ManufacturerId])
REFERENCES [dbo].[Manufacturer] ([Id])
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Manufacturer]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Subcategory] FOREIGN KEY([SubcategoryId])
REFERENCES [dbo].[Subcategory] ([Id])
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Subcategory]
GO
ALTER TABLE [dbo].[StockItem]  WITH CHECK ADD  CONSTRAINT [FK_StockItem_Product] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Product] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[StockItem] CHECK CONSTRAINT [FK_StockItem_Product]
GO
ALTER TABLE [dbo].[StockItem]  WITH CHECK ADD  CONSTRAINT [FK_StockItem_Size] FOREIGN KEY([SizeId])
REFERENCES [dbo].[Size] ([Id])
GO
ALTER TABLE [dbo].[StockItem] CHECK CONSTRAINT [FK_StockItem_Size]
GO
ALTER TABLE [dbo].[User]  WITH CHECK ADD  CONSTRAINT [FK_User_Role] FOREIGN KEY([RoleId])
REFERENCES [dbo].[Role] ([Id])
GO
ALTER TABLE [dbo].[User] CHECK CONSTRAINT [FK_User_Role]
GO
ALTER TABLE [dbo].[OrderItem]  WITH CHECK ADD  CONSTRAINT [CK_OrderItem_Quantity] CHECK  (([Quantity]>(0)))
GO
ALTER TABLE [dbo].[OrderItem] CHECK CONSTRAINT [CK_OrderItem_Quantity]
GO
ALTER TABLE [dbo].[OrderItem]  WITH CHECK ADD  CONSTRAINT [CK_OrderItem_UnitPrice] CHECK  (([UnitPrice]>=(0)))
GO
ALTER TABLE [dbo].[OrderItem] CHECK CONSTRAINT [CK_OrderItem_UnitPrice]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [CK_Product_Price] CHECK  (([Price]>(0)))
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [CK_Product_Price]
GO
ALTER TABLE [dbo].[StockItem]  WITH CHECK ADD  CONSTRAINT [CK_StockItem_Quantity] CHECK  (([Quantity]>=(0)))
GO
ALTER TABLE [dbo].[StockItem] CHECK CONSTRAINT [CK_StockItem_Quantity]
GO

