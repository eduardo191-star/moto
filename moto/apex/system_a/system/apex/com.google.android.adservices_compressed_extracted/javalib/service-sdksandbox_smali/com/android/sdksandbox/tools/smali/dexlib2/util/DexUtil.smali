.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil;
.super Ljava/lang/Object;
.source "DexUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$InvalidFile;
    }
.end annotation


# direct methods
.method public static verifyCdexHeader([BI)I
    .registers 6

    .line 122
    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->getVersion([BI)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_35

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not a valid cdex magic value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_f
    const/16 v2, 0x8

    if-ge v1, v2, :cond_2b

    add-int v2, p1, v1

    .line 126
    aget-byte v2, p0, v2

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " %02x"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 128
    :cond_2b
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 131
    :cond_35
    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->isSupportedCdexVersion(I)Z

    move-result v1

    if-eqz v1, :cond_66

    .line 135
    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getEndian([BI)I

    move-result p0

    const p1, 0x78563412

    if-eq p0, p1, :cond_5e

    const p1, 0x12345678

    if-ne p0, p1, :cond_4a

    return v0

    .line 141
    :cond_4a
    new-instance p1, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$InvalidFile;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid endian tag: 0x%x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$InvalidFile;-><init>(Ljava/lang/String;)V

    throw p1

    .line 137
    :cond_5e
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;

    const-string p1, "Big endian dex files are not supported"

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 132
    :cond_66
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Dex version %03d is not supported"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static verifyDexHeader(Ljava/io/InputStream;)I
    .registers 3

    .line 59
    invoke-virtual {p0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_27

    const/16 v0, 0x2c

    .line 62
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->mark(I)V

    .line 63
    new-array v0, v0, [B

    .line 65
    :try_start_d
    invoke-static {p0, v0}, Lcom/android/sdksandbox/tools/smali/util/InputStreamUtil;->readFully(Ljava/io/InputStream;[B)V
    :try_end_10
    .catch Ljava/io/EOFException; {:try_start_d .. :try_end_10} :catch_1b
    .catchall {:try_start_d .. :try_end_10} :catchall_19

    .line 69
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    const/4 p0, 0x0

    .line 72
    invoke-static {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil;->verifyDexHeader([BI)I

    move-result p0

    return p0

    :catchall_19
    move-exception v0

    goto :goto_23

    .line 67
    :catch_1b
    :try_start_1b
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;

    const-string v1, "File is too short"

    invoke-direct {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_23
    .catchall {:try_start_1b .. :try_end_23} :catchall_19

    .line 69
    :goto_23
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 70
    throw v0

    .line 60
    :cond_27
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "InputStream must support mark"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static verifyDexHeader([BI)I
    .registers 5

    .line 86
    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getVersion([BI)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_33

    .line 88
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Not a valid dex magic value:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_f
    const/16 v1, 0x8

    if-ge v0, v1, :cond_29

    .line 90
    aget-byte v1, p0, v0

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, " %02x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 92
    :cond_29
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 95
    :cond_33
    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->isSupportedDexVersion(I)Z

    move-result v1

    if-eqz v1, :cond_64

    .line 99
    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getEndian([BI)I

    move-result p0

    const p1, 0x78563412

    if-eq p0, p1, :cond_5c

    const p1, 0x12345678

    if-ne p0, p1, :cond_48

    return v0

    .line 105
    :cond_48
    new-instance p1, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$InvalidFile;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid endian tag: 0x%x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$InvalidFile;-><init>(Ljava/lang/String;)V

    throw p1

    .line 101
    :cond_5c
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;

    const-string p1, "Big endian dex files are not supported"

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 96
    :cond_64
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Dex version %03d is not supported"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;-><init>(Ljava/lang/String;)V

    throw p0
.end method
