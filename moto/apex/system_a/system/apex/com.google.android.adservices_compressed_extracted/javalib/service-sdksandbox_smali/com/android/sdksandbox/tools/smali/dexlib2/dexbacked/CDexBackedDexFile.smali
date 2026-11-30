.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/CDexBackedDexFile;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
.source "CDexBackedDexFile.java"


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;[BI)V
    .registers 4

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;[BI)V

    return-void
.end method

.method public static isCdex([BI)Z
    .registers 7

    add-int/lit8 v0, p1, 0x4

    .line 60
    array-length v1, p0

    const/4 v2, 0x0

    if-le v0, v1, :cond_7

    return v2

    .line 66
    :cond_7
    :try_start_7
    const-string v0, "cdex"

    const-string v1, "US-ASCII"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_f
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_7 .. :try_end_f} :catch_31

    .line 70
    aget-byte v1, p0, p1

    aget-byte v3, v0, v2

    if-ne v1, v3, :cond_30

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    const/4 v3, 0x1

    aget-byte v4, v0, v3

    if-ne v1, v4, :cond_30

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    const/4 v4, 0x2

    aget-byte v4, v0, v4

    if-ne v1, v4, :cond_30

    const/4 v1, 0x3

    add-int/2addr p1, v1

    aget-byte p0, p0, p1

    aget-byte p1, v0, v1

    if-ne p0, p1, :cond_30

    return v3

    :cond_30
    return v2

    :catch_31
    move-exception p0

    .line 68
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method public getBaseDataOffset()I
    .registers 2

    .line 93
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x6c

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method protected getDefaultOpcodes(I)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;
    .registers 2

    const/16 p0, 0x1c

    .line 88
    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->forApi(I)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    move-result-object p0

    return-object p0
.end method

.method protected getVersion([BIZ)I
    .registers 4

    if-eqz p3, :cond_7

    .line 79
    invoke-static {p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil;->verifyCdexHeader([BI)I

    move-result p0

    return p0

    .line 81
    :cond_7
    invoke-static {p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->getVersion([BI)I

    move-result p0

    return p0
.end method
