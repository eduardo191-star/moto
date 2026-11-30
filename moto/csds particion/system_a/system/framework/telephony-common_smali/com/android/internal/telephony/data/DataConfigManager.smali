.class public Lcom/android/internal/telephony/data/DataConfigManager;
.super Landroid/os/Handler;
.source "DataConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;,
        Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;
    }
.end annotation


# static fields
.field private static final blacklist REEVALUATE_BOOTSTRAP_SIM_DATA_USAGE_MILLIS:J


# instance fields
.field private final blacklist mAutoDataSwitchNetworkTypeSignalMap:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation
.end field

.field private final blacklist mBandwidthMap:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mCapabilitiesExemptFromSingleDataList:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mCarrierConfig:Landroid/os/PersistableBundle;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDataConfigManagerCallbacks:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDataHandoverRetryRules:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDataSetupRetryRules:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDomesticRoamingMeteredApnTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mEnabledVopsNetworkTypesInNonVops:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Landroid/telephony/CarrierConfigManager$Ims$NetworkType;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mHandoverRuleList:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mImsReleaseRequestAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

.field private blacklist mIsApnConfigAnomalyReportEnabled:Z

.field private blacklist mIsInvalidQnsParamAnomalyReportEnabled:Z

.field protected final blacklist mLogTag:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mMeteredApnTypes:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mNetworkCapabilityPriorityMap:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mNetworkConnectingTimeout:I

.field private blacklist mNetworkDisconnectingTimeout:I

.field private blacklist mNetworkHandoverTimeout:I

.field private blacklist mNetworkUnwantedAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

.field protected final blacklist mPhone:Lcom/android/internal/telephony/Phone;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mResources:Landroid/content/res/Resources;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mRoamingMeteredApnTypes:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRoamingUnmeteredNetworkTypes:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSeparateMeteredRoamingApnEnabled:Z

.field private blacklist mSetupDataCallAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

.field private blacklist mShouldKeepNetworkUpInNonVops:Z

.field private final blacklist mSingleDataNetworkTypeList:Ljava/util/List;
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

.field private final blacklist mTcpBufferSizeMap:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mUnmeteredNetworkTypes:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$1MvQW_KBg42WQWa2Q_kyqKictzQ(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/String;[I)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataConfigManager;->lambda$dump$7(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/String;[I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$8TbYBuuexTBSzhIVw-ciuzrB1-4(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataConfigManager;->lambda$dump$9(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$B_nlWBFydWffWvw-p1HEG26gyMY(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/String;Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataConfigManager;->lambda$dump$8(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/String;Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$C8LuI05QcZrg3eL7bKQPpxorTNE(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->lambda$handleMessage$3(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$MJu86eG1TaImz5HgaHTr3Qqd1Qo(Lcom/android/internal/telephony/data/DataConfigManager;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/data/DataConfigManager;->lambda$new$0(IIII)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Pcm3R0WNyhizvq9ApBLffAzVe30(Lcom/android/internal/telephony/data/DataConfigManager;ZLjava/lang/Integer;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataConfigManager;->lambda$isAnyMeteredCapability$5(ZLjava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$WEBZNw0vRYRSlZvwcbt99dSkxQI(Ljava/lang/Integer;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->lambda$getMeteredNetworkCapabilities$4(Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$WP7bw11RDuFOMrH9aIKiUCBVwa8(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->lambda$handleMessage$2(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$kgrnxsnekECBxFwMKyXjx7IOV8Q(Lcom/android/internal/telephony/data/DataConfigManager;Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataConfigManager;->lambda$new$1(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$n9QpeX1I5UXGuMKly5Scp6BIZoA(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataConfigManager;->lambda$dump$6(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 171
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3c

    .line 172
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/internal/telephony/data/DataConfigManager;->REEVALUATE_BOOTSTRAP_SIM_DATA_USAGE_MILLIS:J

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 355
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 203
    new-instance p2, Landroid/util/ArraySet;

    invoke-direct {p2}, Landroid/util/ArraySet;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataConfigManagerCallbacks:Ljava/util/Set;

    const/4 p2, 0x0

    .line 277
    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    .line 279
    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    .line 283
    new-instance p2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkCapabilityPriorityMap:Ljava/util/Map;

    .line 286
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataSetupRetryRules:Ljava/util/List;

    .line 289
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataHandoverRetryRules:Ljava/util/List;

    .line 292
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mMeteredApnTypes:Ljava/util/Set;

    .line 296
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mRoamingMeteredApnTypes:Ljava/util/Set;

    .line 300
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSingleDataNetworkTypeList:Ljava/util/List;

    .line 303
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCapabilitiesExemptFromSingleDataList:Ljava/util/Set;

    .line 307
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mUnmeteredNetworkTypes:Ljava/util/Set;

    .line 311
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mRoamingUnmeteredNetworkTypes:Ljava/util/Set;

    .line 315
    new-instance p2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mBandwidthMap:Ljava/util/Map;

    .line 320
    new-instance p2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mTcpBufferSizeMap:Ljava/util/Map;

    .line 324
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mHandoverRuleList:Ljava/util/List;

    const/4 p2, 0x0

    .line 327
    iput-boolean p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mShouldKeepNetworkUpInNonVops:Z

    .line 329
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mEnabledVopsNetworkTypesInNonVops:Ljava/util/List;

    .line 336
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mAutoDataSwitchNetworkTypeSignalMap:Ljava/util/Map;

    .line 342
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDomesticRoamingMeteredApnTypes:Ljava/util/Set;

    .line 343
    iput-boolean p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSeparateMeteredRoamingApnEnabled:Z

    .line 356
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 357
    iput-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 358
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "DCM-"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mLogTag:Ljava/lang/String;

    .line 359
    const-string p2, "DataConfigManager created."

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/DataConfigManager;->log(Ljava/lang/String;)V

    .line 361
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class p2, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/CarrierConfigManager;

    iput-object p1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 363
    new-instance p2, Lcom/android/internal/telephony/DisplayInfoController$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/android/internal/telephony/DisplayInfoController$$ExternalSyntheticLambda0;-><init>()V

    new-instance p3, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/data/DataConfigManager;)V

    invoke-virtual {p1, p2, p3}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    .line 371
    new-instance p1, Lcom/android/internal/telephony/DisplayInfoController$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/android/internal/telephony/DisplayInfoController$$ExternalSyntheticLambda0;-><init>()V

    new-instance p2, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/data/DataConfigManager;)V

    const-string p3, "telephony"

    invoke-static {p3, p1, p2}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 381
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateCarrierConfig()V

    .line 383
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateDeviceConfig()V

    return-void
.end method

.method private static blacklist getDataConfigNetworkType(Landroid/telephony/TelephonyDisplayInfo;)Ljava/lang/String;
    .registers 3
    .param p0    # Landroid/telephony/TelephonyDisplayInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1281
    invoke-virtual {p0}, Landroid/telephony/TelephonyDisplayInfo;->getNetworkType()I

    move-result v0

    .line 1282
    invoke-virtual {p0}, Landroid/telephony/TelephonyDisplayInfo;->getOverrideNetworkType()I

    move-result p0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_26

    const/4 v1, 0x2

    if-eq p0, v1, :cond_26

    const/4 v1, 0x3

    if-eq p0, v1, :cond_23

    const/4 v1, 0x5

    if-eq p0, v1, :cond_19

    .line 1296
    invoke-static {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->networkTypeToDataConfigNetworkType(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_19
    const/16 p0, 0x14

    if-ne v0, p0, :cond_20

    .line 1285
    const-string p0, "NR_SA_MMWAVE"

    return-object p0

    .line 1287
    :cond_20
    const-string p0, "NR_NSA_MMWAVE"

    return-object p0

    .line 1290
    :cond_23
    const-string p0, "NR_NSA"

    return-object p0

    .line 1293
    :cond_26
    const-string p0, "LTE_CA"

    return-object p0
.end method

.method private static synthetic blacklist lambda$dump$6(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 4

    .line 1591
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1592
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataUtils;->networkCapabilityToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1591
    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic blacklist lambda$dump$7(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/String;[I)V
    .registers 4

    .line 1618
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1619
    invoke-static {p2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1618
    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic blacklist lambda$dump$8(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/String;Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;)V
    .registers 4

    .line 1644
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic blacklist lambda$dump$9(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1655
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic blacklist lambda$getMeteredNetworkCapabilities$4(Ljava/lang/Integer;)Z
    .registers 1

    .line 674
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private static synthetic blacklist lambda$handleMessage$2(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V
    .registers 2

    .line 431
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda20;-><init>(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V

    .line 430
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$handleMessage$3(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V
    .registers 2

    .line 437
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda22;-><init>(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V

    .line 436
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic blacklist lambda$isAnyMeteredCapability$5(ZLjava/lang/Integer;)Z
    .registers 3

    .line 718
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/data/DataConfigManager;->isMeteredCapability(IZ)Z

    move-result p0

    return p0
.end method

.method private synthetic blacklist lambda$new$0(IIII)V
    .registers 5

    .line 365
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p2

    if-ne p1, p2, :cond_c

    const/4 p1, 0x1

    .line 366
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_c
    return-void
.end method

.method private synthetic blacklist lambda$new$1(Landroid/provider/DeviceConfig$Properties;)V
    .registers 3

    .line 374
    const-string v0, "telephony"

    .line 375
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getNamespace()Ljava/lang/String;

    move-result-object p1

    .line 374
    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_10

    const/4 p1, 0x2

    .line 376
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_10
    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1563
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1571
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist networkTypeToDataConfigNetworkType(I)Ljava/lang/String;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    packed-switch p0, :pswitch_data_42

    .line 1433
    const-string p0, ""

    goto :goto_41

    .line 1432
    :pswitch_6
    const-string p0, "NR_SA"

    goto :goto_41

    .line 1431
    :pswitch_9
    const-string p0, "LTE_CA"

    goto :goto_41

    .line 1430
    :pswitch_c
    const-string p0, "IWLAN"

    goto :goto_41

    .line 1429
    :pswitch_f
    const-string p0, "TD_SCDMA"

    goto :goto_41

    .line 1428
    :pswitch_12
    const-string p0, "GSM"

    goto :goto_41

    .line 1427
    :pswitch_15
    const-string p0, "HSPA+"

    goto :goto_41

    .line 1425
    :pswitch_18
    const-string p0, "eHRPD"

    goto :goto_41

    .line 1424
    :pswitch_1b
    const-string p0, "LTE"

    goto :goto_41

    .line 1422
    :pswitch_1e
    const-string p0, "EvDo_B"

    goto :goto_41

    .line 1426
    :pswitch_21
    const-string p0, "iDEN"

    goto :goto_41

    .line 1418
    :pswitch_24
    const-string p0, "HSPA"

    goto :goto_41

    .line 1417
    :pswitch_27
    const-string p0, "HSUPA"

    goto :goto_41

    .line 1416
    :pswitch_2a
    const-string p0, "HSDPA"

    goto :goto_41

    .line 1423
    :pswitch_2d
    const-string p0, "1xRTT"

    goto :goto_41

    .line 1421
    :pswitch_30
    const-string p0, "EvDo_A"

    goto :goto_41

    .line 1420
    :pswitch_33
    const-string p0, "EvDo_0"

    goto :goto_41

    .line 1419
    :pswitch_36
    const-string p0, "CDMA"

    goto :goto_41

    .line 1415
    :pswitch_39
    const-string p0, "UMTS"

    goto :goto_41

    .line 1414
    :pswitch_3c
    const-string p0, "EDGE"

    goto :goto_41

    .line 1413
    :pswitch_3f
    const-string p0, "GPRS"

    :goto_41
    return-object p0

    :pswitch_data_42
    .packed-switch 0x1
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private blacklist updateAutoDataSwitchConfig()V
    .registers 25

    move-object/from16 v1, p0

    .line 1076
    monitor-enter p0

    .line 1077
    :try_start_3
    iget-object v0, v1, Lcom/android/internal/telephony/data/DataConfigManager;->mAutoDataSwitchNetworkTypeSignalMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1078
    iget-object v0, v1, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v2, "auto_data_switch_rat_signal_score_string_bundle"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getPersistableBundle(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 1080
    const-string v2, "GPRS"

    const-string v3, "EDGE"

    const-string v4, "UMTS"

    const-string v5, "CDMA"

    const-string v6, "1xRTT"

    const-string v7, "EvDo_0"

    const-string v8, "EvDo_A"

    const-string v9, "HSDPA"

    const-string v10, "HSUPA"

    const-string v11, "HSPA"

    const-string v12, "EvDo_B"

    const-string v13, "eHRPD"

    const-string v14, "iDEN"

    const-string v15, "LTE"

    const-string v16, "LTE_CA"

    const-string v17, "HSPA+"

    const-string v18, "GSM"

    const-string v19, "TD_SCDMA"

    const-string v20, "NR_NSA"

    const-string v21, "NR_NSA_MMWAVE"

    const-string v22, "NR_SA"

    const-string v23, "NR_SA_MMWAVE"

    filled-new-array/range {v2 .. v23}, [Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_97

    const/4 v3, 0x0

    move v4, v3

    :goto_44
    const/16 v5, 0x16

    if-ge v4, v5, :cond_97

    .line 1105
    aget-object v5, v2, v4

    .line 1106
    invoke-virtual {v0, v5}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v6

    if-eqz v6, :cond_80

    .line 1107
    array-length v7, v6

    const/4 v8, 0x5

    if-ne v7, v8, :cond_80

    move v7, v3

    .line 1109
    :goto_55
    array-length v8, v6

    if-ge v7, v8, :cond_94

    .line 1110
    aget v8, v6, v7

    if-gez v8, :cond_73

    .line 1111
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Auto switch score must not < 0 for network type "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    goto :goto_94

    :catchall_71
    move-exception v0

    goto :goto_99

    .line 1115
    :cond_73
    array-length v8, v6

    add-int/lit8 v8, v8, -0x1

    if-ne v7, v8, :cond_7d

    .line 1116
    iget-object v8, v1, Lcom/android/internal/telephony/data/DataConfigManager;->mAutoDataSwitchNetworkTypeSignalMap:Ljava/util/Map;

    invoke-interface {v8, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7d
    add-int/lit8 v7, v7, 0x1

    goto :goto_55

    .line 1120
    :cond_80
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Auto switch score table should specify 5 signal strength for network type "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    :cond_94
    :goto_94
    add-int/lit8 v4, v4, 0x1

    goto :goto_44

    .line 1126
    :cond_97
    monitor-exit p0

    return-void

    :goto_99
    monitor-exit p0
    :try_end_9a
    .catchall {:try_start_3 .. :try_end_9a} :catchall_71

    throw v0
.end method

.method private blacklist updateBandwidths()V
    .registers 11

    .line 862
    monitor-enter p0

    .line 863
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mBandwidthMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 864
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "bandwidth_string_array"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 866
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v2, "bandwidth_nr_nsa_use_lte_value_for_uplink_bool"

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v0, :cond_bb

    .line 869
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_1b
    if-ge v4, v2, :cond_bb

    aget-object v5, v0, v4

    .line 872
    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 873
    array-length v7, v6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_42

    .line 874
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid bandwidth: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    goto/16 :goto_b7

    :catchall_3f
    move-exception v0

    goto/16 :goto_bd

    :cond_42
    const/4 v5, 0x1

    .line 879
    aget-object v7, v6, v5

    const-string v9, ","

    invoke-virtual {v7, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 880
    array-length v9, v7

    if-eq v9, v8, :cond_67

    .line 881
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid bandwidth values: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V
    :try_end_66
    .catchall {:try_start_1 .. :try_end_66} :catchall_3f

    goto :goto_b7

    .line 886
    :cond_67
    :try_start_67
    aget-object v8, v7, v3

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 887
    aget-object v5, v7, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_73
    .catch Ljava/lang/NumberFormatException; {:try_start_67 .. :try_end_73} :catch_98
    .catchall {:try_start_67 .. :try_end_73} :catchall_3f

    if-eqz v1, :cond_8b

    .line 893
    :try_start_75
    aget-object v7, v6, v3

    const-string v9, "NR"

    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8b

    .line 896
    iget-object v5, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mBandwidthMap:Ljava/util/Map;

    const-string v7, "LTE"

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;

    iget v5, v5, Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;->uplinkBandwidthKbps:I

    .line 899
    :cond_8b
    iget-object v7, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mBandwidthMap:Ljava/util/Map;

    aget-object v6, v6, v3

    new-instance v9, Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;

    invoke-direct {v9, v8, v5}, Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;-><init>(II)V

    invoke-interface {v7, v6, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b7

    :catch_98
    move-exception v5

    .line 889
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Exception parsing bandwidth values for network type "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v6, v3

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    :goto_b7
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1b

    .line 903
    :cond_bb
    monitor-exit p0

    return-void

    :goto_bd
    monitor-exit p0
    :try_end_be
    .catchall {:try_start_75 .. :try_end_be} :catchall_3f

    throw v0
.end method

.method private blacklist updateCarrierConfig()V
    .registers 3

    .line 480
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz v0, :cond_10

    .line 481
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    .line 483
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    if-nez v0, :cond_1a

    .line 484
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    .line 486
    :cond_1a
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 487
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 486
    invoke-static {v0, v1}, Landroid/telephony/SubscriptionManager;->getResourcesForSubId(Landroid/content/Context;I)Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    .line 489
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateNetworkCapabilityPriority()V

    .line 490
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateDataRetryRules()V

    .line 491
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateMeteredApnTypes()V

    .line 492
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateSingleDataNetworkTypeAndCapabilityExemption()V

    .line 493
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateVopsConfig()V

    .line 494
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateUnmeteredNetworkTypes()V

    .line 495
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateBandwidths()V

    .line 496
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateTcpBuffers()V

    .line 497
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateHandoverRules()V

    .line 498
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateAutoDataSwitchConfig()V

    .line 501
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateMtkExtendConfig(Landroid/os/PersistableBundle;)V

    .line 504
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Carrier config updated. Config is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isConfigCarrierSpecific()Z

    move-result v1

    if-eqz v1, :cond_62

    const-string v1, ""

    goto :goto_64

    :cond_62
    const-string v1, "not "

    :goto_64
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "carrier specific."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataConfigManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist updateDataRetryRules()V
    .registers 8

    .line 556
    monitor-enter p0

    .line 557
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataSetupRetryRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 558
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "telephony_data_setup_retry_rules_string_array"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_40

    .line 561
    array-length v2, v0

    move v3, v1

    :goto_13
    if-ge v3, v2, :cond_40

    aget-object v4, v0, v3
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_22

    .line 563
    :try_start_17
    iget-object v5, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataSetupRetryRules:Ljava/util/List;

    new-instance v6, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;

    invoke-direct {v6, v4}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;-><init>(Ljava/lang/String;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_21
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17 .. :try_end_21} :catch_24
    .catchall {:try_start_17 .. :try_end_21} :catchall_22

    goto :goto_3d

    :catchall_22
    move-exception v0

    goto :goto_7d

    :catch_24
    move-exception v4

    .line 565
    :try_start_25
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateDataRetryRules: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    :goto_3d
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 570
    :cond_40
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataHandoverRetryRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 571
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v2, "telephony_data_handover_retry_rules_string_array"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7b

    .line 574
    array-length v2, v0

    :goto_50
    if-ge v1, v2, :cond_7b

    aget-object v3, v0, v1
    :try_end_54
    .catchall {:try_start_25 .. :try_end_54} :catchall_22

    .line 576
    :try_start_54
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataHandoverRetryRules:Ljava/util/List;

    new-instance v5, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;

    invoke-direct {v5, v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;-><init>(Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_54 .. :try_end_5e} :catch_5f
    .catchall {:try_start_54 .. :try_end_5e} :catchall_22

    goto :goto_78

    :catch_5f
    move-exception v3

    .line 578
    :try_start_60
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateDataRetryRules: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    :goto_78
    add-int/lit8 v1, v1, 0x1

    goto :goto_50

    .line 582
    :cond_7b
    monitor-exit p0

    return-void

    :goto_7d
    monitor-exit p0
    :try_end_7e
    .catchall {:try_start_60 .. :try_end_7e} :catchall_22

    throw v0
.end method

.method private blacklist updateDeviceConfig()V
    .registers 8

    const/4 v0, 0x0

    .line 446
    new-array v1, v0, [Ljava/lang/String;

    .line 447
    const-string v2, "telephony"

    invoke-static {v2, v1}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v1

    .line 450
    const-string v2, "anomaly_ims_release_request"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    const-wide/16 v5, 0x0

    .line 449
    invoke-virtual {p0, v2, v5, v6, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->parseSlidingWindowCounterThreshold(Ljava/lang/String;JI)Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mImsReleaseRequestAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    .line 451
    const-string v2, "anomaly_network_unwanted"

    .line 452
    invoke-virtual {v1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xc

    .line 451
    invoke-virtual {p0, v2, v5, v6, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->parseSlidingWindowCounterThreshold(Ljava/lang/String;JI)Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkUnwantedAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    .line 453
    const-string v2, "anomaly_setup_data_call_failure"

    .line 454
    invoke-virtual {v1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 453
    invoke-virtual {p0, v2, v5, v6, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->parseSlidingWindowCounterThreshold(Ljava/lang/String;JI)Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSetupDataCallAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    .line 455
    const-string v2, "anomaly_qns_param"

    invoke-virtual {v1, v2, v0}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mIsInvalidQnsParamAnomalyReportEnabled:Z

    .line 457
    const-string v2, "anomaly_network_connecting_timeout"

    const v3, 0x493e0

    invoke-virtual {v1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkConnectingTimeout:I

    .line 459
    const-string v2, "anomaly_network_disconnecting_timeout"

    invoke-virtual {v1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkDisconnectingTimeout:I

    .line 462
    const-string v2, "anomaly_network_handover_timeout"

    invoke-virtual {v1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkHandoverTimeout:I

    .line 464
    const-string v2, "anomaly_apn_config_enabled"

    invoke-virtual {v1, v2, v0}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mIsApnConfigAnomalyReportEnabled:Z

    return-void
.end method

.method private blacklist updateHandoverRules()V
    .registers 7

    .line 1302
    monitor-enter p0

    .line 1303
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mHandoverRuleList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1304
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "iwlan_handover_policy_string_array"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3f

    .line 1307
    array-length v1, v0

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_3f

    aget-object v3, v0, v2
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_21

    .line 1309
    :try_start_16
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mHandoverRuleList:Ljava/util/List;

    new-instance v5, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;

    invoke-direct {v5, v3}, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;-><init>(Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_20} :catch_23
    .catchall {:try_start_16 .. :try_end_20} :catchall_21

    goto :goto_3c

    :catchall_21
    move-exception v0

    goto :goto_41

    :catch_23
    move-exception v3

    .line 1311
    :try_start_24
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateHandoverRules: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    :goto_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 1315
    :cond_3f
    monitor-exit p0

    return-void

    :goto_41
    monitor-exit p0
    :try_end_42
    .catchall {:try_start_24 .. :try_end_42} :catchall_21

    throw v0
.end method

.method private blacklist updateMeteredApnTypes()V
    .registers 4

    .line 613
    monitor-enter p0

    .line 614
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mMeteredApnTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 615
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "carrier_metered_apn_types_strings"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 618
    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda18;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda18;-><init>()V

    .line 619
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mMeteredApnTypes:Ljava/util/Set;

    .line 620
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda19;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda19;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    goto :goto_2e

    :catchall_2b
    move-exception v0

    goto/16 :goto_c4

    .line 622
    :cond_2e
    :goto_2e
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mRoamingMeteredApnTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 623
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "carrier_metered_roaming_apn_types_strings"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_57

    .line 626
    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda18;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda18;-><init>()V

    .line 627
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mRoamingMeteredApnTypes:Ljava/util/Set;

    .line 628
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda19;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda19;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 631
    :cond_57
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDomesticRoamingMeteredApnTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 632
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "carrier_metered_domestic_roaming_apn_types_strings"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_98

    .line 635
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateMeteredApnTypes: domesticRoamingMeteredApns "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 635
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataConfigManager;->log(Ljava/lang/String;)V

    .line 637
    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda18;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda18;-><init>()V

    .line 638
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDomesticRoamingMeteredApnTypes:Ljava/util/Set;

    .line 639
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda19;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda19;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 641
    :cond_98
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "carrier_separate_metered_roaming_apn_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSeparateMeteredRoamingApnEnabled:Z

    .line 643
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateMeteredApnTypes: mDomesticRoamingMeteredApnTypes "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDomesticRoamingMeteredApnTypes:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " mSeparateMeteredRoamingApnEnabled "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSeparateMeteredRoamingApnEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataConfigManager;->log(Ljava/lang/String;)V

    .line 648
    monitor-exit p0

    return-void

    :goto_c4
    monitor-exit p0
    :try_end_c5
    .catchall {:try_start_1 .. :try_end_c5} :catchall_2b

    throw v0
.end method

.method private blacklist updateNetworkCapabilityPriority()V
    .registers 9

    .line 512
    monitor-enter p0

    .line 513
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkCapabilityPriorityMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 514
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "telephony_network_capability_priorities_string_array"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_80

    .line 517
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_13
    if-ge v3, v1, :cond_80

    aget-object v4, v0, v3

    .line 519
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 520
    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 521
    array-length v6, v5

    const/4 v7, 0x2

    if-eq v6, v7, :cond_47

    .line 522
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid config \""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\""

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    goto :goto_7d

    :catchall_45
    move-exception v0

    goto :goto_82

    .line 526
    :cond_47
    aget-object v6, v5, v2

    invoke-static {v6}, Lcom/android/internal/telephony/data/DataUtils;->getNetworkCapabilityFromString(Ljava/lang/String;)I

    move-result v6

    if-gez v6, :cond_69

    .line 528
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid config \""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\""

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    goto :goto_7d

    :cond_69
    const/4 v4, 0x1

    .line 532
    aget-object v4, v5, v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 533
    iget-object v5, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkCapabilityPriorityMap:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_7d
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 536
    :cond_80
    monitor-exit p0

    return-void

    :goto_82
    monitor-exit p0
    :try_end_83
    .catchall {:try_start_1 .. :try_end_83} :catchall_45

    throw v0
.end method

.method private blacklist updateSingleDataNetworkTypeAndCapabilityExemption()V
    .registers 4

    .line 733
    monitor-enter p0

    .line 734
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSingleDataNetworkTypeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 735
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCapabilitiesExemptFromSingleDataList:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 736
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "only_single_dc_allowed_int_array"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    if-eqz v0, :cond_29

    .line 739
    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSingleDataNetworkTypeList:Ljava/util/List;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda21;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda21;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v2}, Ljava/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V

    goto :goto_29

    :catchall_27
    move-exception v0

    goto :goto_46

    .line 742
    :cond_29
    :goto_29
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "capabilities_exempt_from_single_dc_check_int_array"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    if-eqz v0, :cond_44

    .line 745
    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCapabilitiesExemptFromSingleDataList:Ljava/util/Set;

    .line 746
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v2}, Ljava/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V

    .line 748
    :cond_44
    monitor-exit p0

    return-void

    :goto_46
    monitor-exit p0
    :try_end_47
    .catchall {:try_start_1 .. :try_end_47} :catchall_27

    throw v0
.end method

.method private blacklist updateTcpBuffers()V
    .registers 9

    .line 981
    monitor-enter p0

    .line 982
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mTcpBufferSizeMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 983
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v1, 0x107009d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_73

    .line 986
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_14
    if-ge v3, v1, :cond_73

    aget-object v4, v0, v3

    .line 989
    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 990
    array-length v6, v5

    const/4 v7, 0x2

    if-eq v6, v7, :cond_39

    .line 991
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid TCP buffer sizes entry: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    goto :goto_70

    :catchall_37
    move-exception v0

    goto :goto_75

    :cond_39
    const/4 v4, 0x1

    .line 994
    aget-object v6, v5, v4

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x6

    if-eq v6, v7, :cond_67

    .line 995
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid TCP buffer sizes for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v5, v2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v5, v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    goto :goto_70

    .line 998
    :cond_67
    iget-object v6, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mTcpBufferSizeMap:Ljava/util/Map;

    aget-object v7, v5, v2

    aget-object v4, v5, v4

    invoke-interface {v6, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 1001
    :cond_73
    monitor-exit p0

    return-void

    :goto_75
    monitor-exit p0
    :try_end_76
    .catchall {:try_start_1 .. :try_end_76} :catchall_37

    throw v0
.end method

.method private blacklist updateUnmeteredNetworkTypes()V
    .registers 3

    .line 827
    monitor-enter p0

    .line 828
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mUnmeteredNetworkTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 829
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "unmetered_network_types_string_array"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 832
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mUnmeteredNetworkTypes:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_1c

    :catchall_1a
    move-exception v0

    goto :goto_36

    .line 834
    :cond_1c
    :goto_1c
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mRoamingUnmeteredNetworkTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 835
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "roaming_unmetered_network_types_string_array"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 838
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mRoamingUnmeteredNetworkTypes:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 840
    :cond_34
    monitor-exit p0

    return-void

    :goto_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_1 .. :try_end_37} :catchall_1a

    throw v0
.end method

.method private declared-synchronized blacklist updateVopsConfig()V
    .registers 4

    monitor-enter p0

    .line 755
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "ims.keep_pdn_up_in_no_vops_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mShouldKeepNetworkUpInNonVops:Z

    .line 757
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "ims.ims_pdn_enabled_in_no_vops_support_int_array"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    if-eqz v0, :cond_29

    .line 760
    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mEnabledVopsNetworkTypesInNonVops:Ljava/util/List;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda21;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda21;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v2}, Ljava/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_27

    goto :goto_29

    :catchall_27
    move-exception v0

    goto :goto_2b

    .line 762
    :cond_29
    :goto_29
    monitor-exit p0

    return-void

    :goto_2b
    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public blacklist allowBringUpNetworkInNonVops(I)Z
    .registers 4

    .line 798
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->allowMmtelInNonVops()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    const/4 v0, 0x1

    if-ne p1, v0, :cond_e

    goto :goto_14

    :cond_e
    const/4 v1, 0x5

    if-ne p1, v1, :cond_13

    move v1, v0

    goto :goto_14

    :cond_13
    const/4 v1, -0x1

    .line 805
    :goto_14
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mEnabledVopsNetworkTypesInNonVops:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public blacklist allowClearInitialAttachDataProfile()Z
    .registers 2

    .line 1514
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x111000f

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public blacklist doesAutoDataSwitchAllowRoaming()Z
    .registers 2

    .line 1159
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x1110011

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 1585
    new-instance p1, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string p3, "  "

    invoke-direct {p1, p2, p3}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1586
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-class p3, Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "-"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1587
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1588
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isConfigCarrierSpecific="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isConfigCarrierSpecific()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1589
    const-string p2, "Network capability priority:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1590
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1591
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkCapabilityPriorityMap:Ljava/util/Map;

    new-instance p3, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda2;

    invoke-direct {p3, p1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, p3}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 1593
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1594
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 1595
    const-string p2, "Data setup retry rules:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1596
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1597
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataSetupRetryRules:Ljava/util/List;

    new-instance p3, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda4;

    invoke-direct {p3, p1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, p3}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1598
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1599
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isIwlanHandoverPolicyEnabled="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isIwlanHandoverPolicyEnabled()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1600
    const-string p2, "Data handover retry rules:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1601
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1602
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataHandoverRetryRules:Ljava/util/List;

    new-instance p3, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda5;

    invoke-direct {p3, p1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, p3}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1603
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1604
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "shouldHonorRetryTimerForEmergencyNetworkRequest="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1605
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->shouldHonorRetryTimerForEmergencyNetworkRequest()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1604
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1606
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mSetupDataCallAnomalyReport="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSetupDataCallAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1607
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mNetworkUnwantedAnomalyReport="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkUnwantedAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1608
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mImsReleaseRequestAnomalyReport="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mImsReleaseRequestAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1609
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mIsInvalidQnsParamAnomalyReportEnabled="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mIsInvalidQnsParamAnomalyReportEnabled:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1611
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mNetworkConnectingTimeout="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkConnectingTimeout:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1612
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mNetworkDisconnectingTimeout="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkDisconnectingTimeout:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1613
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mNetworkHandoverTimeout="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkHandoverTimeout:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1614
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mIsApnConfigAnomalyReportEnabled="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mIsApnConfigAnomalyReportEnabled:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1615
    const-string p2, "Auto data switch:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1616
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1617
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getAutoDataSwitchScoreTolerance="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAutoDataSwitchScoreTolerance()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1618
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mAutoDataSwitchNetworkTypeSignalMap:Ljava/util/Map;

    new-instance p3, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda6;

    invoke-direct {p3, p1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda6;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, p3}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 1620
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getAutoDataSwitchAvailabilityStabilityTimeThreshold="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1621
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAutoDataSwitchAvailabilityStabilityTimeThreshold()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1620
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1622
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getAutoDataSwitchPerformanceStabilityTimeThreshold="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1623
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAutoDataSwitchPerformanceStabilityTimeThreshold()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1622
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1624
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getAutoDataSwitchValidationMaxRetry="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAutoDataSwitchValidationMaxRetry()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1625
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1626
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Metered APN types="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mMeteredApnTypes:Ljava/util/Set;

    invoke-interface {p3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v0, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda7;-><init>()V

    .line 1627
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p3

    const-string v0, ","

    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1626
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1628
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Roaming metered APN types="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mRoamingMeteredApnTypes:Ljava/util/Set;

    invoke-interface {p3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda7;-><init>()V

    .line 1629
    invoke-interface {p3, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p3

    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1628
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1630
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Single data network types="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSingleDataNetworkTypeList:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda8;-><init>()V

    .line 1631
    invoke-interface {p3, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p3

    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1630
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1632
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Capabilities exempt from single PDN="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCapabilitiesExemptFromSingleDataList:Ljava/util/Set;

    .line 1633
    invoke-interface {p3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {p3, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p3

    .line 1634
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1632
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1635
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mShouldKeepNetworkUpInNonVops="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mShouldKeepNetworkUpInNonVops:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1636
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mEnabledVopsNetworkTypesInNonVops="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mEnabledVopsNetworkTypesInNonVops:Ljava/util/List;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1637
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isPingTestBeforeAutoDataSwitchRequired="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1638
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isPingTestBeforeAutoDataSwitchRequired()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1637
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1639
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unmetered network types="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mUnmeteredNetworkTypes:Ljava/util/Set;

    invoke-static {v0, p3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1640
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Roaming unmetered network types="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mRoamingUnmeteredNetworkTypes:Ljava/util/Set;

    .line 1641
    invoke-static {v0, p3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1640
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1642
    const-string p2, "Bandwidths:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1643
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1644
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mBandwidthMap:Ljava/util/Map;

    new-instance p3, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda9;

    invoke-direct {p3, p1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, p3}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 1645
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1646
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "shouldUseDataActivityForRrcDetection="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1647
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->shouldUseDataActivityForRrcDetection()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1646
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1648
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isTempNotMeteredSupportedByCarrier="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isTempNotMeteredSupportedByCarrier()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1649
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "shouldResetDataThrottlingWhenTacChanges="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1650
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->shouldResetDataThrottlingWhenTacChanges()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1649
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1651
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Data service package name="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getDataServicePackageName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1652
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Default MTU="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getDefaultMtu()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1653
    const-string p2, "TCP buffer sizes by RAT:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1654
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1655
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mTcpBufferSizeMap:Ljava/util/Map;

    new-instance p3, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda10;

    invoke-direct {p3, p1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, p3}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 1656
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1657
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Default TCP buffer sizes="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getDefaultTcpConfigString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1658
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getImsDeregistrationDelay="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getImsDeregistrationDelay()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1659
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "shouldPersistIwlanDataNetworksWhenDataServiceRestarted="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1660
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->shouldPersistIwlanDataNetworksWhenDataServiceRestarted()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1659
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1661
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Bandwidth estimation source="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v1, 0x10401f3

    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1663
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isImsDelayTearDownUntilVoiceCallEndEnabled="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1664
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isImsDelayTearDownUntilVoiceCallEndEnabled()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1663
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1665
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isEnhancedIwlanHandoverCheckEnabled="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isEnhancedIwlanHandoverCheckEnabled()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1666
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isTetheringProfileDisabledForRoaming="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1667
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isTetheringProfileDisabledForRoaming()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1666
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1668
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "allowClearInitialAttachDataProfile="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->allowClearInitialAttachDataProfile()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1669
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "forcedCellularTransportCapabilities="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getForcedCellularTransportCapabilities()Ljava/util/Set;

    move-result-object p0

    .line 1670
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p3, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda3;

    invoke-direct {p3}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {p0, p3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1671
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object p3

    invoke-interface {p0, p3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1669
    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1672
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    return-void
.end method

.method public blacklist getAllowedInitialAttachApnTypes()Ljava/util/List;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1486
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "allowed_initial_attach_apn_types_string_array"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_22

    .line 1489
    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda16;-><init>()V

    .line 1490
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1491
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    .line 1494
    :cond_22
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getAnomalyImsReleaseRequestThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1029
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mImsReleaseRequestAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    return-object p0
.end method

.method public blacklist getAnomalyNetworkConnectingTimeoutMs()I
    .registers 1

    .line 1045
    iget p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkConnectingTimeout:I

    return p0
.end method

.method public blacklist getAnomalyNetworkDisconnectingTimeoutMs()I
    .registers 1

    .line 1053
    iget p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkDisconnectingTimeout:I

    return p0
.end method

.method public blacklist getAnomalyNetworkUnwantedThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1020
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkUnwantedAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    return-object p0
.end method

.method public blacklist getAnomalySetupDataCallThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1010
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSetupDataCallAnomalyReportThreshold:Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    return-object p0
.end method

.method public blacklist getAutoDataSwitchAvailabilityStabilityTimeThreshold()J
    .registers 3

    .line 1176
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x10e0004

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public blacklist getAutoDataSwitchPerformanceStabilityTimeThreshold()J
    .registers 3

    .line 1186
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x10e0005

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public blacklist getAutoDataSwitchScore(Landroid/telephony/TelephonyDisplayInfo;Landroid/telephony/SignalStrength;)I
    .registers 3
    .param p1    # Landroid/telephony/TelephonyDisplayInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/telephony/SignalStrength;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1137
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mAutoDataSwitchNetworkTypeSignalMap:Ljava/util/Map;

    .line 1138
    invoke-static {p1}, Lcom/android/internal/telephony/data/DataConfigManager;->getDataConfigNetworkType(Landroid/telephony/TelephonyDisplayInfo;)Ljava/lang/String;

    move-result-object p1

    .line 1137
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    if-eqz p0, :cond_15

    .line 1139
    invoke-virtual {p2}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result p1

    aget p0, p0, p1

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    return p0
.end method

.method public blacklist getAutoDataSwitchScoreTolerance()I
    .registers 2

    .line 1149
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x10e0006

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public blacklist getAutoDataSwitchValidationMaxRetry()I
    .registers 2

    .line 1166
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x10e0007

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public blacklist getBandwidthEstimateSource()I
    .registers 7

    .line 1257
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v1, 0x10401f3

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1259
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const v2, -0x488da597

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eq v1, v2, :cond_34

    const v2, 0x633fb2a

    if-eq v1, v2, :cond_2a

    const v2, 0xc19d372

    if-eq v1, v2, :cond_20

    goto :goto_3e

    :cond_20
    const-string v1, "bandwidth_estimator"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    move v1, v5

    goto :goto_3f

    :cond_2a
    const-string v1, "modem"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    move v1, v3

    goto :goto_3f

    :cond_34
    const-string v1, "carrier_config"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    move v1, v4

    goto :goto_3f

    :cond_3e
    :goto_3e
    const/4 v1, -0x1

    :goto_3f
    if-eqz v1, :cond_5e

    if-eq v1, v4, :cond_5c

    if-eq v1, v5, :cond_5a

    .line 1266
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid bandwidth estimation source config: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    goto :goto_5f

    :cond_5a
    const/4 v3, 0x3

    goto :goto_5f

    :cond_5c
    move v3, v5

    goto :goto_5f

    :cond_5e
    move v3, v4

    :goto_5f
    return v3
.end method

.method public blacklist getBandwidthForNetworkType(Landroid/telephony/TelephonyDisplayInfo;)Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;
    .registers 2
    .param p1    # Landroid/telephony/TelephonyDisplayInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 915
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mBandwidthMap:Ljava/util/Map;

    .line 916
    invoke-static {p1}, Lcom/android/internal/telephony/data/DataConfigManager;->getDataConfigNetworkType(Landroid/telephony/TelephonyDisplayInfo;)Ljava/lang/String;

    move-result-object p1

    .line 915
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;

    if-eqz p0, :cond_f

    return-object p0

    .line 920
    :cond_f
    new-instance p0, Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;

    const/16 p1, 0xe

    invoke-direct {p0, p1, p1}, Lcom/android/internal/telephony/data/DataNetwork$NetworkBandwidth;-><init>(II)V

    return-object p0
.end method

.method public blacklist getCapabilitiesExemptFromSingleDataNetwork()Ljava/util/Set;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 780
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCapabilitiesExemptFromSingleDataList:Ljava/util/Set;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDataHandoverRetryRules()Ljava/util/List;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;",
            ">;"
        }
    .end annotation

    .line 598
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataHandoverRetryRules:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDataServicePackageName()Ljava/lang/String;
    .registers 2

    .line 943
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "carrier_data_service_wwan_package_override_string"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDataSetupRetryRules()Ljava/util/List;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;",
            ">;"
        }
    .end annotation

    .line 590
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataSetupRetryRules:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDataStallRecoveryDelayMillis()[J
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1444
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "data_stall_recovery_timers_long_array"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDataStallRecoveryShouldSkipArray()[Z
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1455
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "data_stall_recovery_should_skip_bool_array"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getBooleanArray(Ljava/lang/String;)[Z

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDefaultMtu()I
    .registers 2

    .line 951
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "default_mtu_int"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public blacklist getDefaultPreferredApn()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1465
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "default_preferred_apn_name_string"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDefaultTcpConfigString()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1213
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x10402c6

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getEsimBootStrapMaxDataLimitBytes()J
    .registers 3

    .line 958
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x10e008e

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public blacklist getForcedCellularTransportCapabilities()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1542
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x107007d

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 1545
    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda17;-><init>()V

    .line 1546
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1547
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method public blacklist getHandoverRules()Ljava/util/List;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;",
            ">;"
        }
    .end annotation

    .line 1391
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mHandoverRuleList:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getImsDeregistrationDelay()J
    .registers 3

    .line 1221
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x10e0067

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public blacklist getMeteredNetworkCapabilities(Z)Ljava/util/Set;
    .registers 6
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_5

    .line 661
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mRoamingMeteredApnTypes:Ljava/util/Set;

    goto :goto_7

    :cond_5
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mMeteredApnTypes:Ljava/util/Set;

    .line 663
    :goto_7
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getDataRoamingType()I

    move-result v1

    .line 664
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMeteredNetworkCapabilities: isRoaming "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " dataRoamingType "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " mSeparateMeteredRoamingApnEnabled "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSeparateMeteredRoamingApnEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataConfigManager;->log(Ljava/lang/String;)V

    if-eqz p1, :cond_42

    const/4 p1, 0x2

    if-ne v1, p1, :cond_42

    .line 667
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSeparateMeteredRoamingApnEnabled:Z

    if-eqz p1, :cond_42

    .line 669
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDomesticRoamingMeteredApnTypes:Ljava/util/Set;

    .line 672
    :cond_42
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda14;-><init>()V

    .line 673
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda15;-><init>()V

    .line 674
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 675
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    .line 680
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p0}, Lcom/android/internal/telephony/flags/FeatureFlags;->meteredEmbbUrlcc()Z

    move-result p0

    if-eqz p0, :cond_7c

    const/16 p0, 0x23

    .line 681
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 p0, 0x22

    .line 682
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 685
    :cond_7c
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getNetworkCapabilityPriority(I)I
    .registers 4

    .line 546
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkCapabilityPriorityMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 547
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkCapabilityPriorityMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1d
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist getNetworkHandoverTimeoutMs()I
    .registers 1

    .line 1061
    iget p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mNetworkHandoverTimeout:I

    return p0
.end method

.method public blacklist getNetworkTypesOnlySupportSingleDataNetwork()Ljava/util/List;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 770
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mSingleDataNetworkTypeList:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getNrAdvancedCapablePcoId()I
    .registers 2

    .line 1474
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "nr_advanced_capable_pco_id_int"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public blacklist getReevaluateBootstrapSimDataUsageMillis()J
    .registers 5

    .line 967
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x10e00fc

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gtz p0, :cond_12

    .line 971
    sget-wide v0, Lcom/android/internal/telephony/data/DataConfigManager;->REEVALUATE_BOOTSTRAP_SIM_DATA_USAGE_MILLIS:J

    :cond_12
    return-wide v0
.end method

.method public blacklist getRetrySetupAfterDisconnectMillis()J
    .registers 3

    .line 1398
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "carrier_data_call_apn_retry_after_disconnect_long"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getSatelliteDataSupportMode()I
    .registers 2
    .annotation build Landroid/telephony/CarrierConfigManager$SATELLITE_DATA_SUPPORT_MODE;
    .end annotation

    .line 928
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "satellite_data_support_mode_int"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public blacklist getTcpConfigString(Landroid/telephony/TelephonyDisplayInfo;)Ljava/lang/String;
    .registers 3
    .param p1    # Landroid/telephony/TelephonyDisplayInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1201
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mTcpBufferSizeMap:Ljava/util/Map;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataConfigManager;->getDataConfigNetworkType(Landroid/telephony/TelephonyDisplayInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1202
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1203
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getDefaultTcpConfigString()Ljava/lang/String;

    move-result-object p1

    :cond_16
    return-object p1
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 426
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_32

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1f

    .line 440
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected message "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    goto :goto_44

    .line 434
    :cond_1f
    const-string p1, "EVENT_DEVICE_CONFIG_CHANGED"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataConfigManager;->log(Ljava/lang/String;)V

    .line 435
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateDeviceConfig()V

    .line 436
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataConfigManagerCallbacks:Ljava/util/Set;

    new-instance p1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda12;

    invoke-direct {p1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda12;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    goto :goto_44

    .line 428
    :cond_32
    const-string p1, "EVENT_CARRIER_CONFIG_CHANGED"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataConfigManager;->log(Ljava/lang/String;)V

    .line 429
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->updateCarrierConfig()V

    .line 430
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataConfigManagerCallbacks:Ljava/util/Set;

    new-instance p1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda11;

    invoke-direct {p1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda11;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :goto_44
    return-void
.end method

.method public blacklist isAnyMeteredCapability([IZ)Z
    .registers 4
    .param p1    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 717
    invoke-static {p1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p2}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda13;-><init>(Lcom/android/internal/telephony/data/DataConfigManager;Z)V

    .line 718
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public blacklist isApnConfigAnomalyReportEnabled()Z
    .registers 1

    .line 1069
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mIsApnConfigAnomalyReportEnabled:Z

    return p0
.end method

.method public blacklist isConfigCarrierSpecific()Z
    .registers 2

    .line 473
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "carrier_config_applied_bool"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist isDataRoamingEnabledByDefault()Z
    .registers 2

    .line 605
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "carrier_default_data_roaming_enabled_bool"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist isEnhancedIwlanHandoverCheckEnabled()Z
    .registers 2

    .line 1505
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x1110190

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public blacklist isForceIwlanMmsFeatureEnabled()Z
    .registers 2

    .line 1555
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x11102a0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public blacklist isImsDelayTearDownUntilVoiceCallEndEnabled()Z
    .registers 2

    .line 1248
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "delay_ims_tear_down_until_call_end_bool"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist isInvalidQnsParamAnomalyReportEnabled()Z
    .registers 1

    .line 1037
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mIsInvalidQnsParamAnomalyReportEnabled:Z

    return p0
.end method

.method public blacklist isIwlanHandoverPolicyEnabled()Z
    .registers 2

    .line 1239
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x111018d

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public blacklist isMeteredCapability(IZ)Z
    .registers 3

    .line 704
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/DataConfigManager;->getMeteredNetworkCapabilities(Z)Ljava/util/Set;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public blacklist isNetworkTypeUnmetered(Landroid/telephony/TelephonyDisplayInfo;Landroid/telephony/ServiceState;)Z
    .registers 3
    .param p1    # Landroid/telephony/TelephonyDisplayInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/telephony/ServiceState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 852
    invoke-static {p1}, Lcom/android/internal/telephony/data/DataConfigManager;->getDataConfigNetworkType(Landroid/telephony/TelephonyDisplayInfo;)Ljava/lang/String;

    move-result-object p1

    .line 853
    invoke-virtual {p2}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result p2

    if-eqz p2, :cond_11

    .line 854
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mRoamingUnmeteredNetworkTypes:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_17

    .line 855
    :cond_11
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mUnmeteredNetworkTypes:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    :goto_17
    return p0
.end method

.method public blacklist isPingTestBeforeAutoDataSwitchRequired()Z
    .registers 2

    .line 810
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x1110012

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public blacklist isTelcelCCSupport()Z
    .registers 2

    .line 1520
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "support_voice_clear_code"

    .line 1521
    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist isTempNotMeteredSupportedByCarrier()Z
    .registers 2

    .line 819
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "network_temp_not_metered_supported_bool"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist isTetheringProfileDisabledForRoaming()Z
    .registers 2

    .line 692
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "disable_dun_apn_while_roaming_with_preset_apn_bool"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist parseSlidingWindowCounterThreshold(Ljava/lang/String;JI)Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;
    .registers 8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1357
    const-string v0, ": "

    new-instance v1, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    invoke-direct {v1, p2, p3, p4}, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;-><init>(JI)V

    .line 1358
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_e

    return-object v1

    .line 1360
    :cond_e
    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 1361
    array-length p3, p2

    const/4 p4, 0x2

    if-eq p3, p4, :cond_32

    .line 1362
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid format: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Format should be in \"time window in ms,occurrences\". Using default instead."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    return-object v1

    :cond_32
    const/4 p1, 0x0

    .line 1370
    :try_start_33
    aget-object p3, p2, p1

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p3
    :try_end_3d
    .catch Ljava/lang/NumberFormatException; {:try_start_33 .. :try_end_3d} :catch_6c

    const/4 p1, 0x1

    .line 1376
    :try_start_3e
    aget-object v2, p2, p1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_48
    .catch Ljava/lang/NumberFormatException; {:try_start_3e .. :try_end_48} :catch_4e

    .line 1381
    new-instance p1, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    invoke-direct {p1, p3, p4, p0}, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;-><init>(JI)V

    return-object p1

    :catch_4e
    move-exception p3

    .line 1378
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception parsing SlidingWindow occurrence as integer "

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p2, p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    return-object v1

    :catch_6c
    move-exception p3

    .line 1372
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception parsing SlidingWindow window span "

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p2, p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataConfigManager;->loge(Ljava/lang/String;)V

    return-object v1
.end method

.method public blacklist registerCallback(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 412
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataConfigManagerCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public blacklist shouldHonorRetryTimerForEmergencyNetworkRequest()Z
    .registers 2

    .line 1533
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x11101ac

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public blacklist shouldKeepNetworkUpInNonVops(I)Z
    .registers 3

    .line 789
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mShouldKeepNetworkUpInNonVops:Z

    if-nez v0, :cond_d

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataConfigManager;->allowBringUpNetworkInNonVops(I)Z

    move-result p0

    if-eqz p0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p0, 0x1

    :goto_e
    return p0
.end method

.method public blacklist shouldPersistIwlanDataNetworksWhenDataServiceRestarted()Z
    .registers 2

    .line 1230
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x1110299

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public blacklist shouldResetDataThrottlingWhenTacChanges()Z
    .registers 2

    .line 935
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "unthrottle_data_retry_when_tac_changes_bool"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist shouldUseDataActivityForRrcDetection()Z
    .registers 2

    .line 725
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v0, "lte_endc_using_user_data_for_rrc_detection_bool"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist unregisterCallback(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 421
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataConfigManager;->mDataConfigManagerCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method protected blacklist updateMtkExtendConfig(Landroid/os/PersistableBundle;)V
    .registers 2

    .line 0
    return-void
.end method
