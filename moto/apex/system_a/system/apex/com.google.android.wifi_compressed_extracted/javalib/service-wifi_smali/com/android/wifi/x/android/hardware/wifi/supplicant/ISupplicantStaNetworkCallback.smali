.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;
.super Ljava/lang/Object;
.source "ISupplicantStaNetworkCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 388
    const-string v2, "android$hardware$wifi$supplicant$ISupplicantStaNetworkCallback"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract onNetworkEapIdentityRequest()V
.end method

.method public abstract onNetworkEapSimGsmAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimGsmAuthParams;)V
.end method

.method public abstract onNetworkEapSimUmtsAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimUmtsAuthParams;)V
.end method

.method public abstract onPermanentIdReqDenied()V
.end method

.method public abstract onServerCertificateAvailable(I[B[B[B)V
.end method

.method public abstract onTransitionDisable(I)V
.end method
