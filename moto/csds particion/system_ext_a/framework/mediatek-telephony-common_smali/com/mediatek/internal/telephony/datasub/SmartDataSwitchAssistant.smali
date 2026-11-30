.class public Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;
.super Landroid/os/Handler;
.source "SmartDataSwitchAssistant.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist EVENT_ID_INTVL:I = 0xa

.field private static final blacklist EVENT_SERVICE_STATE_CHANGED:I = 0x14

.field private static final blacklist EVENT_SRVCC_STATE_CHANGED:I = 0xa

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "SmartDataSwitch"

.field private static final blacklist TEMP_DATA_MODE:Ljava/lang/String; = "temp_data_mode"

.field public static final blacklist TEMP_DATA_MODE_DEFAULT:I = 0x0

.field public static final blacklist TEMP_DATA_MODE_EXCEPT_CSFB:I = 0x2

.field public static final blacklist TEMP_DATA_MODE_ONLY_VOLTE:I = 0x1

.field private static blacklist sSmartDataSwitchAssistant:Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;


# instance fields
.field private blacklist isSrvccDuringCall:Z

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mInCallPhoneId:I

.field private blacklist mPhoneNum:I

.field private blacklist mPhones:[Lcom/android/internal/telephony/Phone;

.field private final blacklist mReEvalueRegistrants:Lcom/android/internal/telephony/RegistrantList;

.field private blacklist mResolver:Landroid/content/ContentResolver;

.field private blacklist mVoiceNetworkType:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 31
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->sSmartDataSwitchAssistant:Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 89
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 32
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mContext:Landroid/content/Context;

    .line 37
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSrvccDuringCall:Z

    .line 38
    iput v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mVoiceNetworkType:I

    .line 39
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mInCallPhoneId:I

    .line 90
    const-string v0, "SmartDataSwitchAssistant is created"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 91
    iput-object p2, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhones:[Lcom/android/internal/telephony/Phone;

    .line 92
    array-length v0, p2

    iput v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhoneNum:I

    .line 93
    iput-object p1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mContext:Landroid/content/Context;

    .line 94
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mResolver:Landroid/content/ContentResolver;

    .line 96
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSmartDataSwitchSupport()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 97
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->registerEvents()V

    .line 100
    :cond_2b
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mReEvalueRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 101
    const-string v0, "init done"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 102
    return-void
.end method

.method private blacklist findPhoneById(I)Lcom/android/internal/telephony/Phone;
    .registers 3
    .param p1, "phoneId"    # I

    .line 306
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    if-nez v0, :cond_d

    .line 307
    const-string v0, "findPhoneById: invalid phoneId"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->loge(Ljava/lang/String;)V

    .line 308
    const/4 v0, 0x0

    return-object v0

    .line 310
    :cond_d
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getInCallPhoneId()I
    .registers 2

    .line 323
    iget v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mInCallPhoneId:I

    return v0
.end method

.method public static blacklist getInstance()Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;
    .registers 2

    .line 83
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->sSmartDataSwitchAssistant:Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    if-eqz v0, :cond_7

    .line 86
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->sSmartDataSwitchAssistant:Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    return-object v0

    .line 84
    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Should not be called before sSmartDataSwitchAssistant"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist isNetworkTypeChanged(I)Z
    .registers 4
    .param p1, "newVoiceNwType"    # I

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isNetworkTypeChanged: mVoiceNetworkType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mVoiceNetworkType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " newVoiceNwType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 217
    iget v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mVoiceNetworkType:I

    if-eq v0, p1, :cond_2a

    .line 218
    iput p1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mVoiceNetworkType:I

    .line 219
    const/4 v0, 0x1

    return v0

    .line 221
    :cond_2a
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist isSmartDataSwitchSupport()Z
    .registers 3

    .line 197
    const-string v0, "persist.vendor.radio.smart.data.switch"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 334
    const-string v0, "SmartDataSwitch"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    return-void
.end method

.method protected static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 340
    const-string v0, "SmartDataSwitch"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    return-void
.end method

.method protected static blacklist logi(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 346
    const-string v0, "SmartDataSwitch"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    return-void
.end method

.method protected static blacklist logv(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 328
    const-string v0, "SmartDataSwitch"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    return-void
.end method

.method public static blacklist makeSmartDataSwitchAssistant(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 69
    if-eqz p0, :cond_30

    if-eqz p1, :cond_30

    .line 73
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->sSmartDataSwitchAssistant:Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    if-nez v0, :cond_10

    .line 74
    new-instance v0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;-><init>(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V

    sput-object v0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->sSmartDataSwitchAssistant:Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    goto :goto_15

    .line 76
    :cond_10
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->sSmartDataSwitchAssistant:Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->updatePhones([Lcom/android/internal/telephony/Phone;)V

    .line 78
    :goto_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makeSDSA: X sSDSA ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->sSmartDataSwitchAssistant:Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 79
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->sSmartDataSwitchAssistant:Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    return-object v0

    .line 70
    :cond_30
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "param is null"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist registerEvents()V
    .registers 2

    .line 112
    const-string v0, "registerEvents"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 113
    return-void
.end method

.method private blacklist unregisterEvents()V
    .registers 2

    .line 116
    const-string v0, "unregisterEvents"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 117
    return-void
.end method


# virtual methods
.method public blacklist checkIsSwitchAvailable(III)Z
    .registers 11
    .param p1, "voiceCallphoneId"    # I
    .param p2, "primaryPhoneId"    # I
    .param p3, "preferPhoneId"    # I

    .line 239
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSmartDataSwitchSupport()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 240
    const-string v0, "checkIsSwitchAvailable: not have TempDataSwitchCapability"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 241
    return v1

    .line 244
    :cond_d
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->getAospTemporaryDataSettings(I)Z

    move-result v0

    if-nez v0, :cond_19

    .line 245
    const-string v0, "checkIsSwitchAvailable() settings is off, not passed"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 246
    return v1

    .line 249
    :cond_19
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInternalDsdaMode()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_41

    .line 250
    invoke-direct {p0, p2}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->findPhoneById(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 251
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v0, :cond_41

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isDataAllowed()Z

    move-result v3

    if-eqz v3, :cond_41

    .line 252
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 253
    invoke-static {p3}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 254
    if-eq p2, p3, :cond_3f

    move v1, v2

    :cond_3f
    return v1

    .line 256
    :cond_40
    return v1

    .line 260
    .end local v0    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_41
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->getVoiceNetworkType(I)I

    move-result v0

    .line 261
    .local v0, "nwType":I
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isVoLteCalling(I)Z

    move-result v3

    .line 262
    .local v3, "isVoLteCalling":Z
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->getTemporaryDataMode()I

    move-result v4

    .line 263
    .local v4, "mode":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkIsSwitchAvailable() nwType="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isCdma="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 264
    invoke-static {v0}, Landroid/telephony/ServiceState;->isCdma(I)Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isVoLteCalling="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isSrvccDuringCall="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSrvccDuringCall:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 263
    invoke-static {v5}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 267
    const/16 v5, 0x10

    if-nez v4, :cond_9d

    .line 268
    invoke-static {v0}, Landroid/telephony/ServiceState;->isCdma(I)Z

    move-result v6

    if-nez v6, :cond_97

    if-ne v0, v5, :cond_dc

    .line 270
    :cond_97
    const-string v2, "checkIsSwitchAvailable(): not passed, mode TEMP_DATA_MODE_DEFAULT"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 271
    return v1

    .line 273
    :cond_9d
    if-ne v4, v2, :cond_af

    .line 274
    invoke-static {v0}, Landroid/telephony/ServiceState;->isCdma(I)Z

    move-result v6

    if-nez v6, :cond_a9

    if-eq v0, v5, :cond_a9

    if-nez v3, :cond_dc

    .line 277
    :cond_a9
    const-string v2, "checkIsSwitchAvailable(): not passed, mode TEMP_DATA_MODE_ONLY_VOLTE"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 278
    return v1

    .line 280
    :cond_af
    const/4 v6, 0x2

    if-ne v4, v6, :cond_c6

    .line 281
    invoke-static {v0}, Landroid/telephony/ServiceState;->isCdma(I)Z

    move-result v6

    if-nez v6, :cond_c0

    if-eq v0, v5, :cond_c0

    if-nez v3, :cond_dc

    iget-boolean v5, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSrvccDuringCall:Z

    if-nez v5, :cond_dc

    .line 284
    :cond_c0
    const-string v2, "checkIsSwitchAvailable(): not passed, mode TEMP_DATA_MODE_EXCEPT_CSFB"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 285
    return v1

    .line 288
    :cond_c6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkIsSwitchAvailable(): not passed, unknown mode:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 291
    :cond_dc
    const-string v1, "checkIsSwitchAvailable(): passed"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 292
    return v2
.end method

.method public blacklist dispose()V
    .registers 2

    .line 105
    const-string v0, "SmartDataSwitchAssistant.dispose"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 106
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSmartDataSwitchSupport()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 107
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->unregisterEvents()V

    .line 109
    :cond_e
    return-void
.end method

.method public blacklist getAospTemporaryDataSettings(I)Z
    .registers 4
    .param p1, "phoneId"    # I

    .line 301
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->findPhoneById(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 302
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isAutoSwitchEnabledByUser(Lcom/android/internal/telephony/Phone;)Z

    move-result v1

    return v1
.end method

.method public blacklist getTemporaryDataMode()I
    .registers 4

    .line 314
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mResolver:Landroid/content/ContentResolver;

    const-string v1, "temp_data_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 315
    .local v0, "mode":I
    return v0
.end method

.method public blacklist getVoiceNetworkType(I)I
    .registers 3
    .param p1, "phoneId"    # I

    .line 173
    const/4 v0, -0x1

    if-ne p1, v0, :cond_a

    .line 174
    const-string v0, "updateCallType() invalid Phone Id!"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->loge(Ljava/lang/String;)V

    .line 175
    const/4 v0, 0x0

    return v0

    .line 177
    :cond_a
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    iget-object v0, v0, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getRilVoiceRadioTechnology()I

    move-result v0

    return v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 123
    iget v0, p1, Landroid/os/Message;->what:I

    rem-int/lit8 v0, v0, 0xa

    .line 124
    .local v0, "phoneId":I
    iget v1, p1, Landroid/os/Message;->what:I

    sub-int/2addr v1, v0

    .line 126
    .local v1, "eventId":I
    sparse-switch v1, :sswitch_data_54

    .line 139
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unhandled message with number: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    goto :goto_53

    .line 133
    :sswitch_23
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->onServiceStateChanged(I)Z

    move-result v2

    if-eqz v2, :cond_53

    .line 134
    const-string v2, "EVENT_SERVICE_STATE_CHANGED: notify"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 135
    iget-object v2, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mReEvalueRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    goto :goto_53

    .line 128
    :sswitch_34
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SRVCC, phoneId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->onSrvccStateChanged()V

    .line 130
    iget-object v2, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mReEvalueRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    .line 131
    nop

    .line 142
    :cond_53
    :goto_53
    return-void

    :sswitch_data_54
    .sparse-switch
        0xa -> :sswitch_34
        0x14 -> :sswitch_23
    .end sparse-switch
.end method

.method public blacklist onDsdaStateChanged()V
    .registers 2

    .line 296
    const-string v0, "onDsdaStateChanged: notify"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 297
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mReEvalueRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    .line 298
    return-void
.end method

.method public blacklist onServiceStateChanged(I)Z
    .registers 5
    .param p1, "phoneId"    # I

    .line 186
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->getInCallPhoneId()I

    move-result v0

    const/4 v1, 0x0

    if-eq p1, v0, :cond_8

    .line 187
    return v1

    .line 189
    :cond_8
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->getVoiceNetworkType(I)I

    move-result v0

    .line 190
    .local v0, "voiceNwType":I
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isNetworkTypeChanged(I)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 191
    const/4 v1, 0x1

    return v1

    .line 193
    :cond_14
    return v1
.end method

.method public blacklist onSrvccStateChanged()V
    .registers 2

    .line 181
    const-string v0, "onSrvccStateChanged()"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 182
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSrvccDuringCall:Z

    .line 183
    return-void
.end method

.method public blacklist regServiceStateChangedEvent()V
    .registers 5

    .line 159
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhoneNum:I

    if-ge v0, v1, :cond_12

    .line 161
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    add-int/lit8 v2, v0, 0x14

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 159
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 163
    .end local v0    # "i":I
    :cond_12
    return-void
.end method

.method public blacklist regSrvccEvent()V
    .registers 5

    .line 145
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhoneNum:I

    if-ge v0, v1, :cond_12

    .line 147
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    add-int/lit8 v2, v0, 0xa

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForHandoverStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 145
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 149
    .end local v0    # "i":I
    :cond_12
    return-void
.end method

.method public blacklist registerReEvaluateEvent(Landroid/os/Handler;ILjava/lang/Object;I)V
    .registers 7
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;
    .param p4, "phoneId"    # I

    .line 201
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSmartDataSwitchSupport()Z

    move-result v0

    if-nez v0, :cond_c

    .line 202
    const-string v0, "registerReEvaluateEvent: not have TempDataSwitchCapability"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 203
    return-void

    .line 205
    :cond_c
    new-instance v0, Lcom/android/internal/telephony/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/internal/telephony/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 206
    .local v0, "r":Lcom/android/internal/telephony/Registrant;
    const-string v1, "registerReEvaluateEvent()"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 207
    invoke-virtual {p0, p4}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->setInCallPhoneId(I)V

    .line 208
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mReEvalueRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/RegistrantList;->add(Lcom/android/internal/telephony/Registrant;)V

    .line 209
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSrvccDuringCall:Z

    .line 210
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->regServiceStateChangedEvent()V

    .line 211
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->regSrvccEvent()V

    .line 212
    return-void
.end method

.method public blacklist setInCallPhoneId(I)V
    .registers 2
    .param p1, "phoneId"    # I

    .line 319
    iput p1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mInCallPhoneId:I

    .line 320
    return-void
.end method

.method public blacklist unregServiceStateChangedEvent()V
    .registers 3

    .line 166
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhoneNum:I

    if-ge v0, v1, :cond_f

    .line 168
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Lcom/android/internal/telephony/Phone;->unregisterForServiceStateChanged(Landroid/os/Handler;)V

    .line 166
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 170
    .end local v0    # "i":I
    :cond_f
    return-void
.end method

.method public blacklist unregSrvccEvent()V
    .registers 3

    .line 152
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhoneNum:I

    if-ge v0, v1, :cond_f

    .line 154
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Lcom/android/internal/telephony/Phone;->unregisterForHandoverStateChanged(Landroid/os/Handler;)V

    .line 152
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 156
    .end local v0    # "i":I
    :cond_f
    return-void
.end method

.method public blacklist unregisterReEvaluateEvent(Landroid/os/Handler;)V
    .registers 3
    .param p1, "h"    # Landroid/os/Handler;

    .line 225
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSmartDataSwitchSupport()Z

    move-result v0

    if-nez v0, :cond_c

    .line 226
    const-string v0, "unregisterReEvaluateEvent: not have TempDataSwitchCapability"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 227
    return-void

    .line 229
    :cond_c
    const-string v0, "unregisterReEvaluateEvent()"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 230
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->setInCallPhoneId(I)V

    .line 231
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mReEvalueRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 232
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSrvccDuringCall:Z

    .line 233
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->unregServiceStateChangedEvent()V

    .line 234
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->unregSrvccEvent()V

    .line 235
    return-void
.end method

.method public blacklist updatePhones([Lcom/android/internal/telephony/Phone;)V
    .registers 4
    .param p1, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePhones: prev="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhoneNum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", current="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->logd(Ljava/lang/String;)V

    .line 56
    iget v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhoneNum:I

    array-length v1, p1

    if-le v0, v1, :cond_29

    return-void

    .line 58
    :cond_29
    iget v0, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhoneNum:I

    .line 60
    .local v0, "prevPhoneNum":I
    iput-object p1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhones:[Lcom/android/internal/telephony/Phone;

    .line 61
    array-length v1, p1

    iput v1, p0, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->mPhoneNum:I

    .line 62
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->isSmartDataSwitchSupport()Z

    move-result v1

    if-eqz v1, :cond_39

    .line 63
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->registerEvents()V

    .line 65
    :cond_39
    return-void
.end method
