.class abstract Lcom/android/server/deviceconfig/internal/protobuf/Utf8;
.super Ljava/lang/Object;
.source "Utf8.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;,
        Lcom/android/server/deviceconfig/internal/protobuf/Utf8$UnsafeProcessor;,
        Lcom/android/server/deviceconfig/internal/protobuf/Utf8$SafeProcessor;,
        Lcom/android/server/deviceconfig/internal/protobuf/Utf8$DecodeUtil;
    }
.end annotation


# static fields
.field private static final processor:Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 62
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$UnsafeProcessor;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/Android;->isOnAndroidDevice()Z

    move-result v0

    if-nez v0, :cond_12

    .line 63
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$UnsafeProcessor;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$UnsafeProcessor;-><init>()V

    goto :goto_17

    .line 64
    :cond_12
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$SafeProcessor;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$SafeProcessor;-><init>()V

    :goto_17
    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->processor:Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;

    return-void
.end method

.method static synthetic access$000(II)I
    .registers 2

    .line 54
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(III)I
    .registers 3

    .line 54
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$1100([BII)I
    .registers 3

    .line 54
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor([BII)I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(I)I
    .registers 1

    .line 54
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(I)I

    move-result p0

    return p0
.end method

.method static decodeUtf8([BII)Ljava/lang/String;
    .registers 4

    .line 318
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->processor:Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;

    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static incompleteStateFor(I)I
    .registers 2

    .line 0
    const/16 v0, -0xc

    if-le p0, v0, :cond_5

    const/4 p0, -0x1

    :cond_5
    return p0
.end method

.method private static incompleteStateFor(II)I
    .registers 3

    .line 0
    const/16 v0, -0xc

    if-gt p0, v0, :cond_d

    const/16 v0, -0x41

    if-le p1, v0, :cond_9

    goto :goto_d

    :cond_9
    shl-int/lit8 p1, p1, 0x8

    xor-int/2addr p0, p1

    return p0

    :cond_d
    :goto_d
    const/4 p0, -0x1

    return p0
.end method

.method private static incompleteStateFor(III)I
    .registers 4

    .line 0
    const/16 v0, -0xc

    if-gt p0, v0, :cond_12

    const/16 v0, -0x41

    if-gt p1, v0, :cond_12

    if-le p2, v0, :cond_b

    goto :goto_12

    :cond_b
    shl-int/lit8 p1, p1, 0x8

    xor-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x10

    xor-int/2addr p0, p1

    return p0

    :cond_12
    :goto_12
    const/4 p0, -0x1

    return p0
.end method

.method private static incompleteStateFor([BII)I
    .registers 6

    add-int/lit8 v0, p1, -0x1

    .line 172
    aget-byte v0, p0, v0

    sub-int/2addr p2, p1

    if-eqz p2, :cond_24

    const/4 v1, 0x1

    if-eq p2, v1, :cond_1d

    const/4 v2, 0x2

    if-ne p2, v2, :cond_17

    .line 179
    aget-byte p2, p0, p1

    add-int/2addr p1, v1

    aget-byte p0, p0, p1

    invoke-static {v0, p2, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(III)I

    move-result p0

    return p0

    .line 181
    :cond_17
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 177
    :cond_1d
    aget-byte p0, p0, p1

    invoke-static {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(II)I

    move-result p0

    return p0

    .line 175
    :cond_24
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(I)I

    move-result p0

    return p0
.end method

.method static isValidUtf8([B)Z
    .registers 4

    .line 125
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->processor:Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;

    const/4 v1, 0x0

    array-length v2, p0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;->isValidUtf8([BII)Z

    move-result p0

    return p0
.end method

.method static isValidUtf8([BII)Z
    .registers 4

    .line 137
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->processor:Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;

    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;->isValidUtf8([BII)Z

    move-result p0

    return p0
.end method
