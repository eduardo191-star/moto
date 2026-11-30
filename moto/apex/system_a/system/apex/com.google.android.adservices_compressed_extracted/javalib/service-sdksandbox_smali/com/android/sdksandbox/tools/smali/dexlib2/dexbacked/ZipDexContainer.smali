.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;
.super Ljava/lang/Object;
.source "ZipDexContainer.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer$NotAZipFileException;
    }
.end annotation


# instance fields
.field private entries:Ljava/util/TreeMap;

.field private final opcodes:Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

.field private final zipFilePath:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;)V
    .registers 3

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->zipFilePath:Ljava/io/File;

    .line 73
    iput-object p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->opcodes:Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    return-void
.end method

.method private getEntries()Ljava/util/Map;
    .registers 14

    .line 86
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->entries:Ljava/util/TreeMap;

    if-eqz v0, :cond_5

    return-object v0

    .line 89
    :cond_5
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->entries:Ljava/util/TreeMap;

    .line 90
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->getZipFile()Ljava/util/zip/ZipFile;

    move-result-object v1

    .line 91
    :try_start_10
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    .line 93
    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_8c

    .line 94
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipEntry;

    .line 96
    invoke-virtual {p0, v1, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->isDex(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Z

    move-result v3

    if-nez v3, :cond_27

    goto :goto_14

    .line 101
    :cond_27
    invoke-virtual {v1, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_2b
    .catchall {:try_start_10 .. :try_end_2b} :catchall_7e

    .line 102
    :try_start_2b
    invoke-static {v3}, Lcom/android/sdksandbox/tools/smali/util/InputStreamUtil;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object v6

    const/4 v10, 0x1

    const/4 v4, 0x0

    move v9, v4

    move v11, v10

    .line 103
    :goto_33
    array-length v4, v6

    if-ge v9, v4, :cond_78

    .line 104
    new-instance v4, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    iget-object v5, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->opcodes:Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-direct/range {v4 .. v9}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;[BIZI)V

    .line 105
    iget-object v5, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->entries:Ljava/util/TreeMap;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-le v11, v10, :cond_64

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "/"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_66

    :catchall_61
    move-exception v0

    move-object p0, v0

    goto :goto_81

    :cond_64
    const-string v8, ""

    :goto_66
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    invoke-virtual {v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getFileSize()I

    move-result v4
    :try_end_74
    .catchall {:try_start_2b .. :try_end_74} :catchall_61

    add-int/2addr v9, v4

    add-int/lit8 v11, v11, 0x1

    goto :goto_33

    :cond_78
    if-eqz v3, :cond_14

    .line 108
    :try_start_7a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_7d
    .catchall {:try_start_7a .. :try_end_7d} :catchall_7e

    goto :goto_14

    :catchall_7e
    move-exception v0

    move-object p0, v0

    goto :goto_92

    :goto_81
    if-eqz v3, :cond_8b

    .line 101
    :try_start_83
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_87

    goto :goto_8b

    :catchall_87
    move-exception v0

    :try_start_88
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8b
    :goto_8b
    throw p0

    .line 111
    :cond_8c
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->entries:Ljava/util/TreeMap;
    :try_end_8e
    .catchall {:try_start_88 .. :try_end_8e} :catchall_7e

    .line 112
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    return-object p0

    :goto_92
    if-eqz v1, :cond_9c

    .line 90
    :try_start_94
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_97
    .catchall {:try_start_94 .. :try_end_97} :catchall_98

    goto :goto_9c

    :catchall_98
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9c
    :goto_9c
    throw p0
.end method


# virtual methods
.method public getDexEntryNames()Ljava/util/List;
    .registers 2

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->getEntries()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getEntry(Ljava/lang/String;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
    .registers 4

    .line 123
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->getEntries()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/DexFile;

    if-nez v0, :cond_e

    const/4 p0, 0x0

    return-object p0

    .line 127
    :cond_e
    new-instance v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;Ljava/lang/String;Lcom/android/sdksandbox/tools/smali/dexlib2/iface/DexFile;)V

    return-object v1
.end method

.method protected getZipFile()Ljava/util/zip/ZipFile;
    .registers 2

    .line 174
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipFile;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer;->zipFilePath:Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_7} :catch_8

    return-object v0

    .line 176
    :catch_8
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer$NotAZipFileException;

    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/ZipDexContainer$NotAZipFileException;-><init>()V

    throw p0
.end method

.method protected isDex(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Z
    .registers 4

    const/4 p0, 0x0

    .line 160
    :try_start_1
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p1, p2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_a
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_1 .. :try_end_a} :catch_1c
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$InvalidFile; {:try_start_1 .. :try_end_a} :catch_1c
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile; {:try_start_1 .. :try_end_a} :catch_1c

    .line 161
    :try_start_a
    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil;->verifyDexHeader(Ljava/io/InputStream;)I
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_12

    .line 162
    :try_start_d
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_d .. :try_end_10} :catch_1c
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$InvalidFile; {:try_start_d .. :try_end_10} :catch_1c
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile; {:try_start_d .. :try_end_10} :catch_1c

    const/4 p0, 0x1

    return p0

    :catchall_12
    move-exception p1

    .line 160
    :try_start_13
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_17

    goto :goto_1b

    :catchall_17
    move-exception p2

    :try_start_18
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1b
    throw p1
    :try_end_1c
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_18 .. :try_end_1c} :catch_1c
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$InvalidFile; {:try_start_18 .. :try_end_1c} :catch_1c
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile; {:try_start_18 .. :try_end_1c} :catch_1c

    :catch_1c
    return p0
.end method
