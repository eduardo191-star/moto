.class public Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;
.super Lcom/android/internal/telephony/emergency/RadioOnHelper;
.source "MtkRadioOnHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$Callback;,
        Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioOnHelper"


# instance fields
.field blacklist mCallback:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$Callback;

.field private blacklist mRadioPowerIf:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmRadioPowerIf(Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;)Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mRadioPowerIf:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmRadioPowerIf(Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mRadioPowerIf:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$Callback;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cb"    # Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$Callback;

    .line 101
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/emergency/RadioOnHelper;-><init>(Landroid/content/Context;)V

    .line 67
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mCallback:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$Callback;

    .line 70
    iput-object v0, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mRadioPowerIf:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;

    .line 102
    iput-object p2, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mCallback:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$Callback;

    .line 103
    return-void
.end method


# virtual methods
.method public blacklist onComplete(Lcom/android/internal/telephony/emergency/RadioOnStateListener;Z)V
    .registers 4
    .param p1, "listener"    # Lcom/android/internal/telephony/emergency/RadioOnStateListener;
    .param p2, "isRadioReady"    # Z

    .line 122
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/emergency/RadioOnHelper;->onComplete(Lcom/android/internal/telephony/emergency/RadioOnStateListener;Z)V

    .line 124
    iget-object v0, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mRadioPowerIf:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;

    if-eqz v0, :cond_c

    .line 125
    iget-object v0, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mRadioPowerIf:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->unregisterForRadioPowerChange(Lcom/mediatek/internal/telephony/IRadioPower;)V

    .line 128
    :cond_c
    return-void
.end method

.method public blacklist triggerRadioOnAndListen(Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;ZLcom/android/internal/telephony/Phone;ZI)V
    .registers 8
    .param p1, "callback"    # Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;
    .param p2, "forEmergencyCall"    # Z
    .param p3, "phoneForEmergencyCall"    # Lcom/android/internal/telephony/Phone;
    .param p4, "isTestEmergencyNumber"    # Z
    .param p5, "emergencyTimeoutIntervalMillis"    # I

    .line 110
    invoke-virtual {p3}, Lcom/android/internal/telephony/Phone;->getHalVersion()Lcom/android/internal/telephony/HalVersion;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 111
    const-string v0, "vendor.ril.call.emci_support"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    .line 112
    :cond_1a
    new-instance v0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;-><init>(Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mRadioPowerIf:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;

    .line 113
    const-string v0, "RadioOnHelper"

    iget-object v1, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mRadioPowerIf:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->registerForRadioPowerChange(Ljava/lang/String;Lcom/mediatek/internal/telephony/IRadioPower;)V

    .line 116
    :cond_28
    invoke-super/range {p0 .. p5}, Lcom/android/internal/telephony/emergency/RadioOnHelper;->triggerRadioOnAndListen(Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;ZLcom/android/internal/telephony/Phone;ZI)V

    .line 118
    return-void
.end method
