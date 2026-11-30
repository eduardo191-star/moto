.class final Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;
.super Ljava/lang/Object;
.source "KeepaliveStatsTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LifetimeKey"
.end annotation


# instance fields
.field public final carrierId:I

.field public final intervalMs:I

.field public final transportTypes:I


# direct methods
.method constructor <init>(III)V
    .registers 4

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 237
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->carrierId:I

    .line 238
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->transportTypes:I

    .line 239
    iput p3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->intervalMs:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_25

    .line 245
    const-class v2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_25

    .line 247
    :cond_10
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;

    .line 249
    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->carrierId:I

    iget v3, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->carrierId:I

    if-ne v2, v3, :cond_25

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->transportTypes:I

    iget v3, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->transportTypes:I

    if-ne v2, v3, :cond_25

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->intervalMs:I

    iget p1, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->intervalMs:I

    if-ne p0, p1, :cond_25

    return v0

    :cond_25
    :goto_25
    return v1
.end method

.method public hashCode()I
    .registers 3

    .line 255
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->carrierId:I

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->transportTypes:I

    mul-int/lit8 v1, v1, 0x3

    add-int/2addr v0, v1

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;->intervalMs:I

    mul-int/lit8 p0, p0, 0x5

    add-int/2addr v0, p0

    return v0
.end method
