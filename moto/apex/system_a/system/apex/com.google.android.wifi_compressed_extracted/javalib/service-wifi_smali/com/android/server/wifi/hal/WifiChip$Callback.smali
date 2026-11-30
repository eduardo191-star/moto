.class public interface abstract Lcom/android/server/wifi/hal/WifiChip$Callback;
.super Ljava/lang/Object;
.source "WifiChip.java"


# virtual methods
.method public abstract onChipReconfigureFailure(I)V
.end method

.method public abstract onChipReconfigured(I)V
.end method

.method public abstract onDebugErrorAlert(I[B)V
.end method

.method public abstract onDebugRingBufferDataAvailable(Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V
.end method

.method public abstract onIfaceAdded(ILjava/lang/String;)V
.end method

.method public abstract onIfaceRemoved(ILjava/lang/String;)V
.end method

.method public abstract onRadioModeChange(Ljava/util/List;)V
.end method
