.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;
.super Ljava/lang/Object;
.source "CdexHeaderItem.java"


# static fields
.field private static final MAGIC_VALUE:[B

.field private static final SUPPORTED_CDEX_VERSIONS:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    .line 40
    new-array v0, v0, [B

    fill-array-data v0, :array_12

    sput-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->MAGIC_VALUE:[B

    const/4 v0, 0x1

    .line 41
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->SUPPORTED_CDEX_VERSIONS:[I

    return-void

    nop

    :array_12
    .array-data 1
        0x63t
        0x64t
        0x65t
        0x78t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static getVersion([BI)I
    .registers 3

    .line 86
    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->verifyMagic([BI)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, -0x1

    return p0

    .line 90
    :cond_8
    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->getVersionUnchecked([BI)I

    move-result p0

    return p0
.end method

.method private static getVersionUnchecked([BI)I
    .registers 4

    add-int/lit8 v0, p1, 0x4

    .line 94
    aget-byte v0, p0, v0

    add-int/lit8 v0, v0, -0x30

    mul-int/lit8 v0, v0, 0x64

    add-int/lit8 v1, p1, 0x5

    .line 95
    aget-byte v1, p0, v1

    add-int/lit8 v1, v1, -0x30

    mul-int/lit8 v1, v1, 0xa

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x6

    .line 96
    aget-byte p0, p0, p1

    add-int/lit8 p0, p0, -0x30

    add-int/2addr v0, p0

    return v0
.end method

.method public static isSupportedCdexVersion(I)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 102
    :goto_2
    sget-object v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->SUPPORTED_CDEX_VERSIONS:[I

    array-length v3, v2

    if-ge v1, v3, :cond_10

    .line 103
    aget v2, v2, v1

    if-ne v2, p0, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_10
    return v0
.end method

.method public static verifyMagic([BI)Z
    .registers 6

    .line 56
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

    .line 61
    aget-byte v1, p0, v1

    sget-object v3, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->MAGIC_VALUE:[B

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

    .line 66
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

    .line 71
    aget-byte p0, p0, p1

    sget-object p1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->MAGIC_VALUE:[B

    aget-byte p1, p1, v0

    if-eq p0, p1, :cond_38

    return v2

    :cond_38
    const/4 p0, 0x1

    return p0
.end method
