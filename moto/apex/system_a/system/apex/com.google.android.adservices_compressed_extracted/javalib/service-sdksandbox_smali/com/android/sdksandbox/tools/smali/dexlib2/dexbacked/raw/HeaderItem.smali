.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;
.super Ljava/lang/Object;
.source "HeaderItem.java"


# static fields
.field private static final MAGIC_VALUE:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    .line 47
    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->MAGIC_VALUE:[B

    return-void

    :array_a
    .array-data 1
        0x64t
        0x65t
        0x78t
        0xat
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static getEndian([BI)I
    .registers 3

    .line 320
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;-><init>([B)V

    add-int/lit8 p1, p1, 0x28

    .line 321
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readInt(I)I

    move-result p0

    return p0
.end method

.method public static getVersion([BI)I
    .registers 3

    .line 300
    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->verifyMagic([BI)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, -0x1

    return p0

    .line 304
    :cond_8
    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getVersionUnchecked([BI)I

    move-result p0

    return p0
.end method

.method private static getVersionUnchecked([BI)I
    .registers 4

    add-int/lit8 v0, p1, 0x4

    .line 308
    aget-byte v0, p0, v0

    add-int/lit8 v0, v0, -0x30

    mul-int/lit8 v0, v0, 0x64

    add-int/lit8 v1, p1, 0x5

    .line 309
    aget-byte v1, p0, v1

    add-int/lit8 v1, v1, -0x30

    mul-int/lit8 v1, v1, 0xa

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x6

    .line 310
    aget-byte p0, p0, p1

    add-int/lit8 p0, p0, -0x30

    add-int/2addr v0, p0

    return v0
.end method

.method public static isSupportedDexVersion(I)Z
    .registers 2

    .line 316
    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/VersionMap;->mapDexVersionToApi(I)I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public static verifyMagic([BI)Z
    .registers 6

    .line 270
    array-length v0, p0

    sub-int/2addr v0, p1

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-ge v0, v1, :cond_8

    return v2

    :cond_8
    move v0, v2

    :goto_9
    const/4 v1, 0x4

    if-ge v0, v1, :cond_1a

    add-int v1, p1, v0

    .line 275
    aget-byte v1, p0, v1

    sget-object v3, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->MAGIC_VALUE:[B

    aget-byte v3, v3, v0

    if-eq v1, v3, :cond_17

    return v2

    :cond_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_1a
    :goto_1a
    const/4 v0, 0x7

    if-ge v1, v0, :cond_2e

    add-int v0, p1, v1

    .line 280
    aget-byte v0, p0, v0

    const/16 v3, 0x30

    if-lt v0, v3, :cond_2d

    const/16 v3, 0x39

    if-le v0, v3, :cond_2a

    goto :goto_2d

    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_2d
    :goto_2d
    return v2

    :cond_2e
    add-int/2addr p1, v0

    .line 285
    aget-byte p0, p0, p1

    sget-object p1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->MAGIC_VALUE:[B

    aget-byte p1, p1, v0

    if-eq p0, p1, :cond_38

    return v2

    :cond_38
    const/4 p0, 0x1

    return p0
.end method
