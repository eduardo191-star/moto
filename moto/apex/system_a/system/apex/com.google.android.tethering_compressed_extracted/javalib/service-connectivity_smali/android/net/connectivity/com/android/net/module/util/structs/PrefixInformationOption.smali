.class public Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;
.super Landroid/net/connectivity/com/android/net/module/util/LegacyStruct;
.source "PrefixInformationOption.java"


# instance fields
.field public final flags:B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final length:B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field private final mIpPrefix:Landroid/net/IpPrefix;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;
    .end annotation
.end field

.field public final preferredLifetime:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x5
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final prefix:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x10
        order = 0x7
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final prefixLen:B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final reserved:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x6
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final type:B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final validLifetime:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(BBBBJJI[B)V
    .registers 11

    .line 85
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/LegacyStruct;-><init>()V

    .line 86
    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->type:B

    .line 87
    iput-byte p2, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->length:B

    .line 88
    iput-byte p3, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->prefixLen:B

    .line 89
    iput-byte p4, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->flags:B

    .line 90
    iput-wide p5, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->validLifetime:J

    .line 91
    iput-wide p7, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->preferredLifetime:J

    .line 92
    iput p9, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->reserved:I

    .line 93
    iput-object p10, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->prefix:[B

    .line 96
    :try_start_13
    invoke-static {p10}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p1

    check-cast p1, Ljava/net/Inet6Address;

    .line 97
    new-instance p2, Landroid/net/IpPrefix;

    invoke-direct {p2, p1, p3}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->mIpPrefix:Landroid/net/IpPrefix;
    :try_end_20
    .catch Ljava/net/UnknownHostException; {:try_start_13 .. :try_end_20} :catch_21
    .catch Ljava/lang/ClassCastException; {:try_start_13 .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception p0

    .line 102
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static build(Landroid/net/IpPrefix;BJJ)Ljava/nio/ByteBuffer;
    .registers 17

    .line 118
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;

    .line 120
    invoke-virtual {p0}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v1

    int-to-byte v3, v1

    const/4 v9, 0x0

    .line 121
    invoke-virtual {p0}, Landroid/net/IpPrefix;->getRawAddress()[B

    move-result-object v10

    const/4 v1, 0x3

    const/4 v2, 0x4

    move v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v10}, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;-><init>(BBBBJJI[B)V

    .line 122
    sget-object p0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/LegacyStruct;->writeToBytes(Ljava/nio/ByteOrder;)[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getIpPrefix()Landroid/net/IpPrefix;
    .registers 1

    .line 110
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->mIpPrefix:Landroid/net/IpPrefix;

    return-object p0
.end method
