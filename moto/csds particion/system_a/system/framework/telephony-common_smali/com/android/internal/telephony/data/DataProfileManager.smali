.class public Lcom/android/internal/telephony/data/DataProfileManager;
.super Landroid/os/Handler;
.source "DataProfileManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;
    }
.end annotation


# static fields
.field protected static final blacklist EVENT_SIM_REFRESH:I = 0x3


# instance fields
.field protected final blacklist mAllDataProfiles:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/data/DataProfile;",
            ">;"
        }
    .end annotation
.end field

.field protected final blacklist mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected final blacklist mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected final blacklist mDataProfileManagerCallbacks:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mInitialAttachDataProfile:Landroid/telephony/data/DataProfile;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mLastInternetDataProfiles:Landroid/util/LruCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Integer;",
            "Landroid/telephony/data/DataProfile;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;

.field protected final blacklist mLogTag:Ljava/lang/String;

.field protected final blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field protected blacklist mPreferredDataProfile:Landroid/telephony/data/DataProfile;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field protected blacklist mPreferredDataProfileSetId:I

.field private blacklist mSimState:I

.field private final blacklist mWwanDataServiceManager:Lcom/android/internal/telephony/data/DataServiceManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$4-ArJddMcmtKWBIwROo95DyqK9o(Lcom/android/internal/telephony/data/DataProfileManager;ILcom/android/internal/telephony/data/TelephonyNetworkRequest;ZZLandroid/telephony/data/DataProfile;)Z
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$getApnSettingForNetworkRequest$11(ILcom/android/internal/telephony/data/TelephonyNetworkRequest;ZZLandroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$4EK-8xfqi3qEElC5zrMmqJT2jUo(Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$updateDataProfiles$3(Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$4tB7QZZi3mO3CCfoJkPhV1q00No(Lcom/android/internal/telephony/data/DataProfileManager;ILandroid/telephony/data/DataProfile;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$updatePreferredDataProfile$8(ILandroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$5QodsIFugT70mKgdF8SrJYeq-Xk(Landroid/telephony/data/DataProfile;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$updateDataProfiles$0(Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$95J2KKMHiDTf0m-dNCktcKaaUrE(Landroid/telephony/data/DataProfile;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$updateDataProfiles$1(Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$G8mXlnoF77tT8dTVCGnAJV4Siu8(ZLandroid/telephony/data/DataProfile;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$getApnSettingForNetworkRequest$13(ZLandroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$JGUL50XXZl5yn9vSwfMMR62pyH8(Lcom/android/internal/telephony/data/DataProfileManager;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$canPreferredDataProfileSatisfy$14(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$O9v8Fd_IigVZr6N79Qs31cfZhrs(Lcom/android/internal/telephony/data/DataProfileManager;Landroid/telephony/data/DataProfile;Landroid/telephony/data/DataProfile;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$isDataProfileCompatible$17(Landroid/telephony/data/DataProfile;Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$PgqHiKhyjw4cHr4GptIIiKz5VE0(Lcom/android/internal/telephony/data/DataProfileManager;Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$updateInitialAttachDataProfileAtModem$9(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$UxwtUbQcfz2bsuJ-dBq_Q37LEwk(Lcom/android/internal/telephony/data/DataProfileManager;Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$onInternetDataNetworkConnected$4(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$Xfo_qR_RQhnHbFZMhJCuF2Ji_f4(Ljava/lang/String;Landroid/telephony/data/DataProfile;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$getPreferredDataProfileFromConfig$7(Ljava/lang/String;Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$XxcVfmNXThT5FVVw4Z-H2Gvbn9Q(Landroid/telephony/data/DataProfile;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$dump$19(Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$ZMYCVgO0lK-vV6oYdqL3zjy1rLU(ILandroid/telephony/data/DataProfile;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$updateInitialAttachDataProfileAtModem$10(ILandroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$_JHyWofWcfn7SpQxis0T3Xp6IG0(Lcom/android/internal/telephony/data/DataProfileManager;Landroid/telephony/data/DataProfile;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$isDataProfileCompatible$16(Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$brJxzXYT_v7JmTF3TuTmvJ-YzM8(Landroid/telephony/data/ApnSetting;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$clearAllDataProfilePermanentFailures$15(Landroid/telephony/data/ApnSetting;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$hxQvW9QLXoj7psd45vJPvbwo-sE(Lcom/android/internal/telephony/data/DataProfileManager;Landroid/telephony/data/DataProfile;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$getApnSettingForNetworkRequest$12(Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$uzRwB9BLvNL-cBPpYGGp2MQWbKo(Landroid/telephony/data/DataProfile;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$updateDataProfiles$2(Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$xQAIzjLHHU0sFbkAfGyLDfICATM(Lcom/android/internal/telephony/data/DataProfileManager;Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$onInternetDataNetworkConnected$5(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$x_SwtFnrv0lxrrLds0jFJOE_A3g(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Landroid/telephony/data/DataProfile;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$dump$18(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Landroid/telephony/data/DataProfile;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$yJc8J3q7S9FRYwy1pRfOqy_K8wg(ILandroid/telephony/data/DataProfile;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->lambda$getPreferredDataProfileFromDb$6(ILandroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSimState(Lcom/android/internal/telephony/data/DataProfileManager;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mSimState:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monCarrierConfigUpdated(Lcom/android/internal/telephony/data/DataProfileManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->onCarrierConfigUpdated()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monInternetDataNetworkConnected(Lcom/android/internal/telephony/data/DataProfileManager;Ljava/util/Set;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->onInternetDataNetworkConnected(Ljava/util/Set;)V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataServiceManager;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V
    .registers 9
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/DataServiceManager;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 169
    invoke-direct {p0, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 85
    new-instance p4, Lcom/android/internal/telephony/LocalLog;

    const/16 v0, 0x80

    invoke-direct {p4, v0}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 104
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    const/4 p4, 0x0

    .line 108
    iput-object p4, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mInitialAttachDataProfile:Landroid/telephony/data/DataProfile;

    .line 112
    iput-object p4, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    .line 116
    new-instance p4, Landroid/util/LruCache;

    const/16 v0, 0x100

    invoke-direct {p4, v0}, Landroid/util/LruCache;-><init>(I)V

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLastInternetDataProfiles:Landroid/util/LruCache;

    const/4 p4, 0x0

    .line 120
    iput p4, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfileSetId:I

    .line 123
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataProfileManagerCallbacks:Ljava/util/Set;

    .line 127
    iput p4, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mSimState:I

    .line 170
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 171
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DPM-"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLogTag:Ljava/lang/String;

    .line 172
    iput-object p5, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 173
    iput-object p2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    .line 174
    iput-object p3, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mWwanDataServiceManager:Lcom/android/internal/telephony/data/DataServiceManager;

    .line 175
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataConfigManager()Lcom/android/internal/telephony/data/DataConfigManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 176
    invoke-interface {v0, p6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 177
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->registerAllEvents()V

    return-void
.end method

.method private blacklist checkApnSetting(Landroid/telephony/data/ApnSetting;)V
    .registers 6
    .param p1    # Landroid/telephony/data/ApnSetting;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x2

    .line 1063
    invoke-virtual {p1, v0}, Landroid/telephony/data/ApnSetting;->canHandleType(I)Z

    move-result v0

    if-eqz v0, :cond_80

    .line 1064
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getEditedStatus()I

    move-result v0

    if-nez v0, :cond_80

    .line 1065
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsc()Landroid/net/Uri;

    move-result-object v0

    const-string v1, "9af73e18-b523-4dc5-adab-ec754d959d4d"

    const-string v2, "^https?:\\/\\/.+"

    if-nez v0, :cond_2e

    .line 1066
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MMS is supported but no MMSC configured "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "9af73e18-b523-4dc5-adab-19d86c6a3685"

    invoke-virtual {p0, v0, v3}, Lcom/android/internal/telephony/data/DataProfileManager;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_54

    .line 1068
    :cond_2e
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsc()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_54

    .line 1069
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Apn config mmsc should start with http but is "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1070
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsc()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1069
    invoke-virtual {p0, v0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    .line 1073
    :cond_54
    :goto_54
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsProxyAddressAsString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80

    .line 1074
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsProxyAddressAsString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_80

    .line 1075
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Apn config mmsc_proxy should NOT start with http but is "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1076
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsc()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1075
    invoke-virtual {p0, p1, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    :cond_80
    return-void
.end method

.method private blacklist getApnSettingForNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;IZZZ)Landroid/telephony/data/ApnSetting;
    .registers 20
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    move-object v6, p0

    move-object v3, p1

    move/from16 v7, p2

    move/from16 v8, p5

    const/4 v0, 0x1

    .line 821
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasAttribute(I)Z

    move-result v1

    const/4 v9, 0x0

    if-nez v1, :cond_14

    .line 823
    const-string v0, "Network request does not have APN setting attribute."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->loge(Ljava/lang/String;)V

    return-object v9

    :cond_14
    if-nez p4, :cond_ad

    .line 829
    iget-object v1, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v1}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v1

    const-string v2, "The preferred data profile is permanently failed. Only condition based retry can happen."

    if-eqz v1, :cond_75

    .line 833
    iget-object v1, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    if-eqz v1, :cond_ad

    .line 834
    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->canBeSatisfiedBy(Landroid/telephony/data/DataProfile;)Z

    move-result v1

    if-eqz v1, :cond_ad

    iget-object v1, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    .line 835
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    if-eqz v1, :cond_ad

    iget-object v1, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    .line 836
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/telephony/data/ApnSetting;->canSupportNetworkType(I)Z

    move-result v1

    if-eqz v1, :cond_ad

    if-eqz p3, :cond_4d

    iget-object v1, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    .line 837
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Landroid/telephony/data/ApnSetting;->isForInfrastructure(I)Z

    move-result v1

    if-nez v1, :cond_5b

    :cond_4d
    if-nez p3, :cond_ad

    iget-object v1, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    .line 839
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/telephony/data/ApnSetting;->isForInfrastructure(I)Z

    move-result v0

    if-eqz v0, :cond_ad

    :cond_5b
    if-nez v8, :cond_6e

    .line 841
    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    .line 842
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getPermanentFailed()Z

    move-result v0

    if-nez v0, :cond_6a

    goto :goto_6e

    .line 845
    :cond_6a
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return-object v9

    .line 843
    :cond_6e
    :goto_6e
    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    return-object v0

    .line 853
    :cond_75
    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    if-eqz v0, :cond_ad

    .line 854
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->canBeSatisfiedBy(Landroid/telephony/data/DataProfile;)Z

    move-result v0

    if-eqz v0, :cond_ad

    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    .line 855
    invoke-virtual {v0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_ad

    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    .line 856
    invoke-virtual {v0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    .line 857
    invoke-virtual {v0, v7}, Landroid/telephony/data/ApnSetting;->canSupportNetworkType(I)Z

    move-result v0

    if-eqz v0, :cond_ad

    if-nez v8, :cond_a6

    .line 858
    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    .line 859
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getPermanentFailed()Z

    move-result v0

    if-nez v0, :cond_a2

    goto :goto_a6

    .line 862
    :cond_a2
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return-object v9

    .line 860
    :cond_a6
    :goto_a6
    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    return-object v0

    .line 871
    :cond_ad
    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    .line 872
    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda8;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda8;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda9;-><init>()V

    .line 875
    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 876
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 877
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->isMtkImsDataSupport()Z

    move-result v1

    const/4 v10, 0x0

    const-string v11, ""

    if-eqz v1, :cond_11f

    .line 878
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_11f

    const/16 v1, 0xa

    .line 879
    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_11f

    .line 880
    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    new-instance v1, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {v1}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    const-string v2, "DEFAULT EIMS"

    const/16 v3, 0x200

    .line 881
    invoke-virtual {p0, v2, v11, v3}, Lcom/android/internal/telephony/data/DataProfileManager;->buildMTKDefaultApnSetting(Ljava/lang/String;Ljava/lang/String;I)Landroid/telephony/data/ApnSetting;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    new-instance v2, Landroid/telephony/data/TrafficDescriptor;

    invoke-direct {v2, v11, v9}, Landroid/telephony/data/TrafficDescriptor;-><init>(Ljava/lang/String;[B)V

    .line 883
    invoke-virtual {v1, v2}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    .line 884
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object v1

    .line 880
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 885
    const-string v0, "For ECC w/o SIM requirement,Added default EIMS data profile."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 886
    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/data/DataProfile;

    invoke-virtual {v0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    return-object v0

    .line 889
    :cond_11f
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_123
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_154

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/data/DataProfile;

    .line 890
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Satisfied profile: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", last setup="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 891
    invoke-virtual {v2}, Landroid/telephony/data/DataProfile;->getLastSetupTimestamp()J

    move-result-wide v12

    invoke-static {v12, v13}, Lcom/android/internal/telephony/data/DataUtils;->elapsedTimeToString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 890
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataProfileManager;->logv(Ljava/lang/String;)V

    goto :goto_123

    .line 893
    :cond_154
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16f

    .line 894
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Can\'t find any data profile that can satisfy "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return-object v9

    .line 898
    :cond_16f
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v12

    new-instance v13, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;

    move-object v0, v13

    move-object v1, p0

    move/from16 v2, p2

    move-object v3, p1

    move/from16 v4, p4

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;ILcom/android/internal/telephony/data/TelephonyNetworkRequest;ZZ)V

    .line 899
    invoke-interface {v12, v13}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 940
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 942
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1ce

    .line 944
    iget-object v0, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-eqz v0, :cond_1b2

    .line 945
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " and infrastructure for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 946
    invoke-static/range {p3 .. p3}, Landroid/telephony/NetworkRegistrationInfo;->isNonTerrestrialNetworkToString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 948
    :cond_1b2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Can\'t find any data profile for network type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 949
    invoke-static/range {p2 .. p2}, Landroid/telephony/TelephonyManager;->getNetworkTypeName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 948
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return-object v9

    .line 954
    :cond_1ce
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda11;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;)V

    .line 955
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 959
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 960
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_202

    .line 961
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Can\'t find any data profile has APN set id matched. mPreferredDataProfileSetId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v6, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfileSetId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return-object v9

    .line 967
    :cond_202
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda12;

    invoke-direct {v1, v8}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda12;-><init>(Z)V

    .line 968
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 970
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 971
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_225

    .line 972
    const-string v0, "The suitable data profiles are all in permanent failed state."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return-object v9

    :cond_225
    if-eqz p4, :cond_245

    .line 977
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Found esim bootstrap provisioning data profile for network request: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 978
    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/data/DataProfile;

    invoke-virtual {v2}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 977
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 980
    :cond_245
    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/data/DataProfile;

    invoke-virtual {v0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getPreferredDataProfileFromConfig()Landroid/telephony/data/DataProfile;
    .registers 4
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 559
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getDefaultPreferredApn()Ljava/lang/String;

    move-result-object v0

    .line 560
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_27

    .line 561
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda22;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda22;-><init>(Ljava/lang/String;)V

    .line 562
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 564
    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    .line 565
    invoke-virtual {p0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/data/DataProfile;

    return-object p0

    :cond_27
    return-object v2
.end method

.method private blacklist getPreferredDataProfileFromDb()Landroid/telephony/data/DataProfile;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 532
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v0, Landroid/provider/Telephony$Carriers;->PREFERRED_APN_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 534
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 533
    invoke-static {v0, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v5, 0x0

    const-string v6, "name ASC"

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 532
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_55

    .line 538
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v2

    if-lez v2, :cond_52

    .line 539
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 540
    const-string v2, "_id"

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 541
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda27;

    invoke-direct {v4, v2}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda27;-><init>(I)V

    .line 542
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 544
    invoke-interface {v2}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v2

    .line 545
    invoke-virtual {v2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/data/DataProfile;

    .line 547
    :cond_52
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 549
    :cond_55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getPreferredDataProfileFromDb: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return-object v1
.end method

.method private blacklist isMtkImsDataSupport()Z
    .registers 2

    .line 1275
    const-string p0, "ro.vendor.mtk_telephony_add_on_policy"

    const-string v0, "0"

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f

    const-string p0, "ro.mtk.ims.data.feature_support"

    .line 1276
    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    :goto_20
    return p0
.end method

.method private synthetic blacklist lambda$canPreferredDataProfileSatisfy$14(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 1003
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->canBeSatisfiedBy(Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$clearAllDataProfilePermanentFailures$15(Landroid/telephony/data/ApnSetting;)V
    .registers 2

    const/4 v0, 0x0

    .line 1203
    invoke-virtual {p0, v0}, Landroid/telephony/data/ApnSetting;->setPermanentFailed(Z)V

    return-void
.end method

.method private static synthetic blacklist lambda$dump$18(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Landroid/telephony/data/DataProfile;)V
    .registers 4

    .line 1389
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic blacklist lambda$dump$19(Landroid/telephony/data/DataProfile;)Z
    .registers 2

    .line 1397
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/data/ApnSetting;->getPermanentFailed()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private synthetic blacklist lambda$getApnSettingForNetworkRequest$11(ILcom/android/internal/telephony/data/TelephonyNetworkRequest;ZZLandroid/telephony/data/DataProfile;)Z
    .registers 12

    .line 900
    invoke-virtual {p5}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 901
    :cond_8
    invoke-virtual {p5}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/telephony/data/ApnSetting;->canSupportNetworkType(I)Z

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v0, :cond_69

    .line 903
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->isMtkImsDataSupport()Z

    move-result v0

    if-eqz v0, :cond_68

    .line 904
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getAccessNetworksManager()Lcom/android/internal/telephony/data/AccessNetworksManager;

    move-result-object v0

    .line 906
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result p2

    .line 905
    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result p2

    const/16 v0, 0xa

    if-ne p2, v3, :cond_46

    .line 908
    invoke-virtual {p5, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v4

    if-eqz v4, :cond_46

    if-nez p1, :cond_46

    .line 910
    invoke-virtual {p5}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v4

    const/16 v5, 0xd

    invoke-virtual {v4, v5}, Landroid/telephony/data/ApnSetting;->canSupportNetworkType(I)Z

    move-result v4

    if-eqz v4, :cond_46

    .line 912
    const-string p1, "WWAN: pass the eims request of unknown rat"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    goto :goto_69

    :cond_46
    if-ne p2, v2, :cond_68

    .line 914
    invoke-virtual {p5, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result p2

    if-nez p2, :cond_54

    .line 915
    invoke-virtual {p5, v1}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result p2

    if-eqz p2, :cond_68

    :cond_54
    if-nez p1, :cond_68

    .line 917
    invoke-virtual {p5}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    const/16 p2, 0x12

    invoke-virtual {p1, p2}, Landroid/telephony/data/ApnSetting;->canSupportNetworkType(I)Z

    move-result p1

    if-eqz p1, :cond_68

    .line 919
    const-string p1, "WLAN: pass the eims and mms request of unknown rat"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    goto :goto_69

    :cond_68
    return v1

    .line 928
    :cond_69
    :goto_69
    invoke-virtual {p5}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->isEsimBootstrapProvisioning()Z

    move-result p1

    if-eq p3, p1, :cond_74

    return v1

    .line 929
    :cond_74
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result p0

    if-eqz p0, :cond_97

    if-eqz p4, :cond_89

    .line 930
    invoke-virtual {p5}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/telephony/data/ApnSetting;->isForInfrastructure(I)Z

    move-result p0

    if-nez p0, :cond_89

    return v1

    :cond_89
    if-nez p4, :cond_95

    .line 934
    invoke-virtual {p5}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/telephony/data/ApnSetting;->isForInfrastructure(I)Z

    move-result p0

    if-eqz p0, :cond_96

    :cond_95
    move v1, v3

    :cond_96
    return v1

    :cond_97
    return v3
.end method

.method private synthetic blacklist lambda$getApnSettingForNetworkRequest$12(Landroid/telephony/data/DataProfile;)Z
    .registers 4

    .line 955
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 956
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getApnSetId()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1d

    .line 958
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getApnSetId()I

    move-result p1

    iget p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfileSetId:I

    if-ne p1, p0, :cond_1f

    :cond_1d
    const/4 p0, 0x1

    goto :goto_20

    :cond_1f
    const/4 p0, 0x0

    :goto_20
    return p0
.end method

.method private static synthetic blacklist lambda$getApnSettingForNetworkRequest$13(ZLandroid/telephony/data/DataProfile;)Z
    .registers 2

    if-nez p0, :cond_15

    .line 968
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 969
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/data/ApnSetting;->getPermanentFailed()Z

    move-result p0

    if-nez p0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 p0, 0x1

    :goto_16
    return p0
.end method

.method private static synthetic blacklist lambda$getPreferredDataProfileFromConfig$7(Ljava/lang/String;Landroid/telephony/data/DataProfile;)Z
    .registers 3

    .line 562
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 563
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object p1

    .line 562
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method private static synthetic blacklist lambda$getPreferredDataProfileFromDb$6(ILandroid/telephony/data/DataProfile;)Z
    .registers 3

    .line 542
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 543
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getId()I

    move-result p1

    if-ne p1, p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private synthetic blacklist lambda$isDataProfileCompatible$16(Landroid/telephony/data/DataProfile;)Z
    .registers 4

    .line 1223
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 1224
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getApnSetId()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1d

    .line 1226
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getApnSetId()I

    move-result p1

    iget p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfileSetId:I

    if-ne p1, p0, :cond_1f

    :cond_1d
    const/4 p0, 0x1

    goto :goto_20

    :cond_1f
    const/4 p0, 0x0

    :goto_20
    return p0
.end method

.method private synthetic blacklist lambda$isDataProfileCompatible$17(Landroid/telephony/data/DataProfile;Landroid/telephony/data/DataProfile;)Z
    .registers 3

    .line 1227
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/data/DataProfileManager;->areDataProfilesSharingApn(Landroid/telephony/data/DataProfile;Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method private synthetic blacklist lambda$onInternetDataNetworkConnected$4(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 3

    .line 482
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    if-eqz v0, :cond_11

    .line 486
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object p1

    .line 485
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->canPreferredDataProfileSatisfy(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p0, 0x1

    :goto_12
    return p0
.end method

.method private synthetic blacklist lambda$onInternetDataNetworkConnected$5(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 3

    .line 498
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    if-eqz v0, :cond_11

    .line 500
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object p1

    .line 499
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->canPreferredDataProfileSatisfy(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p0, 0x1

    :goto_12
    return p0
.end method

.method private static synthetic blacklist lambda$updateDataProfiles$0(Landroid/telephony/data/DataProfile;)Z
    .registers 2

    const/4 v0, 0x4

    .line 333
    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$updateDataProfiles$1(Landroid/telephony/data/DataProfile;)Z
    .registers 2

    const/16 v0, 0x1d

    .line 358
    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$updateDataProfiles$2(Landroid/telephony/data/DataProfile;)Z
    .registers 2

    const/16 v0, 0xa

    .line 371
    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$updateDataProfiles$3(Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V
    .registers 2

    .line 435
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda28;-><init>(Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V

    .line 434
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$updateInitialAttachDataProfileAtModem$10(ILandroid/telephony/data/DataProfile;)Z
    .registers 2

    .line 662
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataUtils;->apnTypeToNetworkCapability(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result p0

    return p0
.end method

.method private synthetic blacklist lambda$updateInitialAttachDataProfileAtModem$9(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2

    .line 657
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p1, p0}, Landroid/telephony/data/DataProfile;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$updatePreferredDataProfile$8(ILandroid/telephony/data/DataProfile;)Z
    .registers 4

    .line 611
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLastInternetDataProfiles:Landroid/util/LruCache;

    .line 612
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/data/DataProfile;

    .line 611
    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->areDataProfilesSharingApn(Landroid/telephony/data/DataProfile;Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1334
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1342
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist logv(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1350
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist mergeDataProfiles(Landroid/telephony/data/DataProfile;Landroid/telephony/data/DataProfile;)Landroid/telephony/data/DataProfile;
    .registers 6
    .param p0    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1118
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1119
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1122
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object v0

    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_16

    return-object v1

    .line 1125
    :cond_16
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_1e1

    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-nez v0, :cond_24

    goto/16 :goto_1e1

    .line 1128
    :cond_24
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/telephony/data/ApnSetting;->similar(Landroid/telephony/data/ApnSetting;)Z

    move-result v0

    if-nez v0, :cond_33

    return-object v1

    .line 1131
    :cond_33
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    .line 1132
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    .line 1133
    new-instance v1, Landroid/telephony/data/ApnSetting$Builder;

    invoke-direct {v1}, Landroid/telephony/data/ApnSetting$Builder;-><init>()V

    .line 1137
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setId(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1138
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getEntryName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setEntryName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    const/16 v2, 0x11

    .line 1139
    invoke-virtual {p1, v2}, Landroid/telephony/data/ApnSetting;->canHandleType(I)Z

    move-result v3

    if-eqz v3, :cond_6a

    .line 1140
    invoke-virtual {v0, v2}, Landroid/telephony/data/ApnSetting;->canHandleType(I)Z

    move-result v2

    if-nez v2, :cond_6a

    .line 1141
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setId(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1142
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getEntryName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setEntryName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    .line 1146
    :cond_6a
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getProxyAddressAsString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_79

    .line 1147
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getProxyAddressAsString()Ljava/lang/String;

    move-result-object v2

    goto :goto_7d

    :cond_79
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getProxyAddressAsString()Ljava/lang/String;

    move-result-object v2

    .line 1146
    :goto_7d
    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setProxyAddress(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    .line 1148
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getProxyPort()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_8c

    .line 1149
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getProxyPort()I

    move-result v2

    goto :goto_90

    :cond_8c
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getProxyPort()I

    move-result v2

    .line 1148
    :goto_90
    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setProxyPort(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1150
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsc()Landroid/net/Uri;

    move-result-object v2

    if-nez v2, :cond_9e

    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getMmsc()Landroid/net/Uri;

    move-result-object v2

    goto :goto_a2

    :cond_9e
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsc()Landroid/net/Uri;

    move-result-object v2

    :goto_a2
    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setMmsc(Landroid/net/Uri;)Landroid/telephony/data/ApnSetting$Builder;

    .line 1151
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsProxyAddressAsString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b4

    .line 1152
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getMmsProxyAddressAsString()Ljava/lang/String;

    move-result-object v2

    goto :goto_b8

    :cond_b4
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsProxyAddressAsString()Ljava/lang/String;

    move-result-object v2

    .line 1151
    :goto_b8
    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setMmsProxyAddress(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    .line 1153
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsProxyPort()I

    move-result v2

    if-ne v2, v3, :cond_c6

    .line 1154
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getMmsProxyPort()I

    move-result v2

    goto :goto_ca

    :cond_c6
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMmsProxyPort()I

    move-result v2

    .line 1153
    :goto_ca
    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setMmsProxyPort(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1155
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getUser()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_dc

    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getUser()Ljava/lang/String;

    move-result-object v2

    goto :goto_e0

    :cond_dc
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getUser()Ljava/lang/String;

    move-result-object v2

    :goto_e0
    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setUser(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    .line 1156
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getPassword()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f2

    .line 1157
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getPassword()Ljava/lang/String;

    move-result-object v2

    goto :goto_f6

    :cond_f2
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getPassword()Ljava/lang/String;

    move-result-object v2

    .line 1156
    :goto_f6
    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setPassword(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    .line 1158
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getAuthType()I

    move-result v2

    if-ne v2, v3, :cond_104

    .line 1159
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getAuthType()I

    move-result v2

    goto :goto_108

    :cond_104
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getAuthType()I

    move-result v2

    .line 1158
    :goto_108
    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setAuthType(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1160
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getApnTypeBitmask()I

    move-result v2

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getApnTypeBitmask()I

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setApnTypeBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1161
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMtuV4()I

    move-result v2

    if-gtz v2, :cond_122

    .line 1162
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getMtuV4()I

    move-result v2

    goto :goto_126

    :cond_122
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMtuV4()I

    move-result v2

    .line 1161
    :goto_126
    invoke-virtual {v1, v2}, Landroid/telephony/data/ApnSetting$Builder;->setMtuV4(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1163
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMtuV6()I

    move-result v2

    if-gtz v2, :cond_134

    .line 1164
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getMtuV6()I

    move-result p1

    goto :goto_138

    :cond_134
    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getMtuV6()I

    move-result p1

    .line 1163
    :goto_138
    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setMtuV6(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1166
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getMvnoType()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setMvnoType(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1167
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getMvnoMatchData()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setMvnoMatchData(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    .line 1171
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setApnName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    .line 1172
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getOperatorNumeric()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setOperatorNumeric(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    .line 1173
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getProtocol()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1174
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getRoamingProtocol()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setRoamingProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1175
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->isEnabled()Z

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setCarrierEnabled(Z)Landroid/telephony/data/ApnSetting$Builder;

    .line 1176
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getNetworkTypeBitmask()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setNetworkTypeBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1177
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getLingeringNetworkTypeBitmask()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/telephony/data/ApnSetting$Builder;->setLingeringNetworkTypeBitmask(J)Landroid/telephony/data/ApnSetting$Builder;

    .line 1178
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getProfileId()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setProfileId(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1179
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->isPersistent()Z

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setPersistent(Z)Landroid/telephony/data/ApnSetting$Builder;

    .line 1180
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getMaxConns()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setMaxConns(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1181
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getWaitTime()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setWaitTime(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1182
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getMaxConnsTime()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setMaxConnsTime(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1183
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getApnSetId()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setApnSetId(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1184
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getCarrierId()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setCarrierId(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1185
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getSkip464Xlat()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setSkip464Xlat(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1186
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->isAlwaysOn()Z

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setAlwaysOn(Z)Landroid/telephony/data/ApnSetting$Builder;

    .line 1187
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getInfrastructureBitmask()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setInfrastructureBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    .line 1188
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->isEsimBootstrapProvisioning()Z

    move-result p1

    invoke-virtual {v1, p1}, Landroid/telephony/data/ApnSetting$Builder;->setEsimBootstrapProvisioning(Z)Landroid/telephony/data/ApnSetting$Builder;

    .line 1190
    new-instance p1, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {p1}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    .line 1191
    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting$Builder;->build()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object p1

    .line 1192
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object p0

    .line 1193
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object p0

    return-object p0

    :cond_1e1
    :goto_1e1
    return-object v1
.end method

.method private blacklist onCarrierConfigUpdated()V
    .registers 2

    .line 242
    const-string v0, "Update data profiles due to carrier config updated."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 243
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->allowClearInitialAttachDataProfile()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->updateDataProfiles(Z)V

    return-void
.end method

.method private blacklist onInternetDataNetworkConnected(Ljava/util/Set;)V
    .registers 5
    .param p1    # Ljava/util/Set;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/internal/telephony/data/DataNetwork;",
            ">;)V"
        }
    .end annotation

    .line 477
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->refinePreferredDataProfileSelection()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_34

    .line 481
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda23;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda23;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;)V

    .line 482
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda24;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda24;-><init>()V

    .line 487
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda25;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda25;-><init>()V

    .line 488
    invoke-static {v2}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->min(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object v0

    .line 489
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/telephony/data/DataProfile;

    goto :goto_7e

    .line 491
    :cond_34
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_4e

    .line 493
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v1

    goto :goto_7e

    .line 494
    :cond_4e
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    if-le v0, v2, :cond_7e

    .line 497
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda26;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;)V

    .line 498
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda24;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda24;-><init>()V

    .line 501
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda25;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda25;-><init>()V

    .line 502
    invoke-static {v2}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->min(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object v0

    .line 503
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/telephony/data/DataProfile;

    :cond_7e
    :goto_7e
    if-eqz v1, :cond_8f

    .line 510
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLastInternetDataProfiles:Landroid/util/LruCache;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8f
    if-eqz v1, :cond_c7

    .line 516
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v1, v0}, Landroid/telephony/data/DataProfile;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9a

    goto :goto_c7

    .line 517
    :cond_9a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onInternetDataNetworkConnected: defaultProfile="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " previous preferredDataProfile="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " internetNetworks="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->logv(Ljava/lang/String;)V

    .line 521
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->setPreferredDataProfile(Landroid/telephony/data/DataProfile;)V

    const/4 p1, 0x0

    .line 522
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->updateDataProfiles(Z)V

    :cond_c7
    :goto_c7
    return-void
.end method

.method private blacklist setPreferredDataProfile(Landroid/telephony/data/DataProfile;)V
    .registers 5
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 577
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPreferredDataProfile: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->logl(Ljava/lang/String;)V

    .line 579
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    .line 580
    sget-object v1, Landroid/provider/Telephony$Carriers;->PREFERRED_APN_URI:Landroid/net/Uri;

    invoke-static {v1, v0}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 581
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const/4 v1, 0x0

    .line 582
    invoke-virtual {p0, v0, v1, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    if-eqz p1, :cond_54

    .line 584
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    if-eqz v1, :cond_54

    .line 585
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 588
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v2, "apn_id"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 589
    invoke-virtual {p0, v0, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    :cond_54
    return-void
.end method


# virtual methods
.method protected blacklist appendExtraDataProfiles(Ljava/util/List;)V
    .registers 2
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/data/DataProfile;",
            ">;)V"
        }
    .end annotation

    .line 0
    return-void
.end method

.method public blacklist areDataProfilesSharingApn(Landroid/telephony/data/DataProfile;Landroid/telephony/data/DataProfile;)Z
    .registers 4
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_24

    if-eqz p2, :cond_24

    .line 1237
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 1238
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p2}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p2

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1239
    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getDataRoamingFromRegistration()Z

    move-result p0

    .line 1238
    invoke-virtual {p1, p2, p0}, Landroid/telephony/data/ApnSetting;->equals(Ljava/lang/Object;Z)Z

    move-result p0

    if-eqz p0, :cond_24

    const/4 p0, 0x1

    goto :goto_25

    :cond_24
    const/4 p0, 0x0

    :goto_25
    return p0
.end method

.method protected blacklist buildDefaultApnSetting(Ljava/lang/String;Ljava/lang/String;I)Landroid/telephony/data/ApnSetting;
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 711
    new-instance p0, Landroid/telephony/data/ApnSetting$Builder;

    invoke-direct {p0}, Landroid/telephony/data/ApnSetting$Builder;-><init>()V

    .line 712
    invoke-virtual {p0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setEntryName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    const/4 p1, 0x2

    .line 713
    invoke-virtual {p0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    .line 714
    invoke-virtual {p0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setRoamingProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    .line 715
    invoke-virtual {p0, p2}, Landroid/telephony/data/ApnSetting$Builder;->setApnName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    .line 716
    invoke-virtual {p0, p3}, Landroid/telephony/data/ApnSetting$Builder;->setApnTypeBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    const/4 p1, 0x1

    .line 717
    invoke-virtual {p0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setCarrierEnabled(Z)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    const/4 p1, -0x1

    .line 718
    invoke-virtual {p0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setApnSetId(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    .line 719
    invoke-virtual {p0}, Landroid/telephony/data/ApnSetting$Builder;->build()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    return-object p0
.end method

.method protected blacklist buildMTKDefaultApnSetting(Ljava/lang/String;Ljava/lang/String;I)Landroid/telephony/data/ApnSetting;
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 724
    new-instance p0, Landroid/telephony/data/ApnSetting$Builder;

    invoke-direct {p0}, Landroid/telephony/data/ApnSetting$Builder;-><init>()V

    .line 725
    invoke-virtual {p0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setEntryName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    const/4 p1, 0x2

    .line 726
    invoke-virtual {p0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    .line 727
    invoke-virtual {p0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setRoamingProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    .line 728
    invoke-virtual {p0, p2}, Landroid/telephony/data/ApnSetting$Builder;->setApnName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    .line 729
    invoke-virtual {p0, p3}, Landroid/telephony/data/ApnSetting$Builder;->setApnTypeBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    const/4 p1, 0x1

    .line 730
    invoke-virtual {p0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setCarrierEnabled(Z)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    const/4 p1, -0x1

    .line 731
    invoke-virtual {p0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setApnSetId(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    .line 732
    invoke-virtual {p0}, Landroid/telephony/data/ApnSetting$Builder;->buildWithoutCheck()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    return-object p0
.end method

.method public blacklist canPreferredDataProfileSatisfy(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1002
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    if-eqz v0, :cond_15

    invoke-virtual {p1}, Ljava/util/LinkedList;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;)V

    .line 1003
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    return p0
.end method

.method protected blacklist checkDataProfiles(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/data/DataProfile;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1088
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_74

    .line 1089
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/data/DataProfile;

    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    if-eqz v1, :cond_71

    .line 1090
    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getEditedStatus()I

    move-result v2

    if-eqz v2, :cond_1a

    goto :goto_71

    :cond_1a
    const-wide/16 v2, 0x0

    .line 1093
    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getLingeringNetworkTypeBitmask()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_71

    .line 1094
    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getNetworkTypeBitmask()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getLingeringNetworkTypeBitmask()J

    move-result-wide v4

    or-long/2addr v2, v4

    .line 1095
    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getLingeringNetworkTypeBitmask()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_71

    .line 1096
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Apn["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] network "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1098
    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getNetworkTypeBitmask()I

    move-result v3

    int-to-long v3, v3

    .line 1097
    invoke-static {v3, v4}, Landroid/telephony/TelephonyManager;->convertNetworkTypeBitmaskToString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " should be a subset of the lingering network "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1101
    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getLingeringNetworkTypeBitmask()J

    move-result-wide v3

    .line 1100
    invoke-static {v3, v4}, Landroid/telephony/TelephonyManager;->convertNetworkTypeBitmaskToString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "9af73e18-b523-4dc5-adab-4bb24355d838"

    .line 1096
    invoke-virtual {p0, v1, v2}, Lcom/android/internal/telephony/data/DataProfileManager;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    :cond_71
    :goto_71
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_74
    return-void
.end method

.method public blacklist clearAllDataProfilePermanentFailures()V
    .registers 2

    .line 1200
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda19;-><init>()V

    .line 1201
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda20;-><init>()V

    .line 1202
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda21;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda21;-><init>()V

    .line 1203
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method protected blacklist dedupeDataProfiles(Ljava/util/List;)V
    .registers 10
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/data/DataProfile;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1035
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_6d

    .line 1036
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/data/DataProfile;

    add-int/lit8 v2, v0, 0x1

    move v3, v2

    .line 1038
    :goto_12
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_6b

    .line 1039
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/data/DataProfile;

    .line 1040
    invoke-static {v1, v4}, Lcom/android/internal/telephony/data/DataProfileManager;->mergeDataProfiles(Landroid/telephony/data/DataProfile;Landroid/telephony/data/DataProfile;)Landroid/telephony/data/DataProfile;

    move-result-object v5

    if-eqz v5, :cond_68

    .line 1042
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Created a merged profile "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " from "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " and "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 1044
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Merging data profiles will not be supported anymore. Please directly configure the merged profile "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " in the APN config."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataProfileManager;->loge(Ljava/lang/String;)V

    .line 1047
    invoke-interface {p1, v0, v5}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1048
    invoke-interface {p1, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_12

    :cond_68
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_6b
    move v0, v2

    goto :goto_1

    :cond_6d
    return-void
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 1370
    new-instance v0, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1371
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/internal/telephony/data/DataProfileManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1372
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1374
    const-string p2, "Data profiles for the current carrier:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1375
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1376
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_40
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/data/DataProfile;

    .line 1377
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 1378
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", last setup time: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1379
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->getLastSetupTimestamp()J

    move-result-wide v3

    .line 1378
    invoke-static {v3, v4}, Lcom/android/internal/telephony/data/DataUtils;->elapsedTimeToString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_40

    .line 1381
    :cond_6c
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1383
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Preferred data profile="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1384
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Preferred data profile from db="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->getPreferredDataProfileFromDb()Landroid/telephony/data/DataProfile;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1385
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Preferred data profile from config="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->getPreferredDataProfileFromConfig()Landroid/telephony/data/DataProfile;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1386
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Preferred data profile set id="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfileSetId:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1387
    const-string p2, "Last internet data profile for="

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1388
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1389
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLastInternetDataProfiles:Landroid/util/LruCache;

    invoke-virtual {p2}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object p2

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 1390
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1391
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Initial attach data profile="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mInitialAttachDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1392
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isTetheringDataProfileExisting="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xd

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->isTetheringDataProfileExisting(I)Z

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1394
    const-string p2, "Permanent failed profiles="

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1395
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1396
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda6;-><init>()V

    .line 1397
    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 1398
    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda7;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda7;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1399
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1401
    const-string p2, "Local logs:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1402
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1403
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1, v0, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1404
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1405
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    return-void
.end method

.method protected blacklist finalizeDataProfiles()V
    .registers 1

    .line 0
    return-void
.end method

.method protected blacklist getApnListCursor()Landroid/database/Cursor;
    .registers 8

    .line 1311
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v0, Landroid/provider/Telephony$Carriers;->SIM_APN_URI:Landroid/net/Uri;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "filtered/subId/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1313
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1312
    invoke-static {v0, p0}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v5, 0x0

    const-string v6, "_id"

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1311
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDataProfileForNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;IZZZ)Landroid/telephony/data/DataProfile;
    .registers 8
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    const/4 v0, 0x1

    .line 750
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasAttribute(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 752
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/data/DataProfileManager;->getApnSettingForNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;IZZZ)Landroid/telephony/data/ApnSetting;

    move-result-object p2

    goto :goto_e

    :cond_d
    move-object p2, v1

    .line 756
    :goto_e
    new-instance p3, Landroid/telephony/data/TrafficDescriptor$Builder;

    invoke-direct {p3}, Landroid/telephony/data/TrafficDescriptor$Builder;-><init>()V

    const/4 p4, 0x2

    .line 757
    invoke-virtual {p1, p4}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasAttribute(I)Z

    move-result p4

    if-eqz p4, :cond_23

    if-eqz p2, :cond_23

    .line 760
    invoke-virtual {p2}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/telephony/data/TrafficDescriptor$Builder;->setDataNetworkName(Ljava/lang/String;)Landroid/telephony/data/TrafficDescriptor$Builder;

    :cond_23
    const/4 p4, 0x4

    .line 764
    invoke-virtual {p1, p4}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasAttribute(I)Z

    move-result p4

    if-eqz p4, :cond_37

    .line 766
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getOsAppId()Landroid/telephony/data/TrafficDescriptor$OsAppId;

    move-result-object p4

    if-eqz p4, :cond_37

    .line 768
    invoke-virtual {p4}, Landroid/telephony/data/TrafficDescriptor$OsAppId;->getBytes()[B

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/telephony/data/TrafficDescriptor$Builder;->setOsAppId([B)Landroid/telephony/data/TrafficDescriptor$Builder;

    .line 774
    :cond_37
    :try_start_37
    invoke-virtual {p3}, Landroid/telephony/data/TrafficDescriptor$Builder;->build()Landroid/telephony/data/TrafficDescriptor;

    move-result-object p3
    :try_end_3b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_37 .. :try_end_3b} :catch_90

    .line 784
    iget-object p4, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_41
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_62

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Landroid/telephony/data/DataProfile;

    .line 785
    invoke-virtual {p5}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 786
    invoke-virtual {p5}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/telephony/data/TrafficDescriptor;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    return-object p5

    .line 794
    :cond_62
    new-instance p4, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {p4}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    if-eqz p2, :cond_6c

    .line 796
    invoke-virtual {p4, p2}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    .line 800
    :cond_6c
    invoke-virtual {p4, p3}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    .line 802
    invoke-virtual {p4}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object p2

    .line 803
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Created data profile "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p4, " for "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return-object p2

    .line 777
    :catch_90
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unable to find a data profile for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return-object v1
.end method

.method protected blacklist getEnterpriseDataProfile()Landroid/telephony/data/DataProfile;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 253
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/Telephony$Carriers;->DPC_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1d

    .line 256
    const-string v0, "Cannot access APN database through telephony provider."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->loge(Ljava/lang/String;)V

    return-object v1

    :cond_1d
    move-object p0, v1

    .line 261
    :cond_1e
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_51

    .line 262
    invoke-static {v0}, Landroid/telephony/data/ApnSetting;->makeApnSetting(Landroid/database/Cursor;)Landroid/telephony/data/ApnSetting;

    move-result-object v2

    if-eqz v2, :cond_1e

    .line 264
    new-instance p0, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {p0}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    .line 265
    invoke-virtual {p0, v2}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object p0

    new-instance v3, Landroid/telephony/data/TrafficDescriptor;

    .line 266
    invoke-virtual {v2}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2, v1}, Landroid/telephony/data/TrafficDescriptor;-><init>(Ljava/lang/String;[B)V

    invoke-virtual {p0, v3}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object p0

    const/4 v2, 0x0

    .line 267
    invoke-virtual {p0, v2}, Landroid/telephony/data/DataProfile$Builder;->setPreferred(Z)Landroid/telephony/data/DataProfile$Builder;

    move-result-object p0

    .line 268
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object p0

    const/16 v2, 0x1d

    .line 269
    invoke-virtual {p0, v2}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 274
    :cond_51
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object p0
.end method

.method protected blacklist getPreferredDataProfileSetId()I
    .registers 8

    .line 445
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v0, Landroid/provider/Telephony$Carriers;->PREFERRED_APN_SET_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 447
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 446
    invoke-static {v0, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v0, "apn_set_id"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_30

    .line 453
    const-string v0, "getPreferredDataProfileSetId: cursor is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return v2

    .line 458
    :cond_30
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v3

    const/4 v4, 0x1

    if-ge v3, v4, :cond_3d

    .line 459
    const-string v0, "getPreferredDataProfileSetId: no APNs found"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->loge(Ljava/lang/String;)V

    goto :goto_48

    .line 462
    :cond_3d
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 463
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    invoke-interface {v1, p0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 466
    :goto_48
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return v2
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 222
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2e

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1d

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->loge(Ljava/lang/String;)V

    goto :goto_37

    .line 224
    :cond_1d
    const-string p1, "Update data profiles due to SIM refresh."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 225
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataConfigManager;->allowClearInitialAttachDataProfile()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->updateDataProfiles(Z)V

    goto :goto_37

    .line 229
    :cond_2e
    const-string p1, "Update data profiles due to APN db updated."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 230
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->updateDataProfiles(Z)V

    :goto_37
    return-void
.end method

.method protected blacklist isApnQueryable()Z
    .registers 1

    .line 1304
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isConfigCarrierSpecific()Z

    move-result p0

    return p0
.end method

.method public blacklist isDataProfileCompatible(Landroid/telephony/data/DataProfile;)Z
    .registers 4
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1215
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-nez v0, :cond_e

    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 p0, 0x1

    return p0

    .line 1222
    :cond_e
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda13;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;)V

    .line 1223
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda14;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;Landroid/telephony/data/DataProfile;)V

    .line 1227
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public blacklist isDataProfilePreferred(Landroid/telephony/data/DataProfile;)Z
    .registers 3
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 991
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->areDataProfilesSharingApn(Landroid/telephony/data/DataProfile;Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method public blacklist isTetheringDataProfileExisting(I)Z
    .registers 10

    .line 1015
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->isTetheringProfileDisabledForRoaming()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1016
    invoke-interface {v0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v0

    if-eqz v0, :cond_16

    return v1

    .line 1020
    :cond_16
    new-instance v3, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/4 v2, 0x2

    .line 1022
    invoke-virtual {v0, v2}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    .line 1023
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-direct {v3, v0, v2, v4}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;-><init>(Landroid/net/NetworkRequest;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 1024
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1025
    invoke-interface {v0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v5

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    .line 1026
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetworkController;->isEsimBootStrapProvisioningActivated()Z

    move-result v6

    const/4 v7, 0x1

    move-object v2, p0

    move v4, p1

    .line 1024
    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/telephony/data/DataProfileManager;->getDataProfileForNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;IZZZ)Landroid/telephony/data/DataProfile;

    move-result-object p0

    if-eqz p0, :cond_47

    const/4 v1, 0x1

    :cond_47
    return v1
.end method

.method protected blacklist isUseDataService()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected blacklist logl(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1358
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 1359
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method protected blacklist mtkOnDataServiceBound(I)V
    .registers 2

    .line 0
    return-void
.end method

.method protected blacklist registerAllEvents()V
    .registers 5

    .line 184
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$1;

    new-instance v2, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;)V

    invoke-direct {v1, p0, v2}, Lcom/android/internal/telephony/data/DataProfileManager$1;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->registerDataNetworkControllerCallback(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    .line 203
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$2;

    new-instance v2, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;)V

    invoke-direct {v1, p0, v2}, Lcom/android/internal/telephony/data/DataProfileManager$2;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataConfigManager;->registerCallback(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V

    .line 209
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Telephony$Carriers;->CONTENT_URI:Landroid/net/Uri;

    new-instance v2, Lcom/android/internal/telephony/data/DataProfileManager$3;

    invoke-direct {v2, p0, p0}, Lcom/android/internal/telephony/data/DataProfileManager$3;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;Landroid/os/Handler;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 217
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-interface {v0, p0, v1, v2}, Lcom/android/internal/telephony/CommandsInterface;->registerForIccRefresh(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist registerCallback(Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1248
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataProfileManagerCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected blacklist reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1267
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->logl(Ljava/lang/String;)V

    .line 1268
    invoke-static {p2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p2

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result p0

    invoke-static {p2, p1, p0}, Landroid/telephony/AnomalyReporter;->reportAnomaly(Ljava/util/UUID;Ljava/lang/String;I)V

    return-void
.end method

.method public blacklist unregisterCallback(Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1257
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataProfileManagerCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method protected blacklist updateDataProfiles(Z)V
    .registers 11

    .line 286
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 288
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->isApnQueryable()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_8e

    .line 289
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->getApnListCursor()Landroid/database/Cursor;

    move-result-object v1

    if-nez v1, :cond_19

    .line 292
    const-string p1, "Cannot access APN database through telephony provider."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->loge(Ljava/lang/String;)V

    return-void

    :cond_19
    move v4, v2

    .line 296
    :cond_1a
    :goto_1a
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_74

    .line 297
    invoke-static {v1}, Landroid/telephony/data/ApnSetting;->makeApnSetting(Landroid/database/Cursor;)Landroid/telephony/data/ApnSetting;

    move-result-object v5

    if-eqz v5, :cond_1a

    .line 299
    new-instance v6, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {v6}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    .line 300
    invoke-virtual {v6, v5}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v6

    new-instance v7, Landroid/telephony/data/TrafficDescriptor;

    .line 301
    invoke-virtual {v5}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8, v3}, Landroid/telephony/data/TrafficDescriptor;-><init>(Ljava/lang/String;[B)V

    invoke-virtual {v6, v7}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v6

    .line 302
    invoke-virtual {v6, v2}, Landroid/telephony/data/DataProfile$Builder;->setPreferred(Z)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v6

    .line 303
    invoke-virtual {v6}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object v6

    .line 304
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 305
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Added "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    const/16 v6, 0x11

    .line 307
    invoke-virtual {v5, v6}, Landroid/telephony/data/ApnSetting;->canHandleType(I)Z

    move-result v6

    or-int/2addr v4, v6

    .line 308
    iget-object v6, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v6}, Lcom/android/internal/telephony/data/DataConfigManager;->isApnConfigAnomalyReportEnabled()Z

    move-result v6

    if-eqz v6, :cond_1a

    .line 309
    invoke-virtual {v5}, Landroid/telephony/data/ApnSetting;->getEditedStatus()I

    move-result v6

    if-nez v6, :cond_1a

    .line 310
    invoke-direct {p0, v5}, Lcom/android/internal/telephony/data/DataProfileManager;->checkApnSetting(Landroid/telephony/data/ApnSetting;)V

    goto :goto_1a

    .line 314
    :cond_74
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    if-nez v4, :cond_8e

    .line 317
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8e

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 318
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->isApnConfigAnomalyReportEnabled()Z

    move-result v1

    if-eqz v1, :cond_8e

    .line 319
    const-string v1, "Carrier doesn\'t support internet."

    const-string v4, "9af73e18-b523-4dc5-adab-363eb6613305"

    invoke-virtual {p0, v1, v4}, Lcom/android/internal/telephony/data/DataProfileManager;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    :cond_8e
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->appendExtraDataProfiles(Ljava/util/List;)V

    .line 330
    iget v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mSimState:I

    const/16 v4, 0xa

    if-ne v1, v4, :cond_101

    .line 332
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda15;

    invoke-direct {v4}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda15;-><init>()V

    .line 333
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 334
    invoke-interface {v1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v1

    .line 335
    invoke-virtual {v1, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/data/DataProfile;

    if-nez v1, :cond_101

    .line 337
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->isMtkImsDataSupport()Z

    move-result v1

    const/16 v4, 0x40

    const-string v5, "DEFAULT IMS"

    const-string v6, "ims"

    if-eqz v1, :cond_df

    .line 338
    new-instance v1, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {v1}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    .line 339
    invoke-virtual {p0, v5, v6, v4}, Lcom/android/internal/telephony/data/DataProfileManager;->buildMTKDefaultApnSetting(Ljava/lang/String;Ljava/lang/String;I)Landroid/telephony/data/ApnSetting;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    new-instance v4, Landroid/telephony/data/TrafficDescriptor;

    invoke-direct {v4, v6, v3}, Landroid/telephony/data/TrafficDescriptor;-><init>(Ljava/lang/String;[B)V

    .line 341
    invoke-virtual {v1, v4}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    .line 342
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object v1

    .line 338
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 343
    const-string v1, "Added default MTK IMS data profile."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    goto :goto_101

    .line 345
    :cond_df
    new-instance v1, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {v1}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    .line 346
    invoke-virtual {p0, v5, v6, v4}, Lcom/android/internal/telephony/data/DataProfileManager;->buildDefaultApnSetting(Ljava/lang/String;Ljava/lang/String;I)Landroid/telephony/data/ApnSetting;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    new-instance v4, Landroid/telephony/data/TrafficDescriptor;

    invoke-direct {v4, v6, v3}, Landroid/telephony/data/TrafficDescriptor;-><init>(Ljava/lang/String;[B)V

    .line 348
    invoke-virtual {v1, v4}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    .line 349
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object v1

    .line 345
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 350
    const-string v1, "Added default IMS data profile."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 357
    :cond_101
    :goto_101
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda16;

    invoke-direct {v4}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda16;-><init>()V

    .line 358
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 359
    invoke-interface {v1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v1

    .line 360
    invoke-virtual {v1, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/data/DataProfile;

    if-nez v1, :cond_137

    .line 362
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->getEnterpriseDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v1

    if-eqz v1, :cond_137

    .line 364
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 365
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Added enterprise profile "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 370
    :cond_137
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda17;

    invoke-direct {v4}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda17;-><init>()V

    .line 371
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 372
    invoke-interface {v1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v1

    .line 373
    invoke-virtual {v1, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/data/DataProfile;

    if-nez v1, :cond_1a3

    .line 375
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->isMtkImsDataSupport()Z

    move-result v1

    const/16 v4, 0x200

    const-string v5, "DEFAULT EIMS"

    if-eqz v1, :cond_17f

    .line 376
    new-instance v1, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {v1}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    .line 377
    const-string v6, ""

    invoke-virtual {p0, v5, v6, v4}, Lcom/android/internal/telephony/data/DataProfileManager;->buildMTKDefaultApnSetting(Ljava/lang/String;Ljava/lang/String;I)Landroid/telephony/data/ApnSetting;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    new-instance v4, Landroid/telephony/data/TrafficDescriptor;

    invoke-direct {v4, v6, v3}, Landroid/telephony/data/TrafficDescriptor;-><init>(Ljava/lang/String;[B)V

    .line 379
    invoke-virtual {v1, v4}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    .line 380
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object v1

    .line 376
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 381
    const-string v1, "Added default MTK EIMS data profile."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    goto :goto_1a3

    .line 383
    :cond_17f
    new-instance v1, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {v1}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    .line 384
    const-string v6, "sos"

    invoke-virtual {p0, v5, v6, v4}, Lcom/android/internal/telephony/data/DataProfileManager;->buildDefaultApnSetting(Ljava/lang/String;Ljava/lang/String;I)Landroid/telephony/data/ApnSetting;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    new-instance v4, Landroid/telephony/data/TrafficDescriptor;

    invoke-direct {v4, v6, v3}, Landroid/telephony/data/TrafficDescriptor;-><init>(Ljava/lang/String;[B)V

    .line 386
    invoke-virtual {v1, v4}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    .line 387
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object v1

    .line 383
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    const-string v1, "Added default EIMS data profile."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 392
    :cond_1a3
    :goto_1a3
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->dedupeDataProfiles(Ljava/util/List;)V

    .line 394
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->isApnConfigAnomalyReportEnabled()Z

    move-result v1

    if-eqz v1, :cond_1b1

    .line 395
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->checkDataProfiles(Ljava/util/List;)V

    .line 398
    :cond_1b1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Found "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " data profiles. profiles = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 401
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result v1

    const/16 v3, 0x7a9

    if-eq v3, v1, :cond_1df

    const/16 v3, 0x7e2

    if-ne v3, v1, :cond_1ec

    .line 402
    :cond_1df
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1ec

    .line 403
    const-string p1, "data profiles have not been loaded yet, ignore to notify DataProfilesChanged"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    return-void

    .line 409
    :cond_1ec
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v1, v3, :cond_201

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_211

    .line 410
    :cond_201
    const-string v1, "Data profiles changed."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 411
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 412
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move v2, v4

    .line 417
    :cond_211
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->updatePreferredDataProfile()Z

    move-result v0

    or-int/2addr v0, v2

    .line 419
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->getPreferredDataProfileSetId()I

    move-result v1

    .line 420
    iget v2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfileSetId:I

    if-eq v1, v2, :cond_235

    .line 421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Changed preferred data profile set id to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->logl(Ljava/lang/String;)V

    .line 422
    iput v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfileSetId:I

    goto :goto_236

    :cond_235
    move v4, v0

    .line 427
    :goto_236
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->finalizeDataProfiles()V

    .line 430
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->updateDataProfilesAtModem()V

    .line 431
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->updateInitialAttachDataProfileAtModem(Z)V

    if-eqz v4, :cond_24b

    .line 434
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataProfileManagerCallbacks:Ljava/util/Set;

    new-instance p1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda18;

    invoke-direct {p1}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda18;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :cond_24b
    return-void
.end method

.method protected blacklist updateDataProfilesAtModem()V
    .registers 4

    .line 689
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateDataProfilesAtModem: set "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " data profiles."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 690
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->isUseDataService()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_38

    .line 691
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mWwanDataServiceManager:Lcom/android/internal/telephony/data/DataServiceManager;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 692
    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getDataRoamingFromRegistration()Z

    move-result p0

    .line 691
    invoke-virtual {v0, v2, p0, v1}, Lcom/android/internal/telephony/data/DataServiceManager;->setDataProfile(Ljava/util/List;ZLandroid/os/Message;)V

    goto :goto_52

    .line 694
    :cond_38
    const-string v0, "updateDataProfilesAtModem: invoke RIL interface directly."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 695
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    .line 696
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Landroid/telephony/data/DataProfile;

    invoke-interface {p0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/telephony/data/DataProfile;

    .line 695
    invoke-interface {v0, p0, v1}, Lcom/android/internal/telephony/CommandsInterface;->setDataProfile([Landroid/telephony/data/DataProfile;Landroid/os/Message;)V

    :goto_52
    return-void
.end method

.method protected blacklist updateInitialAttachDataProfileAtModem(Z)V
    .registers 8

    .line 656
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;)V

    .line 657
    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 658
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    .line 660
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->getAllowedInitialAttachApnTypes()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :cond_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 661
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda3;

    invoke-direct {v5, v3}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda3;-><init>(I)V

    .line 662
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 663
    invoke-interface {v3}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v3

    .line 664
    invoke-virtual {v3, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/data/DataProfile;

    if-eqz v3, :cond_23

    :cond_4c
    if-nez p1, :cond_56

    .line 668
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mInitialAttachDataProfile:Landroid/telephony/data/DataProfile;

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a8

    .line 669
    :cond_56
    iput-object v3, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mInitialAttachDataProfile:Landroid/telephony/data/DataProfile;

    .line 670
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Initial attach data profile updated as "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mInitialAttachDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " or forceUpdateIa= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->logl(Ljava/lang/String;)V

    .line 672
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mInitialAttachDataProfile:Landroid/telephony/data/DataProfile;

    if-nez p1, :cond_82

    iget-object p1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 673
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataConfigManager;->allowClearInitialAttachDataProfile()Z

    move-result p1

    if-eqz p1, :cond_a8

    .line 674
    :cond_82
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->isUseDataService()Z

    move-result p1

    if-eqz p1, :cond_9a

    .line 675
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mWwanDataServiceManager:Lcom/android/internal/telephony/data/DataServiceManager;

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mInitialAttachDataProfile:Landroid/telephony/data/DataProfile;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 676
    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getDataRoamingFromRegistration()Z

    move-result p0

    .line 675
    invoke-virtual {p1, v0, p0, v2}, Lcom/android/internal/telephony/data/DataServiceManager;->setInitialAttachApn(Landroid/telephony/data/DataProfile;ZLandroid/os/Message;)V

    goto :goto_a8

    .line 678
    :cond_9a
    const-string p1, "updateInitialAttachDataProfileAtModem: invoke RIL interface directly."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 679
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object p1, p1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mInitialAttachDataProfile:Landroid/telephony/data/DataProfile;

    invoke-interface {p1, p0, v2}, Lcom/android/internal/telephony/CommandsInterface;->setInitialAttachApn(Landroid/telephony/data/DataProfile;Landroid/os/Message;)V

    :cond_a8
    :goto_a8
    return-void
.end method

.method protected blacklist updatePreferredDataProfile()Z
    .registers 5

    .line 601
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 602
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_42

    .line 603
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->getPreferredDataProfileFromDb()Landroid/telephony/data/DataProfile;

    move-result-object v1

    if-nez v1, :cond_1c

    .line 605
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->getPreferredDataProfileFromConfig()Landroid/telephony/data/DataProfile;

    move-result-object v1

    if-eqz v1, :cond_1e

    .line 608
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataProfileManager;->setPreferredDataProfile(Landroid/telephony/data/DataProfile;)V

    :cond_1c
    move-object v2, v1

    goto :goto_42

    .line 610
    :cond_1e
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/data/DataProfileManager;I)V

    .line 611
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 613
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    .line 614
    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/telephony/data/DataProfile;

    if-eqz v2, :cond_42

    .line 616
    const-string v0, "updatePreferredDataProfile: preferredDB is empty and no carrier default configured, setting preferred to be prev internet DP."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->log(Ljava/lang/String;)V

    .line 618
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataProfileManager;->setPreferredDataProfile(Landroid/telephony/data/DataProfile;)V

    .line 626
    :cond_42
    :goto_42
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_48
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/data/DataProfile;

    .line 627
    invoke-virtual {v1, v2}, Landroid/telephony/data/DataProfile;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v1, v3}, Landroid/telephony/data/DataProfile;->setPreferred(Z)V

    goto :goto_48

    .line 630
    :cond_5c
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7e

    .line 631
    iput-object v2, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    .line 633
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Changed preferred data profile to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataProfileManager;->logl(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_7e
    const/4 p0, 0x0

    return p0
.end method
