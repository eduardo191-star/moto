.class public interface abstract Lcom/android/server/wifi/WifiNetworkAgent$Callback;
.super Ljava/lang/Object;
.source "WifiNetworkAgent.java"


# virtual methods
.method public abstract onAddKeepalivePacketFilter(ILandroid/net/KeepalivePacketData;)V
.end method

.method public abstract onAutomaticReconnectDisabled()V
.end method

.method public abstract onDscpPolicyStatusUpdated(II)V
.end method

.method public abstract onNetworkUnwanted()V
.end method

.method public abstract onRemoveKeepalivePacketFilter(I)V
.end method

.method public abstract onSaveAcceptUnvalidated(Z)V
.end method

.method public abstract onSignalStrengthThresholdsUpdated([I)V
.end method

.method public abstract onStartSocketKeepalive(ILjava/time/Duration;Landroid/net/KeepalivePacketData;)V
.end method

.method public abstract onStopSocketKeepalive(I)V
.end method

.method public abstract onValidationStatus(ILandroid/net/Uri;)V
.end method
