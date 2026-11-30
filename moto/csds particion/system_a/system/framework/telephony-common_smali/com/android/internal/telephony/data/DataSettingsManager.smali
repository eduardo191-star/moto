.class public Lcom/android/internal/telephony/data/DataSettingsManager;
.super Landroid/os/Handler;
.source "DataSettingsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;
    }
.end annotation


# static fields
.field public static final blacklist EVENT_MULTI_SIM_CONFIG_CHANGED:I = 0x1


# instance fields
.field private final blacklist ROMAING_MODE_ALL_NET:I

.field private final blacklist mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDataEnabledSettings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDataSettingsManagerCallbacks:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mEnabledMobileDataPolicy:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field public blacklist mHandler:Landroid/os/Handler;

.field private blacklist mInitialized:Z

.field private blacklist mIsDataEnabled:Z

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;

.field private final blacklist mLogTag:Ljava/lang/String;

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private final blacklist mResolver:Landroid/content/ContentResolver;

.field private final blacklist mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

.field private blacklist mSubId:I


# direct methods
.method public static synthetic blacklist $r8$lambda$7BJP4CCaqIz14lIbBM2Xq8SFxFo(ZILcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataSettingsManager;->lambda$notifyDataEnabledOverrideChanged$7(ZILcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Fn79WJcBX667TkouCEAHC07q5Zo(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;Z)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->lambda$setDataRoamingEnabledInternal$2(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$JRahrLntf21lY34T2Bi_Y7ShCIw(ZLjava/lang/String;Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataSettingsManager;->lambda$setUserDataEnabled$1(ZLjava/lang/String;Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Jmk3Z7ZPXEVUeDU6K6DWcnoAEjY(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZI)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataSettingsManager;->lambda$notifyDataEnabledOverrideChanged$6(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZI)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$c4V_xkcFpFpeCSzSDdkutbnnisg(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZLjava/lang/String;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataSettingsManager;->lambda$setUserDataEnabled$0(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$kb2w6PJhbRuqdNuYuNhXfcAnOsI(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataSettingsManager;->lambda$notifyDataEnabledChanged$4(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZILjava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$ngl0PFSCMfW75YYqA6AqgIC_Ago(Ljava/util/Map$Entry;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->lambda$dump$8(Ljava/util/Map$Entry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$pOMrdJZfGKgOTfsxULrHkxPh-Gg(ZILjava/lang/String;Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataSettingsManager;->lambda$notifyDataEnabledChanged$5(ZILjava/lang/String;Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$wdxSCdThUs3U8IecpFkVrVJQtqs(ZLcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->lambda$setDataRoamingEnabledInternal$3(ZLcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDataConfigManager(Lcom/android/internal/telephony/data/DataSettingsManager;)Lcom/android/internal/telephony/data/DataConfigManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhone(Lcom/android/internal/telephony/data/DataSettingsManager;)Lcom/android/internal/telephony/Phone;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSubId(Lcom/android/internal/telephony/data/DataSettingsManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/android/internal/telephony/data/DataSettingsManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 8
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 211
    invoke-direct {p0, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 103
    new-instance p4, Lcom/android/internal/telephony/LocalLog;

    const/16 v0, 0x80

    invoke-direct {p4, v0}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 104
    new-instance p4, Ljava/util/HashSet;

    invoke-direct {p4}, Ljava/util/HashSet;-><init>()V

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mEnabledMobileDataPolicy:Ljava/util/Set;

    .line 112
    new-instance p4, Landroid/util/ArraySet;

    invoke-direct {p4}, Landroid/util/ArraySet;-><init>()V

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataSettingsManagerCallbacks:Ljava/util/Set;

    .line 116
    new-instance p4, Landroid/util/ArrayMap;

    invoke-direct {p4}, Landroid/util/ArrayMap;-><init>()V

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    const/4 v0, 0x0

    .line 128
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mInitialized:Z

    .line 132
    new-instance v0, Lcom/android/internal/telephony/data/DataSettingsManager$1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataSettingsManager$1;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager;)V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x2

    .line 587
    iput v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->ROMAING_MODE_ALL_NET:I

    .line 212
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 213
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p3, Lcom/android/internal/telephony/flags/FeatureFlags;

    iput-object p3, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 214
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DSMGR-"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mLogTag:Ljava/lang/String;

    .line 215
    const-string p3, "DataSettingsManager created."

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    .line 216
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p3

    iput p3, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    .line 217
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    iput-object p3, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mResolver:Landroid/content/ContentResolver;

    .line 218
    invoke-virtual {p0, p5}, Lcom/android/internal/telephony/data/DataSettingsManager;->registerCallback(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    .line 219
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataConfigManager()Lcom/android/internal/telephony/data/DataConfigManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 220
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->refreshEnabledMobileDataPolicy()V

    .line 221
    new-instance p2, Lcom/android/internal/telephony/SettingsObserver;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Lcom/android/internal/telephony/SettingsObserver;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

    const/4 p1, 0x1

    .line 222
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p4, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p4, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x3

    .line 224
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p4, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mHandler:Landroid/os/Handler;

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Lcom/android/internal/telephony/PhoneConfigurationManager;->registerForMultiSimConfigChange(Landroid/os/Handler;ILjava/lang/Object;)V

    const/16 p1, 0xb

    .line 230
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private static blacklist dataEnabledChangedReasonToString(I)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_1d

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x2

    if-eq p0, v0, :cond_17

    const/4 v0, 0x3

    if-eq p0, v0, :cond_14

    const/4 v0, 0x4

    if-eq p0, v0, :cond_11

    .line 885
    const-string p0, "UNKNOWN"

    goto :goto_1f

    .line 884
    :cond_11
    const-string p0, "OVERRIDE"

    goto :goto_1f

    .line 883
    :cond_14
    const-string p0, "THERMAL"

    goto :goto_1f

    .line 882
    :cond_17
    const-string p0, "CARRIER"

    goto :goto_1f

    .line 881
    :cond_1a
    const-string p0, "POLICY"

    goto :goto_1f

    .line 880
    :cond_1d
    const-string p0, "USER"

    :goto_1f
    return-object p0
.end method

.method private blacklist hasCalling()Z
    .registers 2

    .line 299
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-static {v0}, Lcom/android/internal/telephony/TelephonyCapabilities;->minimalTelephonyCdmCheck(Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 300
    :cond_a
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.telephony.calling"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private blacklist isDataEnabledOverriddenForApn(I)Z
    .registers 8

    const/4 v0, 0x2

    .line 832
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isMobileDataPolicyEnabled(I)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_d

    if-ne p1, v0, :cond_d

    move p1, v2

    goto :goto_e

    :cond_d
    move p1, v3

    .line 836
    :goto_e
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v1

    .line 837
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v1

    if-eq v0, v1, :cond_20

    move v0, v2

    goto :goto_21

    :cond_20
    move v0, v3

    .line 839
    :goto_21
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v1

    .line 840
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v4

    .line 841
    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v4

    .line 840
    invoke-virtual {v1, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result v1

    .line 839
    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    if-eqz v1, :cond_3f

    .line 842
    invoke-interface {v1}, Lcom/android/internal/telephony/PhoneInternalInterface;->isUserDataEnabled()Z

    move-result v1

    if-eqz v1, :cond_3f

    move v1, v2

    goto :goto_40

    :cond_3f
    move v1, v3

    .line 845
    :goto_40
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/data/DataSettingsManager;->isMobileDataPolicyEnabled(I)Z

    move-result v4

    if-eqz v4, :cond_58

    if-eqz v0, :cond_56

    if-eqz v1, :cond_56

    .line 847
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 848
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v4

    sget-object v5, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-eq v4, v5, :cond_56

    move v4, v2

    goto :goto_57

    :cond_56
    move v4, v3

    :goto_57
    or-int/2addr p1, v4

    :cond_58
    const/4 v4, 0x3

    .line 852
    invoke-virtual {p0, v4}, Lcom/android/internal/telephony/data/DataSettingsManager;->isMobileDataPolicyEnabled(I)Z

    move-result p0

    if-eqz p0, :cond_66

    if-eqz v0, :cond_64

    if-eqz v1, :cond_64

    goto :goto_65

    :cond_64
    move v2, v3

    :goto_65
    or-int/2addr p1, v2

    :cond_66
    return p1
.end method

.method private blacklist isDataRoamingFromUserAction()Z
    .registers 6

    .line 656
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data_roaming_is_user_setting_key"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 657
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 658
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 661
    invoke-interface {v2, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_50

    .line 662
    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3f

    .line 663
    const-string v1, "Reusing previous roaming from user action value for backwards compatibility."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    .line 664
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_50

    .line 666
    :cond_3f
    const-string v1, "Clearing roaming from user action value for new or upgrading devices."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    .line 667
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 671
    :cond_50
    :goto_50
    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 672
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isDataRoamingFromUserAction: key="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isUserSetting="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    return v1
.end method

.method private blacklist isMotoCustomRomaingType()Z
    .registers 6

    const/4 v0, 0x0

    .line 973
    :try_start_1
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    .line 974
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    if-eqz v1, :cond_90

    .line 976
    invoke-virtual {v1, v2}, Landroid/telephony/TelephonyManager;->getSimOperator(I)Ljava/lang/String;

    move-result-object v1

    .line 977
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_90

    const/4 v2, 0x3

    .line 978
    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 979
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "feature4705 isMotoCustomRomaingType simOperator: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    .line 982
    invoke-static {}, Lcom/moto/feature/Carrier;->isEMEA()Z

    move-result p0

    const/4 v3, 0x1

    if-eqz p0, :cond_54

    const-string p0, "26006"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "21902"

    .line 983
    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "26098"

    .line 984
    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_54

    goto :goto_52

    :catch_50
    move-exception p0

    goto :goto_8d

    :cond_52
    :goto_52
    move v0, v3

    goto :goto_90

    .line 986
    :cond_54
    invoke-static {}, Lcom/moto/feature/Carrier;->isAPAC()Z

    move-result p0

    if-eqz p0, :cond_6b

    const-string p0, "404"

    .line 987
    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "405"

    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6b

    goto :goto_52

    .line 989
    :cond_6b
    const-string p0, "716"

    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "730"

    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7c

    goto :goto_52

    .line 991
    :cond_7c
    const-string p0, "53005 "

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "53099"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_8a} :catch_50

    if-eqz p0, :cond_90

    goto :goto_52

    .line 997
    :goto_8d
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_90
    :goto_90
    return v0
.end method

.method private blacklist isNationalDataRoamingEnabled()Z
    .registers 4

    .line 964
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "domestic_data_roaming"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 965
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    .line 964
    invoke-static {v0, p0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-ne v1, p0, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v1, 0x0

    :goto_2a
    return v1
.end method

.method private blacklist isProvisioningDataEnabled()Z
    .registers 6

    .line 419
    const-string v0, "ro.com.android.prov_mobiledata"

    const-string v1, "false"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 421
    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    .line 423
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mResolver:Landroid/content/ContentResolver;

    const-string v3, "device_provisioning_mobile_data"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_1a

    const/4 v2, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    .line 427
    :goto_1b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getDataEnabled during provisioning retVal="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " - ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    return v2
.end method

.method private blacklist isStandAloneOpportunistic(I)Z
    .registers 2

    .line 476
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object p0

    .line 477
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 478
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isOpportunistic()Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 479
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p0, 0x0

    :goto_1d
    return p0
.end method

.method private blacklist isUserDataEnabled()Z
    .registers 4

    .line 509
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mResolver:Landroid/content/ContentResolver;

    const-string v1, "device_provisioned"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_10

    .line 510
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isProvisioningDataEnabled()Z

    move-result p0

    return p0

    .line 514
    :cond_10
    iget v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isStandAloneOpportunistic(I)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 p0, 0x1

    return p0

    .line 516
    :cond_1a
    invoke-static {}, Landroid/internal/telephony/sysprop/TelephonyProperties;->mobile_data()Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 518
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "mobile_data"

    iget p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    invoke-static {v1, v2, p0, v0}, Lcom/android/internal/telephony/GlobalSettingsHelper;->getBoolean(Landroid/content/Context;Ljava/lang/String;IZ)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$dump$8(Ljava/util/Map$Entry;)Ljava/lang/String;
    .registers 3

    .line 950
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->dataEnabledChangedReasonToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$notifyDataEnabledChanged$4(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZILjava/lang/String;)V
    .registers 4

    .line 768
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;->onDataEnabledChanged(ZILjava/lang/String;)V

    return-void
.end method

.method private static synthetic blacklist lambda$notifyDataEnabledChanged$5(ZILjava/lang/String;Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 5

    .line 767
    new-instance v0, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda8;

    invoke-direct {v0, p3, p0, p1, p2}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda8;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZILjava/lang/String;)V

    invoke-virtual {p3, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$notifyDataEnabledOverrideChanged$6(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZI)V
    .registers 3

    .line 776
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;->onDataEnabledOverrideChanged(ZI)V

    return-void
.end method

.method private static synthetic blacklist lambda$notifyDataEnabledOverrideChanged$7(ZILcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 4

    .line 775
    new-instance v0, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda10;

    invoke-direct {v0, p2, p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZI)V

    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$setDataRoamingEnabledInternal$2(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;Z)V
    .registers 2

    .line 583
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;->onDataRoamingEnabledChanged(Z)V

    return-void
.end method

.method private static synthetic blacklist lambda$setDataRoamingEnabledInternal$3(ZLcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 3

    .line 582
    new-instance v0, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda7;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda7;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;Z)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$setUserDataEnabled$0(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZLjava/lang/String;)V
    .registers 3

    .line 498
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;->onUserDataEnabledChanged(ZLjava/lang/String;)V

    return-void
.end method

.method private static synthetic blacklist lambda$setUserDataEnabled$1(ZLjava/lang/String;Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 4

    .line 497
    new-instance v0, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda9;

    invoke-direct {v0, p2, p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;ZLjava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 905
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 913
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist logl(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 921
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    .line 922
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist metricsRecordSetMobileDataPolicy(I)V
    .registers 2

    const/4 p0, 0x3

    if-ne p1, p0, :cond_6

    .line 750
    invoke-static {}, Lcom/android/internal/telephony/metrics/DeviceTelephonyPropertiesStats;->recordAutoDataSwitchFeatureToggle()V

    :cond_6
    return-void
.end method

.method private blacklist notifyDataEnabledChanged(ZILjava/lang/String;)V
    .registers 6
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 765
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyDataEnabledChanged: enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 766
    invoke-static {p2}, Lcom/android/internal/telephony/data/DataSettingsManager;->dataEnabledChangedReasonToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", callingPackage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 765
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->logl(Ljava/lang/String;)V

    .line 767
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataSettingsManagerCallbacks:Ljava/util/Set;

    new-instance v1, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1, p2, p3}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda4;-><init>(ZILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 769
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/Phone;->notifyDataEnabled(ZI)V

    return-void
.end method

.method private blacklist notifyDataEnabledOverrideChanged(ZI)V
    .registers 5

    .line 774
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyDataEnabledOverrideChanged: enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->logl(Ljava/lang/String;)V

    .line 775
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataSettingsManagerCallbacks:Ljava/util/Set;

    new-instance v0, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1, p2}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda6;-><init>(ZI)V

    invoke-interface {p0, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private blacklist onInitialize()V
    .registers 8

    .line 308
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    new-instance v1, Lcom/android/internal/telephony/data/DataSettingsManager$2;

    new-instance v2, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager;)V

    invoke-direct {v1, p0, v2}, Lcom/android/internal/telephony/data/DataSettingsManager$2;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataConfigManager;->registerCallback(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V

    .line 316
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

    const-string v1, "device_provisioned"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/SettingsObserver;->observe(Landroid/net/Uri;I)V

    .line 318
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

    const-string v1, "device_provisioning_mobile_data"

    .line 319
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/16 v2, 0xa

    .line 318
    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/SettingsObserver;->observe(Landroid/net/Uri;I)V

    .line 321
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->hasCalling()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz v0, :cond_43

    .line 322
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    invoke-virtual {v0, p0, v2, v1}, Lcom/android/internal/telephony/CallTracker;->registerForVoiceCallStarted(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 324
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    invoke-virtual {v0, p0, v2, v1}, Lcom/android/internal/telephony/CallTracker;->registerForVoiceCallEnded(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 326
    :cond_43
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->hasCalling()Z

    move-result v0

    if-eqz v0, :cond_6b

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_6b

    .line 327
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    invoke-virtual {v0, p0, v2, v1}, Lcom/android/internal/telephony/CallTracker;->registerForVoiceCallStarted(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 329
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    invoke-virtual {v0, p0, v2, v1}, Lcom/android/internal/telephony/CallTracker;->registerForVoiceCallEnded(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 332
    :cond_6b
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyRegistryManager;

    new-instance v1, Lcom/android/internal/telephony/data/DataSettingsManager$3;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/DataSettingsManager$3;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager;)V

    new-instance v2, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager;)V

    .line 333
    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyRegistryManager;->addOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;Ljava/util/concurrent/Executor;)V

    .line 344
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_8c
    if-ge v2, v1, :cond_b0

    aget-object v3, v0, v2

    .line 345
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v4

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v5

    if-eq v4, v5, :cond_ad

    .line 346
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v4

    new-instance v5, Lcom/android/internal/telephony/data/DataSettingsManager$4;

    new-instance v6, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda5;

    invoke-direct {v6, p0}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager;)V

    invoke-direct {v5, p0, v6, v3}, Lcom/android/internal/telephony/data/DataSettingsManager$4;-><init>(Lcom/android/internal/telephony/data/DataSettingsManager;Ljava/util/concurrent/Executor;Lcom/android/internal/telephony/Phone;)V

    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/data/DataSettingsManager;->registerCallback(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    :cond_ad
    add-int/lit8 v2, v2, 0x1

    goto :goto_8c

    :cond_b0
    const/4 v0, -0x1

    .line 360
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(I)V

    return-void
.end method

.method private blacklist onSetMobileDataPolicy(IZ)V
    .registers 6

    .line 723
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->isMobileDataPolicyEnabled(I)Z

    move-result v0

    if-ne p2, v0, :cond_7

    return-void

    .line 726
    :cond_7
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->metricsRecordSetMobileDataPolicy(I)V

    if-eqz p2, :cond_16

    .line 729
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mEnabledMobileDataPolicy:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 731
    :cond_16
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mEnabledMobileDataPolicy:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 734
    :goto_1f
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mEnabledMobileDataPolicy:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/SimultaneousCallingTracker$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/internal/telephony/SimultaneousCallingTracker$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    const-string v1, ","

    .line 735
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 736
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v1

    iget v2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    invoke-virtual {v1, v2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setEnabledMobileDataPolicies(ILjava/lang/String;)V

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/android/internal/telephony/util/TelephonyUtils;->mobileDataPolicyToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " changed to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->logl(Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 740
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(I)V

    .line 741
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->notifyDataEnabledOverrideChanged(ZI)V

    return-void
.end method

.method private blacklist parsePolicyFrom(Ljava/lang/String;)I
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 814
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_4} :catch_5

    goto :goto_1a

    .line 817
    :catch_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "parsePolicyFrom: invalid mobile data policy format: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->loge(Ljava/lang/String;)V

    const/4 p0, -0x1

    :goto_1a
    return p0
.end method

.method private blacklist refreshEnabledMobileDataPolicy()V
    .registers 3

    .line 691
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    .line 692
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 695
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getEnabledMobileDataPolicies()Ljava/lang/String;

    move-result-object v0

    .line 694
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->getMobileDataPolicyEnabled(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mEnabledMobileDataPolicy:Ljava/util/Set;

    :cond_16
    return-void
.end method

.method private blacklist setCarrierDataEnabled(ZLjava/lang/String;)V
    .registers 7

    .line 542
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v0, p1, :cond_3c

    .line 543
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarrierDataEnabled changed to "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", callingPackage="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->logl(Ljava/lang/String;)V

    .line 544
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    .line 545
    invoke-direct {p0, v1, p2, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(ILjava/lang/String;Z)V

    :cond_3c
    return-void
.end method

.method private blacklist setDataRoamingEnabledInternal(Z)V
    .registers 5

    .line 578
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "data_roaming"

    iget v2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    invoke-static {v0, v1, v2, p1}, Lcom/android/internal/telephony/GlobalSettingsHelper;->setBoolean(Landroid/content/Context;Ljava/lang/String;IZ)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 581
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DataRoamingEnabled changed to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->logl(Ljava/lang/String;)V

    .line 582
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataSettingsManagerCallbacks:Ljava/util/Set;

    new-instance v0, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda2;-><init>(Z)V

    invoke-interface {p0, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :cond_2e
    return-void
.end method

.method private blacklist setDataRoamingFromUserAction()V
    .registers 4

    .line 682
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data_roaming_is_user_setting_key"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 683
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDataRoamingFromUserAction: key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    .line 684
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 685
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v1, 0x1

    .line 686
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private blacklist setPolicyDataEnabled(ZLjava/lang/String;)V
    .registers 7

    .line 528
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v0, p1, :cond_3c

    .line 529
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PolicyDataEnabled changed to "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", callingPackage="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->logl(Ljava/lang/String;)V

    .line 530
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    .line 531
    invoke-direct {p0, v1, p2, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(ILjava/lang/String;Z)V

    :cond_3c
    return-void
.end method

.method private blacklist setThermalDataEnabled(ZLjava/lang/String;)V
    .registers 7

    .line 556
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v0, p1, :cond_3c

    .line 557
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ThermalDataEnabled changed to "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", callingPackage="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->logl(Ljava/lang/String;)V

    .line 558
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    .line 559
    invoke-direct {p0, v1, p2, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(ILjava/lang/String;Z)V

    :cond_3c
    return-void
.end method

.method private blacklist setUserDataEnabled(ZLjava/lang/String;)V
    .registers 6

    .line 489
    iget v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isStandAloneOpportunistic(I)Z

    move-result v0

    if-eqz v0, :cond_b

    if-nez p1, :cond_b

    return-void

    .line 490
    :cond_b
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    const-string v2, "mobile_data"

    invoke-static {v0, v2, v1, p1}, Lcom/android/internal/telephony/GlobalSettingsHelper;->setInt(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result v0

    .line 492
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Set user data enabled to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", changed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", callingPackage="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    if-eqz v0, :cond_66

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UserDataEnabled changed to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->logl(Ljava/lang/String;)V

    .line 496
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/Phone;->notifyUserMobileDataStateChanged(Z)V

    .line 497
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataSettingsManagerCallbacks:Ljava/util/Set;

    new-instance v1, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1, p2}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda3;-><init>(ZLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    const/4 p1, 0x0

    .line 499
    invoke-direct {p0, p1, p2, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(ILjava/lang/String;Z)V

    :cond_66
    return-void
.end method

.method private blacklist updateDataEnabledAndNotify(ILjava/lang/String;Z)V
    .registers 7
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 393
    iget v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 394
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "invalid mSubId: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    return-void

    .line 397
    :cond_1f
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mIsDataEnabled:Z

    const/16 v1, 0xff

    .line 398
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabled(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mIsDataEnabled:Z

    .line 399
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mIsDataEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mIsDataEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", prevDataEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    .line 400
    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mInitialized:Z

    if-eqz v1, :cond_51

    if-nez p3, :cond_51

    iget-boolean p3, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mIsDataEnabled:Z

    if-eq v0, p3, :cond_69

    :cond_51
    if-nez v1, :cond_56

    const/4 p3, 0x1

    .line 401
    iput-boolean p3, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mInitialized:Z

    .line 402
    :cond_56
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isUserDataEnabled()Z

    move-result p3

    if-nez p3, :cond_64

    .line 404
    const-string p1, "user data enabled is false."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    .line 405
    iput-boolean p3, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mIsDataEnabled:Z

    const/4 p1, 0x0

    .line 408
    :cond_64
    iget-boolean p3, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mIsDataEnabled:Z

    invoke-direct {p0, p3, p1, p2}, Lcom/android/internal/telephony/data/DataSettingsManager;->notifyDataEnabledChanged(ZILjava/lang/String;)V

    :cond_69
    return-void
.end method


# virtual methods
.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    .line 933
    new-instance v0, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 934
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/internal/telephony/data/DataSettingsManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 935
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 936
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mIsDataEnabled="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mIsDataEnabled:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 937
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isDataEnabled(internet)="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x11

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabled(I)Z

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 938
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isDataEnabled(mms)="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabled(I)Z

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 939
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isUserDataEnabled="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isUserDataEnabled()Z

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 940
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isDataRoamingEnabled="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataRoamingEnabled()Z

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 941
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isDefaultDataRoamingEnabled="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDefaultDataRoamingEnabled()Z

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 942
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isDataRoamingFromUserAction="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataRoamingFromUserAction()Z

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 943
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "device_provisioned="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mResolver:Landroid/content/ContentResolver;

    const-string v2, "device_provisioned"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 945
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isProvisioningDataEnabled="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isProvisioningDataEnabled()Z

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 946
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data_stall_recovery_on_bad_network="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mResolver:Landroid/content/ContentResolver;

    const-string v2, "data_stall_recovery_on_bad_network"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 948
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mDataEnabledSettings="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda0;-><init>()V

    .line 949
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    const-string v2, ", "

    .line 951
    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 948
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 952
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mEnabledMobileDataPolicy="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mEnabledMobileDataPolicy:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda1;-><init>()V

    .line 953
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    const-string v2, ","

    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 952
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 954
    const-string p2, "Local logs:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 955
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 956
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1, v0, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 957
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 958
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    return-void
.end method

.method public blacklist getMobileDataPolicyEnabled(Ljava/lang/String;)Ljava/util/Set;
    .registers 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 788
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 789
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, "\\s*,\\s*"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 790
    array-length v1, p1

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_2c

    aget-object v3, p1, v2

    .line 791
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_29

    .line 792
    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/DataSettingsManager;->parsePolicyFrom(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_29

    .line 794
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_2c
    return-object v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6

    .line 235
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_b6

    .line 294
    :pswitch_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown msg.what: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->loge(Ljava/lang/String;)V

    goto/16 :goto_b4

    .line 290
    :pswitch_1f
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->onInitialize()V

    goto/16 :goto_b4

    :pswitch_24
    const/4 p1, -0x1

    .line 286
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(I)V

    goto/16 :goto_b4

    .line 279
    :pswitch_2a
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 280
    iget p1, p1, Landroid/os/Message;->arg2:I

    if-ne p1, v2, :cond_31

    move v1, v2

    .line 281
    :cond_31
    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->onSetMobileDataPolicy(IZ)V

    goto/16 :goto_b4

    .line 273
    :pswitch_36
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 274
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->setDataRoamingEnabledInternal(Z)V

    .line 275
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->setDataRoamingFromUserAction()V

    goto/16 :goto_b4

    .line 250
    :pswitch_46
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 251
    iget v3, p1, Landroid/os/Message;->arg2:I

    if-ne v3, v2, :cond_4f

    move v1, v2

    .line 252
    :cond_4f
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-eqz v3, :cond_82

    if-eq v3, v2, :cond_7e

    const/4 v2, 0x2

    if-eq v3, v2, :cond_7a

    const/4 v2, 0x3

    if-eq v3, v2, :cond_76

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot set data enabled for reason: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 267
    invoke-static {p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->dataEnabledChangedReasonToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 266
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    goto :goto_b4

    .line 263
    :cond_76
    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->setThermalDataEnabled(ZLjava/lang/String;)V

    goto :goto_b4

    .line 257
    :cond_7a
    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->setCarrierDataEnabled(ZLjava/lang/String;)V

    goto :goto_b4

    .line 260
    :cond_7e
    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->setPolicyDataEnabled(ZLjava/lang/String;)V

    goto :goto_b4

    .line 254
    :cond_82
    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->setUserDataEnabled(ZLjava/lang/String;)V

    goto :goto_b4

    .line 241
    :pswitch_86
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    .line 242
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->refreshEnabledMobileDataPolicy()V

    .line 243
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 244
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object p1

    iget v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    .line 245
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    .line 243
    invoke-direct {p0, v1, p1, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(ILjava/lang/String;Z)V

    .line 246
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isUserDataEnabled()Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/Phone;->notifyUserMobileDataStateChanged(Z)V

    goto :goto_b4

    :pswitch_b0
    const/4 p1, 0x4

    .line 237
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(I)V

    :goto_b4
    return-void

    nop

    :pswitch_data_b6
    .packed-switch 0x2
        :pswitch_b0
        :pswitch_7
        :pswitch_86
        :pswitch_46
        :pswitch_36
        :pswitch_2a
        :pswitch_7
        :pswitch_24
        :pswitch_24
        :pswitch_1f
    .end packed-switch
.end method

.method public blacklist isDataEnabled()Z
    .registers 1

    .line 439
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mIsDataEnabled:Z

    return p0
.end method

.method public blacklist isDataEnabled(I)Z
    .registers 5

    .line 460
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mResolver:Landroid/content/ContentResolver;

    const-string v1, "device_provisioned"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_10

    .line 461
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isProvisioningDataEnabled()Z

    move-result p0

    return p0

    .line 463
    :cond_10
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isUserDataEnabled()Z

    move-result v0

    .line 465
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabledOverriddenForApn(I)Z

    move-result p1

    if-nez v0, :cond_1c

    if-eqz p1, :cond_56

    .line 468
    :cond_1c
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    const/4 v0, 0x1

    .line 469
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_56

    iget-object p1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    const/4 v1, 0x2

    .line 470
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_56

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    const/4 p1, 0x3

    .line 471
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_56

    move v2, v0

    :cond_56
    return v2
.end method

.method public blacklist isDataEnabledForReason(I)Z
    .registers 2

    if-nez p1, :cond_7

    .line 381
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isUserDataEnabled()Z

    move-result p0

    return p0

    .line 383
    :cond_7
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public blacklist isDataInitialized()Z
    .registers 1

    .line 451
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mInitialized:Z

    return p0
.end method

.method public blacklist isDataRoamingEnabled()Z
    .registers 7

    .line 595
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mSubId:I

    .line 596
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDefaultDataRoamingEnabled()Z

    move-result v2

    .line 595
    const-string v3, "data_roaming"

    invoke-static {v0, v3, v1, v2}, Lcom/android/internal/telephony/GlobalSettingsHelper;->getBoolean(Landroid/content/Context;Ljava/lang/String;IZ)Z

    move-result v0

    .line 597
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isMotoCustomRomaingType()Z

    move-result v1

    if-eqz v1, :cond_77

    .line 599
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "domestic_data_roaming"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 600
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 599
    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x2

    if-ne v2, v1, :cond_42

    return v3

    .line 605
    :cond_42
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isNationalDataRoamingEnabled()Z

    move-result v1

    .line 606
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v3}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getDataRoamingType()I

    move-result v3

    .line 608
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isDataRoamingEnabled() feature4705 getDataRoamingEnabled dataRoamingType: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", isDataRoamingEnabled: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", isNationalDataRoamingEnabled: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    if-ne v2, v3, :cond_77

    return v1

    :cond_77
    return v0
.end method

.method public blacklist isDefaultDataRoamingEnabled()Z
    .registers 6

    .line 628
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isMotoCustomRomaingType()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_f

    .line 629
    const-string v0, "default roaming is domestic roaming"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->log(Ljava/lang/String;)V

    move v0, v1

    goto :goto_10

    :cond_f
    move v0, v2

    .line 632
    :goto_10
    const-string v3, "ro.com.android.dataroaming"

    const-string v4, "false"

    invoke-static {v3, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "true"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_34

    if-nez v0, :cond_34

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 634
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataConfigManager()Lcom/android/internal/telephony/data/DataConfigManager;

    move-result-object p0

    .line 635
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isDataRoamingEnabledByDefault()Z

    move-result p0

    if-eqz p0, :cond_33

    goto :goto_34

    :cond_33
    move v1, v2

    :cond_34
    :goto_34
    return v1
.end method

.method public blacklist isMobileDataPolicyEnabled(I)Z
    .registers 2

    .line 703
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mEnabledMobileDataPolicy:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public blacklist isRecoveryOnBadNetworkEnabled()Z
    .registers 3

    .line 759
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mResolver:Landroid/content/ContentResolver;

    const-string v0, "data_stall_recovery_on_bad_network"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-ne p0, v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    return v1
.end method

.method public blacklist registerCallback(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 865
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataSettingsManagerCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public blacklist setDataEnabled(IZLjava/lang/String;)V
    .registers 5

    const/4 v0, 0x5

    .line 371
    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 372
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public blacklist setDataRoamingEnabled(Z)V
    .registers 3

    .line 569
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public blacklist setDefaultDataRoamingEnabled()V
    .registers 2

    .line 644
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataRoamingFromUserAction()Z

    move-result v0

    if-nez v0, :cond_d

    .line 645
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDefaultDataRoamingEnabled()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataSettingsManager;->setDataRoamingEnabledInternal(Z)V

    :cond_d
    return-void
.end method

.method public blacklist setMobileDataPolicy(IZ)V
    .registers 4

    const/4 v0, 0x7

    .line 712
    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    .line 713
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 891
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[isUserDataEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isUserDataEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isProvisioningDataEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 892
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isProvisioningDataEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsDataEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mIsDataEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mDataEnabledSettings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataEnabledSettings:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mEnabledMobileDataPolicy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mEnabledMobileDataPolicy:Ljava/util/Set;

    .line 895
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataSettingsManager$$ExternalSyntheticLambda1;-><init>()V

    .line 896
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v1, ","

    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist unregisterCallback(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 874
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mDataSettingsManagerCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public blacklist updateDataEnabledAndNotify(I)V
    .registers 4

    .line 388
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataSettingsManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(ILjava/lang/String;Z)V

    return-void
.end method
