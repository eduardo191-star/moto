.class public final Lcom/android/org/conscrypt/Hex;
.super Ljava/lang/Object;
.source "Hex.java"


# static fields
.field private static final blacklist DIGITS:[C


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 28
    const/16 v0, 0x10

    new-array v0, v0, [C

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/org/conscrypt/Hex;->DIGITS:[C

    return-void

    :array_a
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist decodeHex(Ljava/lang/String;)[B
    .registers 9
    .param p0, "encoded"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_37

    .line 48
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 49
    .local v0, "resultLengthBytes":I
    new-array v1, v0, [B

    .line 51
    .local v1, "result":[B
    const/4 v2, 0x0

    .line 52
    .local v2, "resultOffset":I
    const/4 v3, 0x0

    .line 53
    .local v3, "i":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    .local v4, "len":I
    :goto_16
    if-ge v3, v4, :cond_36

    .line 54
    add-int/lit8 v5, v2, 0x1

    .line 55
    .end local v2    # "resultOffset":I
    .local v5, "resultOffset":I
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lcom/android/org/conscrypt/Hex;->toDigit(C)I

    move-result v6

    shl-int/lit8 v6, v6, 0x4

    add-int/lit8 v7, v3, 0x1

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Lcom/android/org/conscrypt/Hex;->toDigit(C)I

    move-result v7

    or-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v1, v2

    .line 53
    add-int/lit8 v3, v3, 0x2

    move v2, v5

    goto :goto_16

    .line 58
    .end local v4    # "len":I
    .end local v5    # "resultOffset":I
    .restart local v2    # "resultOffset":I
    :cond_36
    return-object v1

    .line 45
    .end local v0    # "resultLengthBytes":I
    .end local v1    # "result":[B
    .end local v2    # "resultOffset":I
    .end local v3    # "i":I
    :cond_37
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid input length: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist intToHexString(II)Ljava/lang/String;
    .registers 7
    .param p0, "i"    # I
    .param p1, "minWidth"    # I

    .line 32
    const/16 v0, 0x8

    .line 33
    .local v0, "bufLen":I
    new-array v1, v0, [C

    .line 34
    .local v1, "buf":[C
    move v2, v0

    .line 37
    .local v2, "cursor":I
    :cond_5
    add-int/lit8 v2, v2, -0x1

    sget-object v3, Lcom/android/org/conscrypt/Hex;->DIGITS:[C

    and-int/lit8 v4, p0, 0xf

    aget-char v3, v3, v4

    aput-char v3, v1, v2

    .line 38
    ushr-int/lit8 v3, p0, 0x4

    move p0, v3

    if-nez v3, :cond_5

    sub-int v3, v0, v2

    if-lt v3, p1, :cond_5

    .line 40
    new-instance v3, Ljava/lang/String;

    sub-int v4, v0, v2

    invoke-direct {v3, v1, v2, v4}, Ljava/lang/String;-><init>([CII)V

    return-object v3
.end method

.method private static blacklist toDigit(C)I
    .registers 4
    .param p0, "pseudoCodePoint"    # C
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 62
    const/16 v0, 0x30

    if-gt v0, p0, :cond_b

    const/16 v0, 0x39

    if-gt p0, v0, :cond_b

    .line 63
    add-int/lit8 v0, p0, -0x30

    return v0

    .line 64
    :cond_b
    const/16 v0, 0x61

    if-gt v0, p0, :cond_18

    const/16 v0, 0x66

    if-gt p0, v0, :cond_18

    .line 65
    add-int/lit8 v0, p0, -0x61

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 66
    :cond_18
    const/16 v0, 0x41

    if-gt v0, p0, :cond_25

    const/16 v0, 0x46

    if-gt p0, v0, :cond_25

    .line 67
    add-int/lit8 v0, p0, -0x41

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 69
    :cond_25
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal char: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
