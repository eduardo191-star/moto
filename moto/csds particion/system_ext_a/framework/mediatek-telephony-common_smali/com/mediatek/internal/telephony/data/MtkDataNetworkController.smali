.class public Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
.super Lcom/android/internal/telephony/data/DataNetworkController;
.source "MtkDataNetworkController.java"


# static fields
.field private static final blacklist BASE:I = 0x64

.field private static final blacklist DBG:Z = true

.field private static final blacklist EVALUATE_TYPE_DATA_NETWORK:I = 0x1

.field private static final blacklist EVALUATE_TYPE_NETWORK_REQUEST:I = 0x0

.field private static final blacklist EVENT_MD_DATA_RETRY_COUNT_RESET:I = 0x65

.field private static final blacklist EVENT_VOICE_CALL_ENDED:I = 0x12

.field private static final blacklist FAST_RETRY_SETUP_AFTER_DISCONNECT_MILLIS:I = 0x64

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkDNC"

.field private static final blacklist VDBG:Z


# instance fields
.field private blacklist mIsNotifyDataAttached:Z

.field private blacklist mRilRat:I

.field private blacklist mTurboSS:Landroid/telephony/ServiceState;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 92
    sget-boolean v0, Landroid/os/Build;->IS_ENG:Z

    sput-boolean v0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->VDBG:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 6
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 120
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataNetworkController;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 106
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mIsNotifyDataAttached:Z

    .line 107
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mTurboSS:Landroid/telephony/ServiceState;

    .line 108
    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mRilRat:I

    .line 121
    return-void
.end method

.method private blacklist evaluateForCustomization(Lcom/android/internal/telephony/data/DataEvaluation;Ljava/util/List;II)V
    .registers 12
    .param p1, "evaluation"    # Lcom/android/internal/telephony/data/DataEvaluation;
    .param p3, "transport"    # I
    .param p4, "evaluateType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/data/DataEvaluation;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;II)V"
        }
    .end annotation

    .line 224
    .local p2, "apnTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isSimMeLockAllowed(I)Z

    move-result v0

    .line 225
    .local v0, "simLockAllow":Z
    if-nez v0, :cond_16

    .line 226
    const-string v1, "evaluateForCustomization, sim is in locked status!"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 228
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_ALLOWED_BY_POLICY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 231
    :cond_16
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    check-cast v1, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->isFdnConstraint()Z

    move-result v1

    if-eqz v1, :cond_54

    .line 233
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v1, :cond_4a

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result v1

    const/16 v2, 0x5d4

    if-ne v1, v2, :cond_4a

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 234
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    if-eqz v1, :cond_4a

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 235
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getDataNetworkType()I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_4a

    .line 237
    const-string v1, "evaluateForCustomization, ignore fdn enabled for O2 with 4g network!"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    goto :goto_54

    .line 239
    :cond_4a
    const-string v1, "evaluateForCustomization, fdn enabled!"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 240
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->MTK_FDN_ENABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 247
    :cond_54
    :goto_54
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    check-cast v1, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->isApnLoaded()Z

    move-result v1

    .line 248
    .local v1, "apnLoaded":Z
    if-nez v1, :cond_64

    .line 249
    const-string v2, "evaluateForCustomization, apn not loaded yet!"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    goto :goto_88

    .line 251
    :cond_64
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->SIM_NOT_READY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->contains(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v2

    if-eqz v2, :cond_76

    .line 252
    const-string v2, "evaluateForCustomization, remove sim not ready"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 253
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->SIM_NOT_READY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 255
    :cond_76
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_CONFIG_NOT_READY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->contains(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v2

    if-eqz v2, :cond_88

    .line 256
    const-string v2, "evaluateForCustomization, remove config not ready"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 257
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_CONFIG_NOT_READY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 263
    :cond_88
    :goto_88
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->contains(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v2

    const/16 v3, 0x1000

    if-eqz v2, :cond_da

    .line 264
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v2, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getInternatioalRoamingConfig()Z

    move-result v2

    if-eqz v2, :cond_b4

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    .line 265
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataRoamingEnabled()Z

    move-result v2

    if-eqz v2, :cond_b4

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->isInternationalRoaming()Z

    move-result v2

    if-eqz v2, :cond_b4

    .line 266
    const-string v2, "evaluateForCustomization, remove for international roaming"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 267
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 270
    :cond_b4
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 271
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getVsimCardType(I)Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;

    move-result-object v2

    .line 272
    .local v2, "type":Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;
    if-eqz p2, :cond_da

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_da

    .line 273
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;->isUserDataAllowed()Z

    move-result v4

    if-eqz v4, :cond_da

    .line 274
    const-string v4, "evaluateForCustomization, remove for vsim"

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 275
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 279
    .end local v2    # "type":Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;
    :cond_da
    const/16 v2, 0x40

    const/4 v4, 0x2

    if-nez p4, :cond_128

    .line 280
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isDataAllowedForConcurrent(I)Z

    move-result v5

    if-nez v5, :cond_11b

    if-ne p3, v4, :cond_101

    .line 282
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isWifiCallingEnabled(I)Z

    move-result v5

    if-nez v5, :cond_11b

    :cond_101
    if-eqz p2, :cond_10d

    .line 283
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11b

    .line 284
    :cond_10d
    sget-object v5, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->CONCURRENT_VOICE_DATA_NOT_ALLOWED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v5}, Lcom/android/internal/telephony/data/DataEvaluation;->contains(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v5

    if-nez v5, :cond_128

    .line 285
    sget-object v5, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->CONCURRENT_VOICE_DATA_NOT_ALLOWED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v5}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    goto :goto_128

    .line 289
    :cond_11b
    sget-object v5, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->CONCURRENT_VOICE_DATA_NOT_ALLOWED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v5}, Lcom/android/internal/telephony/data/DataEvaluation;->contains(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v5

    if-eqz v5, :cond_128

    .line 290
    sget-object v5, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->CONCURRENT_VOICE_DATA_NOT_ALLOWED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v5}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 296
    :cond_128
    :goto_128
    sget-object v5, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DEFAULT_DATA_UNSELECTED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v5}, Lcom/android/internal/telephony/data/DataEvaluation;->contains(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v5

    if-eqz v5, :cond_146

    .line 297
    if-eqz p2, :cond_146

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_146

    .line 298
    const-string v5, "evaluateForCustomization, remove for vsim default data unselected"

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 299
    sget-object v5, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DEFAULT_DATA_UNSELECTED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v5}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 303
    :cond_146
    sget-object v5, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_IN_SERVICE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v5}, Lcom/android/internal/telephony/data/DataEvaluation;->contains(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v5

    if-eqz v5, :cond_167

    .line 304
    if-ne p3, v4, :cond_167

    .line 305
    invoke-virtual {p0, p3}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getDataNetworkType(I)I

    move-result v5

    if-nez v5, :cond_167

    if-eqz p2, :cond_167

    .line 306
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_167

    .line 307
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_IN_SERVICE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 311
    :cond_167
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ROAMING_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->contains(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v4

    if-eqz v4, :cond_215

    .line 312
    if-eqz p2, :cond_186

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_186

    .line 313
    const-string v2, "evaluateForCustomization, remove for ims apn"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 314
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ROAMING_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 315
    return-void

    .line 318
    :cond_186
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->isDomesticRoaming()Z

    move-result v2

    if-eqz v2, :cond_1a1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v2, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    .line 319
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getDomesticRoamingConfig()Z

    move-result v2

    if-eqz v2, :cond_1a1

    .line 320
    const-string v2, "evaluateForCustomization, remove for domestic roaming config"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 321
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ROAMING_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 322
    return-void

    .line 325
    :cond_1a1
    if-eqz p2, :cond_1e1

    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v2

    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2, v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getIwlanRegState(Lcom/android/internal/telephony/Phone;)Z

    move-result v2

    if-eqz v2, :cond_1e1

    .line 326
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v2, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    .line 327
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getSkipRoamingOnIwlanApnTypes()Ljava/util/Set;

    move-result-object v2

    .line 328
    .local v2, "skipRoaming":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1bb
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1e1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 329
    .local v5, "apn":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {p2, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1e0

    .line 330
    const-string v3, "evaluateForCustomization, remove for iwlan apns config"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 331
    sget-object v3, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ROAMING_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v3}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 333
    return-void

    .line 335
    .end local v5    # "apn":I
    :cond_1e0
    goto :goto_1bb

    .line 338
    .end local v2    # "skipRoaming":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    :cond_1e1
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 339
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getVsimCardType(I)Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;

    move-result-object v2

    .line 340
    .local v2, "type":Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;
    sget-object v4, Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;->REMOTE_SIM:Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;

    if-ne v2, v4, :cond_1fa

    .line 341
    const-string v3, "evaluateForCustomization, remove for rsim"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 342
    sget-object v3, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ROAMING_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v3}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 343
    return-void

    .line 346
    :cond_1fa
    if-eqz p2, :cond_206

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_215

    :cond_206
    sget-object v3, Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;->SOFT_AKA_SIM:Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;

    if-ne v2, v3, :cond_215

    .line 348
    const-string v3, "evaluateForCustomization, remove for aka and soft sim"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 349
    sget-object v3, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ROAMING_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v3}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 350
    return-void

    .line 353
    .end local v2    # "type":Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;
    :cond_215
    return-void
.end method

.method private blacklist isDomesticRoaming()Z
    .registers 3

    .line 384
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRoamingType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method private blacklist isInternationalRoaming()Z
    .registers 3

    .line 389
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRoamingType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method static synthetic blacklist lambda$areAllDataDisconnectedExceptIms$2(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 3
    .param p0, "network"    # Lcom/android/internal/telephony/data/DataNetwork;

    .line 207
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 208
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    .line 207
    :goto_14
    return v0
.end method

.method static synthetic blacklist lambda$onRemoveNetworkRequest$0(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 3
    .param p0, "request"    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    .param p1, "r"    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 162
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$onRemoveNetworkRequest$1(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;ILcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 4
    .param p0, "request"    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    .param p1, "capability"    # I
    .param p2, "r"    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 168
    invoke-virtual {p2, p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p2, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 523
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkDNC"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    return-void
.end method

.method private blacklist logi(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 519
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkDNC"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    return-void
.end method


# virtual methods
.method public blacklist areAllDataDisconnectedExceptIms()Z
    .registers 5

    .line 203
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    .line 204
    return v1

    .line 206
    :cond_a
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda1;-><init>()V

    .line 207
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    .line 209
    .local v0, "anyIms":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " has ims "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mDataNetworkList.size "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 210
    if-eqz v0, :cond_4a

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v2, v1, :cond_4a

    .line 211
    return v1

    .line 213
    :cond_4a
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist fdnStateChanged()V
    .registers 3

    .line 460
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_PROFILES_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    .line 461
    const/16 v1, 0x10

    invoke-virtual {p0, v1, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 460
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->sendMessage(Landroid/os/Message;)Z

    .line 463
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_PROFILES_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    .line 464
    const/4 v1, 0x5

    invoke-virtual {p0, v1, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 463
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->sendMessage(Landroid/os/Message;)Z

    .line 466
    return-void
.end method

.method public blacklist getDataNetworkList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataNetwork;",
            ">;"
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataNetworkList:Ljava/util/List;

    return-object v0
.end method

.method protected blacklist getDataNetworkType(I)I
    .registers 6
    .param p1, "transport"    # I

    .line 426
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2d

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getTurboSS()Landroid/telephony/ServiceState;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 427
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mTurboSS:Landroid/telephony/ServiceState;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    .line 429
    .local v0, "nrsTurbo":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v0, :cond_2d

    .line 430
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v1

    .line 431
    .local v1, "networkType":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getTurboSS network type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 432
    return v1

    .line 435
    .end local v0    # "nrsTurbo":Landroid/telephony/NetworkRegistrationInfo;
    .end local v1    # "networkType":I
    :cond_2d
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkType(I)I

    move-result v0

    return v0
.end method

.method public blacklist getDataNetworkTypeWithoutTurboSS(I)I
    .registers 3
    .param p1, "transport"    # I

    .line 421
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkType(I)I

    move-result v0

    return v0
.end method

.method protected blacklist getDataRegistrationState(Landroid/telephony/ServiceState;I)I
    .registers 7
    .param p1, "ss"    # Landroid/telephony/ServiceState;
    .param p2, "transport"    # I

    .line 441
    const/4 v0, 0x1

    if-ne p2, v0, :cond_2d

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getTurboSS()Landroid/telephony/ServiceState;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 442
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mTurboSS:Landroid/telephony/ServiceState;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p2}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    .line 444
    .local v0, "nrsTurbo":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v0, :cond_2d

    .line 445
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getRegistrationState()I

    move-result v1

    .line 446
    .local v1, "regState":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getTurboSS reg state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 447
    return v1

    .line 450
    .end local v0    # "nrsTurbo":Landroid/telephony/NetworkRegistrationInfo;
    .end local v1    # "regState":I
    :cond_2d
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataRegistrationState(Landroid/telephony/ServiceState;I)I

    move-result v0

    return v0
.end method

.method protected blacklist getRetrySetupAfterDisconnect(Lcom/android/internal/telephony/data/DataNetwork;I)J
    .registers 5
    .param p1, "dataNetwork"    # Lcom/android/internal/telephony/data/DataNetwork;
    .param p2, "cause"    # I

    .line 488
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 489
    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 490
    const/16 v0, 0xc27

    if-eq p2, v0, :cond_1c

    const/16 v0, 0xd27

    if-eq p2, v0, :cond_1c

    const/16 v0, 0xf8e

    if-eq p2, v0, :cond_1c

    const/16 v0, 0x1a27

    if-ne p2, v0, :cond_1f

    .line 494
    :cond_1c
    const-wide/16 v0, 0x64

    return-wide v0

    .line 497
    :cond_1f
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->getRetrySetupAfterDisconnect(Lcom/android/internal/telephony/data/DataNetwork;I)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getTurboSS()Landroid/telephony/ServiceState;
    .registers 2

    .line 454
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mTurboSS:Landroid/telephony/ServiceState;

    return-object v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 135
    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_3c

    .line 154
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->handleMessage(Landroid/os/Message;)V

    goto :goto_3a

    .line 148
    :sswitch_9
    const-string v0, "EVENT_MD_DATA_RETRY_COUNT_RESET"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 149
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataRetryManager;->onReset(I)V

    .line 150
    const/4 v0, 0x5

    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->NEW_REQUEST:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->sendMessage(Landroid/os/Message;)Z

    .line 152
    goto :goto_3a

    .line 138
    :sswitch_1f
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getTurboSS()Landroid/telephony/ServiceState;

    move-result-object v0

    if-eqz v0, :cond_36

    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mRilRat:I

    .line 139
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getDataNetworkTypeWithoutTurboSS(I)I

    move-result v1

    if-eq v0, v1, :cond_36

    .line 141
    const-string v0, "clear TurboSS."

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 142
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mTurboSS:Landroid/telephony/ServiceState;

    .line 145
    :cond_36
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->handleMessage(Landroid/os/Message;)V

    .line 146
    nop

    .line 156
    :goto_3a
    return-void

    nop

    :sswitch_data_3c
    .sparse-switch
        0x11 -> :sswitch_1f
        0x65 -> :sswitch_9
    .end sparse-switch
.end method

.method public blacklist isAnyDataNetworkConnected()Z
    .registers 5

    .line 191
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 192
    return v1

    .line 194
    :cond_a
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/DataNetwork;

    .line 195
    .local v2, "dataNetwork":Lcom/android/internal/telephony/data/DataNetwork;
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_24

    .line 196
    const/4 v0, 0x1

    return v0

    .line 198
    .end local v2    # "dataNetwork":Lcom/android/internal/telephony/data/DataNetwork;
    :cond_24
    goto :goto_10

    .line 199
    :cond_25
    return v1
.end method

.method protected blacklist mtkEvaluateDataNetwork(Lcom/android/internal/telephony/data/DataEvaluation;Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;I)V
    .registers 11
    .param p1, "evaluation"    # Lcom/android/internal/telephony/data/DataEvaluation;
    .param p2, "dataNetwork"    # Lcom/android/internal/telephony/data/DataNetwork;
    .param p3, "reason"    # Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;
    .param p4, "transport"    # I

    .line 359
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object v0

    .line 360
    .local v0, "nrl":Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 361
    .local v1, "apnTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 362
    .local v3, "networkRequest":Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda0;-><init>()V

    .line 363
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 364
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 365
    .local v4, "apns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 366
    .end local v3    # "networkRequest":Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    .end local v4    # "apns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    goto :goto_d

    .line 367
    :cond_3c
    const/4 v2, 0x1

    invoke-direct {p0, p1, v1, p4, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->evaluateForCustomization(Lcom/android/internal/telephony/data/DataEvaluation;Ljava/util/List;II)V

    .line 368
    return-void
.end method

.method protected blacklist mtkEvaluateNetworkRequest(Lcom/android/internal/telephony/data/DataEvaluation;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;I)V
    .registers 7
    .param p1, "evaluation"    # Lcom/android/internal/telephony/data/DataEvaluation;
    .param p2, "networkRequest"    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    .param p3, "reason"    # Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;
    .param p4, "transport"    # I

    .line 374
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda0;-><init>()V

    .line 375
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 376
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 377
    .local v0, "apnTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, p4, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->evaluateForCustomization(Lcom/android/internal/telephony/data/DataEvaluation;Ljava/util/List;II)V

    .line 378
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v1

    if-nez v1, :cond_2e

    .line 379
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->NORMAL:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    .line 381
    :cond_2e
    return-void
.end method

.method public blacklist notifyMtkServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 3
    .param p1, "ss"    # Landroid/telephony/ServiceState;

    .line 411
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mIsNotifyDataAttached:Z

    if-nez v0, :cond_20

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v0

    if-nez v0, :cond_20

    .line 412
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v0

    if-nez v0, :cond_20

    .line 413
    const-string v0, "notifyMtkServiceStateChanged, save TurboSS."

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 414
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mIsNotifyDataAttached:Z

    .line 415
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mTurboSS:Landroid/telephony/ServiceState;

    .line 416
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getDataNetworkType(I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mRilRat:I

    .line 418
    :cond_20
    return-void
.end method

.method public blacklist notifyVoiceCallEnd()V
    .registers 2

    .line 515
    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->sendEmptyMessage(I)Z

    .line 516
    return-void
.end method

.method public blacklist onDsdaStateChanged()V
    .registers 4

    .line 394
    const-string v0, "onDsdaStateChanged"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 395
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataNetwork;

    .line 396
    .local v1, "dataNetwork":Lcom/android/internal/telephony/data/DataNetwork;
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_23

    .line 397
    move-object v2, v1

    check-cast v2, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->notifyDsdaStateChanged()V

    .line 399
    .end local v1    # "dataNetwork":Lcom/android/internal/telephony/data/DataNetwork;
    :cond_23
    goto :goto_b

    .line 403
    :cond_24
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isDataAllowedForConcurrent(I)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 404
    const/4 v0, 0x5

    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_SERVICE_STATE_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->sendMessage(Landroid/os/Message;)Z

    .line 407
    :cond_3e
    return-void
.end method

.method protected blacklist onRegisterAllEvents()V
    .registers 4

    .line 128
    invoke-super {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->onRegisterAllEvents()V

    .line 129
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0x65

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForMdDataRetryCountReset(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 131
    return-void
.end method

.method protected blacklist onRemoveNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .registers 7
    .param p1, "request"    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 161
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    .line 162
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 163
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    .line 164
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 165
    .local v0, "networkRequest":Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    if-eqz v0, :cond_54

    .line 166
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result v2

    .line 167
    .local v2, "capability":I
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda3;

    invoke-direct {v4, p1, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)V

    .line 168
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 169
    invoke-interface {v3}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v3

    .line 170
    invoke-virtual {v3, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 172
    .local v1, "sameCapabilityRequest":Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    if-nez v1, :cond_54

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getAttachedNetwork()Lcom/android/internal/telephony/data/DataNetwork;

    move-result-object v3

    if-eqz v3, :cond_51

    .line 173
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getAttachedNetwork()Lcom/android/internal/telephony/data/DataNetwork;

    move-result-object v3

    if-eqz v3, :cond_54

    .line 174
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getAttachedNetwork()Lcom/android/internal/telephony/data/DataNetwork;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v3

    if-nez v3, :cond_54

    .line 175
    :cond_51
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->syncCapabilityReleaseRequest(I)V

    .line 178
    .end local v1    # "sameCapabilityRequest":Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
    .end local v2    # "capability":I
    :cond_54
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onRemoveNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    .line 179
    return-void
.end method

.method protected blacklist resetMdDataRetryCount(Landroid/telephony/data/ApnSetting;)V
    .registers 5
    .param p1, "apnSetting"    # Landroid/telephony/data/ApnSetting;

    .line 480
    if-eqz p1, :cond_10

    .line 481
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->resetMdDataRetryCount(Ljava/lang/String;Landroid/os/Message;)V

    .line 483
    :cond_10
    return-void
.end method

.method protected blacklist shouldHandRoamingTypeChanged(II)Z
    .registers 5
    .param p1, "oldRoamingType"    # I
    .param p2, "newRoamingType"    # I

    .line 502
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getDomesticRoamingConfig()Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    .line 503
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getInternatioalRoamingConfig()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 504
    :cond_14
    const/4 v0, 0x3

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1a

    if-eq p2, v0, :cond_1e

    :cond_1a
    if-ne p1, v0, :cond_20

    if-ne p2, v1, :cond_20

    .line 508
    :cond_1e
    const/4 v0, 0x1

    return v0

    .line 511
    :cond_20
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist shouldIgnoreHandover(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 4
    .param p1, "dataNetwork"    # Lcom/android/internal/telephony/data/DataNetwork;

    .line 471
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v0

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 473
    const/4 v0, 0x1

    return v0

    .line 475
    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist syncCapabilityReleaseRequest(I)V
    .registers 7
    .param p1, "capability"    # I

    .line 182
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getProfileID(I)I

    move-result v0

    .line 183
    .local v0, "profileId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "syncCapabilityReleaseRequest profileId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->log(Ljava/lang/String;)V

    .line 184
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataServiceManager;

    mul-int/lit8 v3, v0, -0x1

    .line 185
    const/4 v4, 0x0

    invoke-virtual {v1, v3, v2, v4}, Lcom/android/internal/telephony/data/DataServiceManager;->deactivateDataCall(IILandroid/os/Message;)V

    .line 188
    return-void
.end method
