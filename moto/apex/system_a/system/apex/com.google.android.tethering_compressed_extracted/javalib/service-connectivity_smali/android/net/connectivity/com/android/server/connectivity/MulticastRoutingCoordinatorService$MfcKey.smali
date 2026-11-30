.class final Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;
.super Ljava/lang/Object;
.source "MulticastRoutingCoordinatorService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MfcKey"
.end annotation


# instance fields
.field public final mDstAddr:Ljava/net/Inet6Address;

.field public final mIifVirtualIdx:I

.field public final mSrcAddr:Ljava/net/Inet6Address;


# direct methods
.method public constructor <init>(ILjava/net/Inet6Address;Ljava/net/Inet6Address;)V
    .registers 4

    .line 401
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 402
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mIifVirtualIdx:I

    .line 403
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mSrcAddr:Ljava/net/Inet6Address;

    .line 404
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mDstAddr:Ljava/net/Inet6Address;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 410
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 413
    :cond_a
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;

    .line 414
    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mIifVirtualIdx:I

    iget v3, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mIifVirtualIdx:I

    if-ne v1, v3, :cond_27

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mSrcAddr:Ljava/net/Inet6Address;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mSrcAddr:Ljava/net/Inet6Address;

    .line 415
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mDstAddr:Ljava/net/Inet6Address;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mDstAddr:Ljava/net/Inet6Address;

    .line 416
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    return v0

    :cond_27
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 421
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mIifVirtualIdx:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mSrcAddr:Ljava/net/Inet6Address;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mDstAddr:Ljava/net/Inet6Address;

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 425
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{iifVirtualIndex: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mIifVirtualIdx:I

    .line 426
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", sourceAddress: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mSrcAddr:Ljava/net/Inet6Address;

    .line 428
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", destinationAddress: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcKey;->mDstAddr:Ljava/net/Inet6Address;

    .line 430
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
