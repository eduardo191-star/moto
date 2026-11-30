.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback;
.super Ljava/lang/Object;
.source "ISupplicantP2pIfaceCallback.java"

# interfaces
.implements Landroid/os/IHwInterface;


# virtual methods
.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract onDeviceFound([B[B[BLjava/lang/String;SBI[B)V
.end method

.method public abstract onDeviceLost([B)V
.end method

.method public abstract onFindStopped()V
.end method

.method public abstract onGoNegotiationCompleted(I)V
.end method

.method public abstract onGoNegotiationRequest([BS)V
.end method

.method public abstract onGroupFormationFailure(Ljava/lang/String;)V
.end method

.method public abstract onGroupFormationSuccess()V
.end method

.method public abstract onGroupRemoved(Ljava/lang/String;Z)V
.end method

.method public abstract onGroupStarted(Ljava/lang/String;ZLjava/util/ArrayList;I[BLjava/lang/String;[BZ)V
.end method

.method public abstract onInvitationReceived([B[B[BII)V
.end method

.method public abstract onInvitationResult([BI)V
.end method

.method public abstract onNetworkAdded(I)V
.end method

.method public abstract onNetworkRemoved(I)V
.end method

.method public abstract onProvisionDiscoveryCompleted([BZBSLjava/lang/String;)V
.end method

.method public abstract onServiceDiscoveryResponse([BSLjava/util/ArrayList;)V
.end method

.method public abstract onStaAuthorized([B[B)V
.end method

.method public abstract onStaDeauthorized([B[B)V
.end method
