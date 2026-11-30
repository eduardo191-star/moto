.class public Lcom/android/server/wifi/WifiNative$Iface;
.super Ljava/lang/Object;
.source "WifiNative.java"


# instance fields
.field public bandsSupported:I

.field public externalListener:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

.field public featureSet:Ljava/util/BitSet;

.field public final id:I

.field public iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

.field public isUp:Z

.field public name:Ljava/lang/String;

.field public networkObserver:Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;

.field public phyCapabilities:Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

.field public type:I


# direct methods
.method constructor <init>(II)V
    .registers 4

    .line 503
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 498
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative$Iface;->featureSet:Ljava/util/BitSet;

    .line 504
    iput p1, p0, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    .line 505
    iput p2, p0, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 510
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "Iface:{Name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 512
    iget v1, p0, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    if-eqz v1, :cond_26

    const/4 v2, 0x1

    if-eq v1, v2, :cond_23

    const/4 v2, 0x2

    if-eq v1, v2, :cond_20

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1d

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1a

    .line 529
    const-string v1, "<UNKNOWN>"

    goto :goto_28

    .line 527
    :cond_1a
    const-string v1, "NAN"

    goto :goto_28

    .line 524
    :cond_1d
    const-string v1, "P2P"

    goto :goto_28

    .line 518
    :cond_20
    const-string v1, "STA_SCAN"

    goto :goto_28

    .line 515
    :cond_23
    const-string v1, "STA_CONNECTIVITY"

    goto :goto_28

    .line 521
    :cond_26
    const-string v1, "AP"

    .line 534
    :goto_28
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, ",Id="

    .line 535
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 536
    iget p0, p0, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p0, ",Type="

    .line 537
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 538
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, "}"

    .line 539
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 540
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
