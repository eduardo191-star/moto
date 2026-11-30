.class public interface abstract Lcom/android/server/ranging/RangingAdapter$Callback;
.super Ljava/lang/Object;
.source "RangingAdapter.java"


# virtual methods
.method public abstract onClosed(I)V
.end method

.method public onDlTdoaRangingResult(Landroid/ranging/RangingDevice;Landroid/ranging/DlTdoaMeasurement;)V
    .registers 3

    .line 0
    return-void
.end method

.method public abstract onRangingData(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V
.end method

.method public abstract onStarted(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
.end method

.method public abstract onStopped(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;I)V
.end method
