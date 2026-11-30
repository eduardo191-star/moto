.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIfaceCallback;
.super Ljava/lang/Object;
.source "ISupplicantStaIfaceCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIfaceCallback;


# virtual methods
.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract onDppFailure(I)V
.end method

.method public abstract onDppProgress(I)V
.end method

.method public abstract onDppSuccessConfigReceived(Ljava/util/ArrayList;Ljava/lang/String;[BI)V
.end method

.method public abstract onDppSuccessConfigSent()V
.end method
