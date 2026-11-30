.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback;
.super Ljava/lang/Object;
.source "ISupplicantStaIfaceCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIfaceCallback;


# virtual methods
.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract onBssTmHandlingDone(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;)V
.end method

.method public abstract onDppFailure_1_3(ILjava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V
.end method

.method public abstract onDppProgress_1_3(I)V
.end method

.method public abstract onDppSuccess(I)V
.end method

.method public abstract onEapFailure_1_3(I)V
.end method

.method public abstract onPmkCacheAdded(JLjava/util/ArrayList;)V
.end method

.method public abstract onStateChanged_1_3(I[BILjava/util/ArrayList;Z)V
.end method
