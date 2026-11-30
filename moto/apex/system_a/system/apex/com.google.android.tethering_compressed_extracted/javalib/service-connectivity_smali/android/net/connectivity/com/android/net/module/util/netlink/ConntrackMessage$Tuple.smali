.class public Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;
.super Ljava/lang/Object;
.source "ConntrackMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Tuple"
.end annotation


# instance fields
.field public final dstIp:Ljava/net/Inet4Address;

.field public final dstPort:S

.field public final protoNum:B

.field public final srcIp:Ljava/net/Inet4Address;

.field public final srcPort:S


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleIpv4;Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;)V
    .registers 4

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleIpv4;->src:Ljava/net/Inet4Address;

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->srcIp:Ljava/net/Inet4Address;

    .line 115
    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleIpv4;->dst:Ljava/net/Inet4Address;

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->dstIp:Ljava/net/Inet4Address;

    .line 116
    iget-short p1, p2, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;->srcPort:S

    iput-short p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->srcPort:S

    .line 117
    iget-short p1, p2, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;->dstPort:S

    iput-short p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->dstPort:S

    .line 118
    iget-byte p1, p2, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;->protoNum:B

    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->protoNum:B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 124
    instance-of v0, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 125
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;

    .line 126
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->srcIp:Ljava/net/Inet4Address;

    iget-object v2, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->srcIp:Ljava/net/Inet4Address;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->dstIp:Ljava/net/Inet4Address;

    iget-object v2, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->dstIp:Ljava/net/Inet4Address;

    .line 127
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    iget-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->srcPort:S

    iget-short v2, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->srcPort:S

    if-ne v0, v2, :cond_30

    iget-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->dstPort:S

    iget-short v2, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->dstPort:S

    if-ne v0, v2, :cond_30

    iget-byte p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->protoNum:B

    iget-byte p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->protoNum:B

    if-ne p0, p1, :cond_30

    const/4 p0, 0x1

    return p0

    :cond_30
    return v1
.end method

.method public hashCode()I
    .registers 5

    .line 135
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->srcIp:Ljava/net/Inet4Address;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->dstIp:Ljava/net/Inet4Address;

    iget-short v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->srcPort:S

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    iget-short v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->dstPort:S

    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    iget-byte p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->protoNum:B

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 140
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->srcIp:Ljava/net/Inet4Address;

    const-string v1, "null"

    if-nez v0, :cond_8

    move-object v0, v1

    goto :goto_c

    :cond_8
    invoke-virtual {v0}, Ljava/net/Inet4Address;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    .line 141
    :goto_c
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->dstIp:Ljava/net/Inet4Address;

    if-nez v2, :cond_11

    goto :goto_15

    :cond_11
    invoke-virtual {v2}, Ljava/net/Inet4Address;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    .line 142
    :goto_15
    iget-byte v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->protoNum:B

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForProtocol(I)Ljava/lang/String;

    move-result-object v2

    .line 144
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Tuple{"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->srcPort:S

    .line 146
    invoke-static {v2}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;->dstPort:S

    .line 147
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
