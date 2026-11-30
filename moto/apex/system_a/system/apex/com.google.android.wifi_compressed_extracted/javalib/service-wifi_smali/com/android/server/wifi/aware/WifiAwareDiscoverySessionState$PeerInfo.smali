.class Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;
.super Ljava/lang/Object;
.source "WifiAwareDiscoverySessionState.java"


# instance fields
.field mInstanceId:I

.field mMac:[B

.field mPeerHandle:Landroid/net/wifi/aware/PeerHandle;


# direct methods
.method constructor <init>(I[BLandroid/net/wifi/aware/PeerHandle;)V
    .registers 4

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    .line 96
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    .line 97
    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "instanceId ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mac="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    invoke-static {p0}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
