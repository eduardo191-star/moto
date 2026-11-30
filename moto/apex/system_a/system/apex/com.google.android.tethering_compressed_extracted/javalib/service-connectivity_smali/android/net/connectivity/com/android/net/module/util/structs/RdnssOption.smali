.class public Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "RdnssOption.java"


# instance fields
.field public final length:B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final lifetime:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final reserved:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final type:B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(BBSJ)V
    .registers 6

    .line 57
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 58
    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;->type:B

    .line 59
    iput-byte p2, p0, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;->length:B

    .line 60
    iput-short p3, p0, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;->reserved:S

    .line 61
    iput-wide p4, p0, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;->lifetime:J

    return-void
.end method

.method public static varargs build(J[Ljava/lang/String;)Ljava/nio/ByteBuffer;
    .registers 6

    .line 86
    array-length v0, p2

    new-array v0, v0, [Ljava/net/Inet6Address;

    const/4 v1, 0x0

    .line 87
    :goto_4
    array-length v2, p2

    if-ge v1, v2, :cond_14

    .line 88
    aget-object v2, p2, v1

    invoke-static {v2}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    check-cast v2, Ljava/net/Inet6Address;

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 90
    :cond_14
    invoke-static {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;->build(J[Ljava/net/Inet6Address;)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static varargs build(J[Ljava/net/Inet6Address;)Ljava/nio/ByteBuffer;
    .registers 10

    .line 68
    array-length v0, p2

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    int-to-byte v3, v0

    .line 69
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;

    const/16 v2, 0x19

    const/4 v4, 0x0

    move-wide v5, p0

    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;-><init>(BBSJ)V

    mul-int/lit8 v3, v3, 0x8

    .line 71
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 72
    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 73
    array-length p1, p2

    const/4 v0, 0x0

    :goto_1a
    if-ge v0, p1, :cond_28

    aget-object v1, p2, v0

    .line 74
    invoke-virtual {v1}, Ljava/net/Inet6Address;->getAddress()[B

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 76
    :cond_28
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-object p0
.end method
