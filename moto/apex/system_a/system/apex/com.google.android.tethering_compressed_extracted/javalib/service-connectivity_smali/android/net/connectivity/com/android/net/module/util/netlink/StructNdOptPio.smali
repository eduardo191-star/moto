.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;
.source "StructNdOptPio.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "StructNdOptPio"


# instance fields
.field public final flags:B

.field public final preferred:J

.field public final prefix:Landroid/net/IpPrefix;

.field public final valid:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(BJJLandroid/net/IpPrefix;)V
    .registers 9

    const/4 v0, 0x3

    const/4 v1, 0x4

    .line 67
    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;-><init>(BI)V

    .line 68
    const-string v0, "prefix must not be null"

    invoke-static {p6, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p6

    check-cast v0, Landroid/net/IpPrefix;

    iput-object p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;->prefix:Landroid/net/IpPrefix;

    .line 69
    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;->flags:B

    .line 70
    iput-wide p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;->preferred:J

    .line 71
    iput-wide p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;->valid:J

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;
    .registers 12

    .line 82
    const-string v0, "Invalid length "

    const-string v1, "Invalid type "

    const/4 v2, 0x0

    if-eqz p0, :cond_70

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    const/16 v4, 0x20

    if-ge v3, v4, :cond_10

    goto :goto_70

    .line 84
    :cond_10
    :try_start_10
    const-class v3, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;

    invoke-static {v3, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;

    .line 85
    iget-byte v3, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->type:B

    const/4 v4, 0x3

    if-ne v3, v4, :cond_49

    .line 88
    iget-byte v1, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->length:B

    const/4 v3, 0x4

    if-ne v1, v3, :cond_35

    .line 91
    new-instance v4, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;

    iget-byte v5, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->flags:B

    iget-wide v6, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->preferredLifetime:J

    iget-wide v8, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->validLifetime:J

    .line 92
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->getIpPrefix()Landroid/net/IpPrefix;

    move-result-object v10

    invoke-direct/range {v4 .. v10}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;-><init>(BJJLandroid/net/IpPrefix;)V

    return-object v4

    :catch_32
    move-exception v0

    move-object p0, v0

    goto :goto_5d

    .line 89
    :cond_35
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte p0, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->length:B

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 86
    :cond_49
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte p0, p0, Landroid/net/connectivity/com/android/net/module/util/structs/PrefixInformationOption;->type:B

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_5d} :catch_32
    .catch Ljava/nio/BufferUnderflowException; {:try_start_10 .. :try_end_5d} :catch_32

    .line 97
    :goto_5d
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Invalid PIO option: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_70
    :goto_70
    return-object v2
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 5

    .line 117
    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;->flags:B

    .line 118
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->toHexString(B)Ljava/lang/String;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;->preferred:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-wide v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;->valid:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdOptPio;->prefix:Landroid/net/IpPrefix;

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 117
    const-string v0, "NdOptPio(flags:%s, preferred lft:%s, valid lft:%s, prefix:%s)"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
