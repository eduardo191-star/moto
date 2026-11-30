.class public final Lcom/mediatek/internal/telephony/MtkDisplayInfoController;
.super Lcom/android/internal/telephony/DisplayInfoController;
.source "MtkDisplayInfoController.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkDisplayInfoController"


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 5
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/DisplayInfoController;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 56
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkDisplayInfoController;->mNetworkTypeController:Lcom/android/internal/telephony/NetworkTypeController;

    if-eqz v0, :cond_c

    .line 57
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkDisplayInfoController;->mNetworkTypeController:Lcom/android/internal/telephony/NetworkTypeController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/NetworkTypeController;->quitNow()V

    .line 59
    :cond_c
    new-instance v0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;

    invoke-direct {v0, p1, p0, p2}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/DisplayInfoController;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkDisplayInfoController;->mNetworkTypeController:Lcom/android/internal/telephony/NetworkTypeController;

    .line 60
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkDisplayInfoController;->mNetworkTypeController:Lcom/android/internal/telephony/NetworkTypeController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/NetworkTypeController;->sendMessage(I)V

    .line 61
    return-void
.end method


# virtual methods
.method public blacklist updateTelephonyDisplayInfo()V
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkDisplayInfoController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 65
    .local v0, "sst":Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->isTurboSSAlive()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 66
    const-string v1, "updateTelephonyDisplayInfo, turboSS alive, skip notify"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkDisplayInfoController;->logl(Ljava/lang/String;)V

    goto :goto_17

    .line 68
    :cond_14
    invoke-super {p0}, Lcom/android/internal/telephony/DisplayInfoController;->updateTelephonyDisplayInfo()V

    .line 70
    :goto_17
    return-void
.end method
