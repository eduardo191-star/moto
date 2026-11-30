.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;
.source "StructNdOptRdnss.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "StructNdOptRdnss"


# instance fields
.field public final header:Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;

.field public final servers:[Ljava/net/Inet6Address;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>([Ljava/net/Inet6Address;J)V
    .registers 11

    .line 62
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x19

    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;-><init>(BI)V

    .line 65
    array-length v0, p1

    if-eqz v0, :cond_27

    .line 69
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;

    array-length v0, p1

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    int-to-byte v3, v0

    const/4 v4, 0x0

    const/16 v2, 0x19

    move-wide v5, p2

    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;-><init>(BBSJ)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;->header:Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;

    .line 71
    invoke-virtual {p1}, [Ljava/net/Inet6Address;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/net/Inet6Address;

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;->servers:[Ljava/net/Inet6Address;

    return-void

    .line 66
    :cond_27
    const-string p0, "DNS server address array must not be empty"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;
    .registers 7

    .line 82
    const-string v0, "Invalid length "

    const-string v1, "Invalid type "

    const/4 v2, 0x0

    if-eqz p0, :cond_88

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    const/16 v4, 0x18

    if-ge v3, v4, :cond_11

    goto/16 :goto_88

    .line 84
    :cond_11
    :try_start_11
    const-class v3, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;

    invoke-static {v3, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;

    .line 85
    iget-byte v4, v3, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;->type:B

    const/16 v5, 0x19

    if-ne v4, v5, :cond_61

    .line 88
    iget-byte v1, v3, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;->length:B

    const/4 v4, 0x3

    if-lt v1, v4, :cond_4d

    rem-int/lit8 v4, v1, 0x2

    if-eqz v4, :cond_4d

    add-int/lit8 v1, v1, -0x1

    .line 92
    div-int/lit8 v1, v1, 0x2

    .line 93
    new-array v0, v1, [Ljava/net/Inet6Address;

    const/4 v4, 0x0

    :goto_2f
    if-ge v4, v1, :cond_45

    const/16 v5, 0x10

    .line 95
    new-array v5, v5, [B

    .line 96
    invoke-virtual {p0, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 97
    invoke-static {v5}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v5

    check-cast v5, Ljava/net/Inet6Address;

    aput-object v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2f

    :catch_43
    move-exception p0

    goto :goto_75

    .line 99
    :cond_45
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;

    iget-wide v3, v3, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;->lifetime:J

    invoke-direct {p0, v0, v3, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;-><init>([Ljava/net/Inet6Address;J)V

    return-object p0

    .line 89
    :cond_4d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v0, v3, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;->length:B

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 86
    :cond_61
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, v3, Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;->type:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_75
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11 .. :try_end_75} :catch_43
    .catch Ljava/nio/BufferUnderflowException; {:try_start_11 .. :try_end_75} :catch_43
    .catch Ljava/net/UnknownHostException; {:try_start_11 .. :try_end_75} :catch_43

    .line 104
    :goto_75
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Invalid RDNSS option: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_88
    :goto_88
    return-object v2
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 5

    .line 128
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "["

    const-string v2, "]"

    const-string v3, ","

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    .line 129
    :goto_c
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;->servers:[Ljava/net/Inet6Address;

    array-length v3, v2

    if-ge v1, v3, :cond_1d

    .line 130
    aget-object v2, v2, v1

    invoke-virtual {v2}, Ljava/net/Inet6Address;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 132
    :cond_1d
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptRdnss;->header:Landroid/net/connectivity/com/android/net/module/util/structs/RdnssOption;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "NdOptRdnss(%s,servers:%s)"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
