.class public abstract Lcom/android/wifi/x/com/android/internal/util/HexDump;
.super Ljava/lang/Object;
.source "HexDump.java"


# static fields
.field private static final HEX_DIGITS:[C

.field private static final HEX_LOWER_CASE_DIGITS:[C


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x10

    .line 25
    new-array v1, v0, [C

    fill-array-data v1, :array_12

    sput-object v1, Lcom/android/wifi/x/com/android/internal/util/HexDump;->HEX_DIGITS:[C

    .line 26
    new-array v0, v0, [C

    fill-array-data v0, :array_26

    sput-object v0, Lcom/android/wifi/x/com/android/internal/util/HexDump;->HEX_LOWER_CASE_DIGITS:[C

    return-void

    nop

    :array_12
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
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data

    :array_26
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

.method public static dumpHexString([B)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 29
    const-string p0, "(null)"

    return-object p0

    :cond_5
    const/4 v0, 0x0

    .line 30
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->dumpHexString([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static dumpHexString([BII)Ljava/lang/String;
    .registers 16

    if-nez p0, :cond_5

    .line 35
    const-string p0, "(null)"

    return-object p0

    .line 36
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x10

    .line 38
    new-array v3, v2, [B

    .line 42
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    move v5, p1

    move v6, v4

    :goto_1a
    add-int v7, p1, p2

    .line 44
    const-string v8, "."

    const/16 v9, 0x7e

    const/16 v10, 0x20

    const-string v11, " "

    const/4 v12, 0x1

    if-ge v5, v7, :cond_6e

    if-ne v6, v2, :cond_4f

    .line 48
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v6, v4

    :goto_2d
    if-ge v6, v2, :cond_44

    .line 52
    aget-byte v7, v3, v6

    if-le v7, v10, :cond_3e

    if-ge v7, v9, :cond_3e

    .line 54
    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v3, v6, v12}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_41

    .line 58
    :cond_3e
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_41
    add-int/lit8 v6, v6, 0x1

    goto :goto_2d

    .line 62
    :cond_44
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    invoke-static {v5}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v6, v4

    .line 67
    :cond_4f
    aget-byte v7, p0, v5

    .line 68
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    sget-object v8, Lcom/android/wifi/x/com/android/internal/util/HexDump;->HEX_DIGITS:[C

    ushr-int/lit8 v9, v7, 0x4

    and-int/lit8 v9, v9, 0xf

    aget-char v9, v8, v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v9, v7, 0xf

    .line 70
    aget-char v8, v8, v9

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v6, 0x1

    .line 72
    aput-byte v7, v3, v6

    add-int/lit8 v5, v5, 0x1

    move v6, v8

    goto :goto_1a

    :cond_6e
    if-eq v6, v2, :cond_95

    rsub-int/lit8 p0, v6, 0x10

    mul-int/lit8 p0, p0, 0x3

    add-int/2addr p0, v12

    move p1, v4

    :goto_76
    if-ge p1, p0, :cond_7e

    .line 81
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_76

    :cond_7e
    :goto_7e
    if-ge v4, v6, :cond_95

    .line 86
    aget-byte p0, v3, v4

    if-le p0, v10, :cond_8f

    if-ge p0, v9, :cond_8f

    .line 88
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v3, v4, v12}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_92

    .line 92
    :cond_8f
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_92
    add-int/lit8 v4, v4, 0x1

    goto :goto_7e

    .line 97
    :cond_95
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray(B)[B
    .registers 3

    const/4 v0, 0x1

    .line 148
    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte p0, v0, v1

    return-object v0
.end method

.method public static toByteArray(I)[B
    .registers 4

    const/4 v0, 0x4

    .line 154
    new-array v0, v0, [B

    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x3

    .line 156
    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x2

    .line 157
    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    .line 158
    aput-byte v1, v0, v2

    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v1, 0x0

    .line 159
    aput-byte p0, v0, v1

    return-object v0
.end method

.method public static toHexString(B)Ljava/lang/String;
    .registers 1

    .line 102
    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->toByteArray(B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString(I)Ljava/lang/String;
    .registers 1

    .line 142
    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->toByteArray(I)[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString([B)Ljava/lang/String;
    .registers 4

    .line 108
    array-length v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->toHexString([BIIZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString([BIIZ)Ljava/lang/String;
    .registers 10

    if-eqz p3, :cond_5

    .line 125
    sget-object p3, Lcom/android/wifi/x/com/android/internal/util/HexDump;->HEX_DIGITS:[C

    goto :goto_7

    :cond_5
    sget-object p3, Lcom/android/wifi/x/com/android/internal/util/HexDump;->HEX_LOWER_CASE_DIGITS:[C

    :goto_7
    mul-int/lit8 v0, p2, 0x2

    .line 126
    new-array v0, v0, [C

    const/4 v1, 0x0

    move v2, p1

    :goto_d
    add-int v3, p1, p2

    if-ge v2, v3, :cond_28

    .line 131
    aget-byte v3, p0, v2

    add-int/lit8 v4, v1, 0x1

    ushr-int/lit8 v5, v3, 0x4

    and-int/lit8 v5, v5, 0xf

    .line 132
    aget-char v5, p3, v5

    aput-char v5, v0, v1

    add-int/lit8 v1, v1, 0x2

    and-int/lit8 v3, v3, 0xf

    .line 133
    aget-char v3, p3, v3

    aput-char v3, v0, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 136
    :cond_28
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method
