.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;
.source "StructNdOptPref64.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "StructNdOptPref64"


# instance fields
.field public final lifetime:I

.field public final prefix:Landroid/net/IpPrefix;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(Ljava/nio/ByteBuffer;)V
    .registers 6

    .line 113
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;-><init>(BI)V

    .line 114
    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->type:B

    const/16 v1, 0x26

    if-ne v0, v1, :cond_55

    .line 115
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->length:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4c

    .line 117
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const v1, 0xfff8

    and-int/2addr v1, v0

    .line 118
    iput v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;->lifetime:I

    const/16 v1, 0x10

    .line 120
    new-array v1, v1, [B

    const/4 v2, 0x0

    const/16 v3, 0xc

    .line 121
    invoke-virtual {p1, v1, v2, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 124
    :try_start_32
    invoke-static {v1}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p1
    :try_end_36
    .catch Ljava/net/UnknownHostException; {:try_start_32 .. :try_end_36} :catch_44

    .line 128
    new-instance v1, Landroid/net/IpPrefix;

    and-int/lit8 v0, v0, 0x7

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;->plcToPrefixLength(I)I

    move-result v0

    invoke-direct {v1, p1, v0}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;->prefix:Landroid/net/IpPrefix;

    return-void

    .line 126
    :catch_44
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "16-byte array not valid InetAddress?"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0

    .line 115
    :cond_4c
    const-string p1, "Invalid length "

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->length:I

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/IpSecService$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    throw p0

    .line 114
    :cond_55
    const-string p1, "Invalid type "

    iget-byte p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->type:B

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/IpSecService$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;
    .registers 5

    .line 140
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x10

    const/4 v2, 0x0

    if-ge v0, v1, :cond_a

    return-object v2

    .line 142
    :cond_a
    :try_start_a
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;-><init>(Ljava/nio/ByteBuffer;)V
    :try_end_f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_f} :catch_10

    return-object v0

    :catch_10
    move-exception p0

    .line 147
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Invalid PREF64 option: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method static plcToPrefixLength(I)I
    .registers 2

    if-eqz p0, :cond_27

    const/4 v0, 0x1

    if-eq p0, v0, :cond_24

    const/4 v0, 0x2

    if-eq p0, v0, :cond_21

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1e

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1b

    const/4 v0, 0x5

    if-ne p0, v0, :cond_14

    const/16 p0, 0x20

    return p0

    .line 71
    :cond_14
    const-string v0, "Invalid prefix length code "

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_1b
    const/16 p0, 0x28

    return p0

    :cond_1e
    const/16 p0, 0x30

    return p0

    :cond_21
    const/16 p0, 0x38

    return p0

    :cond_24
    const/16 p0, 0x40

    return p0

    :cond_27
    const/16 p0, 0x60

    return p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    .line 169
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;->prefix:Landroid/net/IpPrefix;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPref64;->lifetime:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "NdOptPref64(%s, %d)"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
