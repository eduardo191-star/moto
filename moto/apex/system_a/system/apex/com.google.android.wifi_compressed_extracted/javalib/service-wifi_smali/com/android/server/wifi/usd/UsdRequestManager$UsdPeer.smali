.class public final Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;
.super Ljava/lang/Object;
.source "UsdRequestManager.java"


# instance fields
.field public final ownId:I

.field public final peerId:I

.field public final peerMacAddress:Landroid/net/MacAddress;


# direct methods
.method public constructor <init>(IILandroid/net/MacAddress;)V
    .registers 4

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    iput p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->ownId:I

    .line 171
    iput p2, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->peerId:I

    .line 172
    iput-object p3, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->peerMacAddress:Landroid/net/MacAddress;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 178
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;

    const/4 v2, 0x0

    if-eqz v1, :cond_22

    check-cast p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;

    .line 179
    iget v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->ownId:I

    iget v3, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->ownId:I

    if-ne v1, v3, :cond_22

    iget v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->peerId:I

    iget v3, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->peerId:I

    if-ne v1, v3, :cond_22

    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->peerMacAddress:Landroid/net/MacAddress;

    iget-object p1, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->peerMacAddress:Landroid/net/MacAddress;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_22

    return v0

    :cond_22
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 185
    iget v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->ownId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->peerId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;->peerMacAddress:Landroid/net/MacAddress;

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
