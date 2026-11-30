.class public Lcom/mediatek/internal/telephony/data/MtkTelephonyNetworkFactory;
.super Lcom/android/internal/telephony/data/TelephonyNetworkFactory;
.source "MtkTelephonyNetworkFactory.java"


# direct methods
.method public constructor blacklist <init>(Landroid/os/Looper;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 4
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 65
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;-><init>(Landroid/os/Looper;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 66
    return-void
.end method


# virtual methods
.method protected blacklist mtkIgnoreCapabilityCheck(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z
    .registers 5
    .param p1, "networkRequest"    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    .param p2, "action"    # I

    .line 71
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_21

    .line 72
    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_21

    .line 79
    :cond_11
    const/16 v0, 0x1e

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 80
    const-string v0, "ignoreCapabilityCheck() ignore VSIM PDN"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkTelephonyNetworkFactory;->log(Ljava/lang/String;)V

    .line 81
    return v1

    .line 84
    :cond_1f
    const/4 v0, 0x0

    return v0

    .line 73
    :cond_21
    :goto_21
    const-string v0, "ignoreCapabilityCheck() ignore IMS/EIMS PDN"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkTelephonyNetworkFactory;->log(Ljava/lang/String;)V

    .line 74
    return v1
.end method
