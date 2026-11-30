.class Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;
.super Ljava/lang/Object;
.source "WifiAwareDataPathStateManager.java"


# instance fields
.field public channelInfos:Ljava/util/List;

.field public ndpId:I

.field public peerDataMac:[B

.field public peerDiscoveryMac:[B

.field public peerInstanceId:I

.field public peerIpv6:Ljava/net/Inet6Address;

.field public peerIpv6Override:[B

.field public peerPort:I

.field public peerTransportProtocol:I

.field public startTimestamp:J

.field public state:I


# direct methods
.method constructor <init>(I)V
    .registers 4

    .line 1416
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1405
    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerDiscoveryMac:[B

    const/4 v1, 0x0

    .line 1406
    iput v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerInstanceId:I

    .line 1410
    iput v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerPort:I

    const/4 v1, -0x1

    .line 1411
    iput v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerTransportProtocol:I

    .line 1412
    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6Override:[B

    const-wide/16 v0, 0x0

    .line 1414
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->startTimestamp:J

    .line 1417
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->ndpId:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 1422
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ", ndpInfo[ndpId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1424
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->ndpId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerInstanceId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerDiscoveryMac="

    .line 1425
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1426
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerDiscoveryMac:[B

    const-string v2, ""

    if-nez v1, :cond_23

    move-object v1, v2

    goto :goto_2b

    .line 1427
    :cond_23
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    .line 1425
    :goto_2b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", peerDataMac="

    .line 1428
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1429
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerDataMac:[B

    if-nez v1, :cond_38

    goto :goto_40

    .line 1430
    :cond_38
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v2

    .line 1428
    :goto_40
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", peerIpv6="

    .line 1431
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6:Ljava/net/Inet6Address;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", peerPort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerPort:I

    .line 1432
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerTransportProtocol="

    .line 1433
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerTransportProtocol:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", startTimestamp="

    .line 1434
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->startTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", channelInfo="

    .line 1435
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->channelInfos:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1437
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1438
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
