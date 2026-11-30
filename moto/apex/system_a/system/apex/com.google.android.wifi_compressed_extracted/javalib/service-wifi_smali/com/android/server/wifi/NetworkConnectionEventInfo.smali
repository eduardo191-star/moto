.class public Lcom/android/server/wifi/NetworkConnectionEventInfo;
.super Ljava/lang/Object;
.source "NetworkConnectionEventInfo.java"


# instance fields
.field public final bssid:Ljava/lang/String;

.field public final isFilsConnection:Z

.field public final keyMgmtMask:Ljava/util/BitSet;

.field public final networkId:I

.field public final wifiSsid:Landroid/net/wifi/WifiSsid;


# direct methods
.method public constructor <init>(ILandroid/net/wifi/WifiSsid;Ljava/lang/String;ZLjava/util/BitSet;)V
    .registers 6

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput p1, p0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->networkId:I

    .line 37
    iput-object p2, p0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->wifiSsid:Landroid/net/wifi/WifiSsid;

    .line 38
    iput-object p3, p0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->bssid:Ljava/lang/String;

    .line 39
    iput-boolean p4, p0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->isFilsConnection:Z

    .line 40
    iput-object p5, p0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->keyMgmtMask:Ljava/util/BitSet;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetworkConnectionEventInfo{networkId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->networkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", wifiSsid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->wifiSsid:Landroid/net/wifi/WifiSsid;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", bssid=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->bssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', isFilsConnection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->isFilsConnection:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", keyMgmtMask="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->keyMgmtMask:Ljava/util/BitSet;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
