.class final Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;
.super Ljava/lang/Object;
.source "MulticastRoutingCoordinatorService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MfcValue"
.end annotation


# instance fields
.field private mLastUsedAt:Ljava/time/Instant;

.field private mOifVirtualIndices:Ljava/util/Set;


# direct methods
.method public constructor <init>(Ljava/util/Set;Ljava/time/Instant;)V
    .registers 3

    .line 441
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 442
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mOifVirtualIndices:Ljava/util/Set;

    .line 443
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mLastUsedAt:Ljava/time/Instant;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 453
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 456
    :cond_a
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;

    .line 457
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mOifVirtualIndices:Ljava/util/Set;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mOifVirtualIndices:Ljava/util/Set;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mLastUsedAt:Ljava/time/Instant;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mLastUsedAt:Ljava/time/Instant;

    .line 458
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public getLastUsedAt()Ljava/time/Instant;
    .registers 1

    .line 475
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mLastUsedAt:Ljava/time/Instant;

    return-object p0
.end method

.method public getOifIndices()Ljava/util/Set;
    .registers 1

    .line 467
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mOifVirtualIndices:Ljava/util/Set;

    return-object p0
.end method

.method public hasSameOifsAs(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;)Z
    .registers 2

    .line 447
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mOifVirtualIndices:Ljava/util/Set;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mOifVirtualIndices:Ljava/util/Set;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 463
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mOifVirtualIndices:Ljava/util/Set;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mLastUsedAt:Ljava/time/Instant;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public setLastUsedAt(Ljava/time/Instant;)V
    .registers 2

    .line 471
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mLastUsedAt:Ljava/time/Instant;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{oifVirtualIdxes: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mOifVirtualIndices:Ljava/util/Set;

    .line 480
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", lastUsedAt: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MfcValue;->mLastUsedAt:Ljava/time/Instant;

    .line 482
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
