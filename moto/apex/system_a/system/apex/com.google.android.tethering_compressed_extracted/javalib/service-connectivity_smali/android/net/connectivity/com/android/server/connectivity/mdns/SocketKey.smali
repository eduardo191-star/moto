.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;
.super Ljava/lang/Object;
.source "SocketKey.java"


# instance fields
.field private final mCreationCapabilitiesBits:J

.field private final mHashCode:I

.field private final mInterfaceIndex:I

.field private final mInterfaceName:Ljava/lang/String;

.field private final mNetwork:Landroid/net/Network;


# direct methods
.method public constructor <init>(Landroid/net/Network;ILjava/lang/String;J)V
    .registers 6

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mNetwork:Landroid/net/Network;

    .line 60
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mInterfaceIndex:I

    .line 61
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mInterfaceName:Ljava/lang/String;

    .line 62
    iput-wide p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mCreationCapabilitiesBits:J

    if-nez p1, :cond_f

    const/4 p1, 0x0

    goto :goto_13

    .line 67
    :cond_f
    invoke-virtual {p1}, Landroid/net/Network;->hashCode()I

    move-result p1

    :goto_13
    const/16 p3, 0x1f

    add-int/2addr p1, p3

    mul-int/2addr p1, p3

    .line 68
    invoke-static {p2}, Ljava/lang/Integer;->hashCode(I)I

    move-result p2

    add-int/2addr p1, p2

    mul-int/2addr p1, p3

    .line 69
    invoke-static {p4, p5}, Ljava/lang/Long;->hashCode(J)I

    move-result p2

    add-int/2addr p1, p2

    .line 70
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mHashCode:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 98
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 101
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 102
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mNetwork:Landroid/net/Network;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mNetwork:Landroid/net/Network;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mInterfaceIndex:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mInterfaceIndex:I

    if-ne v0, v2, :cond_22

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mCreationCapabilitiesBits:J

    iget-wide p0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mCreationCapabilitiesBits:J

    cmp-long p0, v2, p0

    if-nez p0, :cond_22

    const/4 p0, 0x1

    return p0

    :cond_22
    return v1
.end method

.method public getCreationCapabilitiesBits()J
    .registers 3

    .line 88
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mCreationCapabilitiesBits:J

    return-wide v0
.end method

.method public getInterfaceIndex()I
    .registers 1

    .line 79
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mInterfaceIndex:I

    return p0
.end method

.method public getInterfaceName()Ljava/lang/String;
    .registers 1

    .line 84
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method public getNetwork()Landroid/net/Network;
    .registers 1

    .line 75
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mNetwork:Landroid/net/Network;

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 93
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mHashCode:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SocketKey{ network="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mNetwork:Landroid/net/Network;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " interfaceIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mInterfaceIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " interfaceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " capabilities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->mCreationCapabilitiesBits:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
