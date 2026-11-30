.class public Lcom/moto/wallpaper/MotoWallpaperFactory;
.super Ljava/lang/Object;
.source "MotoWallpaperFactory.java"


# static fields
.field private static final blacklist CARRIERS:[Ljava/lang/String;

.field private static final blacklist CARRIER_DIR:Ljava/lang/String; = "Carrier/"

.field private static blacklist DEVICE_LAGOS:Ljava/lang/String;

.field private static blacklist DEVICE_LAGOSLITE:Ljava/lang/String;

.field private static blacklist DEVICE_LAGOSPOWER:Ljava/lang/String;

.field private static final blacklist LAGOSPOWER_HARDWARE_SKU_ARRAY:[Ljava/lang/String;

.field private static blacklist TAG:Ljava/lang/String;

.field private static blacklist WALLPAPER_PATH:Ljava/lang/String;

.field private static blacklist sInstance:Lcom/moto/wallpaper/MotoWallpaperFactory;


# instance fields
.field private blacklist file:Ljava/io/File;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 24
    const/4 v0, 0x0

    sput-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->sInstance:Lcom/moto/wallpaper/MotoWallpaperFactory;

    .line 25
    const-string v0, "MotoWallpaperFactory"

    sput-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->TAG:Ljava/lang/String;

    .line 27
    const-string v0, "/system/etc/default_theme_icon/wallpaper/"

    sput-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->WALLPAPER_PATH:Ljava/lang/String;

    .line 28
    const-string v0, "Lagos/"

    sput-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->DEVICE_LAGOS:Ljava/lang/String;

    .line 29
    const-string v0, "LagosPower/"

    sput-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->DEVICE_LAGOSPOWER:Ljava/lang/String;

    .line 30
    const-string v0, "LagosLite/"

    sput-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->DEVICE_LAGOSLITE:Ljava/lang/String;

    .line 31
    const-string v0, "XT2535-12"

    const-string v1, "XT2535-13"

    const-string v2, "XT2535-9"

    const-string v3, "XT2535-10"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->LAGOSPOWER_HARDWARE_SKU_ARRAY:[Ljava/lang/String;

    .line 38
    const-string v0, "retid"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->CARRIERS:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist catCarrier(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "basePath"    # Ljava/lang/String;
    .param p1, "carrier"    # Ljava/lang/String;

    .line 49
    if-eqz p1, :cond_3a

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_3a

    .line 50
    :cond_9
    sget-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->CARRIERS:[Ljava/lang/String;

    array-length v0, v0

    if-nez v0, :cond_f

    return-object p0

    .line 51
    :cond_f
    sget-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->CARRIERS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_39

    aget-object v3, v0, v2

    .line 52
    .local v3, "c":Ljava/lang/String;
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "Carrier/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 51
    .end local v0    # "sb":Ljava/lang/StringBuilder;
    .end local v3    # "c":Ljava/lang/String;
    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 58
    :cond_39
    return-object p0

    .line 49
    :cond_3a
    :goto_3a
    return-object p0
.end method

.method private blacklist getDeviceBak()Ljava/lang/String;
    .registers 6

    .line 208
    const/4 v0, 0x0

    .line 209
    .local v0, "productDevice":Ljava/lang/String;
    const-string v1, "ro.product.device"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 210
    .local v1, "device":Ljava/lang/String;
    const-string v2, "ro.boot.chg_power"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 212
    .local v2, "power":Ljava/lang/String;
    if-eqz v1, :cond_33

    if-nez v2, :cond_12

    goto :goto_33

    .line 216
    :cond_12
    const-string v3, "lagos"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 217
    sget-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->DEVICE_LAGOSLITE:Ljava/lang/String;

    goto :goto_32

    .line 218
    :cond_1d
    const-string v3, "lagos_old"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    .line 219
    const-string v3, "33"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    .line 220
    sget-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->DEVICE_LAGOSPOWER:Ljava/lang/String;

    goto :goto_32

    .line 222
    :cond_30
    sget-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->DEVICE_LAGOS:Ljava/lang/String;

    .line 225
    :cond_32
    :goto_32
    return-object v0

    .line 213
    :cond_33
    :goto_33
    const-string v3, "CMFWallpaper"

    const-string v4, "getDevice error "

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    const/4 v3, 0x0

    return-object v3
.end method

.method public static blacklist getInstance()Lcom/moto/wallpaper/MotoWallpaperFactory;
    .registers 1

    .line 44
    new-instance v0, Lcom/moto/wallpaper/MotoWallpaperFactory;

    invoke-direct {v0}, Lcom/moto/wallpaper/MotoWallpaperFactory;-><init>()V

    sput-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->sInstance:Lcom/moto/wallpaper/MotoWallpaperFactory;

    .line 45
    sget-object v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->sInstance:Lcom/moto/wallpaper/MotoWallpaperFactory;

    return-object v0
.end method

.method private static blacklist getWallpaperColorPos(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "productDevice"    # Ljava/lang/String;

    .line 229
    const-string v0, "ro.boot.hardware.color"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 230
    .local v0, "colorName":Ljava/lang/String;
    nop

    .line 231
    invoke-static {p0, v0}, Lcom/moto/wallpaper/OntimColorPaletteEnum;->getColorPosFromColorName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 232
    .local v1, "colorPosition":Ljava/lang/String;
    sget-object v2, Lcom/moto/wallpaper/MotoWallpaperFactory;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MotoWallpaperFactory#getWallpaperColorPos(), colorPosition: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    return-object v1
.end method


# virtual methods
.method public blacklist getDevice()Ljava/lang/String;
    .registers 7

    .line 200
    const-string v0, "ro.boot.hardware.sku"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 201
    .local v0, "hardwareSku":Ljava/lang/String;
    sget-object v1, Lcom/moto/wallpaper/MotoWallpaperFactory;->LAGOSPOWER_HARDWARE_SKU_ARRAY:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_1a

    aget-object v4, v1, v3

    .line 202
    .local v4, "sku":Ljava/lang/String;
    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    sget-object v1, Lcom/moto/wallpaper/MotoWallpaperFactory;->DEVICE_LAGOSPOWER:Ljava/lang/String;

    return-object v1

    .line 201
    .end local v4    # "sku":Ljava/lang/String;
    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 204
    :cond_1a
    sget-object v1, Lcom/moto/wallpaper/MotoWallpaperFactory;->DEVICE_LAGOS:Ljava/lang/String;

    return-object v1
.end method

.method public blacklist getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;
    .registers 6
    .param p1, "file"    # Ljava/io/File;
    .param p2, "wallPaperName"    # Ljava/lang/String;

    .line 187
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 188
    .local v0, "wallpaperFile":Ljava/io/File;
    const/4 v1, 0x0

    .line 189
    .local v1, "ins":Ljava/io/InputStream;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 191
    :try_start_c
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_11
    .catch Ljava/io/FileNotFoundException; {:try_start_c .. :try_end_11} :catch_13

    move-object v1, v2

    .line 194
    goto :goto_17

    .line 192
    :catch_13
    move-exception v2

    .line 193
    .local v2, "e":Ljava/io/FileNotFoundException;
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 196
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    :cond_17
    :goto_17
    return-object v1
.end method

.method public blacklist openDefaultWallpaper(Landroid/content/Context;I)Ljava/io/InputStream;
    .registers 20
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "which"    # I

    .line 64
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 65
    .local v1, "ins":Ljava/io/InputStream;
    const-string v2, ""

    .line 66
    .local v2, "carrier_suffix":Ljava/lang/String;
    const-string v3, ".jpg"

    .line 67
    .local v3, "img_suffix":Ljava/lang/String;
    const-string v4, "default_wallpaper"

    .line 68
    .local v4, "wallpaperName":Ljava/lang/String;
    const-string v5, "lock_wallpaper"

    .line 70
    .local v5, "lockName":Ljava/lang/String;
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v6

    .line 73
    .local v6, "carrier":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getDevice()Ljava/lang/String;

    move-result-object v7

    .line 74
    .local v7, "productDevice":Ljava/lang/String;
    invoke-static {v7}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperColorPos(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 75
    .local v8, "wallpaperColor":Ljava/lang/String;
    const/4 v9, 0x0

    .line 77
    .local v9, "ignoreWallpaperColor":Z
    if-eqz v7, :cond_3f

    .line 78
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v11, Lcom/moto/wallpaper/MotoWallpaperFactory;->WALLPAPER_PATH:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 79
    .local v10, "path":Ljava/lang/String;
    invoke-static {v10, v6}, Lcom/moto/wallpaper/MotoWallpaperFactory;->catCarrier(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 81
    .local v11, "finalPath":Ljava/lang/String;
    invoke-virtual {v11, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_38

    const/4 v9, 0x1

    .line 82
    :cond_38
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v12, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    .line 85
    .end local v10    # "path":Ljava/lang/String;
    .end local v11    # "finalPath":Ljava/lang/String;
    :cond_3f
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "carrier:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "CMFWallpaper"

    invoke-static {v11, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "porduct device:"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "path:"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v12, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "wallpaperColor:"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, ",ignored:"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    if-nez v9, :cond_c6

    if-eqz v8, :cond_c6

    .line 91
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "_"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, ".jpg"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 95
    :cond_c6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "load default carrier_suffix:"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    const-string v10, ""

    invoke-virtual {v2, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v12, "lock_wallpaper.jpg"

    const-string v13, "default_wallpaper.jpg"

    if-nez v10, :cond_17b

    .line 97
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 98
    .local v10, "wallpaper":Ljava/lang/String;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 99
    .local v14, "lock":Ljava/lang/String;
    packed-switch p2, :pswitch_data_19e

    move-object/from16 v16, v2

    .end local v2    # "carrier_suffix":Ljava/lang/String;
    .local v16, "carrier_suffix":Ljava/lang/String;
    goto :goto_146

    .line 101
    .end local v16    # "carrier_suffix":Ljava/lang/String;
    .restart local v2    # "carrier_suffix":Ljava/lang/String;
    :pswitch_110
    iget-object v15, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v15, v14}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 102
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v2

    .end local v2    # "carrier_suffix":Ljava/lang/String;
    .restart local v16    # "carrier_suffix":Ljava/lang/String;
    const-string v2, "which 0 ins:"

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    if-nez v1, :cond_136

    .line 104
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v10}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 106
    :cond_136
    if-nez v1, :cond_13e

    .line 107
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v12}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 109
    :cond_13e
    if-nez v1, :cond_146

    .line 110
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v13}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 113
    :cond_146
    :goto_146
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v10}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 114
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "which default ins:"

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    if-nez v1, :cond_16a

    .line 116
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v14}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 118
    :cond_16a
    if-nez v1, :cond_172

    .line 119
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v13}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 121
    :cond_172
    if-nez v1, :cond_17a

    .line 122
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v12}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 125
    .end local v10    # "wallpaper":Ljava/lang/String;
    .end local v14    # "lock":Ljava/lang/String;
    :cond_17a
    goto :goto_19d

    .line 126
    .end local v16    # "carrier_suffix":Ljava/lang/String;
    .restart local v2    # "carrier_suffix":Ljava/lang/String;
    :cond_17b
    move-object/from16 v16, v2

    .end local v2    # "carrier_suffix":Ljava/lang/String;
    .restart local v16    # "carrier_suffix":Ljava/lang/String;
    packed-switch p2, :pswitch_data_1a4

    goto :goto_18f

    .line 128
    :pswitch_181
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v12}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 129
    if-nez v1, :cond_18f

    .line 130
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v13}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 133
    :cond_18f
    :goto_18f
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v13}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 134
    if-nez v1, :cond_19d

    .line 135
    iget-object v2, v0, Lcom/moto/wallpaper/MotoWallpaperFactory;->file:Ljava/io/File;

    invoke-virtual {v0, v2, v12}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 140
    :cond_19d
    :goto_19d
    return-object v1

    :pswitch_data_19e
    .packed-switch 0x0
        :pswitch_110
    .end packed-switch

    :pswitch_data_1a4
    .packed-switch 0x0
        :pswitch_181
    .end packed-switch
.end method

.method public blacklist openDefaultWallpaperBySku(Landroid/content/Context;ILjava/lang/String;)Ljava/io/InputStream;
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "which"    # I
    .param p3, "sku"    # Ljava/lang/String;

    .line 147
    const/4 v0, 0x0

    .line 148
    .local v0, "ins":Ljava/io/InputStream;
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/moto/wallpaper/MotoWallpaperFactory;->WALLPAPER_PATH:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 150
    .local v1, "file":Ljava/io/File;
    const-string v2, "default_wallpaper"

    .line 151
    .local v2, "wallpaperName":Ljava/lang/String;
    const-string v3, "lock_wallpaper"

    .line 153
    .local v3, "lockName":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x4

    invoke-virtual {p3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".jpg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 155
    .local v4, "sku_suffix":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 156
    .local v5, "wallpaper":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 158
    .local v6, "lock":Ljava/lang/String;
    const-string v7, "lock_wallpaper.jpg"

    const-string v8, "default_wallpaper.jpg"

    packed-switch p2, :pswitch_data_86

    goto :goto_6e

    .line 160
    :pswitch_58
    invoke-virtual {p0, v1, v6}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 161
    if-nez v0, :cond_62

    .line 162
    invoke-virtual {p0, v1, v5}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 164
    :cond_62
    if-nez v0, :cond_68

    .line 165
    invoke-virtual {p0, v1, v7}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 167
    :cond_68
    if-nez v0, :cond_6e

    .line 168
    invoke-virtual {p0, v1, v8}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 171
    :cond_6e
    :goto_6e
    invoke-virtual {p0, v1, v5}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 172
    if-nez v0, :cond_78

    .line 173
    invoke-virtual {p0, v1, v6}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 175
    :cond_78
    if-nez v0, :cond_7e

    .line 176
    invoke-virtual {p0, v1, v8}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 178
    :cond_7e
    if-nez v0, :cond_84

    .line 179
    invoke-virtual {p0, v1, v7}, Lcom/moto/wallpaper/MotoWallpaperFactory;->getWallpaperByName(Ljava/io/File;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 182
    :cond_84
    return-object v0

    nop

    :pswitch_data_86
    .packed-switch 0x0
        :pswitch_58
    .end packed-switch
.end method
