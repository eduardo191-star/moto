.class public Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "DscpPolicyValue.java"


# static fields
.field private static final EMPTY_ADDRESS_FIELD:[B

.field public static final NONE:Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field public final dscp:B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x7
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final dst46:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x10
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final dstPortEnd:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x5
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final dstPortStart:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final ifIndex:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final match_dst_ip:Z
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x9
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Bool:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final match_proto:Z
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0xb
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Bool:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final match_src_ip:Z
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x8
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Bool:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final match_src_port:Z
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0xa
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Bool:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final proto:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x6
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final src46:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x10
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final srcPort:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->UBE16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 32
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->TAG:Ljava/lang/String;

    .line 102
    const-string v0, "::"

    .line 103
    invoke-static {v0}, Ljava/net/InetAddress;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->EMPTY_ADDRESS_FIELD:[B

    .line 133
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v7, -0x1

    invoke-direct/range {v1 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;-><init>(Ljava/net/InetAddress;Ljava/net/InetAddress;IIIISB)V

    sput-object v1, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->NONE:Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;

    return-void
.end method

.method private constructor <init>(Ljava/net/InetAddress;Ljava/net/InetAddress;IIIISB)V
    .registers 11

    .line 107
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 108
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->toAddressField(Ljava/net/InetAddress;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->src46:[B

    .line 109
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->toAddressField(Ljava/net/InetAddress;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->dst46:[B

    .line 110
    iput p3, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->ifIndex:I

    const/4 p3, 0x0

    const/4 v0, -0x1

    if-eq p4, v0, :cond_17

    move v1, p4

    goto :goto_18

    :cond_17
    move v1, p3

    .line 114
    :goto_18
    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->srcPort:I

    if-eq p5, v0, :cond_1d

    goto :goto_1e

    :cond_1d
    move p5, p3

    .line 115
    :goto_1e
    iput p5, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->dstPortStart:I

    if-eq p6, v0, :cond_23

    goto :goto_26

    :cond_23
    const p6, 0xffff

    .line 116
    :goto_26
    iput p6, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->dstPortEnd:I

    if-eq p7, v0, :cond_2c

    move p5, p7

    goto :goto_2d

    :cond_2c
    move p5, p3

    .line 117
    :goto_2d
    iput-short p5, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->proto:S

    .line 119
    iput-byte p8, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->dscp:B

    const/4 p5, 0x1

    if-eqz p1, :cond_36

    move p1, p5

    goto :goto_37

    :cond_36
    move p1, p3

    .line 120
    :goto_37
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->match_src_ip:Z

    if-eqz p2, :cond_3d

    move p1, p5

    goto :goto_3e

    :cond_3d
    move p1, p3

    .line 121
    :goto_3e
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->match_dst_ip:Z

    if-eq p4, v0, :cond_44

    move p1, p5

    goto :goto_45

    :cond_44
    move p1, p3

    .line 122
    :goto_45
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->match_src_port:Z

    if-eq p7, v0, :cond_4a

    move p3, p5

    .line 123
    :cond_4a
    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->match_proto:Z

    return-void
.end method

.method public constructor <init>(Ljava/net/InetAddress;Ljava/net/InetAddress;IILandroid/util/Range;SB)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/InetAddress;",
            "Ljava/net/InetAddress;",
            "II",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;SB)V"
        }
    .end annotation

    const/4 v0, -0x1

    if-eqz p5, :cond_f

    .line 129
    invoke-virtual/range {p5 .. p5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move v7, v1

    goto :goto_10

    :cond_f
    move v7, v0

    :goto_10
    if-eqz p5, :cond_1c

    .line 130
    invoke-virtual/range {p5 .. p5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_1c
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move/from16 v9, p6

    move/from16 v10, p7

    move v8, v0

    .line 129
    invoke-direct/range {v2 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;-><init>(Ljava/net/InetAddress;Ljava/net/InetAddress;IIIISB)V

    return-void
.end method

.method private ipEmpty([B)Z
    .registers 4

    const/4 p0, 0x0

    move v0, p0

    .line 71
    :goto_2
    array-length v1, p1

    if-ge v0, v1, :cond_d

    .line 72
    aget-byte v1, p1, v0

    if-eqz v1, :cond_a

    return p0

    :cond_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_d
    const/4 p0, 0x1

    return p0
.end method

.method private toAddressField(Ljava/net/InetAddress;)[B
    .registers 3

    if-nez p1, :cond_5

    .line 94
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->EMPTY_ADDRESS_FIELD:[B

    return-object p0

    .line 95
    :cond_5
    instance-of v0, p1, Ljava/net/Inet4Address;

    if-eqz v0, :cond_e

    .line 96
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->toIpv4MappedAddressBytes(Ljava/net/InetAddress;)[B

    move-result-object p0

    return-object p0

    .line 98
    :cond_e
    invoke-virtual {p1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p0

    return-object p0
.end method

.method private toIpv4MappedAddressBytes(Ljava/net/InetAddress;)[B
    .registers 4

    const/16 p0, 0x10

    .line 79
    new-array p0, p0, [B

    if-eqz p1, :cond_2f

    .line 81
    invoke-virtual {p1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p1

    const/16 v0, 0xa

    const/4 v1, -0x1

    .line 82
    aput-byte v1, p0, v0

    const/16 v0, 0xb

    .line 83
    aput-byte v1, p0, v0

    const/4 v0, 0x0

    .line 84
    aget-byte v0, p1, v0

    const/16 v1, 0xc

    aput-byte v0, p0, v1

    const/4 v0, 0x1

    .line 85
    aget-byte v0, p1, v0

    const/16 v1, 0xd

    aput-byte v0, p0, v1

    const/4 v0, 0x2

    .line 86
    aget-byte v0, p1, v0

    const/16 v1, 0xe

    aput-byte v0, p0, v1

    const/4 v0, 0x3

    .line 87
    aget-byte p1, p1, v0

    const/16 v0, 0xf

    aput-byte p1, p0, v0

    :cond_2f
    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 13

    .line 140
    const-string v1, "empty"

    .line 145
    :try_start_2
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->src46:[B

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_c} :catch_e

    move-object v4, v0

    goto :goto_17

    :catch_e
    move-exception v0

    .line 147
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->TAG:Ljava/lang/String;

    const-string v3, "Invalid SRC IP address"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v4, v1

    .line 151
    :goto_17
    :try_start_17
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->src46:[B

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1
    :try_end_21
    .catch Ljava/net/UnknownHostException; {:try_start_17 .. :try_end_21} :catch_23

    :goto_21
    move-object v5, v1

    goto :goto_2c

    :catch_23
    move-exception v0

    .line 153
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->TAG:Ljava/lang/String;

    const-string v3, "Invalid DST IP address"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_21

    .line 157
    :goto_2c
    :try_start_2c
    const-string v0, "src46: %s, dst46: %s, ifIndex: %d, srcPort: %d, dstPortStart: %d, dstPortEnd: %d, protocol: %d, dscp %s"

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->ifIndex:I

    .line 160
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->srcPort:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->dstPortStart:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->dstPortEnd:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-short v1, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->proto:S

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v10

    iget-byte p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->dscp:B

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    filled-new-array/range {v4 .. v11}, [Ljava/lang/Object;

    move-result-object p0

    .line 157
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_5a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2c .. :try_end_5a} :catch_5b

    return-object p0

    :catch_5b
    move-exception v0

    move-object p0, v0

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "String format error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
