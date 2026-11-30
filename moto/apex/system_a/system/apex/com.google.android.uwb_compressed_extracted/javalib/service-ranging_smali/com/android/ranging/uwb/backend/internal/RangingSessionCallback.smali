.class public interface abstract Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;
.super Ljava/lang/Object;
.source "RangingSessionCallback.java"


# virtual methods
.method public abstract onDlTdoaRangingResult(Lcom/android/ranging/uwb/backend/internal/UwbDevice;Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;)V
.end method

.method public abstract onPeerConnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V
.end method

.method public abstract onPeerDisconnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V
.end method

.method public abstract onRangingInitialized(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V
.end method

.method public abstract onRangingResult(Lcom/android/ranging/uwb/backend/internal/UwbDevice;Lcom/android/ranging/uwb/backend/internal/RangingPosition;)V
.end method

.method public abstract onRangingSuspended(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V
.end method
