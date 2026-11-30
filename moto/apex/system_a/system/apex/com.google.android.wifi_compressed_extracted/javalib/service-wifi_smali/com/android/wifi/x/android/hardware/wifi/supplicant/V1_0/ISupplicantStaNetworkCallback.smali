.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback;
.super Ljava/lang/Object;
.source "ISupplicantStaNetworkCallback.java"

# interfaces
.implements Landroid/os/IHwInterface;


# virtual methods
.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract onNetworkEapIdentityRequest()V
.end method

.method public abstract onNetworkEapSimGsmAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimGsmAuthParams;)V
.end method

.method public abstract onNetworkEapSimUmtsAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimUmtsAuthParams;)V
.end method
