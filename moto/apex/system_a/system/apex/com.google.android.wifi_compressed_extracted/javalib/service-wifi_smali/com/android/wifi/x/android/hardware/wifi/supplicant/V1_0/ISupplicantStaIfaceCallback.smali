.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback;
.super Ljava/lang/Object;
.source "ISupplicantStaIfaceCallback.java"

# interfaces
.implements Landroid/os/IHwInterface;


# virtual methods
.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V
.end method

.method public abstract onAssociationRejected([BIZ)V
.end method

.method public abstract onAuthenticationTimeout([B)V
.end method

.method public abstract onBssidChanged(B[B)V
.end method

.method public abstract onDisconnected([BZI)V
.end method

.method public abstract onEapFailure()V
.end method

.method public abstract onExtRadioWorkStart(I)V
.end method

.method public abstract onExtRadioWorkTimeout(I)V
.end method

.method public abstract onHs20DeauthImminentNotice([BIILjava/lang/String;)V
.end method

.method public abstract onHs20IconQueryDone([BLjava/lang/String;Ljava/util/ArrayList;)V
.end method

.method public abstract onHs20SubscriptionRemediation([BBLjava/lang/String;)V
.end method

.method public abstract onNetworkAdded(I)V
.end method

.method public abstract onNetworkRemoved(I)V
.end method

.method public abstract onStateChanged(I[BILjava/util/ArrayList;)V
.end method

.method public abstract onWpsEventFail([BSS)V
.end method

.method public abstract onWpsEventPbcOverlap()V
.end method

.method public abstract onWpsEventSuccess()V
.end method
