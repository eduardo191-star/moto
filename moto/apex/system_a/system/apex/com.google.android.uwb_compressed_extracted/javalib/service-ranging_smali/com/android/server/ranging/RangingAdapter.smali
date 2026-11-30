.class public interface abstract Lcom/android/server/ranging/RangingAdapter;
.super Ljava/lang/Object;
.source "RangingAdapter.java"


# virtual methods
.method public addPeer(Landroid/ranging/raw/RawResponderRangingConfig;)V
    .registers 2

    .line 0
    return-void
.end method

.method public appForegroundStateUpdated(Z)V
    .registers 2

    if-eqz p1, :cond_6

    .line 67
    invoke-interface {p0}, Lcom/android/server/ranging/RangingAdapter;->appMovedToForeground()V

    return-void

    .line 69
    :cond_6
    invoke-interface {p0}, Lcom/android/server/ranging/RangingAdapter;->appMovedToBackground()V

    return-void
.end method

.method public abstract appInBackgroundTimeout()V
.end method

.method public abstract appMovedToBackground()V
.end method

.method public abstract appMovedToForeground()V
.end method

.method public isDynamicUpdatePeersSupported()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public reconfigureRangingInterval(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public removePeer(Landroid/ranging/RangingDevice;)V
    .registers 2

    .line 0
    return-void
.end method

.method public abstract start(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/content/AttributionSource;Lcom/android/server/ranging/RangingAdapter$Callback;)V
.end method

.method public abstract stop()V
.end method
