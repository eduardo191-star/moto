.class public Lcom/mediatek/internal/telephony/data/MtkAutoDataSwitchController;
.super Lcom/android/internal/telephony/data/AutoDataSwitchController;
.source "MtkAutoDataSwitchController.java"


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkADSC"


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/data/PhoneSwitcher;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "phoneSwitcher"    # Lcom/android/internal/telephony/data/PhoneSwitcher;
    .param p4, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;
    .param p5, "phoneSwitcherCallback"    # Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;

    .line 56
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/data/AutoDataSwitchController;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/data/PhoneSwitcher;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;)V

    .line 57
    return-void
.end method


# virtual methods
.method protected blacklist ignoreCheckingAutoSwitchBack()Z
    .registers 3

    .line 71
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkAutoDataSwitchController;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->getPhoneIdInVoiceCall()I

    move-result v0

    .line 72
    .local v0, "phoneIdInVoiceCall":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_18

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkAutoDataSwitchController;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    .line 73
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getPreferredDataPhoneId()I

    move-result v1

    if-ne v1, v0, :cond_18

    .line 74
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkAutoDataSwitchController;->cancelAnyPendingSwitch()V

    .line 75
    const/4 v1, 0x1

    return v1

    .line 77
    :cond_18
    const/4 v1, 0x0

    return v1
.end method

.method protected blacklist isAutoSwitchEnabledByUser(Lcom/android/internal/telephony/Phone;)Z
    .registers 3
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 66
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isAutoSwitchEnabledByUser(Lcom/android/internal/telephony/Phone;)Z

    move-result v0

    return v0
.end method

.method protected blacklist isUserDataSettingEnabledOnNonDDS(Lcom/android/internal/telephony/Phone;)Z
    .registers 3
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 61
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->isUserDataEnabled()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method
