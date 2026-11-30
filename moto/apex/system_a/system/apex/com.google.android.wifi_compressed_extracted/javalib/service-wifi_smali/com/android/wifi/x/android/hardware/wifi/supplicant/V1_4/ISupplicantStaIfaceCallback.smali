.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback;
.super Ljava/lang/Object;
.source "ISupplicantStaIfaceCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback;


# virtual methods
.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract onAnqpQueryDone_1_4([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V
.end method

.method public abstract onAssociationRejected_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;)V
.end method

.method public abstract onHs20TermsAndConditionsAcceptanceRequestedNotification([BLjava/lang/String;)V
.end method

.method public abstract onNetworkNotFound(Ljava/util/ArrayList;)V
.end method
