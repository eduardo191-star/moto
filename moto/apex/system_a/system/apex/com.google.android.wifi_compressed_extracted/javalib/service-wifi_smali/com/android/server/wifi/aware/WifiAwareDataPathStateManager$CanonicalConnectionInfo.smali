.class Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;
.super Ljava/lang/Object;
.source "WifiAwareDataPathStateManager.java"


# instance fields
.field public final peerDiscoveryMac:[B

.field public final securityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

.field public final sessionId:I


# direct methods
.method constructor <init>([BILandroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)V
    .registers 4

    .line 1717
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1718
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->peerDiscoveryMac:[B

    .line 1719
    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->sessionId:I

    .line 1720
    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->securityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    return-void
.end method


# virtual methods
.method public matches(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;)Z
    .registers 4

    .line 1730
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->peerDiscoveryMac:[B

    iget-object v1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->peerDiscoveryMac:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->securityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    iget-object v1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->securityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    .line 1731
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->securityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    if-eqz v0, :cond_1e

    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->sessionId:I

    iget p1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->sessionId:I

    if-ne p0, p1, :cond_20

    :cond_1e
    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1737
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CanonicalConnectionInfo: [peerDiscoveryMac="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1738
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->peerDiscoveryMac:[B

    const-string v2, ""

    if-nez v1, :cond_f

    move-object v1, v2

    goto :goto_17

    .line 1739
    :cond_f
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    .line 1738
    :goto_17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", security="

    .line 1740
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->securityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    if-nez v1, :cond_24

    goto :goto_25

    :cond_24
    move-object v2, v1

    :goto_25
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    .line 1741
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->sessionId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1742
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
