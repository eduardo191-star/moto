.class public Lcom/android/server/art/DexMetadataHelper;
.super Ljava/lang/Object;
.source "DexMetadataHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/DexMetadataHelper$Injector;,
        Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;
    }
.end annotation


# instance fields
.field private final mInjector:Lcom/android/server/art/DexMetadataHelper$Injector;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 49
    new-instance v0, Lcom/android/server/art/DexMetadataHelper$Injector;

    invoke-direct {v0}, Lcom/android/server/art/DexMetadataHelper$Injector;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/server/art/DexMetadataHelper;-><init>(Lcom/android/server/art/DexMetadataHelper$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/DexMetadataHelper$Injector;)V
    .registers 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/android/server/art/DexMetadataHelper;->mInjector:Lcom/android/server/art/DexMetadataHelper$Injector;

    return-void
.end method

.method private getDefaultDexMetadataInfo(I)Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;
    .registers 4

    .line 86
    new-instance p0, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

    const/4 v0, 0x0

    invoke-static {}, Lcom/android/server/art/proto/DexMetadataConfig;->getDefaultInstance()Lcom/android/server/art/proto/DexMetadataConfig;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;-><init>(Lcom/android/server/art/DexMetadataPath;Lcom/android/server/art/proto/DexMetadataConfig;I)V

    return-object p0
.end method

.method public static getDmPath(Lcom/android/server/art/DexMetadataPath;)Ljava/lang/String;
    .registers 2

    .line 91
    iget-object p0, p0, Lcom/android/server/art/DexMetadataPath;->dexPath:Ljava/lang/String;

    const-string v0, ".dm"

    invoke-static {p0, v0}, Lcom/android/server/art/Utils;->replaceFileExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getType(Ljava/util/zip/ZipFile;)I
    .registers 3

    .line 95
    const-string v0, "primary.prof"

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    .line 96
    const-string v1, "primary.vdex"

    invoke-virtual {p0, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    if-eqz v0, :cond_12

    if-eqz p0, :cond_12

    const/4 p0, 0x3

    return p0

    :cond_12
    if-eqz v0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    if-eqz p0, :cond_1a

    const/4 p0, 0x2

    return p0

    :cond_1a
    const/4 p0, 0x4

    return p0
.end method


# virtual methods
.method public getDexMetadataInfo(Lcom/android/server/art/DexMetadataPath;)Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;
    .registers 9

    const/4 v0, 0x4

    if-nez p1, :cond_8

    .line 60
    invoke-direct {p0, v0}, Lcom/android/server/art/DexMetadataHelper;->getDefaultDexMetadataInfo(I)Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

    move-result-object p0

    return-object p0

    .line 63
    :cond_8
    invoke-static {p1}, Lcom/android/server/art/DexMetadataHelper;->getDmPath(Lcom/android/server/art/DexMetadataPath;)Ljava/lang/String;

    move-result-object v1

    .line 64
    :try_start_c
    iget-object v2, p0, Lcom/android/server/art/DexMetadataHelper;->mInjector:Lcom/android/server/art/DexMetadataHelper$Injector;

    invoke-virtual {v2, v1}, Lcom/android/server/art/DexMetadataHelper$Injector;->openZipFile(Ljava/lang/String;)Ljava/util/zip/ZipFile;

    move-result-object v2
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_12} :catch_2b

    .line 65
    :try_start_12
    const-string v3, "config.pb"

    invoke-virtual {v2, v3}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v3

    if-nez v3, :cond_2f

    .line 67
    new-instance v3, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

    .line 68
    invoke-static {}, Lcom/android/server/art/proto/DexMetadataConfig;->getDefaultInstance()Lcom/android/server/art/proto/DexMetadataConfig;

    move-result-object v4

    invoke-static {v2}, Lcom/android/server/art/DexMetadataHelper;->getType(Ljava/util/zip/ZipFile;)I

    move-result v5

    invoke-direct {v3, p1, v4, v5}, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;-><init>(Lcom/android/server/art/DexMetadataPath;Lcom/android/server/art/proto/DexMetadataConfig;I)V
    :try_end_27
    .catchall {:try_start_12 .. :try_end_27} :catchall_2d

    .line 74
    :try_start_27
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2a} :catch_2b

    return-object v3

    :catch_2b
    move-exception p1

    goto :goto_60

    :catchall_2d
    move-exception p1

    goto :goto_55

    .line 70
    :cond_2f
    :try_start_2f
    invoke-virtual {v2, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_33
    .catchall {:try_start_2f .. :try_end_33} :catchall_2d

    .line 71
    :try_start_33
    new-instance v4, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

    .line 72
    invoke-static {v3}, Lcom/android/server/art/proto/DexMetadataConfig;->parseFrom(Ljava/io/InputStream;)Lcom/android/server/art/proto/DexMetadataConfig;

    move-result-object v5

    invoke-static {v2}, Lcom/android/server/art/DexMetadataHelper;->getType(Ljava/util/zip/ZipFile;)I

    move-result v6

    invoke-direct {v4, p1, v5, v6}, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;-><init>(Lcom/android/server/art/DexMetadataPath;Lcom/android/server/art/proto/DexMetadataConfig;I)V
    :try_end_40
    .catchall {:try_start_33 .. :try_end_40} :catchall_49

    if-eqz v3, :cond_45

    .line 73
    :try_start_42
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_2d

    .line 74
    :cond_45
    :try_start_45
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_48} :catch_2b

    return-object v4

    :catchall_49
    move-exception p1

    if-eqz v3, :cond_54

    .line 70
    :try_start_4c
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_50

    goto :goto_54

    :catchall_50
    move-exception v3

    :try_start_51
    invoke-virtual {p1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_54
    :goto_54
    throw p1
    :try_end_55
    .catchall {:try_start_51 .. :try_end_55} :catchall_2d

    :goto_55
    if-eqz v2, :cond_5f

    .line 64
    :try_start_57
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_5b

    goto :goto_5f

    :catchall_5b
    move-exception v2

    :try_start_5c
    invoke-virtual {p1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5f
    :goto_5f
    throw p1
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_5c .. :try_end_60} :catch_2b

    .line 75
    :goto_60
    instance-of v2, p1, Ljava/io/FileNotFoundException;

    if-nez v2, :cond_7c

    instance-of v2, p1, Ljava/nio/file/NoSuchFileException;

    if-eqz v2, :cond_69

    goto :goto_7c

    .line 78
    :cond_69
    const-string v0, "Failed to read dm file \'%s\'"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x5

    .line 79
    invoke-direct {p0, p1}, Lcom/android/server/art/DexMetadataHelper;->getDefaultDexMetadataInfo(I)Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

    move-result-object p0

    return-object p0

    .line 76
    :cond_7c
    :goto_7c
    invoke-direct {p0, v0}, Lcom/android/server/art/DexMetadataHelper;->getDefaultDexMetadataInfo(I)Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

    move-result-object p0

    return-object p0
.end method
