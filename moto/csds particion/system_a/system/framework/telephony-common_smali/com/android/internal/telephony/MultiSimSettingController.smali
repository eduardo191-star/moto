.class public Lcom/android/internal/telephony/MultiSimSettingController;
.super Landroid/os/Handler;
.source "MultiSimSettingController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/MultiSimSettingController$UpdateDefaultAction;,
        Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;,
        Lcom/android/internal/telephony/MultiSimSettingController$DataSettingsControllerCallback;
    }
.end annotation


# static fields
.field public static final blacklist EVENT_MULTI_SIM_CONFIG_CHANGED:I = 0x8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final blacklist EVENT_RADIO_STATE_CHANGED:I = 0x9
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field protected static final blacklist EVENT_SUBSCRIPTION_INFO_CHANGED:I = 0x4

.field protected static blacklist sInstance:Lcom/android/internal/telephony/MultiSimSettingController;


# instance fields
.field private blacklist mActiveModemCount:I

.field private blacklist mCallbacksCount:I

.field private blacklist mCarrierConfigLoadedSubIds:[I

.field protected final blacklist mContext:Landroid/content/Context;

.field private blacklist mConvertedPsimSubId:I

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mInitialHandling:Z

.field private final blacklist mIsAskEverytimeSupportedForSms:Z

.field private blacklist mNeedSetDefaultData:Z

.field private blacklist mNeedSetDefaultSms:Z

.field private blacklist mNeedSetDefaultVoice:Z

.field private blacklist mPrimarySubList:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSubInfoInitialized:Z

.field protected final blacklist mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;


# direct methods
.method public static synthetic blacklist $r8$lambda$4UrN2ZMe4T1KPCzRacrWAwrB38Q(Landroid/telephony/SubscriptionInfo;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->lambda$updatePrimarySubListAndGetChangeType$1(Landroid/telephony/SubscriptionInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$DWXUSY8r1Bqs6I96sCQH_cbkjvc(Landroid/telephony/SubscriptionInfo;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->lambda$updatePrimarySubListAndGetChangeType$3(Landroid/telephony/SubscriptionInfo;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$gUeMTUTT2xFmVg77KR2BF49poco(Lcom/android/internal/telephony/MultiSimSettingController;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/MultiSimSettingController;->lambda$new$0(IIII)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$p0_pBQTGu-AkxSR0bHlJP69Q5l4(Landroid/telephony/SubscriptionInfo;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->lambda$updatePrimarySubListAndGetChangeType$2(Landroid/telephony/SubscriptionInfo;)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 5
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 236
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    const/4 v0, 0x0

    .line 146
    iput-boolean v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubInfoInitialized:Z

    const/4 v0, 0x1

    .line 153
    iput-boolean v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mInitialHandling:Z

    .line 237
    iput-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 238
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 239
    iput-object p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 242
    const-class p2, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/TelephonyManager;

    .line 244
    invoke-virtual {p2}, Landroid/telephony/TelephonyManager;->getSupportedModemCount()I

    move-result v0

    .line 245
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mCarrierConfigLoadedSubIds:[I

    const/4 v1, -0x1

    .line 246
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 248
    invoke-virtual {p2}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result p2

    iput p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mActiveModemCount:I

    const/16 p2, 0x8

    const/4 v0, 0x0

    .line 250
    invoke-static {p0, p2, v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->registerForMultiSimConfigChange(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 253
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x1110231

    .line 254
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mIsAskEverytimeSupportedForSms:Z

    .line 256
    const-class p2, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/CarrierConfigManager;

    .line 258
    new-instance p2, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/MultiSimSettingController;)V

    new-instance v0, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/telephony/MultiSimSettingController;)V

    invoke-virtual {p1, p2, v0}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    .line 262
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->getConvertedPsimSubscriptionId()I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mConvertedPsimSubId:I

    return-void
.end method

.method private blacklist areSubscriptionsInSameGroup(II)Z
    .registers 6

    .line 1071
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isUsableSubscriptionId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3b

    .line 1072
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->isUsableSubscriptionId(I)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_3b

    :cond_e
    const/4 v0, 0x1

    if-ne p1, p2, :cond_12

    return v0

    .line 1075
    :cond_12
    iget-object v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1076
    invoke-virtual {v2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p1

    .line 1077
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1078
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p1, :cond_3b

    if-eqz p0, :cond_3b

    .line 1080
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3b

    .line 1081
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3b

    move v1, v0

    :cond_3b
    :goto_3b
    return v1
.end method

.method private blacklist deactivateGroupedOpportunisticSubscriptionIfNeeded()V
    .registers 5

    .line 1186
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 1187
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    .line 1186
    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getAllSubInfoList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1187
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda0;-><init>()V

    .line 1188
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 1189
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 1191
    invoke-static {v0}, Lcom/android/internal/telephony/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_30

    return-void

    .line 1193
    :cond_30
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_34
    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_68

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 1194
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->isGroupDisabled()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->isActive()Z

    move-result v2

    if-eqz v2, :cond_34

    .line 1195
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "deactivateGroupedOpportunisticSubscriptionIfNeeded: Deactivating grouped opportunistic subscription "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1197
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1195
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 1198
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/MultiSimSettingController;->deactivateSubscription(Landroid/telephony/SubscriptionInfo;)V

    goto :goto_34

    :cond_68
    return-void
.end method

.method private blacklist deactivateSubscription(Landroid/telephony/SubscriptionInfo;)V
    .registers 6

    .line 1205
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->isEmbedded()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 1206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[deactivateSubscription] eSIM profile "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 1207
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    const-string v1, "euicc"

    .line 1208
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/euicc/EuiccManager;

    .line 1210
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getPortIndex()I

    move-result p1

    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const/high16 v2, 0x4000000

    const/4 v3, 0x0

    invoke-static {p0, v3, v1, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    const/4 v1, -0x1

    .line 1209
    invoke-virtual {v0, v1, p1, p0}, Landroid/telephony/euicc/EuiccManager;->switchToSubscription(IILandroid/app/PendingIntent;)V

    :cond_3e
    return-void
.end method

.method private blacklist getConvertedPsimSubscriptionId()I
    .registers 6

    .line 958
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportPsimToEsimConversion()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_3d

    .line 959
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-object v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 961
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    .line 960
    invoke-virtual {v0, v2, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getAvailableSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 962
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SubscriptionInfo;

    .line 963
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->isEmbedded()Z

    move-result v3

    if-nez v3, :cond_1f

    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getTransferStatus()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1f

    .line 964
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    goto :goto_1f

    .line 968
    :cond_3d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getConvertedPsimSubscriptionId: convertedSubId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    return v1
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/MultiSimSettingController;
    .registers 3

    .line 211
    const-class v0, Lcom/android/internal/telephony/MultiSimSettingController;

    monitor-enter v0

    .line 212
    :try_start_3
    sget-object v1, Lcom/android/internal/telephony/MultiSimSettingController;->sInstance:Lcom/android/internal/telephony/MultiSimSettingController;

    if-nez v1, :cond_11

    .line 213
    const-string v1, "MultiSimSettingController"

    const-string v2, "getInstance null"

    invoke-static {v1, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    .line 216
    :cond_11
    :goto_11
    sget-object v1, Lcom/android/internal/telephony/MultiSimSettingController;->sInstance:Lcom/android/internal/telephony/MultiSimSettingController;

    monitor-exit v0

    return-object v1

    .line 217
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method

.method private blacklist getSimSelectDialogType(IZZZ)I
    .registers 8

    .line 978
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "device_provisioned"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_10

    return v2

    .line 986
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_24

    const/4 v0, 0x2

    if-ne p1, v0, :cond_24

    if-eqz p2, :cond_22

    if-eqz p4, :cond_22

    if-nez p3, :cond_24

    :cond_22
    const/4 v2, 0x4

    goto :goto_38

    .line 989
    :cond_24
    iget-object p3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-le p3, v1, :cond_38

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->isUserVisibleChange(I)Z

    move-result p0

    if-nez p0, :cond_37

    const/4 p0, 0x6

    if-ne p1, p0, :cond_38

    if-nez p2, :cond_38

    :cond_37
    move v2, v1

    :cond_38
    :goto_38
    return v2
.end method

.method private blacklist getUserPrefDataSubIdFromDB()I
    .registers 3

    .line 1279
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "user_preferred_data_sub"

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private blacklist hasCalling()Z
    .registers 2

    .line 266
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-static {v0}, Lcom/android/internal/telephony/TelephonyCapabilities;->minimalTelephonyCdmCheck(Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 267
    :cond_a
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.telephony.calling"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private blacklist hasData()Z
    .registers 2

    .line 272
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-static {v0}, Lcom/android/internal/telephony/TelephonyCapabilities;->minimalTelephonyCdmCheck(Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 273
    :cond_a
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.telephony.data"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private blacklist hasMessaging()Z
    .registers 2

    .line 278
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-static {v0}, Lcom/android/internal/telephony/TelephonyCapabilities;->minimalTelephonyCdmCheck(Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 279
    :cond_a
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.telephony.messaging"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static blacklist init(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/MultiSimSettingController;
    .registers 4
    .param p1    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 225
    const-class v0, Lcom/android/internal/telephony/MultiSimSettingController;

    monitor-enter v0

    .line 226
    :try_start_3
    sget-object v1, Lcom/android/internal/telephony/MultiSimSettingController;->sInstance:Lcom/android/internal/telephony/MultiSimSettingController;

    if-nez v1, :cond_11

    .line 227
    new-instance v1, Lcom/android/internal/telephony/MultiSimSettingController;

    invoke-direct {v1, p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    sput-object v1, Lcom/android/internal/telephony/MultiSimSettingController;->sInstance:Lcom/android/internal/telephony/MultiSimSettingController;

    goto :goto_29

    :catchall_f
    move-exception p0

    goto :goto_2d

    .line 229
    :cond_11
    const-string p0, "MultiSimSettingController"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "init() called multiple times!  sInstance = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/android/internal/telephony/MultiSimSettingController;->sInstance:Lcom/android/internal/telephony/MultiSimSettingController;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    :goto_29
    sget-object p0, Lcom/android/internal/telephony/MultiSimSettingController;->sInstance:Lcom/android/internal/telephony/MultiSimSettingController;

    monitor-exit v0

    return-object p0

    .line 232
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_f

    throw p0
.end method

.method private blacklist isRadioAvailableOnAllSubs()Z
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    .line 1284
    :goto_2
    iget v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mActiveModemCount:I

    if-ge v1, v2, :cond_1f

    .line 1285
    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    if-eqz v2, :cond_1c

    .line 1286
    iget-object v3, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 1287
    invoke-interface {v3}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_1b

    .line 1288
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->isShuttingDown()Z

    move-result v2

    if-eqz v2, :cond_1c

    :cond_1b
    return v0

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1f
    const/4 p0, 0x1

    return p0
.end method

.method private blacklist isReadyToReevaluate()Z
    .registers 7

    .line 522
    invoke-virtual {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->isCarrierConfigLoadedForAllSub()Z

    move-result v0

    .line 523
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1a

    .line 526
    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabled()Z

    move-result v4

    if-nez v4, :cond_18

    .line 527
    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteBeingEnabled()Z

    move-result v1

    if-eqz v1, :cond_1a

    :cond_18
    move v1, v2

    goto :goto_1b

    :cond_1a
    move v1, v3

    .line 531
    :goto_1b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isReadyToReevaluate: subInfoInitialized="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubInfoInitialized:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", carrierConfigsLoaded="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", satelliteEnabledOrBeingEnabled="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 535
    iget-boolean p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubInfoInitialized:Z

    if-eqz p0, :cond_4a

    if-eqz v0, :cond_4a

    if-nez v1, :cond_4a

    goto :goto_4b

    :cond_4a
    move v2, v3

    :goto_4b
    return v2
.end method

.method private blacklist isUserVisibleChange(I)Z
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_b

    const/4 v0, 0x2

    if-eq p1, v0, :cond_b

    const/4 v0, 0x3

    if-ne p1, v0, :cond_a

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :cond_b
    :goto_b
    return p0
.end method

.method private synthetic blacklist lambda$new$0(IIII)V
    .registers 5

    .line 260
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/MultiSimSettingController;->onCarrierConfigChanged(II)V

    return-void
.end method

.method private static synthetic blacklist lambda$updatePrimarySubListAndGetChangeType$1(Landroid/telephony/SubscriptionInfo;)Z
    .registers 1

    .line 755
    invoke-virtual {p0}, Landroid/telephony/SubscriptionInfo;->isOpportunistic()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic blacklist lambda$updatePrimarySubListAndGetChangeType$2(Landroid/telephony/SubscriptionInfo;)Z
    .registers 2

    .line 756
    invoke-virtual {p0}, Landroid/telephony/SubscriptionInfo;->getProfileClass()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private static synthetic blacklist lambda$updatePrimarySubListAndGetChangeType$3(Landroid/telephony/SubscriptionInfo;)Ljava/lang/Integer;
    .registers 1

    .line 757
    invoke-virtual {p0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 2

    .line 1307
    const-string p0, "MultiSimSettingController"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 2

    .line 1311
    const-string p0, "MultiSimSettingController"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist onAllSubscriptionsLoaded()V
    .registers 7

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAllSubscriptionsLoaded: mSubInfoInitialized="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubInfoInitialized:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 425
    iget-boolean v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubInfoInitialized:Z

    if-nez v0, :cond_3b

    const/4 v0, 0x1

    .line 426
    iput-boolean v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubInfoInitialized:Z

    .line 427
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->getConvertedPsimSubscriptionId()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mConvertedPsimSubId:I

    .line 428
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_29
    if-ge v2, v1, :cond_38

    aget-object v3, v0, v2

    .line 429
    iget-object v3, v3, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v4, 0x9

    const/4 v5, 0x0

    invoke-interface {v3, p0, v4, v5}, Lcom/android/internal/telephony/CommandsInterface;->registerForRadioStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    .line 431
    :cond_38
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->reEvaluateAll()V

    .line 433
    :cond_3b
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->registerDataSettingsControllerCallbackAsNeeded()V

    return-void
.end method

.method private blacklist onCarrierConfigChanged(II)V
    .registers 5

    .line 463
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCarrierConfigChanged phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 464
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    if-nez v0, :cond_37

    .line 465
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Carrier config change with invalid phoneId "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->loge(Ljava/lang/String;)V

    return-void

    .line 470
    :cond_37
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/CarrierConfigManager;

    .line 471
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    if-eqz v0, :cond_5a

    .line 473
    invoke-virtual {v0, p2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 472
    invoke-static {v0}, Landroid/telephony/CarrierConfigManager;->isConfigForIdentifiedCarrier(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 474
    :cond_53
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mCarrierConfigLoadedSubIds:[I

    aput p2, v0, p1

    .line 475
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->reEvaluateAll()V

    :cond_5a
    return-void
.end method

.method private blacklist onDefaultDataSettingChanged()V
    .registers 2

    .line 550
    const-string v0, "onDefaultDataSettingChanged"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 551
    invoke-virtual {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->disableDataForNonDefaultNonOpportunisticSubscriptions()V

    return-void
.end method

.method private blacklist onRoamingDataEnabled(IZ)V
    .registers 4

    .line 412
    const-string v0, "onRoamingDataEnabled"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 413
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/MultiSimSettingController;->setRoamingDataEnabledForGroup(IZ)V

    .line 416
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDataRoaming(II)I

    return-void
.end method

.method private blacklist onSubscriptionGroupChanged(Landroid/os/ParcelUuid;)V
    .registers 11

    .line 561
    const-string v0, "data_roaming"

    const-string v1, "mobile_data"

    const-string v2, "onSubscriptionGroupChanged"

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 563
    iget-object v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-object v3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 564
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v4

    .line 563
    invoke-virtual {v2, p1, v3, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionsInGroup(Landroid/os/ParcelUuid;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_bc

    .line 565
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_25

    goto/16 :goto_bc

    :cond_25
    const/4 v3, 0x0

    .line 569
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v4

    .line 570
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_34
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_51

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/telephony/SubscriptionInfo;

    .line 571
    invoke-virtual {v5}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v6

    .line 572
    invoke-virtual {v5}, Landroid/telephony/SubscriptionInfo;->isActive()Z

    move-result v7

    if-eqz v7, :cond_34

    invoke-virtual {v5}, Landroid/telephony/SubscriptionInfo;->isOpportunistic()Z

    move-result v5

    if-nez v5, :cond_34

    move v4, v6

    .line 578
    :cond_51
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "refSubId is "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    const/4 v2, -0x1

    .line 582
    :try_start_66
    iget-object v5, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-static {v5, v1, v4}, Lcom/android/internal/telephony/GlobalSettingsHelper;->getBoolean(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v1
    :try_end_6c
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_66 .. :try_end_6c} :catch_6d

    goto :goto_73

    .line 586
    :catch_6d
    iget-object v5, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-static {v5, v1, v2, v3}, Lcom/android/internal/telephony/GlobalSettingsHelper;->getBoolean(Landroid/content/Context;Ljava/lang/String;IZ)Z

    move-result v1

    .line 590
    :goto_73
    iget-object v5, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-object v6, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 591
    invoke-virtual {v6}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 592
    invoke-virtual {v7}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    .line 591
    invoke-virtual {v5, v6, v7, v8}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v5

    .line 593
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_8a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/telephony/SubscriptionInfo;

    .line 594
    invoke-virtual {v6}, Landroid/telephony/SubscriptionInfo;->getGroupUuid()Landroid/os/ParcelUuid;

    move-result-object v6

    invoke-virtual {p1, v6}, Landroid/os/ParcelUuid;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8a

    move v8, v3

    .line 601
    :cond_a1
    invoke-direct {p0, v4, v1, v8}, Lcom/android/internal/telephony/MultiSimSettingController;->onUserDataEnabled(IZZ)V

    .line 605
    :try_start_a4
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-static {p1, v0, v4}, Lcom/android/internal/telephony/GlobalSettingsHelper;->getBoolean(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v3

    .line 607
    invoke-direct {p0, v4, v3}, Lcom/android/internal/telephony/MultiSimSettingController;->onRoamingDataEnabled(IZ)V
    :try_end_ad
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_a4 .. :try_end_ad} :catch_ae

    goto :goto_b7

    .line 610
    :catch_ae
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-static {p1, v0, v2, v3}, Lcom/android/internal/telephony/GlobalSettingsHelper;->getBoolean(Landroid/content/Context;Ljava/lang/String;IZ)Z

    move-result p1

    .line 612
    invoke-direct {p0, v4, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->onRoamingDataEnabled(IZ)V

    .line 615
    :goto_b7
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p0, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->syncGroupedSetting(I)V

    :cond_bc
    :goto_bc
    return-void
.end method

.method private blacklist onSubscriptionsChanged()V
    .registers 2

    .line 442
    const-string v0, "onSubscriptionsChanged"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 443
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->reEvaluateAll()V

    return-void
.end method

.method private blacklist onUserDataEnabled(IZZ)V
    .registers 6

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[onUserDataEnabled] subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " enable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " setDefaultData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 390
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/MultiSimSettingController;->setUserDataEnabledForGroup(IZ)V

    .line 392
    invoke-virtual {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->ignoreSetDefaultDataForDataEnabled()Z

    move-result v0

    if-eqz v0, :cond_2e

    return-void

    .line 396
    :cond_2e
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v0

    .line 397
    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v1

    if-eq v1, p1, :cond_5e

    if-eqz v0, :cond_5e

    .line 400
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->isOpportunistic()Z

    move-result v1

    if-nez v1, :cond_5e

    if-eqz p2, :cond_5e

    .line 401
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->isActive()Z

    move-result p2

    if-eqz p2, :cond_5e

    if-eqz p3, :cond_5e

    .line 402
    iget-object p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string p3, "user_preferred_data_sub"

    invoke-static {p2, p3, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 404
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    :cond_5e
    return-void
.end method

.method private blacklist reEvaluateAll()V
    .registers 2

    .line 540
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->isReadyToReevaluate()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 541
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->updateDefaults()V

    .line 542
    invoke-virtual {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->disableDataForNonDefaultNonOpportunisticSubscriptions()V

    .line 543
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->deactivateGroupedOpportunisticSubscriptionIfNeeded()V

    return-void
.end method

.method private blacklist registerDataSettingsControllerCallbackAsNeeded()V
    .registers 7

    .line 1298
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1299
    iget v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mCallbacksCount:I

    :goto_6
    array-length v2, v0

    if-ge v1, v2, :cond_21

    .line 1300
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/MultiSimSettingController$DataSettingsControllerCallback;

    aget-object v4, v0, v1

    new-instance v5, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0}, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/MultiSimSettingController;)V

    invoke-direct {v3, v4, v5}, Lcom/android/internal/telephony/MultiSimSettingController$DataSettingsControllerCallback;-><init>(Lcom/android/internal/telephony/Phone;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/data/DataSettingsManager;->registerCallback(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 1303
    :cond_21
    array-length v0, v0

    iput v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mCallbacksCount:I

    return-void
.end method

.method private blacklist sendDefaultSubConfirmedNotification(I)V
    .registers 5

    .line 808
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 809
    const-string v1, "android.telephony.action.PRIMARY_SUBSCRIPTION_LIST_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 810
    const-string v1, "com.android.settings"

    const-string v2, "com.android.settings.sim.SimSelectNotification"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 813
    const-string v1, "android.telephony.extra.DEFAULT_SUBSCRIPTION_SELECT_TYPE"

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 815
    const-string v1, "android.telephony.extra.SUBSCRIPTION_ID"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 817
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private blacklist sendSubChangeNotificationIfNeeded(IZZZ)V
    .registers 6

    .line 823
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isEsimBootStrapProvisioningActivated()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 824
    const-string p1, "esim bootstrap activation in progress, skip notification"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    return-void

    .line 829
    :cond_e
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/MultiSimSettingController;->getSimSelectDialogType(IZZZ)I

    move-result p2

    .line 831
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "sendSubChangeNotificationIfNeeded: simSelectDialogType="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 832
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->getSimCombinationWarningParams(I)Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;

    move-result-object p1

    if-nez p2, :cond_30

    .line 834
    iget p3, p1, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;->mWarningType:I

    if-eqz p3, :cond_9e

    .line 836
    :cond_30
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "[sendSubChangeNotificationIfNeeded] showing dialog type "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 838
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "[sendSubChangeNotificationIfNeeded] showing sim warning "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p4, p1, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;->mWarningType:I

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 840
    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3}, Landroid/content/Intent;-><init>()V

    .line 841
    const-string p4, "android.telephony.action.PRIMARY_SUBSCRIPTION_LIST_CHANGED"

    invoke-virtual {p3, p4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 842
    const-string p4, "com.android.settings"

    const-string v0, "com.android.settings.sim.SimSelectNotification"

    invoke-virtual {p3, p4, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p4, 0x10000000

    .line 844
    invoke-virtual {p3, p4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 846
    const-string p4, "android.telephony.extra.DEFAULT_SUBSCRIPTION_SELECT_TYPE"

    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 p4, 0x4

    if-ne p2, p4, :cond_86

    .line 848
    iget-object p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    const/4 p4, 0x0

    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/Serializable;

    const-string p4, "android.telephony.extra.SUBSCRIPTION_ID"

    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 851
    :cond_86
    const-string p2, "android.telephony.extra.SIM_COMBINATION_WARNING_TYPE"

    iget p4, p1, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;->mWarningType:I

    invoke-virtual {p3, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 852
    iget p2, p1, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;->mWarningType:I

    const/4 p4, 0x1

    if-ne p2, p4, :cond_99

    .line 853
    const-string p2, "android.telephony.extra.SIM_COMBINATION_NAMES"

    iget-object p1, p1, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;->mSimNames:Ljava/lang/String;

    invoke-virtual {p3, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 855
    :cond_99
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_9e
    return-void
.end method

.method private blacklist setDefaultForPsimConversionChanged(IZZZ)Z
    .registers 7

    .line 870
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportPsimToEsimConversion()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 871
    const-string p1, "pSIM to eSIM conversion is not supported"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    return v1

    .line 874
    :cond_f
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isEsimBootStrapProvisioningActivated()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 875
    const-string p1, "esim bootstrap activation in progress, skip notification"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    return v1

    .line 880
    :cond_1d
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/MultiSimSettingController;->getSimSelectDialogType(IZZZ)I

    move-result p2

    .line 882
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->getSimCombinationWarningParams(I)Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;

    move-result-object p1

    .line 883
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "[setDefaultForPsimConversionChanged]showing dialog type:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    if-nez p2, :cond_3f

    .line 884
    iget p1, p1, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;->mWarningType:I

    if-eqz p1, :cond_17e

    .line 886
    :cond_3f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "[setDefaultForPsimConversionChanged]Converted pSIM:"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mConvertedPsimSubId:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 887
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->getConvertedPsimSubscriptionId()I

    move-result p1

    const/4 p3, -0x1

    if-eq p1, p3, :cond_17e

    .line 888
    iget p4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mConvertedPsimSubId:I

    if-eq p1, p4, :cond_17e

    const/4 p4, 0x4

    const/4 v0, 0x1

    if-ne p2, p4, :cond_d0

    .line 893
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultVoiceSubId()I

    move-result p1

    if-ne p1, p3, :cond_6e

    .line 895
    iput-boolean v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultVoice:Z

    .line 898
    :cond_6e
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSmsSubId()I

    move-result p1

    if-ne p1, p3, :cond_78

    .line 900
    iput-boolean v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultSms:Z

    .line 903
    :cond_78
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result p1

    if-ne p1, p3, :cond_82

    .line 905
    iput-boolean v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultData:Z

    .line 907
    :cond_82
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "select type all, set preferred SIM :"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 908
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-object p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultVoiceSubId(I)V

    .line 909
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-object p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultSmsSubId(I)V

    .line 910
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    return v0

    :cond_d0
    if-ne p2, v0, :cond_17e

    .line 915
    iget-object p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 916
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "need to set voice:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultVoice:Z

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p4, ", sms:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultSms:Z

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p4, ", data:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultData:Z

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 921
    iget-boolean p3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultVoice:Z

    if-eqz p3, :cond_127

    .line 922
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "set preferred call, subId:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 923
    iget-object p3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p3, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultVoiceSubId(I)V

    .line 924
    iput-boolean v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultVoice:Z

    .line 928
    :cond_127
    iget-boolean p3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultSms:Z

    if-eqz p3, :cond_146

    .line 929
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "set preferred sms, subId:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 930
    iget-object p3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p3, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultSmsSubId(I)V

    .line 931
    iput-boolean v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultSms:Z

    .line 935
    :cond_146
    iget-boolean p3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultData:Z

    if-eqz p3, :cond_165

    .line 936
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "set preferred data, subId:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 937
    iget-object p3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p3, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    .line 938
    iput-boolean v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mNeedSetDefaultData:Z

    .line 940
    :cond_165
    iput p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mConvertedPsimSubId:I

    .line 941
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "set converted pSIM subId:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mConvertedPsimSubId:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    return v0

    :cond_17e
    return v1
.end method

.method private blacklist setRoamingDataEnabledForGroup(IZ)V
    .registers 6

    .line 1128
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1129
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p1

    if-eqz p1, :cond_4e

    .line 1130
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_4e

    .line 1131
    :cond_13
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    .line 1132
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object p1

    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 1133
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    .line 1132
    invoke-virtual {v0, p1, v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionsInGroup(Landroid/os/ParcelUuid;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_32

    return-void

    .line 1136
    :cond_32
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_36
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 1138
    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    const-string v2, "data_roaming"

    .line 1139
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v0

    .line 1138
    invoke-static {v1, v2, v0, p2}, Lcom/android/internal/telephony/GlobalSettingsHelper;->setBoolean(Landroid/content/Context;Ljava/lang/String;IZ)Z

    goto :goto_36

    :cond_4e
    :goto_4e
    return-void
.end method

.method private blacklist updateDefaultValue(Ljava/util/List;ILcom/android/internal/telephony/MultiSimSettingController$UpdateDefaultAction;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I",
            "Lcom/android/internal/telephony/MultiSimSettingController$UpdateDefaultAction;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1150
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->updateDefaultValue(Ljava/util/List;ILcom/android/internal/telephony/MultiSimSettingController$UpdateDefaultAction;Z)Z

    move-result p0

    return p0
.end method

.method private blacklist updateDefaultValue(Ljava/util/List;ILcom/android/internal/telephony/MultiSimSettingController$UpdateDefaultAction;Z)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I",
            "Lcom/android/internal/telephony/MultiSimSettingController$UpdateDefaultAction;",
            "Z)Z"
        }
    .end annotation

    .line 1157
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, -0x1

    if-lez v0, :cond_4e

    .line 1158
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1159
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[updateDefaultValue] Record.id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 1165
    invoke-direct {p0, v0, p2}, Lcom/android/internal/telephony/MultiSimSettingController;->areSubscriptionsInSameGroup(II)Z

    move-result v2

    if-nez v2, :cond_39

    if-nez p4, :cond_b

    if-ne p2, v1, :cond_b

    .line 1168
    :cond_39
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "[updateDefaultValue] updates to subId="

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    move v1, v0

    :cond_4e
    if-eq p2, v1, :cond_6f

    .line 1175
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "[updateDefaultValue: subId] from "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 1176
    invoke-interface {p3, v1}, Lcom/android/internal/telephony/MultiSimSettingController$UpdateDefaultAction;->update(I)V

    .line 1179
    :cond_6f
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result p0

    return p0
.end method

.method private blacklist updatePrimarySubListAndGetChangeType(Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;)I"
        }
    .end annotation

    .line 753
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    .line 754
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda6;-><init>()V

    .line 755
    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda7;-><init>()V

    .line 756
    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda8;-><init>()V

    .line 757
    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 758
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    .line 760
    iget-boolean v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mInitialHandling:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_36

    .line 761
    iput-boolean v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mInitialHandling:Z

    const/4 p0, 0x6

    return p0

    .line 764
    :cond_36
    invoke-interface {p1, v0}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3d

    return v2

    .line 765
    :cond_3d
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-le p1, v1, :cond_4b

    const/4 p0, 0x1

    return p0

    .line 767
    :cond_4b
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ne p1, v1, :cond_8c

    .line 770
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 772
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_71
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_88

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 773
    invoke-direct {p0, v1, v3}, Lcom/android/internal/telephony/MultiSimSettingController;->areSubscriptionsInSameGroup(II)Z

    move-result v3

    if-eqz v3, :cond_71

    goto :goto_5d

    :cond_88
    const/4 p0, 0x3

    return p0

    :cond_8a
    const/4 p0, 0x4

    return p0

    .line 785
    :cond_8c
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_90
    :goto_90
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 786
    iget-object v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a9

    goto :goto_90

    .line 787
    :cond_a9
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v0

    if-eqz v0, :cond_d3

    .line 789
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->isActive()Z

    move-result v2

    if-nez v2, :cond_b8

    goto :goto_d3

    .line 797
    :cond_b8
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->isOpportunistic()Z

    move-result v0

    if-nez v0, :cond_90

    .line 799
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[updatePrimarySubListAndGetChangeType]: missing active primary subId "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->loge(Ljava/lang/String;)V

    goto :goto_90

    .line 790
    :cond_d3
    :goto_d3
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 791
    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/MultiSimSettingController;->areSubscriptionsInSameGroup(II)Z

    move-result v0

    if-eqz v0, :cond_d9

    const/4 p0, 0x7

    return p0

    :cond_f1
    const/4 p0, 0x2

    return p0

    :cond_f3
    const/4 p0, 0x5

    return p0
.end method

.method private blacklist updateUserPreferences(Ljava/util/List;ZZZ)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;ZZZ)V"
        }
    .end annotation

    .line 1227
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_103

    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1228
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubInfoCountMax()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_11

    goto/16 :goto_103

    .line 1232
    :cond_11
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->isRadioAvailableOnAllSubs()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 1233
    const-string p1, "Radio is in Invalid state, Ignore Updating User Preference!!!"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    return-void

    .line 1236
    :cond_1d
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v0

    .line 1239
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateUserPreferences:  dds = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " voice = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1240
    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultVoiceSubId()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " sms = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1241
    invoke-virtual {v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSmsSubId()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1239
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 1244
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1246
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->hasMessaging()Z

    move-result v5

    if-eqz v5, :cond_71

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, v1, :cond_71

    if-nez p4, :cond_71

    .line 1247
    iget-object p4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p4, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultSmsSubId(I)V

    .line 1250
    :cond_71
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->hasCalling()Z

    move-result p4

    if-eqz p4, :cond_84

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p4

    if-ne p4, v1, :cond_84

    if-nez p3, :cond_84

    .line 1251
    iget-object p3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p3, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultVoiceSubId(I)V

    .line 1254
    :cond_84
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->getUserPrefDataSubIdFromDB()I

    move-result p3

    .line 1256
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "User pref subId = "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " current dds "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " next active subId "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p4}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 1259
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->hasData()Z

    move-result p4

    if-eqz p4, :cond_d1

    .line 1261
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p1, p4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ca

    .line 1262
    invoke-static {p3}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result p1

    if-eqz p1, :cond_ca

    if-eq v0, p3, :cond_ca

    .line 1264
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p1, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    goto :goto_d1

    :cond_ca
    if-nez p2, :cond_d1

    .line 1266
    iget-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    .line 1271
    :cond_d1
    :goto_d1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "updateUserPreferences: after dds = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1272
    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1273
    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultVoiceSubId()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1274
    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSmsSubId()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1271
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    :cond_103
    :goto_103
    return-void
.end method


# virtual methods
.method protected blacklist autoSetDefaultDataWhenRemoved()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected blacklist carrierConfigReallyLoaded()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected blacklist disableDataForNonDefaultNonOpportunisticSubscriptions()V
    .registers 9

    .line 1049
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->isReadyToReevaluate()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1051
    :cond_7
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v0

    .line 1053
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    if-ge v4, v2, :cond_77

    aget-object v5, v1, v4

    .line 1054
    iget-object v6, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1055
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v6

    if-eqz v6, :cond_2c

    .line 1056
    invoke-virtual {v6}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isOpportunistic()Z

    move-result v6

    if-eqz v6, :cond_2c

    const/4 v6, 0x1

    goto :goto_2d

    :cond_2c
    move v6, v3

    .line 1057
    :goto_2d
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v7

    if-eq v7, v0, :cond_74

    .line 1058
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v7

    invoke-static {v7}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v7

    if-eqz v7, :cond_74

    if-nez v6, :cond_74

    .line 1060
    invoke-interface {v5}, Lcom/android/internal/telephony/PhoneInternalInterface;->isUserDataEnabled()Z

    move-result v6

    if-eqz v6, :cond_74

    .line 1061
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v6

    invoke-direct {p0, v0, v6}, Lcom/android/internal/telephony/MultiSimSettingController;->areSubscriptionsInSameGroup(II)Z

    move-result v6

    if-nez v6, :cond_74

    .line 1062
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "setting data to false on "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 1063
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v5

    iget-object v6, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 1065
    invoke-virtual {v6}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v6

    .line 1063
    invoke-virtual {v5, v3, v3, v6}, Lcom/android/internal/telephony/data/DataSettingsManager;->setDataEnabled(IZLjava/lang/String;)V

    :cond_74
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    :cond_77
    return-void
.end method

.method protected blacklist filterOutClosedSim(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;)V"
        }
    .end annotation

    .line 0
    return-void
.end method

.method protected blacklist getSimCombinationWarningParams(I)Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;
    .registers 9

    .line 1007
    new-instance v0, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;-><init>(Lcom/android/internal/telephony/MultiSimSettingController;)V

    .line 1009
    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_f

    return-object v0

    .line 1012
    :cond_f
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->isUserVisibleChange(I)Z

    move-result p1

    if-nez p1, :cond_16

    return-object v0

    .line 1014
    :cond_16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1016
    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :cond_22
    :goto_22
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_60

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1017
    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v5

    invoke-static {v5}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v5

    if-eqz v5, :cond_22

    .line 1019
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->isCdmaSubscriptionAppPresent()Z

    move-result v6

    if-eqz v6, :cond_22

    add-int/lit8 v3, v3, 0x1

    .line 1022
    iget-object v6, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1023
    invoke-virtual {v6, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v4

    if-eqz v4, :cond_51

    .line 1025
    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    goto :goto_52

    :cond_51
    const/4 v4, 0x0

    .line 1027
    :goto_52
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5c

    .line 1029
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getCarrierName()Ljava/lang/String;

    move-result-object v4

    .line 1031
    :cond_5c
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_22

    :cond_60
    if-le v3, v2, :cond_6c

    .line 1036
    iput v2, v0, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;->mWarningType:I

    .line 1037
    const-string p0, " & "

    invoke-static {p0, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;->mSimNames:Ljava/lang/String;

    :cond_6c
    return-object v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 333
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_78

    :pswitch_7
    goto/16 :goto_76

    :pswitch_9
    move p1, v2

    .line 364
    :goto_a
    iget v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mActiveModemCount:I

    if-ge p1, v0, :cond_76

    .line 365
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 366
    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_39

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Radio unavailable on phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", clearing sub info initialized flag"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 372
    iput-boolean v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubInfoInitialized:Z

    goto :goto_76

    :cond_39
    add-int/lit8 p1, p1, 0x1

    goto :goto_a

    .line 360
    :pswitch_3c
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 361
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->onMultiSimConfigChanged(I)V

    goto :goto_76

    .line 357
    :pswitch_4c
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->onDefaultDataSettingChanged()V

    goto :goto_76

    .line 353
    :pswitch_50
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/ParcelUuid;

    .line 354
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->onSubscriptionGroupChanged(Landroid/os/ParcelUuid;)V

    goto :goto_76

    .line 350
    :pswitch_58
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->onSubscriptionsChanged()V

    goto :goto_76

    .line 347
    :pswitch_5c
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->onAllSubscriptionsLoaded()V

    goto :goto_76

    .line 341
    :pswitch_60
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 342
    iget p1, p1, Landroid/os/Message;->arg2:I

    if-eqz p1, :cond_67

    goto :goto_68

    :cond_67
    move v1, v2

    .line 343
    :goto_68
    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/MultiSimSettingController;->onRoamingDataEnabled(IZ)V

    goto :goto_76

    .line 335
    :pswitch_6c
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 336
    iget p1, p1, Landroid/os/Message;->arg2:I

    if-eqz p1, :cond_73

    move v2, v1

    .line 337
    :cond_73
    invoke-direct {p0, v0, v2, v1}, Lcom/android/internal/telephony/MultiSimSettingController;->onUserDataEnabled(IZZ)V

    :cond_76
    :goto_76
    return-void

    nop

    :pswitch_data_78
    .packed-switch 0x1
        :pswitch_6c
        :pswitch_60
        :pswitch_5c
        :pswitch_58
        :pswitch_50
        :pswitch_4c
        :pswitch_7
        :pswitch_3c
        :pswitch_9
    .end packed-switch
.end method

.method protected blacklist ignoreSetDefaultDataForDataEnabled()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist isCarrierConfigLoadedForAllSub()Z
    .registers 10
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 484
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubIdList(Z)[I

    move-result-object v0

    .line 485
    array-length v2, v0

    move v3, v1

    :goto_9
    if-ge v3, v2, :cond_3e

    aget v4, v0, v3

    .line 487
    iget-object v5, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mCarrierConfigLoadedSubIds:[I

    array-length v6, v5

    move v7, v1

    :goto_11
    if-ge v7, v6, :cond_1b

    aget v8, v5, v7

    if-ne v8, v4, :cond_18

    goto :goto_3b

    :cond_18
    add-int/lit8 v7, v7, 0x1

    goto :goto_11

    .line 493
    :cond_1b
    invoke-virtual {p0, v4}, Lcom/android/internal/telephony/MultiSimSettingController;->skipSpecificClosedSim(I)Z

    move-result v5

    if-nez v5, :cond_3b

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Carrier config subId "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " is not loaded."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    return v1

    :cond_3b
    :goto_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_3e
    const/4 p0, 0x1

    return p0
.end method

.method public blacklist notifyAllSubscriptionLoaded()V
    .registers 2

    const/4 v0, 0x3

    .line 306
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public blacklist notifyDefaultDataSubChanged()V
    .registers 2

    const/4 v0, 0x6

    .line 328
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public blacklist notifyRoamingDataEnabled(IZ)V
    .registers 4

    .line 296
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x2

    .line 297
    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :cond_e
    return-void
.end method

.method public blacklist notifySubscriptionGroupChanged(Landroid/os/ParcelUuid;)V
    .registers 3

    const/4 v0, 0x5

    .line 321
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public blacklist notifySubscriptionInfoChanged()V
    .registers 2

    .line 313
    const-string v0, "notifySubscriptionInfoChanged"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 314
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public blacklist notifyUserDataEnabled(IZ)V
    .registers 4

    .line 287
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    .line 288
    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :cond_e
    return-void
.end method

.method protected blacklist onMultiSimConfigChanged(I)V
    .registers 7

    .line 504
    iput p1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mActiveModemCount:I

    .line 505
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMultiSimConfigChanged: current ActiveModemCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mActiveModemCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 508
    :goto_18
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mCarrierConfigLoadedSubIds:[I

    array-length v1, v0

    if-ge p1, v1, :cond_23

    const/4 v1, -0x1

    .line 509
    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_18

    .line 511
    :cond_23
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_29
    if-ge v1, v0, :cond_38

    aget-object v2, p1, v1

    .line 512
    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v3, 0x9

    const/4 v4, 0x0

    invoke-interface {v2, p0, v3, v4}, Lcom/android/internal/telephony/CommandsInterface;->registerForRadioStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    .line 514
    :cond_38
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->registerDataSettingsControllerCallbackAsNeeded()V

    return-void
.end method

.method public blacklist onPhoneRemoved()V
    .registers 3

    .line 454
    const-string v0, "onPhoneRemoved"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 455
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_13

    .line 459
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->reEvaluateAll()V

    return-void

    .line 456
    :cond_13
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "This method must be called from the same looper as MultiSimSettingController."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected blacklist setUserDataEnabledForGroup(IZ)V
    .registers 6

    .line 1089
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setUserDataEnabledForGroup subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " enable "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 1091
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1092
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p1

    if-eqz p1, :cond_49

    .line 1093
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_49

    .line 1094
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1095
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object p1

    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 1096
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    .line 1094
    invoke-virtual {v0, p1, v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionsInGroup(Landroid/os/ParcelUuid;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    goto :goto_4a

    :cond_49
    const/4 p1, 0x0

    :goto_4a
    if-nez p1, :cond_4d

    return-void

    .line 1101
    :cond_4d
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_51
    :goto_51
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 1102
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    .line 1104
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->isActive()Z

    move-result v0

    if-eqz v0, :cond_82

    .line 1106
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1107
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result v0

    .line 1106
    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_51

    .line 1111
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 1113
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 1111
    invoke-virtual {v0, v2, p2, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->setDataEnabled(IZLjava/lang/String;)V

    goto :goto_51

    .line 1117
    :cond_82
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    const-string v2, "mobile_data"

    invoke-static {v0, v2, v1, p2}, Lcom/android/internal/telephony/GlobalSettingsHelper;->setBoolean(Landroid/content/Context;Ljava/lang/String;IZ)Z

    goto :goto_51

    :cond_8a
    return-void
.end method

.method protected blacklist skipSpecificClosedSim(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected blacklist specificPreprocessForSubList(Ljava/util/List;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;)Z"
        }
    .end annotation

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected blacklist updateDefaults()V
    .registers 8

    .line 633
    const-string v0, "updateDefaults"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 634
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->isReadyToReevaluate()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 636
    :cond_c
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 637
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    .line 638
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 637
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    .line 641
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->filterOutClosedSim(Ljava/util/List;)V

    .line 643
    invoke-static {v0}, Lcom/android/internal/telephony/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 644
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 645
    const-string v0, "updateDefaults: No active sub. Setting default to INVALID sub."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 647
    sget-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_COMMON:Z

    if-eqz v0, :cond_3c

    .line 648
    const-string v0, "[updateDefaultValues] No active sub. not clear default data subid"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    goto :goto_4c

    .line 650
    :cond_3c
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    .line 652
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultVoiceSubId(I)V

    .line 654
    iget-object p0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultSmsSubId(I)V

    :goto_4c
    return-void

    .line 662
    :cond_4d
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->specificPreprocessForSubList(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_54

    return-void

    .line 664
    :cond_54
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->updatePrimarySubListAndGetChangeType(Ljava/util/List;)I

    move-result v0

    .line 665
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateDefaultValues: change: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    if-nez v0, :cond_75

    .line 673
    invoke-virtual {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->carrierConfigReallyLoaded()Z

    move-result v1

    if-eqz v1, :cond_75

    return-void

    .line 681
    :cond_75
    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v1}, Lcom/android/internal/telephony/flags/FeatureFlags;->resetPrimarySimDefaultValues()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_87

    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v1, v3, :cond_e9

    goto :goto_9c

    .line 683
    :cond_87
    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    .line 682
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v1, v3, :cond_e9

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9c

    iget v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mActiveModemCount:I

    if-eq v1, v3, :cond_9c

    .line 687
    invoke-virtual {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->autoSetDefaultDataWhenRemoved()Z

    move-result v1

    if-eqz v1, :cond_e9

    .line 689
    :cond_9c
    :goto_9c
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 690
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateDefaultValues: to only primary sub "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 691
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->hasData()Z

    move-result v1

    if-eqz v1, :cond_c7

    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    .line 692
    :cond_c7
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->hasCalling()Z

    move-result v1

    if-eqz v1, :cond_d2

    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultVoiceSubId(I)V

    .line 693
    :cond_d2
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->hasMessaging()Z

    move-result v1

    if-eqz v1, :cond_dd

    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultSmsSubId(I)V

    .line 694
    :cond_dd
    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isEsimBootStrapProvisioningActivated()Z

    move-result v1

    if-nez v1, :cond_e8

    .line 695
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/MultiSimSettingController;->sendDefaultSubConfirmedNotification(I)V

    :cond_e8
    return-void

    .line 700
    :cond_e9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateDefaultValues: records: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 706
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->hasData()Z

    move-result v1

    if-eqz v1, :cond_121

    .line 708
    const-string v1, "updateDefaultValues: Update default data subscription"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 709
    iget-object v1, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    iget-object v3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 710
    invoke-virtual {v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v3

    iget-object v4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 711
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda1;

    invoke-direct {v5, v4}, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V

    .line 709
    invoke-direct {p0, v1, v3, v5}, Lcom/android/internal/telephony/MultiSimSettingController;->updateDefaultValue(Ljava/util/List;ILcom/android/internal/telephony/MultiSimSettingController$UpdateDefaultAction;)Z

    move-result v1

    goto :goto_122

    :cond_121
    move v1, v2

    .line 714
    :goto_122
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->hasCalling()Z

    move-result v3

    if-eqz v3, :cond_144

    .line 716
    const-string v3, "updateDefaultValues: Update default voice subscription"

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 717
    iget-object v3, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    iget-object v4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 718
    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultVoiceSubId()I

    move-result v4

    iget-object v5, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 719
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v6, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda2;

    invoke-direct {v6, v5}, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V

    .line 717
    invoke-direct {p0, v3, v4, v6}, Lcom/android/internal/telephony/MultiSimSettingController;->updateDefaultValue(Ljava/util/List;ILcom/android/internal/telephony/MultiSimSettingController$UpdateDefaultAction;)Z

    move-result v3

    goto :goto_145

    :cond_144
    move v3, v2

    .line 722
    :goto_145
    invoke-direct {p0}, Lcom/android/internal/telephony/MultiSimSettingController;->hasMessaging()Z

    move-result v4

    if-eqz v4, :cond_168

    .line 724
    const-string v2, "updateDefaultValues: Update default sms subscription"

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/MultiSimSettingController;->log(Ljava/lang/String;)V

    .line 725
    iget-object v2, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    iget-object v4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 726
    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSmsSubId()I

    move-result v4

    iget-object v5, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 727
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v6, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda3;

    invoke-direct {v6, v5}, Lcom/android/internal/telephony/MultiSimSettingController$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V

    iget-boolean v5, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mIsAskEverytimeSupportedForSms:Z

    .line 725
    invoke-direct {p0, v2, v4, v6, v5}, Lcom/android/internal/telephony/MultiSimSettingController;->updateDefaultValue(Ljava/util/List;ILcom/android/internal/telephony/MultiSimSettingController$UpdateDefaultAction;Z)Z

    move-result v2

    .line 731
    :cond_168
    iget-object v4, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x1110282

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v4

    if-nez v4, :cond_181

    .line 740
    invoke-direct {p0, v0, v1, v3, v2}, Lcom/android/internal/telephony/MultiSimSettingController;->setDefaultForPsimConversionChanged(IZZZ)Z

    move-result v4

    if-nez v4, :cond_186

    .line 742
    invoke-direct {p0, v0, v1, v3, v2}, Lcom/android/internal/telephony/MultiSimSettingController;->sendSubChangeNotificationIfNeeded(IZZZ)V

    goto :goto_186

    .line 745
    :cond_181
    iget-object v0, p0, Lcom/android/internal/telephony/MultiSimSettingController;->mPrimarySubList:Ljava/util/List;

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/android/internal/telephony/MultiSimSettingController;->updateUserPreferences(Ljava/util/List;ZZZ)V

    :cond_186
    :goto_186
    return-void
.end method
