.class public Lcom/android/server/wifi/WifiCandidates$Key;
.super Ljava/lang/Object;
.source "WifiCandidates.java"


# instance fields
.field public final bssid:Landroid/net/MacAddress;

.field public final matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

.field public final networkId:I

.field public final securityType:I


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;II)V
    .registers 5

    .line 572
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 573
    iput-object p1, p0, Lcom/android/server/wifi/WifiCandidates$Key;->matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 574
    iput-object p2, p0, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    .line 575
    iput p3, p0, Lcom/android/server/wifi/WifiCandidates$Key;->networkId:I

    .line 576
    iput p4, p0, Lcom/android/server/wifi/WifiCandidates$Key;->securityType:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 581
    instance-of v0, p1, Lcom/android/server/wifi/WifiCandidates$Key;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 582
    :cond_6
    check-cast p1, Lcom/android/server/wifi/WifiCandidates$Key;

    .line 583
    iget-object v0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    iget-object v2, p1, Lcom/android/server/wifi/WifiCandidates$Key;->matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/ScanResultMatchInfo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    iget-object v2, p1, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    .line 584
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget v0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->networkId:I

    iget v2, p1, Lcom/android/server/wifi/WifiCandidates$Key;->networkId:I

    if-ne v0, v2, :cond_2a

    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->securityType:I

    iget p1, p1, Lcom/android/server/wifi/WifiCandidates$Key;->securityType:I

    if-ne p0, p1, :cond_2a

    const/4 p0, 0x1

    return p0

    :cond_2a
    return v1
.end method

.method public hashCode()I
    .registers 4

    .line 591
    iget-object v0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    iget-object v1, p0, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    iget v2, p0, Lcom/android/server/wifi/WifiCandidates$Key;->networkId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->securityType:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
