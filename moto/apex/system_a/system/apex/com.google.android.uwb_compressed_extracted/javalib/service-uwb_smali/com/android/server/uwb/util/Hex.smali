.class public abstract Lcom/android/server/uwb/util/Hex;
.super Ljava/lang/Object;
.source "Hex.java"


# static fields
.field static final LOWER:[C

.field static final RADIX:I = 0x10

.field static final UPPER:[C


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x10

    .line 37
    new-array v1, v0, [C

    fill-array-data v1, :array_12

    sput-object v1, Lcom/android/server/uwb/util/Hex;->UPPER:[C

    .line 43
    new-array v0, v0, [C

    fill-array-data v0, :array_26

    sput-object v0, Lcom/android/server/uwb/util/Hex;->LOWER:[C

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

.method private static doEncode([B[C)Ljava/lang/String;
    .registers 7

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 97
    array-length v1, p0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_21

    aget-byte v3, p0, v2

    and-int/lit16 v4, v3, 0xf0

    shr-int/lit8 v4, v4, 0x4

    .line 98
    aget-char v4, p1, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    aget-char v3, p1, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 100
    :cond_21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encode([B)Ljava/lang/String;
    .registers 2

    .line 52
    sget-object v0, Lcom/android/server/uwb/util/Hex;->LOWER:[C

    invoke-static {p0, v0}, Lcom/android/server/uwb/util/Hex;->doEncode([B[C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
