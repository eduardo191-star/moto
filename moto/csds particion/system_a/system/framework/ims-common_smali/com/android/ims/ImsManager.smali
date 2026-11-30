.class public Lcom/android/ims/ImsManager;
.super Ljava/lang/Object;
.source "ImsManager.java"

# interfaces
.implements Lcom/android/ims/FeatureUpdates;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/ims/ImsManager$InstanceManager;,
        Lcom/android/ims/ImsManager$ImsStatsCallback;,
        Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;,
        Lcom/android/ims/ImsManager$SubscriptionManagerProxy;,
        Lcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;,
        Lcom/android/ims/ImsManager$DefaultSettingsProxy;,
        Lcom/android/ims/ImsManager$SettingsProxy;,
        Lcom/android/ims/ImsManager$LazyExecutor;
    }
.end annotation


# static fields
.field public static final blacklist ACTION_IMS_INCOMING_CALL:Ljava/lang/String; = "com.android.ims.IMS_INCOMING_CALL"

.field public static final blacklist ACTION_IMS_REGISTRATION_ERROR:Ljava/lang/String; = "android.telephony.ims.action.WFC_IMS_REGISTRATION_ERROR"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final blacklist ACTION_IMS_SERVICE_DOWN:Ljava/lang/String; = "com.android.ims.IMS_SERVICE_DOWN"

.field public static final blacklist ACTION_IMS_SERVICE_UP:Ljava/lang/String; = "com.android.ims.IMS_SERVICE_UP"

.field private static final blacklist DBG:Z = true

.field private static final blacklist DIALER_RTT_CONFIGURATION:Ljava/lang/String; = "dialer_rtt_configuration"

.field public static final blacklist EXTRA_CALL_ID:Ljava/lang/String; = "android:imsCallID"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final blacklist EXTRA_IS_UNKNOWN_CALL:Ljava/lang/String; = "android:isUnknown"

.field public static final blacklist EXTRA_PHONE_ID:Ljava/lang/String; = "android:phone_id"

.field public static final blacklist EXTRA_SERVICE_ID:Ljava/lang/String; = "android:imsServiceId"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final blacklist EXTRA_USSD:Ljava/lang/String; = "android:ussd"

.field public static final blacklist FALSE:Ljava/lang/String; = "false"

.field private static final blacklist IMS_MANAGER_INSTANCES:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/ims/ImsManager$InstanceManager;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist IMS_STATS_CALLBACKS:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/ims/ImsManager$ImsStatsCallback;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist INCOMING_CALL_RESULT_CODE:I = 0x65

.field private static final blacklist LOCAL_IMS_CONFIG_KEYS:[I

.field public static final blacklist PROPERTY_DBG_ALLOW_IMS_OFF_OVERRIDE:Ljava/lang/String; = "persist.dbg.allow_ims_off"

.field public static final blacklist PROPERTY_DBG_ALLOW_IMS_OFF_OVERRIDE_DEFAULT:I = 0x0

.field public static final blacklist PROPERTY_DBG_VOLTE_AVAIL_OVERRIDE:Ljava/lang/String; = "persist.dbg.volte_avail_ovr"

.field public static final blacklist PROPERTY_DBG_VOLTE_AVAIL_OVERRIDE_DEFAULT:I = 0x0

.field public static final blacklist PROPERTY_DBG_VT_AVAIL_OVERRIDE:Ljava/lang/String; = "persist.dbg.vt_avail_ovr"

.field public static final blacklist PROPERTY_DBG_VT_AVAIL_OVERRIDE_DEFAULT:I = 0x0

.field public static final blacklist PROPERTY_DBG_WFC_AVAIL_OVERRIDE:Ljava/lang/String; = "persist.dbg.wfc_avail_ovr"

.field public static final blacklist PROPERTY_DBG_WFC_AVAIL_OVERRIDE_DEFAULT:I = 0x0

.field private static final blacklist RESPONSE_WAIT_TIME_MS:I = 0xbb8

.field private static final blacklist SUBINFO_PROPERTY_FALSE:I = 0x0

.field protected static final blacklist SUB_PROPERTY_NOT_INITIALIZED:I = -0x1

.field protected static final blacklist SYSTEM_PROPERTY_NOT_SET:I = -0x1

.field private static final blacklist TAG:Ljava/lang/String; = "ImsManager"

.field public static final blacklist TRUE:Ljava/lang/String; = "true"

.field private static final blacklist VT_DEFAULT_OFF_CARRIERS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mBinderCache:Landroid/telephony/BinderCacheManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/telephony/BinderCacheManager<",
            "Lcom/android/internal/telephony/ITelephony;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist mConfigManager:Landroid/telephony/CarrierConfigManager;

.field private blacklist mConfigUpdated:Z

.field protected blacklist mContext:Landroid/content/Context;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field protected blacklist mImsConfigListener:Lcom/android/ims/ImsConfigListener;

.field protected blacklist mLogTagPostfix:Ljava/lang/String;

.field protected blacklist mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/android/ims/MmTelFeatureConnection;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mMmTelFeatureConnectionFactory:Lcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;

.field protected blacklist mPhoneId:I

.field private final blacklist mSettingsProxy:Lcom/android/ims/ImsManager$SettingsProxy;

.field protected final blacklist mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

.field private blacklist mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method public static synthetic blacklist $r8$lambda$573FYspCxHwkdwJI7GJeCryZsR0(Lcom/android/ims/ImsManager;ZI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/ims/ImsManager;->lambda$setRttConfig$6(ZI)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$78RgO2witzbvwAieaFkKWqvlQ4w()Lcom/android/internal/telephony/ITelephony;
    .registers 1

    invoke-static {}, Lcom/android/ims/ImsManager;->getITelephonyInterface()Lcom/android/internal/telephony/ITelephony;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic blacklist $r8$lambda$7Ha_oiEH6bNb9qXwJso80y9WJBQ(Lcom/android/ims/ImsManager;Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->lambda$isImsNeeded$4(Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$BrkUe0sFUInWqOl9Et1HgjjpPwI(Lcom/android/ims/ImsManager;IILjava/util/function/Consumer;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/android/ims/ImsManager;->lambda$isSupported$0(IILjava/util/function/Consumer;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$IYjjJ4Kz2uZgZ6EnuuVVFGuL8wQ(Lcom/android/ims/ImsManager;Ljava/util/function/Consumer;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->lambda$getRegistrationTech$5(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$LZtl88_qRPTyxiv1Jng3PgzjSSM(Lcom/android/ims/ImsManager;Ljava/util/function/Consumer;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->lambda$getImsServiceState$7(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$NGhQIq7Ojn5-lLypbeVuxgJAou8(Landroid/content/Context;I)Lcom/android/ims/ImsManager;
    .registers 2

    invoke-static {p0, p1}, Lcom/android/ims/ImsManager;->newInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$Yl6-_mqV0cPO1QmyfhBhebejOzA(Lcom/android/ims/ImsManager;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->lambda$setWfcRoamingSettingInternal$3(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$mlH5IIQgbvcwDC4PnlHsI-OYVLY(Lcom/android/ims/ImsManager;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->lambda$setWfcModeInternal$2(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/android/ims/ImsManager;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlogi(Lcom/android/ims/ImsManager;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 230
    const/16 v0, 0x44

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/android/ims/ImsManager;->LOCAL_IMS_CONFIG_KEYS:[I

    .line 472
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    sput-object v0, Lcom/android/ims/ImsManager;->IMS_MANAGER_INSTANCES:Landroid/util/SparseArray;

    .line 474
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    sput-object v0, Lcom/android/ims/ImsManager;->IMS_STATS_CALLBACKS:Landroid/util/SparseArray;

    .line 3908
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, "73010"

    const-string v2, "73026"

    const-string v3, "73001"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/android/ims/ImsManager;->VT_DEFAULT_OFF_CARRIERS:Ljava/util/ArrayList;

    return-void
.end method

.method protected constructor blacklist <init>(Landroid/content/Context;I)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 2207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 446
    new-instance v0, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda4;-><init>()V

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelFeatureConnectionFactory:Lcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;

    .line 461
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    .line 464
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/ims/ImsManager;->mConfigUpdated:Z

    .line 479
    const-string v0, ""

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mLogTagPostfix:Ljava/lang/String;

    .line 2208
    iput-object p1, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    .line 2209
    iput p2, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    .line 2210
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 2211
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p1}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 2212
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSettingsProxy;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/ims/ImsManager$DefaultSettingsProxy;-><init>(Lcom/android/ims/ImsManager$DefaultSettingsProxy-IA;)V

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mSettingsProxy:Lcom/android/ims/ImsManager$SettingsProxy;

    .line 2213
    const-string v0, "carrier_config"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 2215
    new-instance v0, Lcom/android/ims/ImsManager$LazyExecutor;

    invoke-direct {v0, v1}, Lcom/android/ims/ImsManager$LazyExecutor;-><init>(Lcom/android/ims/ImsManager$LazyExecutor-IA;)V

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mExecutor:Ljava/util/concurrent/Executor;

    .line 2216
    new-instance v0, Landroid/telephony/BinderCacheManager;

    new-instance v2, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda6;-><init>()V

    invoke-direct {v0, v2}, Landroid/telephony/BinderCacheManager;-><init>(Landroid/telephony/BinderCacheManager$BinderInterfaceFactory;)V

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mBinderCache:Landroid/telephony/BinderCacheManager;

    .line 2219
    const/4 v0, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/android/ims/ImsManager;->associate(Lcom/android/ims/ImsFeatureContainer;I)V

    .line 2220
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;ILcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;Lcom/android/ims/ImsManager$SubscriptionManagerProxy;Lcom/android/ims/ImsManager$SettingsProxy;Landroid/telephony/BinderCacheManager;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I
    .param p3, "factory"    # Lcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;
    .param p4, "subManagerProxy"    # Lcom/android/ims/ImsManager$SubscriptionManagerProxy;
    .param p5, "settingsProxy"    # Lcom/android/ims/ImsManager$SettingsProxy;
    .param p6, "binderCacheManager"    # Landroid/telephony/BinderCacheManager;

    .line 2228
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 446
    new-instance v0, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda4;-><init>()V

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelFeatureConnectionFactory:Lcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;

    .line 461
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    .line 464
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/ims/ImsManager;->mConfigUpdated:Z

    .line 479
    const-string v0, ""

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mLogTagPostfix:Ljava/lang/String;

    .line 2229
    iput-object p1, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    .line 2230
    iput p2, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    .line 2231
    iput-object p3, p0, Lcom/android/ims/ImsManager;->mMmTelFeatureConnectionFactory:Lcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;

    .line 2232
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 2233
    iput-object p4, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 2234
    iput-object p5, p0, Lcom/android/ims/ImsManager;->mSettingsProxy:Lcom/android/ims/ImsManager$SettingsProxy;

    .line 2235
    const-string v0, "carrier_config"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 2238
    new-instance v0, Lcom/android/ims/ImsEcbmStateListener$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/ims/ImsEcbmStateListener$$ExternalSyntheticLambda0;-><init>()V

    iput-object v0, p0, Lcom/android/ims/ImsManager;->mExecutor:Ljava/util/concurrent/Executor;

    .line 2239
    iput-object p6, p0, Lcom/android/ims/ImsManager;->mBinderCache:Landroid/telephony/BinderCacheManager;

    .line 2241
    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/android/ims/ImsManager;->associate(Lcom/android/ims/ImsFeatureContainer;I)V

    .line 2242
    return-void
.end method

.method protected static blacklist booleanToPropertyString(Z)Ljava/lang/String;
    .registers 2
    .param p0, "bool"    # Z

    .line 3649
    if-eqz p0, :cond_5

    const-string v0, "1"

    goto :goto_7

    :cond_5
    const-string v0, "0"

    :goto_7
    return-object v0
.end method

.method public static blacklist factoryReset(Landroid/content/Context;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 3501
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 3502
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 3503
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_12

    .line 3504
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->factoryReset()V

    .line 3506
    :cond_12
    const-string v2, "ImsManager"

    const-string v3, "factoryReset: ImsManager null."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3507
    return-void
.end method

.method public static blacklist getConnector(Landroid/content/Context;ILjava/lang/String;Lcom/android/ims/FeatureConnector$Listener;Ljava/util/concurrent/Executor;)Lcom/android/ims/FeatureConnector;
    .registers 15
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I
    .param p2, "logPrefix"    # Ljava/lang/String;
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/lang/String;",
            "Lcom/android/ims/FeatureConnector$Listener<",
            "Lcom/android/ims/ImsManager;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            ")",
            "Lcom/android/ims/FeatureConnector<",
            "Lcom/android/ims/ImsManager;",
            ">;"
        }
    .end annotation

    .line 553
    .local p3, "listener":Lcom/android/ims/FeatureConnector$Listener;, "Lcom/android/ims/FeatureConnector$Listener<Lcom/android/ims/ImsManager;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 554
    .local v0, "readyFilter":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 558
    new-instance v9, Lcom/android/ims/FeatureConnector;

    new-instance v4, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda2;-><init>()V

    move-object v1, v9

    move-object v2, p0

    move v3, p1

    move-object v5, p2

    move-object v6, v0

    move-object v7, p3

    move-object v8, p4

    invoke-direct/range {v1 .. v8}, Lcom/android/ims/FeatureConnector;-><init>(Landroid/content/Context;ILcom/android/ims/FeatureConnector$ManagerFactory;Ljava/lang/String;Ljava/util/List;Lcom/android/ims/FeatureConnector$Listener;Ljava/util/concurrent/Executor;)V

    return-object v9
.end method

.method private blacklist getITelephony()Lcom/android/internal/telephony/ITelephony;
    .registers 2

    .line 3294
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mBinderCache:Landroid/telephony/BinderCacheManager;

    invoke-virtual {v0}, Landroid/telephony/BinderCacheManager;->getBinder()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/ITelephony;

    return-object v0
.end method

.method private static blacklist getITelephonyInterface()Lcom/android/internal/telephony/ITelephony;
    .registers 1

    .line 3300
    invoke-static {}, Landroid/telephony/TelephonyFrameworkInitializer;->getTelephonyServiceManager()Landroid/os/TelephonyServiceManager;

    move-result-object v0

    .line 3301
    invoke-virtual {v0}, Landroid/os/TelephonyServiceManager;->getTelephonyServiceRegisterer()Landroid/os/TelephonyServiceManager$ServiceRegisterer;

    move-result-object v0

    .line 3302
    invoke-virtual {v0}, Landroid/os/TelephonyServiceManager$ServiceRegisterer;->get()Landroid/os/IBinder;

    move-result-object v0

    .line 3298
    invoke-static {v0}, Lcom/android/internal/telephony/ITelephony$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/telephony/ITelephony;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getImsProvisionedBoolNoException(II)Z
    .registers 9
    .param p1, "capability"    # I
    .param p2, "tech"    # I

    .line 1731
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 1732
    .local v0, "subId":I
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_e

    .line 1733
    const-string v1, "getImsProvisionedBoolNoException subId is invalid"

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 1734
    return v2

    .line 1737
    :cond_e
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->getITelephony()Lcom/android/internal/telephony/ITelephony;

    move-result-object v1

    .line 1738
    .local v1, "iTelephony":Lcom/android/internal/telephony/ITelephony;
    if-nez v1, :cond_1a

    .line 1739
    const-string v3, "getImsProvisionedBoolNoException ITelephony interface is invalid"

    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 1740
    return v2

    .line 1744
    :cond_1a
    :try_start_1a
    invoke-interface {v1, v0, p1, p2}, Lcom/android/internal/telephony/ITelephony;->getImsProvisioningStatusForCapability(III)Z

    move-result v2
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1e} :catch_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a .. :try_end_1e} :catch_1f

    return v2

    .line 1745
    :catch_1f
    move-exception v3

    .line 1746
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getImsProvisionedBoolNoException: operation failed for capability="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". Exception:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1747
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". Returning false."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1746
    invoke-direct {p0, v4}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 1748
    return v2
.end method

.method public static greylist getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 498
    sget-object v0, Lcom/android/ims/ImsManager;->IMS_MANAGER_INSTANCES:Landroid/util/SparseArray;

    monitor-enter v0

    .line 499
    :try_start_3
    sget-object v1, Lcom/android/ims/ImsManager;->IMS_MANAGER_INSTANCES:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/ims/ImsManager$InstanceManager;

    .line 500
    .local v1, "instanceManager":Lcom/android/ims/ImsManager$InstanceManager;
    if-nez v1, :cond_94

    .line 503
    const/4 v2, 0x0

    .line 504
    .local v2, "m":Lcom/android/ims/ImsManager;
    const-string v3, "ro.vendor.mtk_telephony_add_on_policy"

    const-string v4, "0"

    invoke-static {v3, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_9d

    if-eqz v3, :cond_7c

    .line 507
    const/4 v3, 0x2

    :try_start_1f
    new-array v3, v3, [Ljava/lang/Class;

    .line 508
    .local v3, "cParam":[Ljava/lang/Class;
    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 509
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    .line 510
    invoke-static {}, Lcom/android/ims/ImsManager;->getMtkImsManager()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 512
    .local v4, "clazzConstructfunc":Ljava/lang/reflect/Constructor;
    const-string v6, "ImsManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "constructor function = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 514
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {p0, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/ims/ImsManager;
    :try_end_5c
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1f .. :try_end_5c} :catch_6d
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_5c} :catch_5e
    .catchall {:try_start_1f .. :try_end_5c} :catchall_9d

    move-object v2, v5

    goto :goto_7b

    .line 518
    .end local v3    # "cParam":[Ljava/lang/Class;
    .end local v4    # "clazzConstructfunc":Ljava/lang/reflect/Constructor;
    :catch_5e
    move-exception v3

    .line 519
    .local v3, "e":Ljava/lang/Exception;
    :try_start_5f
    const-string v4, "ImsManager"

    const-string v5, "Exception at init MtkImsManager! Use AOSP for instead!"

    invoke-static {v4, v5}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    new-instance v4, Lcom/android/ims/ImsManager;

    invoke-direct {v4, p0, p1}, Lcom/android/ims/ImsManager;-><init>(Landroid/content/Context;I)V

    move-object v2, v4

    .end local v3    # "e":Ljava/lang/Exception;
    goto :goto_7b

    .line 515
    :catch_6d
    move-exception v3

    .line 516
    .local v3, "nsme":Ljava/lang/NoSuchMethodException;
    const-string v4, "ImsManager"

    const-string v5, "MtkImsManager Constructor not found! Use AOSP instead!"

    invoke-static {v4, v5}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    new-instance v4, Lcom/android/ims/ImsManager;

    invoke-direct {v4, p0, p1}, Lcom/android/ims/ImsManager;-><init>(Landroid/content/Context;I)V

    move-object v2, v4

    .line 521
    .end local v3    # "nsme":Ljava/lang/NoSuchMethodException;
    :goto_7b
    goto :goto_89

    .line 523
    :cond_7c
    const-string v3, "ImsManager"

    const-string v4, "New an AOSP\'s ImsManager instance"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    new-instance v3, Lcom/android/ims/ImsManager;

    invoke-direct {v3, p0, p1}, Lcom/android/ims/ImsManager;-><init>(Landroid/content/Context;I)V

    move-object v2, v3

    .line 527
    :goto_89
    new-instance v3, Lcom/android/ims/ImsManager$InstanceManager;

    invoke-direct {v3, v2}, Lcom/android/ims/ImsManager$InstanceManager;-><init>(Lcom/android/ims/ImsManager;)V

    move-object v1, v3

    .line 528
    sget-object v3, Lcom/android/ims/ImsManager;->IMS_MANAGER_INSTANCES:Landroid/util/SparseArray;

    invoke-virtual {v3, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 530
    .end local v2    # "m":Lcom/android/ims/ImsManager;
    :cond_94
    monitor-exit v0
    :try_end_95
    .catchall {:try_start_5f .. :try_end_95} :catchall_9d

    .line 532
    invoke-virtual {v1}, Lcom/android/ims/ImsManager$InstanceManager;->reconnect()V

    .line 533
    invoke-virtual {v1}, Lcom/android/ims/ImsManager$InstanceManager;->getInstance()Lcom/android/ims/ImsManager;

    move-result-object v0

    return-object v0

    .line 530
    .end local v1    # "instanceManager":Lcom/android/ims/ImsManager$InstanceManager;
    :catchall_9d
    move-exception v1

    :try_start_9e
    monitor-exit v0
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_9d

    throw v1
.end method

.method private blacklist getLocalImsConfigKeyString(I)Ljava/lang/String;
    .registers 5
    .param p1, "key"    # I

    .line 3710
    const-string v0, ""

    .line 3712
    .local v0, "result":Ljava/lang/String;
    packed-switch p1, :pswitch_data_30

    goto :goto_e

    .line 3714
    :pswitch_6
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVoImsOptInEnabled()Z

    move-result v1

    invoke-static {v1}, Lcom/android/ims/ImsManager;->booleanToPropertyString(Z)Ljava/lang/String;

    move-result-object v0

    .line 3718
    :goto_e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLocalImsConfigKeyString() for key:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 3719
    return-object v0

    nop

    :pswitch_data_30
    .packed-switch 0x44
        :pswitch_6
    .end packed-switch
.end method

.method private static blacklist getMtkImsManager()Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 3926
    :try_start_0
    const-string v0, "com.mediatek.ims.internal.MtkImsManager"

    .line 3927
    .local v0, "className":Ljava/lang/String;
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    .line 3928
    .local v1, "mtkImsManagerClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    return-object v1

    .line 3929
    .end local v0    # "className":Ljava/lang/String;
    .end local v1    # "mtkImsManagerClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_7
    move-exception v0

    .line 3930
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "ImsManager"

    const-string v2, "MtkImsManager not found!"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3932
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist getRcsProvisionedBoolNoException(II)Z
    .registers 9
    .param p1, "capability"    # I
    .param p2, "tech"    # I

    .line 1757
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 1758
    .local v0, "subId":I
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_e

    .line 1759
    const-string v1, "getRcsProvisionedBoolNoException subId is invalid"

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 1760
    return v2

    .line 1763
    :cond_e
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->getITelephony()Lcom/android/internal/telephony/ITelephony;

    move-result-object v1

    .line 1764
    .local v1, "iTelephony":Lcom/android/internal/telephony/ITelephony;
    if-nez v1, :cond_1a

    .line 1765
    const-string v3, "getRcsProvisionedBoolNoException ITelephony interface is invalid"

    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 1766
    return v2

    .line 1770
    :cond_1a
    :try_start_1a
    invoke-interface {v1, v0, p1, p2}, Lcom/android/internal/telephony/ITelephony;->getRcsProvisioningStatusForCapability(III)Z

    move-result v2
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1e} :catch_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a .. :try_end_1e} :catch_1f

    return v2

    .line 1771
    :catch_1f
    move-exception v3

    .line 1772
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getRcsProvisionedBoolNoException: operation failed for capability="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". Exception:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1773
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". Returning false."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1772
    invoke-direct {p0, v4}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 1774
    return v2
.end method

.method private blacklist getSettingFromSubscriptionManager(Ljava/lang/String;Ljava/lang/String;)I
    .registers 6
    .param p1, "subSetting"    # Ljava/lang/String;
    .param p2, "defaultConfigKey"    # Ljava/lang/String;

    .line 1483
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v1

    const/4 v2, -0x1

    invoke-interface {v0, v1, p1, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v0

    .line 1487
    .local v0, "result":I
    if-ne v0, v2, :cond_11

    .line 1488
    invoke-virtual {p0, p2}, Lcom/android/ims/ImsManager;->getIntCarrierConfig(Ljava/lang/String;)I

    move-result v0

    .line 1490
    :cond_11
    return v0
.end method

.method private static blacklist getStatsCallback(I)Lcom/android/ims/ImsManager$ImsStatsCallback;
    .registers 3
    .param p0, "phoneId"    # I

    .line 587
    sget-object v0, Lcom/android/ims/ImsManager;->IMS_STATS_CALLBACKS:Landroid/util/SparseArray;

    monitor-enter v0

    .line 588
    :try_start_3
    sget-object v1, Lcom/android/ims/ImsManager;->IMS_STATS_CALLBACKS:Landroid/util/SparseArray;

    invoke-virtual {v1, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/ims/ImsManager$ImsStatsCallback;

    monitor-exit v0

    return-object v1

    .line 589
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw v1
.end method

.method public static blacklist getWfcMode(Landroid/content/Context;)I
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 1379
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1380
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1381
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 1382
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->getWfcMode()I

    move-result v2

    return v2

    .line 1384
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "getWfcMode: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1385
    const/4 v2, 0x0

    return v2
.end method

.method public static blacklist getWfcMode(Landroid/content/Context;Z)I
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "roaming"    # Z

    .line 1426
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1427
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1428
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 1429
    invoke-virtual {v1, p1}, Lcom/android/ims/ImsManager;->getWfcMode(Z)I

    move-result v2

    return v2

    .line 1431
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "getWfcMode: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1432
    const/4 v2, 0x0

    return v2
.end method

.method private blacklist isActiveSubscriptionPresent()Z
    .registers 2

    .line 3857
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    invoke-interface {v0}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getActiveSubscriptionIdList()[I

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method private blacklist isEabProvisioned()Z
    .registers 3

    .line 3579
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/ims/ImsManager;->getRcsProvisionedBoolNoException(II)Z

    move-result v0

    return v0
.end method

.method public static greylist-max-r isEnhanced4gLteModeSettingEnabledByUser(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 600
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 601
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 602
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 603
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUser()Z

    move-result v2

    return v2

    .line 605
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isEnhanced4gLteModeSettingEnabledByUser: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 607
    const/4 v2, 0x0

    return v2
.end method

.method private blacklist isImsNeeded(Landroid/telephony/ims/feature/CapabilityChangeRequest;)Z
    .registers 4
    .param p1, "r"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;

    .line 1847
    invoke-virtual {p1}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->getCapabilitiesToEnable()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/ims/ImsManager;)V

    .line 1848
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    .line 1847
    return v0
.end method

.method private blacklist isImsNeededForCapability(I)Z
    .registers 7
    .param p1, "capability"    # I

    .line 1855
    invoke-static {}, Lcom/android/server/telecom/flags/Flags;->businessCallComposer()Z

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x10

    const/4 v3, 0x0

    const/4 v4, 0x4

    if-eqz v0, :cond_16

    .line 1857
    if-eq p1, v4, :cond_14

    if-eq p1, v2, :cond_14

    const/16 v0, 0x20

    if-eq p1, v0, :cond_14

    goto :goto_15

    :cond_14
    move v1, v3

    :goto_15
    return v1

    .line 1866
    :cond_16
    if-eq p1, v4, :cond_1b

    if-eq p1, v2, :cond_1b

    goto :goto_1c

    :cond_1b
    move v1, v3

    :goto_1c
    return v1
.end method

.method public static blacklist isImsSupportedOnDevice(Landroid/content/Context;)Z
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 564
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.telephony.ims"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private blacklist isImsTurnOffAllowed()Z
    .registers 2

    .line 3365
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isTurnOffImsAllowedByPlatform()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 3366
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatform()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 3367
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcEnabledByUser()Z

    move-result v0

    if-nez v0, :cond_14

    :cond_12
    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 3365
    :goto_15
    return v0
.end method

.method private blacklist isLocalImsConfigKey(I)Z
    .registers 4
    .param p1, "key"    # I

    .line 3788
    sget-object v0, Lcom/android/ims/ImsManager;->LOCAL_IMS_CONFIG_KEYS:[I

    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v1, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda9;-><init>(I)V

    invoke-interface {v0, v1}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result v0

    return v0
.end method

.method private blacklist isMmTelProvisioningRequired(II)Z
    .registers 9
    .param p1, "capability"    # I
    .param p2, "tech"    # I

    .line 3592
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 3593
    .local v0, "subId":I
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_e

    .line 3594
    const-string v1, "isMmTelProvisioningRequired subId is invalid"

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 3595
    return v2

    .line 3598
    :cond_e
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->getITelephony()Lcom/android/internal/telephony/ITelephony;

    move-result-object v1

    .line 3599
    .local v1, "iTelephony":Lcom/android/internal/telephony/ITelephony;
    if-nez v1, :cond_1a

    .line 3600
    const-string v3, "isMmTelProvisioningRequired ITelephony interface is invalid"

    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 3601
    return v2

    .line 3604
    :cond_1a
    const/4 v2, 0x0

    .line 3606
    .local v2, "required":Z
    :try_start_1b
    invoke-interface {v1, v0, p1, p2}, Lcom/android/internal/telephony/ITelephony;->isProvisioningRequiredForCapability(III)Z

    move-result v3
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_1f} :catch_21
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_1f} :catch_21
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1b .. :try_end_1f} :catch_21

    move v2, v3

    .line 3611
    goto :goto_50

    .line 3608
    :catch_21
    move-exception v3

    .line 3609
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isMmTelProvisioningRequired : operation failed capability="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " tech="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". Exception:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3610
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3609
    invoke-direct {p0, v4}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 3613
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_50
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MmTel Provisioning required "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " for capability "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 3614
    return v2
.end method

.method public static greylist-max-r isNonTtyOrTtyOnVolteEnabled(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 739
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 740
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 741
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 742
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVolteEnabled()Z

    move-result v2

    return v2

    .line 744
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isNonTtyOrTtyOnVolteEnabled: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 745
    const/4 v2, 0x0

    return v2
.end method

.method private blacklist isRcsProvisioningRequired(II)Z
    .registers 9
    .param p1, "capability"    # I
    .param p2, "tech"    # I

    .line 3618
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 3619
    .local v0, "subId":I
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_e

    .line 3620
    const-string v1, "isRcsProvisioningRequired subId is invalid"

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 3621
    return v2

    .line 3624
    :cond_e
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->getITelephony()Lcom/android/internal/telephony/ITelephony;

    move-result-object v1

    .line 3625
    .local v1, "iTelephony":Lcom/android/internal/telephony/ITelephony;
    if-nez v1, :cond_1a

    .line 3626
    const-string v3, "isRcsProvisioningRequired ITelephony interface is invalid"

    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 3627
    return v2

    .line 3630
    :cond_1a
    const/4 v2, 0x0

    .line 3632
    .local v2, "required":Z
    :try_start_1b
    invoke-interface {v1, v0, p1, p2}, Lcom/android/internal/telephony/ITelephony;->isRcsProvisioningRequiredForCapability(III)Z

    move-result v3
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_1f} :catch_21
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_1f} :catch_21

    move v2, v3

    .line 3637
    goto :goto_50

    .line 3634
    :catch_21
    move-exception v3

    .line 3635
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isRcsProvisioningRequired : operation failed capability="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " tech="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". Exception:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3636
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3635
    invoke-direct {p0, v4}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 3639
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_50
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Rcs Provisioning required "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " for capability "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 3640
    return v2
.end method

.method public static greylist-max-r isVolteEnabledByPlatform(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 798
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 799
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 800
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 801
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVolteEnabledByPlatform()Z

    move-result v2

    return v2

    .line 803
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isVolteEnabledByPlatform: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    const/4 v2, 0x0

    return v2
.end method

.method private blacklist isVolteProvisioned()Z
    .registers 3

    .line 3575
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/ims/ImsManager;->getImsProvisionedBoolNoException(II)Z

    move-result v0

    return v0
.end method

.method public static blacklist isVolteProvisionedOnDevice(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 907
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 908
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 909
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 910
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVolteProvisionedOnDevice()Z

    move-result v2

    return v2

    .line 912
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isVolteProvisionedOnDevice: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 913
    const/4 v2, 0x1

    return v2
.end method

.method private blacklist isVtDefaultOff()Z
    .registers 4

    .line 3911
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 3912
    return v1

    .line 3914
    :cond_6
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget v2, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-virtual {v0, v2}, Landroid/telephony/TelephonyManager;->getSimOperatorNumericForPhone(I)Ljava/lang/String;

    move-result-object v0

    .line 3915
    .local v0, "mccmnc":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_36

    sget-object v2, Lcom/android/ims/ImsManager;->VT_DEFAULT_OFF_CARRIERS:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 3916
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "VT default OFF for:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImsManager"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3917
    const/4 v1, 0x1

    return v1

    .line 3919
    :cond_36
    return v1
.end method

.method public static blacklist isVtEnabledByPlatform(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 1015
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1016
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1017
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 1018
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVtEnabledByPlatform()Z

    move-result v2

    return v2

    .line 1020
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isVtEnabledByPlatform: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1021
    const/4 v2, 0x0

    return v2
.end method

.method public static blacklist isVtEnabledByUser(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 1052
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1053
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1054
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 1055
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVtEnabledByUser()Z

    move-result v2

    return v2

    .line 1057
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isVtEnabledByUser: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1058
    const/4 v2, 0x0

    return v2
.end method

.method private blacklist isVtProvisioned()Z
    .registers 3

    .line 3588
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/ims/ImsManager;->getImsProvisionedBoolNoException(II)Z

    move-result v0

    return v0
.end method

.method public static blacklist isVtProvisionedOnDevice(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 985
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 986
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 987
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 988
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isVtProvisionedOnDevice()Z

    move-result v2

    return v2

    .line 990
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isVtProvisionedOnDevice: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 991
    const/4 v2, 0x1

    return v2
.end method

.method public static blacklist isWfcEnabledByPlatform(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 1644
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1645
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1646
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 1647
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatform()Z

    move-result v2

    return v2

    .line 1649
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isWfcEnabledByPlatform: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1650
    const/4 v2, 0x0

    return v2
.end method

.method public static blacklist isWfcEnabledByUser(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 1177
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1178
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1179
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 1180
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isWfcEnabledByUser()Z

    move-result v2

    return v2

    .line 1182
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isWfcEnabledByUser: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1183
    const/4 v2, 0x1

    return v2
.end method

.method private blacklist isWfcProvisioned()Z
    .registers 2

    .line 3584
    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lcom/android/ims/ImsManager;->getImsProvisionedBoolNoException(II)Z

    move-result v0

    return v0
.end method

.method public static blacklist isWfcProvisionedOnDevice(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 948
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 949
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 950
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 951
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isWfcProvisionedOnDevice()Z

    move-result v2

    return v2

    .line 953
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isWfcProvisionedOnDevice: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 954
    const/4 v2, 0x1

    return v2
.end method

.method public static blacklist isWfcRoamingEnabledByUser(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 1572
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1573
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1574
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_14

    .line 1575
    invoke-virtual {v1}, Lcom/android/ims/ImsManager;->isWfcRoamingEnabledByUser()Z

    move-result v2

    return v2

    .line 1577
    :cond_14
    const-string v2, "ImsManager"

    const-string v3, "isWfcRoamingEnabledByUser: ImsManager null, returning default value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1578
    const/4 v2, 0x0

    return v2
.end method

.method private synthetic blacklist lambda$getImsServiceState$7(Ljava/util/function/Consumer;)V
    .registers 4
    .param p1, "result"    # Ljava/util/function/Consumer;

    .line 3125
    :try_start_0
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getImsServiceState()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_b
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_b} :catch_c

    .line 3129
    goto :goto_15

    .line 3126
    :catch_c
    move-exception v0

    .line 3128
    .local v0, "e":Lcom/android/ims/ImsException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 3130
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_15
    return-void
.end method

.method private synthetic blacklist lambda$getRegistrationTech$5(Ljava/util/function/Consumer;)V
    .registers 4
    .param p1, "callback"    # Ljava/util/function/Consumer;

    .line 2566
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getRegistrationTech()I

    move-result v0

    .line 2567
    .local v0, "tech":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_13} :catch_14

    .line 2571
    .end local v0    # "tech":I
    goto :goto_22

    .line 2568
    :catch_14
    move-exception v0

    .line 2569
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "getRegistrationTech(C): no connection to ImsService."

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 2570
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 2572
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_22
    return-void
.end method

.method private synthetic blacklist lambda$isImsNeeded$4(Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;)Z
    .registers 3
    .param p1, "c"    # Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;

    .line 1848
    invoke-virtual {p1}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getCapability()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->isImsNeededForCapability(I)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$isImsOverNrEnabledByPlatform$1(I)Z
    .registers 2
    .param p0, "cap"    # I

    .line 895
    const/4 v0, 0x2

    if-ne p0, v0, :cond_5

    const/4 v0, 0x1

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    return v0
.end method

.method static synthetic blacklist lambda$isLocalImsConfigKey$9(II)Z
    .registers 3
    .param p0, "key"    # I
    .param p1, "value"    # I

    .line 3788
    if-ne p1, p0, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private synthetic blacklist lambda$isSupported$0(IILjava/util/function/Consumer;)V
    .registers 5
    .param p1, "transportType"    # I
    .param p2, "capability"    # I
    .param p3, "result"    # Ljava/util/function/Consumer;

    .line 813
    const/4 v0, 0x1

    .line 828
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 813
    packed-switch p1, :pswitch_data_6a

    goto :goto_61

    .line 834
    :pswitch_9
    sparse-switch p2, :sswitch_data_72

    goto :goto_61

    .line 848
    :sswitch_d
    invoke-interface {p3, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 849
    return-void

    .line 844
    :sswitch_11
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isSuppServicesOverUtEnabledByPlatform()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 845
    return-void

    .line 840
    :sswitch_1d
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVtEnabledByPlatform()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 841
    return-void

    .line 836
    :sswitch_29
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatform()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 837
    return-void

    .line 816
    :pswitch_35
    sparse-switch p2, :sswitch_data_84

    .line 832
    goto :goto_61

    .line 828
    :sswitch_39
    invoke-interface {p3, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 829
    return-void

    .line 824
    :sswitch_3d
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isSuppServicesOverUtEnabledByPlatform()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 825
    return-void

    .line 821
    :sswitch_49
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVtEnabledByPlatform()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 822
    return-void

    .line 818
    :sswitch_55
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVolteEnabledByPlatform()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 819
    return-void

    .line 856
    :goto_61
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 857
    return-void

    :pswitch_data_6a
    .packed-switch 0x1
        :pswitch_35
        :pswitch_9
    .end packed-switch

    :sswitch_data_72
    .sparse-switch
        0x1 -> :sswitch_29
        0x2 -> :sswitch_1d
        0x4 -> :sswitch_11
        0x8 -> :sswitch_d
    .end sparse-switch

    :sswitch_data_84
    .sparse-switch
        0x1 -> :sswitch_55
        0x2 -> :sswitch_49
        0x4 -> :sswitch_3d
        0x8 -> :sswitch_39
    .end sparse-switch
.end method

.method static synthetic blacklist lambda$registerFeatureCallback$8(Lcom/android/ims/internal/IImsServiceFeatureCallback;)V
    .registers 2
    .param p0, "cb"    # Lcom/android/ims/internal/IImsServiceFeatureCallback;

    .line 3234
    const/4 v0, 0x3

    :try_start_1
    invoke-interface {p0, v0}, Lcom/android/ims/internal/IImsServiceFeatureCallback;->imsFeatureRemoved(I)V
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_4} :catch_5

    .line 3236
    :goto_4
    goto :goto_7

    :catch_5
    move-exception v0

    goto :goto_4

    .line 3237
    :goto_7
    return-void
.end method

.method private synthetic blacklist lambda$setRttConfig$6(ZI)V
    .registers 6
    .param p1, "enabled"    # Z
    .param p2, "value"    # I

    .line 2851
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Setting RTT enabled to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->logi(Ljava/lang/String;)V

    .line 2852
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getConfigInterface()Lcom/android/ims/ImsConfig;

    move-result-object v0

    const/16 v1, 0x42

    invoke-virtual {v0, v1, p2}, Lcom/android/ims/ImsConfig;->setProvisionedValue(II)I
    :try_end_1f
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_1f} :catch_20

    .line 2856
    goto :goto_41

    .line 2854
    :catch_20
    move-exception v0

    .line 2855
    .local v0, "e":Lcom/android/ims/ImsException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to set RTT value enabled to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 2857
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_41
    return-void
.end method

.method private synthetic blacklist lambda$setWfcModeInternal$2(I)V
    .registers 4
    .param p1, "value"    # I

    .line 1557
    :try_start_0
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getConfigInterface()Lcom/android/ims/ImsConfig;

    move-result-object v0

    const/16 v1, 0x1b

    invoke-virtual {v0, v1, p1}, Lcom/android/ims/ImsConfig;->setConfig(II)I
    :try_end_9
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_9} :catch_a

    .line 1561
    goto :goto_b

    .line 1559
    :catch_a
    move-exception v0

    .line 1562
    :goto_b
    return-void
.end method

.method private synthetic blacklist lambda$setWfcRoamingSettingInternal$3(I)V
    .registers 4
    .param p1, "value"    # I

    .line 1627
    :try_start_0
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getConfigInterface()Lcom/android/ims/ImsConfig;

    move-result-object v0

    const/16 v1, 0x1a

    invoke-virtual {v0, v1, p1}, Lcom/android/ims/ImsConfig;->setConfig(II)I
    :try_end_9
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_9} :catch_a

    .line 1631
    goto :goto_b

    .line 1629
    :catch_a
    move-exception v0

    .line 1632
    :goto_b
    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 3329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/ims/ImsManager;->mLogTagPostfix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsManager"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3330
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 3347
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/ims/ImsManager;->mLogTagPostfix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsManager"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3348
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "t"    # Ljava/lang/Throwable;

    .line 3353
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/ims/ImsManager;->mLogTagPostfix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsManager"

    invoke-static {v1, v0, p2}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3354
    return-void
.end method

.method private blacklist logi(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 3335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/ims/ImsManager;->mLogTagPostfix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsManager"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3336
    return-void
.end method

.method private blacklist logw(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 3341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/ims/ImsManager;->mLogTagPostfix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsManager"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3342
    return-void
.end method

.method private static blacklist newInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 3959
    sget-object v0, Lcom/android/ims/ImsManager;->IMS_MANAGER_INSTANCES:Landroid/util/SparseArray;

    monitor-enter v0

    .line 3960
    const/4 v1, 0x0

    .line 3961
    .local v1, "iManager":Lcom/android/ims/ImsManager;
    :try_start_4
    const-string v2, "ro.vendor.mtk_telephony_add_on_policy"

    const-string v3, "0"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "0"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_81

    if-eqz v2, :cond_72

    .line 3964
    const/4 v2, 0x2

    :try_start_15
    new-array v2, v2, [Ljava/lang/Class;

    .line 3965
    .local v2, "cParam":[Ljava/lang/Class;
    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 3966
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    .line 3967
    invoke-static {}, Lcom/android/ims/ImsManager;->getMtkImsManager()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 3969
    .local v3, "clazzConstructfunc":Ljava/lang/reflect/Constructor;
    const-string v5, "ImsManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "newInstance function = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3970
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 3971
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {p0, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/ims/ImsManager;
    :try_end_52
    .catch Ljava/lang/NoSuchMethodException; {:try_start_15 .. :try_end_52} :catch_63
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_52} :catch_54
    .catchall {:try_start_15 .. :try_end_52} :catchall_81

    move-object v1, v4

    goto :goto_71

    .line 3975
    .end local v2    # "cParam":[Ljava/lang/Class;
    .end local v3    # "clazzConstructfunc":Ljava/lang/reflect/Constructor;
    :catch_54
    move-exception v2

    .line 3976
    .local v2, "e":Ljava/lang/Exception;
    :try_start_55
    const-string v3, "ImsManager"

    const-string v4, "Exception at newInstance! Use AOSP for instead!"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3977
    new-instance v3, Lcom/android/ims/ImsManager;

    invoke-direct {v3, p0, p1}, Lcom/android/ims/ImsManager;-><init>(Landroid/content/Context;I)V

    move-object v1, v3

    .end local v2    # "e":Ljava/lang/Exception;
    goto :goto_71

    .line 3972
    :catch_63
    move-exception v2

    .line 3973
    .local v2, "nsme":Ljava/lang/NoSuchMethodException;
    const-string v3, "ImsManager"

    const-string v4, "newInstance Constructor not found! Use AOSP instead!"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3974
    new-instance v3, Lcom/android/ims/ImsManager;

    invoke-direct {v3, p0, p1}, Lcom/android/ims/ImsManager;-><init>(Landroid/content/Context;I)V

    move-object v1, v3

    .line 3978
    .end local v2    # "nsme":Ljava/lang/NoSuchMethodException;
    :goto_71
    goto :goto_7f

    .line 3980
    :cond_72
    const-string v2, "ImsManager"

    const-string v3, "New an AOSP\'s ImsManager instance"

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3981
    new-instance v2, Lcom/android/ims/ImsManager;

    invoke-direct {v2, p0, p1}, Lcom/android/ims/ImsManager;-><init>(Landroid/content/Context;I)V

    move-object v1, v2

    .line 3984
    :goto_7f
    monitor-exit v0

    return-object v1

    .line 3985
    .end local v1    # "iManager":Lcom/android/ims/ImsManager;
    :catchall_81
    move-exception v1

    monitor-exit v0
    :try_end_83
    .catchall {:try_start_55 .. :try_end_83} :catchall_81

    throw v1
.end method

.method private blacklist overrideWfcRoamingModeWhileUsingNTN()Z
    .registers 5

    .line 3885
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 3886
    return v1

    .line 3889
    :cond_8
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_d

    .line 3890
    return v1

    .line 3893
    :cond_d
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 3894
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    .line 3895
    .local v2, "serviceState":Landroid/telephony/ServiceState;
    if-nez v2, :cond_1e

    .line 3896
    return v1

    .line 3899
    :cond_1e
    invoke-virtual {v2}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v3

    if-nez v3, :cond_25

    .line 3900
    return v1

    .line 3903
    :cond_25
    const-string v1, "override_wfc_roaming_mode_while_using_ntn_bool"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    return v1
.end method

.method private blacklist reevaluateCapabilities()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1804
    const-string v0, "reevaluateCapabilities"

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->logi(Ljava/lang/String;)V

    .line 1805
    new-instance v0, Landroid/telephony/ims/feature/CapabilityChangeRequest;

    invoke-direct {v0}, Landroid/telephony/ims/feature/CapabilityChangeRequest;-><init>()V

    .line 1806
    .local v0, "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVolteEnabled()Z

    move-result v1

    .line 1807
    .local v1, "isNonTty":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVoWifiEnabled()Z

    move-result v2

    .line 1808
    .local v2, "isNonTtyWifi":Z
    invoke-virtual {p0, v0, v1}, Lcom/android/ims/ImsManager;->updateVoiceCellFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 1809
    invoke-direct {p0, v0, v2}, Lcom/android/ims/ImsManager;->updateVoiceWifiFeatureAndProvisionedValues(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 1810
    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->updateCrossSimFeatureAndProvisionedValues(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 1811
    invoke-virtual {p0, v0, v1}, Lcom/android/ims/ImsManager;->updateVideoCallFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 1812
    invoke-static {}, Lcom/android/server/telecom/flags/Flags;->businessCallComposer()Z

    move-result v3

    if-eqz v3, :cond_28

    .line 1813
    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->updateCallComposerFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    goto :goto_2b

    .line 1815
    :cond_28
    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->updateCallComposerFeatureValueLegacy(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 1820
    :goto_2b
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->updateRttConfigValue()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-direct {p0}, Lcom/android/ims/ImsManager;->isActiveSubscriptionPresent()Z

    move-result v3

    if-eqz v3, :cond_39

    const/4 v3, 0x1

    goto :goto_3a

    :cond_39
    const/4 v3, 0x0

    .line 1823
    .local v3, "isImsNeededForRtt":Z
    :goto_3a
    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->updateUtFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 1826
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->changeMmTelCapability(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 1828
    if-nez v3, :cond_58

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isTurnOffImsAllowedByPlatform()Z

    move-result v4

    if-eqz v4, :cond_58

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->isImsNeeded(Landroid/telephony/ims/feature/CapabilityChangeRequest;)Z

    move-result v4

    if-eqz v4, :cond_4f

    goto :goto_58

    .line 1837
    :cond_4f
    const-string v4, "reevaluateCapabilities: turnOffIms"

    invoke-direct {p0, v4}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1838
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->turnOffIms()V

    goto :goto_60

    .line 1833
    :cond_58
    :goto_58
    const-string v4, "reevaluateCapabilities: turnOnIms"

    invoke-direct {p0, v4}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1834
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->turnOnIms()V

    .line 1840
    :goto_60
    return-void
.end method

.method public static blacklist setEnhanced4gLteModeSetting(Landroid/content/Context;Z)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "enabled"    # Z

    .line 648
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 649
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 650
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_12

    .line 651
    invoke-virtual {v1, p1}, Lcom/android/ims/ImsManager;->setEnhanced4gLteModeSetting(Z)V

    .line 653
    :cond_12
    const-string v2, "ImsManager"

    const-string v3, "setEnhanced4gLteModeSetting: ImsManager null, value not set."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 654
    return-void
.end method

.method public static blacklist setImsStatsCallback(ILcom/android/ims/ImsManager$ImsStatsCallback;)V
    .registers 4
    .param p0, "phoneId"    # I
    .param p1, "cb"    # Lcom/android/ims/ImsManager$ImsStatsCallback;

    .line 573
    sget-object v0, Lcom/android/ims/ImsManager;->IMS_STATS_CALLBACKS:Landroid/util/SparseArray;

    monitor-enter v0

    .line 574
    if-nez p1, :cond_b

    .line 575
    :try_start_5
    sget-object v1, Lcom/android/ims/ImsManager;->IMS_STATS_CALLBACKS:Landroid/util/SparseArray;

    invoke-virtual {v1, p0}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_10

    .line 577
    :cond_b
    sget-object v1, Lcom/android/ims/ImsManager;->IMS_STATS_CALLBACKS:Landroid/util/SparseArray;

    invoke-virtual {v1, p0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 579
    :goto_10
    monitor-exit v0

    .line 580
    return-void

    .line 579
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_12

    throw v1
.end method

.method private blacklist setLocalImsConfigKeyInt(II)I
    .registers 6
    .param p1, "key"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3730
    const/4 v0, -0x1

    .line 3732
    .local v0, "result":I
    packed-switch p1, :pswitch_data_42

    goto :goto_c

    .line 3734
    :pswitch_5
    invoke-direct {p0, p2}, Lcom/android/ims/ImsManager;->setVoImsOptInSetting(I)I

    move-result v0

    .line 3735
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->reevaluateCapabilities()V

    .line 3738
    :goto_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setLocalImsConfigKeyInt() for key: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 3744
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v1

    .line 3745
    .local v1, "c":Lcom/android/ims/MmTelFeatureConnection;
    invoke-virtual {v1}, Lcom/android/ims/MmTelFeatureConnection;->getConfig()Landroid/telephony/ims/aidl/IImsConfig;

    move-result-object v2

    .line 3746
    .local v2, "config":Landroid/telephony/ims/aidl/IImsConfig;
    invoke-interface {v2, p1, p2}, Landroid/telephony/ims/aidl/IImsConfig;->notifyIntImsConfigChanged(II)V

    .line 3748
    return v0

    :pswitch_data_42
    .packed-switch 0x44
        :pswitch_5
    .end packed-switch
.end method

.method private blacklist setLocalImsConfigKeyString(ILjava/lang/String;)I
    .registers 6
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3760
    const/4 v0, -0x1

    .line 3762
    .local v0, "result":I
    packed-switch p1, :pswitch_data_46

    goto :goto_10

    .line 3764
    :pswitch_5
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->setVoImsOptInSetting(I)I

    move-result v0

    .line 3765
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->reevaluateCapabilities()V

    .line 3768
    :goto_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setLocalImsConfigKeyString() for key: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 3774
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v1

    .line 3775
    .local v1, "c":Lcom/android/ims/MmTelFeatureConnection;
    invoke-virtual {v1}, Lcom/android/ims/MmTelFeatureConnection;->getConfig()Landroid/telephony/ims/aidl/IImsConfig;

    move-result-object v2

    .line 3776
    .local v2, "config":Landroid/telephony/ims/aidl/IImsConfig;
    invoke-interface {v2, p1, p2}, Landroid/telephony/ims/aidl/IImsConfig;->notifyStringImsConfigChanged(ILjava/lang/String;)V

    .line 3778
    return v0

    :pswitch_data_46
    .packed-switch 0x44
        :pswitch_5
    .end packed-switch
.end method

.method private blacklist setRttConfig(Z)V
    .registers 5
    .param p1, "enabled"    # Z

    .line 2847
    if-eqz p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    .line 2848
    :cond_4
    const/4 v0, 0x0

    :goto_5
    nop

    .line 2849
    .local v0, "value":I
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getImsThreadExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda11;-><init>(Lcom/android/ims/ImsManager;ZI)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 2858
    return-void
.end method

.method private blacklist setVoImsOptInSetting(I)I
    .registers 6
    .param p1, "value"    # I

    .line 3800
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 3801
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v1

    .line 3803
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 3800
    const-string v3, "voims_opt_in_status"

    invoke-interface {v0, v1, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 3804
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist setVtSetting(Landroid/content/Context;Z)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "enabled"    # Z

    .line 1107
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1108
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1109
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_12

    .line 1110
    invoke-virtual {v1, p1}, Lcom/android/ims/ImsManager;->setVtSetting(Z)V

    .line 1112
    :cond_12
    const-string v2, "ImsManager"

    const-string v3, "setVtSetting: ImsManager null, can not set value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    return-void
.end method

.method public static blacklist setWfcMode(Landroid/content/Context;I)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "wfcMode"    # I

    .line 1402
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1403
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1404
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_12

    .line 1405
    invoke-virtual {v1, p1}, Lcom/android/ims/ImsManager;->setWfcMode(I)V

    .line 1407
    :cond_12
    const-string v2, "ImsManager"

    const-string v3, "setWfcMode: ImsManager null, can not set value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1408
    return-void
.end method

.method public static blacklist setWfcMode(Landroid/content/Context;IZ)V
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "wfcMode"    # I
    .param p2, "roaming"    # Z

    .line 1502
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1503
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1504
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_12

    .line 1505
    invoke-virtual {v1, p1, p2}, Lcom/android/ims/ImsManager;->setWfcMode(IZ)V

    .line 1507
    :cond_12
    const-string v2, "ImsManager"

    const-string v3, "setWfcMode: ImsManager null, can not set value."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1508
    return-void
.end method

.method private blacklist setWfcModeInternal(I)V
    .registers 5
    .param p1, "wfcMode"    # I

    .line 1554
    move v0, p1

    .line 1555
    .local v0, "value":I
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getImsThreadExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda7;-><init>(Lcom/android/ims/ImsManager;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 1563
    return-void
.end method

.method public static blacklist setWfcRoamingSetting(Landroid/content/Context;Z)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "enabled"    # Z

    .line 1601
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1602
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    .line 1603
    .local v1, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v1, :cond_12

    .line 1604
    invoke-virtual {v1, p1}, Lcom/android/ims/ImsManager;->setWfcRoamingSetting(Z)V

    .line 1606
    :cond_12
    const-string v2, "ImsManager"

    const-string v3, "setWfcRoamingSetting: ImsManager null, value not set."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1607
    return-void
.end method

.method public static blacklist setWfcSetting(Landroid/content/Context;Z)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "enabled"    # Z

    .line 1211
    invoke-static {p0}, Lcom/motorola/android/ims/enterprise/MotoDevicePolicyDelegate;->isWifiCallingControlRestricted(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "ImsManager"

    if-eqz v0, :cond_e

    .line 1212
    const-string v0, "setWfcSetting is restricted by IT admin"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1213
    return-void

    .line 1217
    :cond_e
    new-instance v0, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;-><init>(Landroid/content/Context;)V

    .line 1218
    .local v0, "p":Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager$DefaultSubscriptionManagerProxy;->getDefaultVoicePhoneId()I

    move-result v2

    invoke-static {p0, v2}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v2

    .line 1219
    .local v2, "mgr":Lcom/android/ims/ImsManager;
    if-eqz v2, :cond_20

    .line 1220
    invoke-virtual {v2, p1}, Lcom/android/ims/ImsManager;->setWfcSetting(Z)V

    .line 1222
    :cond_20
    const-string v3, "setWfcSetting: ImsManager null, can not set value."

    invoke-static {v1, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1223
    return-void
.end method

.method private blacklist updateCallComposerFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V
    .registers 12
    .param p1, "request"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;

    .line 2130
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isCallComposerEnabledByUser()Z

    move-result v0

    .line 2131
    .local v0, "isCallComposerEnabledByUser":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isBusinessOnlyCallComposerEnabledByUser()Z

    move-result v1

    .line 2133
    .local v1, "isBusinessComposerEnabledByUser":Z
    const-string v2, "supports_call_composer_bool"

    invoke-virtual {p0, v2}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v2

    .line 2135
    .local v2, "isCallComposerEnabledByConfig":Z
    const-string v3, "supports_business_call_composer_bool"

    invoke-virtual {p0, v3}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v3

    .line 2138
    .local v3, "isBusinessComposerEnabledByConfig":Z
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_1c

    if-eqz v2, :cond_1c

    move v6, v4

    goto :goto_1d

    :cond_1c
    move v6, v5

    .line 2140
    .local v6, "isCallComposerFeatureOn":Z
    :goto_1d
    if-eqz v1, :cond_22

    if-eqz v3, :cond_22

    goto :goto_23

    :cond_22
    move v4, v5

    .line 2143
    .local v4, "isBusinessOnlyComposerFeatureOn":Z
    :goto_23
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isImsOverNrEnabledByPlatform()Z

    move-result v7

    .line 2145
    .local v7, "nrAvailable":Z
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "updateCallComposerFeatureValue:  isCallComposerEnabledByUser = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isCallComposerEnabledByConfig = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isCallComposerFeatureOn = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isBusinessOnlyComposerFeatureOn = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isBusinessComposerEnabledByUser = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isBusinessComposerEnabledByConfig = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", nrAvailable = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/android/ims/ImsManager;->logi(Ljava/lang/String;)V

    .line 2155
    const/16 v8, 0x20

    const/16 v9, 0x10

    if-eqz v6, :cond_86

    .line 2156
    invoke-virtual {p1, v9, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    .line 2159
    invoke-virtual {p1, v8, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_95

    .line 2162
    :cond_86
    if-eqz v4, :cond_8f

    .line 2163
    invoke-virtual {p1, v8, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    .line 2166
    invoke-virtual {p1, v9, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    goto :goto_95

    .line 2170
    :cond_8f
    invoke-virtual {p1, v9, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 2173
    invoke-virtual {p1, v8, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 2179
    :goto_95
    const/4 v5, 0x3

    if-eqz v6, :cond_a1

    if-eqz v7, :cond_a1

    .line 2180
    invoke-virtual {p1, v9, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    .line 2183
    invoke-virtual {p1, v8, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_b2

    .line 2186
    :cond_a1
    if-eqz v4, :cond_ac

    if-eqz v7, :cond_ac

    .line 2187
    invoke-virtual {p1, v8, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    .line 2190
    invoke-virtual {p1, v9, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    goto :goto_b2

    .line 2194
    :cond_ac
    invoke-virtual {p1, v9, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 2197
    invoke-virtual {p1, v8, v5}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 2201
    :goto_b2
    return-void
.end method

.method private blacklist updateCallComposerFeatureValueLegacy(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V
    .registers 9
    .param p1, "request"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;

    .line 2093
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isCallComposerEnabledByUser()Z

    move-result v0

    .line 2094
    .local v0, "isUserSetEnabled":Z
    const-string v1, "supports_call_composer_bool"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    .line 2097
    .local v1, "isCarrierConfigEnabled":Z
    const/4 v2, 0x0

    if-eqz v0, :cond_11

    if-eqz v1, :cond_11

    const/4 v3, 0x1

    goto :goto_12

    :cond_11
    move v3, v2

    .line 2098
    .local v3, "isFeatureOn":Z
    :goto_12
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isImsOverNrEnabledByPlatform()Z

    move-result v4

    .line 2100
    .local v4, "nrAvailable":Z
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateCallComposerFeatureValue: isUserSetEnabled = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isCarrierConfigEnabled = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isFeatureOn = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", nrAvailable = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2105
    const/16 v5, 0x10

    if-eqz v3, :cond_52

    .line 2106
    invoke-virtual {p1, v5, v2}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_55

    .line 2110
    :cond_52
    invoke-virtual {p1, v5, v2}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 2114
    :goto_55
    const/4 v2, 0x3

    if-eqz v3, :cond_5e

    if-eqz v4, :cond_5e

    .line 2115
    invoke-virtual {p1, v5, v2}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_61

    .line 2119
    :cond_5e
    invoke-virtual {p1, v5, v2}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 2123
    :goto_61
    return-void
.end method

.method private blacklist updateCrossSimFeatureAndProvisionedValues(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V
    .registers 5
    .param p1, "request"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;

    .line 2030
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isCrossSimCallingEnabled()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_c

    .line 2031
    invoke-virtual {p1, v2, v1}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_f

    .line 2035
    :cond_c
    invoke-virtual {p1, v2, v1}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 2039
    :goto_f
    return-void
.end method

.method private blacklist updateImsCarrierConfigs(Landroid/os/PersistableBundle;)V
    .registers 8
    .param p1, "configs"    # Landroid/os/PersistableBundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3861
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3863
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getConfig()Landroid/telephony/ims/aidl/IImsConfig;

    move-result-object v1

    .line 3864
    .local v1, "config":Landroid/telephony/ims/aidl/IImsConfig;
    if-eqz v1, :cond_1a

    .line 3869
    :try_start_a
    invoke-interface {v1, p1}, Landroid/telephony/ims/aidl/IImsConfig;->updateImsCarrierConfigs(Landroid/os/PersistableBundle;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_d} :catch_f

    .line 3873
    nop

    .line 3874
    return-void

    .line 3870
    :catch_f
    move-exception v2

    .line 3871
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Lcom/android/ims/ImsException;

    const-string v4, "updateImsCarrierConfigs()"

    const/16 v5, 0x6a

    invoke-direct {v3, v4, v2, v5}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v3

    .line 3865
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_1a
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getConfigInterface()"

    const/16 v4, 0x83

    invoke-direct {v2, v3, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method

.method private blacklist updateRttConfigValue()Z
    .registers 13

    .line 2804
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->isActiveSubscriptionPresent()Z

    move-result v0

    .line 2805
    .local v0, "isActiveSubscriptionPresent":Z
    nop

    .line 2806
    const-string v1, "rtt_supported_bool"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_14

    if-nez v0, :cond_12

    goto :goto_14

    :cond_12
    move v1, v3

    goto :goto_15

    :cond_14
    :goto_14
    move v1, v2

    .line 2809
    .local v1, "isCarrierSupported":Z
    :goto_15
    nop

    .line 2810
    const-string v4, "default_rtt_mode_int"

    invoke-virtual {p0, v4}, Lcom/android/ims/ImsManager;->getIntCarrierConfig(Ljava/lang/String;)I

    move-result v4

    .line 2811
    .local v4, "defaultRttMode":I
    iget-object v5, p0, Lcom/android/ims/ImsManager;->mSettingsProxy:Lcom/android/ims/ImsManager$SettingsProxy;

    iget-object v6, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const-string v7, "rtt_calling_mode"

    invoke-interface {v5, v6, v7, v4}, Lcom/android/ims/ImsManager$SettingsProxy;->getSecureIntSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v5

    .line 2813
    .local v5, "rttMode":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "defaultRttMode = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " rttMode = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/ims/ImsManager;->logi(Ljava/lang/String;)V

    .line 2814
    const-string v6, "ignore_rtt_mode_setting_bool"

    invoke-virtual {p0, v6}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v6

    .line 2816
    .local v6, "isRttAlwaysOnCarrierConfig":Z
    if-eqz v6, :cond_7e

    if-ne v5, v4, :cond_7e

    .line 2817
    iget-object v8, p0, Lcom/android/ims/ImsManager;->mSettingsProxy:Lcom/android/ims/ImsManager$SettingsProxy;

    iget-object v9, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    invoke-interface {v8, v9, v7, v4}, Lcom/android/ims/ImsManager$SettingsProxy;->putSecureIntSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 2820
    const-string v8, "dialer_rtt_configuration"

    const/4 v9, 0x2

    if-ne v4, v2, :cond_70

    .line 2821
    iget-object v10, p0, Lcom/android/ims/ImsManager;->mSettingsProxy:Lcom/android/ims/ImsManager$SettingsProxy;

    iget-object v11, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    invoke-interface {v10, v11, v8, v9}, Lcom/android/ims/ImsManager$SettingsProxy;->putSecureIntSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_7e

    .line 2823
    :cond_70
    if-ne v4, v9, :cond_7e

    .line 2824
    iget-object v9, p0, Lcom/android/ims/ImsManager;->mSettingsProxy:Lcom/android/ims/ImsManager$SettingsProxy;

    iget-object v10, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    const/4 v11, 0x3

    invoke-interface {v9, v10, v8, v11}, Lcom/android/ims/ImsManager$SettingsProxy;->putSecureIntSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 2830
    :cond_7e
    :goto_7e
    iget-object v8, p0, Lcom/android/ims/ImsManager;->mSettingsProxy:Lcom/android/ims/ImsManager$SettingsProxy;

    iget-object v9, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    .line 2831
    invoke-virtual {v9}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    .line 2830
    invoke-interface {v8, v9, v7, v3}, Lcom/android/ims/ImsManager$SettingsProxy;->getSecureIntSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v7

    if-eqz v7, :cond_8e

    move v7, v2

    goto :goto_8f

    :cond_8e
    move v7, v3

    .line 2833
    .local v7, "isRttUiSettingEnabled":Z
    :goto_8f
    if-nez v7, :cond_96

    if-eqz v6, :cond_94

    goto :goto_96

    :cond_94
    move v8, v3

    goto :goto_97

    :cond_96
    :goto_96
    move v8, v2

    .line 2834
    .local v8, "shouldImsRttBeOn":Z
    :goto_97
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "update RTT: settings value: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " always-on carrierconfig: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "isActiveSubscriptionPresent: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lcom/android/ims/ImsManager;->logi(Ljava/lang/String;)V

    .line 2838
    if-eqz v1, :cond_c7

    .line 2839
    invoke-direct {p0, v8}, Lcom/android/ims/ImsManager;->setRttConfig(Z)V

    goto :goto_ca

    .line 2841
    :cond_c7
    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->setRttConfig(Z)V

    .line 2843
    :goto_ca
    if-eqz v1, :cond_cf

    if-eqz v8, :cond_cf

    goto :goto_d0

    :cond_cf
    move v2, v3

    :goto_d0
    return v2
.end method

.method private blacklist updateUtFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V
    .registers 11
    .param p1, "request"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;

    .line 2043
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isSuppServicesOverUtEnabledByPlatform()Z

    move-result v0

    .line 2048
    .local v0, "isCarrierSupported":Z
    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/android/ims/ImsManager;->isMmTelProvisioningRequired(II)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_18

    .line 2049
    const-string v3, "carrier_ut_provisioning_required_bool"

    invoke-virtual {p0, v3}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_18

    :cond_16
    move v3, v2

    goto :goto_19

    :cond_18
    :goto_18
    move v3, v4

    .line 2052
    .local v3, "requiresProvisioning":Z
    :goto_19
    const/4 v5, 0x1

    .line 2053
    .local v5, "isProvisioned":Z
    if-eqz v3, :cond_34

    .line 2054
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->getITelephony()Lcom/android/internal/telephony/ITelephony;

    move-result-object v6

    .line 2058
    .local v6, "telephony":Lcom/android/internal/telephony/ITelephony;
    if-eqz v6, :cond_33

    .line 2059
    :try_start_22
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v7

    invoke-interface {v6, v7, v1, v2}, Lcom/android/internal/telephony/ITelephony;->getImsProvisioningStatusForCapability(III)Z

    move-result v7
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_2a} :catch_2c

    move v5, v7

    goto :goto_33

    .line 2063
    :catch_2c
    move-exception v7

    .line 2064
    .local v7, "e":Landroid/os/RemoteException;
    const-string v8, "updateUtFeatureValue: couldn\'t reach telephony! returning provisioned"

    invoke-direct {p0, v8}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    goto :goto_34

    .line 2065
    .end local v7    # "e":Landroid/os/RemoteException;
    :cond_33
    :goto_33
    nop

    .line 2067
    .end local v6    # "telephony":Lcom/android/internal/telephony/ITelephony;
    :cond_34
    :goto_34
    if-eqz v0, :cond_39

    if-eqz v5, :cond_39

    goto :goto_3a

    :cond_39
    move v4, v2

    .line 2069
    .local v4, "isFeatureOn":Z
    :goto_3a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "updateUtFeatureValue: available = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", isProvisioned = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", enabled = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2073
    if-eqz v4, :cond_6a

    .line 2074
    invoke-virtual {p1, v1, v2}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_6d

    .line 2078
    :cond_6a
    invoke-virtual {p1, v1, v2}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 2082
    :goto_6d
    return-void
.end method

.method private blacklist updateVoiceWifiFeatureAndProvisionedValues(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V
    .registers 13
    .param p1, "request"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;
    .param p2, "isNonTty"    # Z

    .line 1981
    const/4 v0, 0x0

    .line 1982
    .local v0, "isNetworkRoaming":Z
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-nez v1, :cond_b

    .line 1983
    const-string v1, "updateVoiceWifiFeatureAndProvisionedValues: TelephonyManager is null, assuming not roaming."

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    goto :goto_1d

    .line 1986
    :cond_b
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v1

    .line 1987
    .local v1, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->isNetworkRoaming()Z

    move-result v0

    .line 1989
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->ConvertRoamingStateForSpecificOP(Z)Z

    move-result v0

    .line 1993
    .end local v1    # "tm":Landroid/telephony/TelephonyManager;
    :goto_1d
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatform()Z

    move-result v1

    .line 1994
    .local v1, "available":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcEnabledByUser()Z

    move-result v2

    .line 1995
    .local v2, "enabled":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcProvisionedOnDevice()Z

    move-result v3

    .line 1996
    .local v3, "isProvisioned":Z
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getWfcMode(Z)I

    move-result v4

    .line 1997
    .local v4, "mode":I
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcRoamingEnabledByUser()Z

    move-result v5

    .line 1998
    .local v5, "roaming":Z
    const/4 v6, 0x1

    if-eqz v1, :cond_3a

    if-eqz v2, :cond_3a

    if-eqz v3, :cond_3a

    move v7, v6

    goto :goto_3b

    :cond_3a
    const/4 v7, 0x0

    .line 2000
    .local v7, "isFeatureOn":Z
    :goto_3b
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "updateWfcFeatureAndProvisionedValues: available = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", enabled = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", mode = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", provisioned = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", roaming = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isFeatureOn = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isNonTtyWifi = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2008
    if-eqz v7, :cond_95

    if-eqz p2, :cond_95

    .line 2009
    invoke-virtual {p1, v6, v6}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_98

    .line 2013
    :cond_95
    invoke-virtual {p1, v6, v6}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 2018
    :goto_98
    if-nez v7, :cond_9c

    .line 2019
    const/4 v4, 0x1

    .line 2020
    const/4 v5, 0x0

    .line 2022
    :cond_9c
    invoke-direct {p0, v4}, Lcom/android/ims/ImsManager;->setWfcModeInternal(I)V

    .line 2023
    invoke-virtual {p0, v5}, Lcom/android/ims/ImsManager;->setWfcRoamingSettingInternal(Z)V

    .line 2024
    return-void
.end method


# virtual methods
.method protected blacklist ConvertRoamingStateForSpecificOP(Z)Z
    .registers 2
    .param p1, "isRoaming"    # Z

    .line 3949
    return p1
.end method

.method public blacklist acknowledgeSms(III)V
    .registers 8
    .param p1, "token"    # I
    .param p2, "messageRef"    # I
    .param p3, "result"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3418
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/ims/MmTelFeatureConnection;->acknowledgeSms(III)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 3422
    nop

    .line 3423
    return-void

    .line 3419
    :catch_d
    move-exception v0

    .line 3420
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "acknowledgeSms()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist acknowledgeSms(III[B)V
    .registers 9
    .param p1, "token"    # I
    .param p2, "messageRef"    # I
    .param p3, "result"    # I
    .param p4, "pdu"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3427
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/ims/MmTelFeatureConnection;->acknowledgeSms(III[B)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 3431
    nop

    .line 3432
    return-void

    .line 3428
    :catch_d
    move-exception v0

    .line 3429
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "acknowledgeSms()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist acknowledgeSmsReport(III)V
    .registers 8
    .param p1, "token"    # I
    .param p2, "messageRef"    # I
    .param p3, "result"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3436
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/ims/MmTelFeatureConnection;->acknowledgeSmsReport(III)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 3440
    nop

    .line 3441
    return-void

    .line 3437
    :catch_d
    move-exception v0

    .line 3438
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "acknowledgeSmsReport()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist addCapabilitiesCallback(Landroid/telephony/ims/ImsMmTelManager$CapabilityCallback;Ljava/util/concurrent/Executor;)V
    .registers 8
    .param p1, "callback"    # Landroid/telephony/ims/ImsMmTelManager$CapabilityCallback;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2442
    if-eqz p1, :cond_22

    .line 2446
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2448
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_6
    invoke-virtual {p1, p2}, Landroid/telephony/ims/ImsMmTelManager$CapabilityCallback;->setExecutor(Ljava/util/concurrent/Executor;)V

    .line 2449
    invoke-virtual {p1}, Landroid/telephony/ims/ImsMmTelManager$CapabilityCallback;->getBinder()Landroid/telephony/ims/aidl/IImsCapabilityCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/ims/MmTelFeatureConnection;->addCapabilityCallback(Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V

    .line 2450
    const-string v1, "Capability Callback registered."

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V
    :try_end_15
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_15} :catch_17

    .line 2455
    nop

    .line 2456
    return-void

    .line 2452
    :catch_17
    move-exception v1

    .line 2453
    .local v1, "e":Ljava/lang/IllegalStateException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "addCapabilitiesCallback(IF)"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2

    .line 2443
    .end local v0    # "c":Lcom/android/ims/MmTelFeatureConnection;
    .end local v1    # "e":Ljava/lang/IllegalStateException;
    :cond_22
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "capabilities callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist addCapabilitiesCallbackForSubscription(Landroid/telephony/ims/aidl/IImsCapabilityCallback;I)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/aidl/IImsCapabilityCallback;
    .param p2, "subId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2484
    if-eqz p1, :cond_13

    .line 2487
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->addCapabilityCallbackForSubscription(Landroid/telephony/ims/aidl/IImsCapabilityCallback;I)V

    .line 2488
    const-string v0, "Capability Callback registered for subscription."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2489
    return-void

    .line 2485
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "registration callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist addEmergencyRegistrationCallbackForSubscription(Landroid/telephony/ims/aidl/IImsRegistrationCallback;I)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/aidl/IImsRegistrationCallback;
    .param p2, "subId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2411
    if-eqz p1, :cond_13

    .line 2414
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->addEmergencyRegistrationCallbackForSubscription(Landroid/telephony/ims/aidl/IImsRegistrationCallback;I)V

    .line 2415
    const-string v0, "Emergency registration Callback registered."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2417
    return-void

    .line 2412
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "emergency registration callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist addProvisioningCallbackForSubscription(Landroid/telephony/ims/aidl/IImsConfigCallback;I)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/aidl/IImsConfigCallback;
    .param p2, "subId"    # I

    .line 2532
    if-eqz p1, :cond_13

    .line 2536
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->addProvisioningCallbackForSubscription(Landroid/telephony/ims/aidl/IImsConfigCallback;I)V

    .line 2537
    const-string v0, "Capability Callback registered for subscription."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2538
    return-void

    .line 2533
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "provisioning callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist addRegistrationCallback(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;Ljava/util/concurrent/Executor;)V
    .registers 7
    .param p1, "callback"    # Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2341
    if-eqz p1, :cond_26

    .line 2346
    :try_start_2
    invoke-virtual {p1, p2}, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;->setExecutor(Ljava/util/concurrent/Executor;)V

    .line 2347
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {p1}, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;->getBinder()Landroid/telephony/ims/aidl/IImsRegistrationCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/ims/MmTelFeatureConnection;->addRegistrationCallback(Landroid/telephony/ims/aidl/IImsRegistrationCallback;)V

    .line 2348
    const-string v0, "Registration Callback registered."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V
    :try_end_19
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_19} :catch_1b

    .line 2353
    nop

    .line 2354
    return-void

    .line 2350
    :catch_1b
    move-exception v0

    .line 2351
    .local v0, "e":Ljava/lang/IllegalStateException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "addRegistrationCallback(IRIB)"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1

    .line 2342
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :cond_26
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "registration callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist addRegistrationCallbackForSubscription(Landroid/telephony/ims/aidl/IImsRegistrationCallback;I)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/aidl/IImsRegistrationCallback;
    .param p2, "subId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2380
    if-eqz p1, :cond_13

    .line 2383
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->addRegistrationCallbackForSubscription(Landroid/telephony/ims/aidl/IImsRegistrationCallback;I)V

    .line 2384
    const-string v0, "Registration Callback registered."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2386
    return-void

    .line 2381
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "registration callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist addRegistrationListener(ILcom/android/ims/ImsConnectionStateListener;)V
    .registers 3
    .param p1, "serviceClass"    # I
    .param p2, "listener"    # Lcom/android/ims/ImsConnectionStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2302
    invoke-virtual {p0, p2}, Lcom/android/ims/ImsManager;->addRegistrationListener(Lcom/android/ims/ImsConnectionStateListener;)V

    .line 2303
    return-void
.end method

.method public blacklist addRegistrationListener(Lcom/android/ims/ImsConnectionStateListener;)V
    .registers 4
    .param p1, "listener"    # Lcom/android/ims/ImsConnectionStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2315
    if-eqz p1, :cond_1b

    .line 2318
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getImsThreadExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/android/ims/ImsManager;->addRegistrationCallback(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;Ljava/util/concurrent/Executor;)V

    .line 2320
    new-instance v0, Lcom/android/ims/ImsManager$1;

    invoke-direct {v0, p0, p1}, Lcom/android/ims/ImsManager$1;-><init>(Lcom/android/ims/ImsManager;Lcom/android/ims/ImsConnectionStateListener;)V

    .line 2326
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getImsThreadExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    .line 2320
    invoke-virtual {p0, v0, v1}, Lcom/android/ims/ImsManager;->addCapabilitiesCallback(Landroid/telephony/ims/ImsMmTelManager$CapabilityCallback;Ljava/util/concurrent/Executor;)V

    .line 2327
    const-string v0, "Registration Callback registered."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2328
    return-void

    .line 2316
    :cond_1b
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "listener can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist associate(Lcom/android/ims/ImsFeatureContainer;I)V
    .registers 12
    .param p1, "c"    # Lcom/android/ims/ImsFeatureContainer;
    .param p2, "subId"    # I

    .line 3278
    if-nez p1, :cond_17

    .line 3279
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v1, p0, Lcom/android/ims/ImsManager;->mMmTelFeatureConnectionFactory:Lcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;

    iget-object v2, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v4, p2

    invoke-interface/range {v1 .. v8}, Lcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;->create(Landroid/content/Context;IILandroid/telephony/ims/aidl/IImsMmTelFeature;Landroid/telephony/ims/aidl/IImsConfig;Landroid/telephony/ims/aidl/IImsRegistration;Landroid/telephony/ims/aidl/ISipTransport;)Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    goto :goto_33

    .line 3282
    :cond_17
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v1, p0, Lcom/android/ims/ImsManager;->mMmTelFeatureConnectionFactory:Lcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;

    iget-object v2, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    iget-object v4, p1, Lcom/android/ims/ImsFeatureContainer;->imsFeature:Landroid/os/IBinder;

    .line 3283
    invoke-static {v4}, Landroid/telephony/ims/aidl/IImsMmTelFeature$Stub;->asInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsMmTelFeature;

    move-result-object v5

    iget-object v6, p1, Lcom/android/ims/ImsFeatureContainer;->imsConfig:Landroid/telephony/ims/aidl/IImsConfig;

    iget-object v7, p1, Lcom/android/ims/ImsFeatureContainer;->imsRegistration:Landroid/telephony/ims/aidl/IImsRegistration;

    iget-object v8, p1, Lcom/android/ims/ImsFeatureContainer;->sipTransport:Landroid/telephony/ims/aidl/ISipTransport;

    .line 3282
    move v4, p2

    invoke-interface/range {v1 .. v8}, Lcom/android/ims/ImsManager$MmTelFeatureConnectionFactory;->create(Landroid/content/Context;IILandroid/telephony/ims/aidl/IImsMmTelFeature;Landroid/telephony/ims/aidl/IImsConfig;Landroid/telephony/ims/aidl/IImsRegistration;Landroid/telephony/ims/aidl/ISipTransport;)Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 3286
    :goto_33
    return-void
.end method

.method protected blacklist changeMmTelCapability(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V
    .registers 9
    .param p1, "r"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2773
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2775
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changeMmTelCapability: changing capabilities for sub: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", request: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->logi(Ljava/lang/String;)V

    .line 2777
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/android/ims/MmTelFeatureConnection;->changeEnabledCapabilities(Landroid/telephony/ims/feature/CapabilityChangeRequest;Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V

    .line 2778
    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-static {v1}, Lcom/android/ims/ImsManager;->getStatsCallback(I)Lcom/android/ims/ImsManager$ImsStatsCallback;

    move-result-object v1

    .line 2779
    .local v1, "cb":Lcom/android/ims/ImsManager$ImsStatsCallback;
    if-nez v1, :cond_35

    .line 2780
    return-void

    .line 2782
    :cond_35
    invoke-virtual {p1}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->getCapabilitiesToEnable()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_56

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;

    .line 2783
    .local v3, "enabledCaps":Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;
    invoke-virtual {v3}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getCapability()I

    move-result v4

    .line 2784
    invoke-virtual {v3}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getRadioTech()I

    move-result v5

    .line 2783
    const/4 v6, 0x1

    invoke-interface {v1, v4, v5, v6}, Lcom/android/ims/ImsManager$ImsStatsCallback;->onEnabledMmTelCapabilitiesChanged(IIZ)V

    .line 2785
    .end local v3    # "enabledCaps":Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;
    goto :goto_3d

    .line 2787
    :cond_56
    invoke-virtual {p1}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->getCapabilitiesToDisable()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_77

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;

    .line 2788
    .local v3, "disabledCaps":Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;
    invoke-virtual {v3}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getCapability()I

    move-result v4

    .line 2789
    invoke-virtual {v3}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getRadioTech()I

    move-result v5

    .line 2788
    const/4 v6, 0x0

    invoke-interface {v1, v4, v5, v6}, Lcom/android/ims/ImsManager$ImsStatsCallback;->onEnabledMmTelCapabilitiesChanged(IIZ)V
    :try_end_76
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_76} :catch_79

    .line 2790
    .end local v3    # "disabledCaps":Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;
    goto :goto_5e

    .line 2797
    .end local v1    # "cb":Lcom/android/ims/ImsManager$ImsStatsCallback;
    :cond_77
    nop

    .line 2798
    return-void

    .line 2791
    :catch_79
    move-exception v1

    .line 2793
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, p1}, Lcom/android/ims/ImsManager;->changeMmTelCapabilityInternally(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 2795
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "changeMmTelCapability(CCR)"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public varargs blacklist changeMmTelCapability(ZI[I)V
    .registers 8
    .param p1, "isEnabled"    # Z
    .param p2, "capability"    # I
    .param p3, "radioTechs"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2753
    new-instance v0, Landroid/telephony/ims/feature/CapabilityChangeRequest;

    invoke-direct {v0}, Landroid/telephony/ims/feature/CapabilityChangeRequest;-><init>()V

    .line 2754
    .local v0, "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    const/4 v1, 0x0

    if-eqz p1, :cond_13

    .line 2755
    array-length v2, p3

    :goto_9
    if-ge v1, v2, :cond_1e

    aget v3, p3, v1

    .line 2756
    .local v3, "tech":I
    invoke-virtual {v0, p2, v3}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    .line 2755
    .end local v3    # "tech":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 2759
    :cond_13
    array-length v2, p3

    :goto_14
    if-ge v1, v2, :cond_1e

    aget v3, p3, v1

    .line 2760
    .restart local v3    # "tech":I
    invoke-virtual {v0, p2, v3}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 2759
    .end local v3    # "tech":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 2763
    :cond_1e
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->changeMmTelCapability(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 2764
    return-void
.end method

.method protected blacklist changeMmTelCapabilityInternally(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V
    .registers 2
    .param p1, "r"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;

    .line 2768
    return-void
.end method

.method public blacklist close()V
    .registers 2

    .line 2579
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->closeConnection()V

    .line 2580
    return-void
.end method

.method public blacklist createCallProfile(II)Landroid/telephony/ims/ImsCallProfile;
    .registers 8
    .param p1, "serviceType"    # I
    .param p2, "callType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2628
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2631
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->createCallProfile(II)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_8} :catch_9

    return-object v1

    .line 2632
    :catch_9
    move-exception v1

    .line 2633
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "createCallProfile()"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method protected blacklist createCallSession(Landroid/telephony/ims/ImsCallProfile;)Landroid/telephony/ims/ImsCallSession;
    .registers 6
    .param p1, "profile"    # Landroid/telephony/ims/ImsCallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3315
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    .line 3317
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    new-instance v1, Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v0, p1}, Lcom/android/ims/MmTelFeatureConnection;->createCallSession(Landroid/telephony/ims/ImsCallProfile;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/telephony/ims/ImsCallSession;-><init>(Lcom/android/ims/internal/IImsCallSession;)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_11} :catch_12

    return-object v1

    .line 3318
    .end local v0    # "c":Lcom/android/ims/MmTelFeatureConnection;
    :catch_12
    move-exception v0

    .line 3319
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CreateCallSession: Error, remote exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 3320
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "createCallSession()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist createOrGetSupplementaryServiceConfiguration()Lcom/android/ims/ImsUtInterface;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2594
    const-string v0, "getSupplementaryServiceConfiguration()"

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v1

    .line 2596
    .local v1, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_6
    invoke-virtual {v1}, Lcom/android/ims/MmTelFeatureConnection;->createOrGetUtInterface()Lcom/android/ims/ImsUt;

    move-result-object v2

    .line 2597
    .local v2, "iUt":Lcom/android/ims/ImsUt;
    if-eqz v2, :cond_e

    .line 2604
    nop

    .line 2605
    return-object v2

    .line 2598
    :cond_e
    new-instance v3, Lcom/android/ims/ImsException;

    const/16 v4, 0x321

    invoke-direct {v3, v0, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local v1    # "c":Lcom/android/ims/MmTelFeatureConnection;
    .end local p0    # "this":Lcom/android/ims/ImsManager;
    throw v3
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_16} :catch_16

    .line 2601
    .end local v2    # "iUt":Lcom/android/ims/ImsUt;
    .restart local v1    # "c":Lcom/android/ims/MmTelFeatureConnection;
    .restart local p0    # "this":Lcom/android/ims/ImsManager;
    :catch_16
    move-exception v2

    .line 2602
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Lcom/android/ims/ImsException;

    const/16 v4, 0x6a

    invoke-direct {v3, v0, v2, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v3
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 3808
    const-string v0, "ImsManager:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3809
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  device supports IMS = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/ims/ImsManager;->isImsSupportedOnDevice(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3810
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mPhoneId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3811
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mConfigUpdated = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/ims/ImsManager;->mConfigUpdated:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3812
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mImsServiceProxy = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3813
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mDataEnabled = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isDataEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3814
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  ignoreDataEnabledChanged = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ignore_data_enabled_changed_for_video_calls"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3817
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isGbaValid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isGbaValid()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3818
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isImsTurnOffAllowed = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/ims/ImsManager;->isImsTurnOffAllowed()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3819
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isNonTtyOrTtyOnVolteEnabled = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVolteEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3821
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isVolteEnabledByPlatform = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVolteEnabledByPlatform()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3822
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isVoImsOptInEnabled = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVoImsOptInEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3823
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isVolteProvisionedOnDevice = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVolteProvisionedOnDevice()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3824
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isEnhanced4gLteModeSettingEnabledByUser = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3825
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUser()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3824
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3826
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isVtEnabledByPlatform = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVtEnabledByPlatform()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3827
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isVtEnabledByUser = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVtEnabledByUser()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3829
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isWfcEnabledByPlatform = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatform()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3830
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isWfcEnabledByUser = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcEnabledByUser()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3831
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  getWfcMode(non-roaming) = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getWfcMode(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3832
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  getWfcMode(roaming) = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getWfcMode(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3833
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isWfcRoamingEnabledByUser = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcRoamingEnabledByUser()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3835
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isVtProvisionedOnDevice = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVtProvisionedOnDevice()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3836
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isWfcProvisionedOnDevice = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcProvisionedOnDevice()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3838
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isCrossSimEnabledByPlatform = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isCrossSimEnabledByPlatform()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3839
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isCrossSimCallingEnabledByUser = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isCrossSimCallingEnabledByUser()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3840
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  isImsOverNrEnabledByPlatform = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isImsOverNrEnabledByPlatform()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3841
    invoke-virtual {p2}, Ljava/io/PrintWriter;->flush()V

    .line 3842
    return-void
.end method

.method public blacklist factoryReset()V
    .registers 6

    .line 3515
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 3516
    .local v0, "subId":I
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->isSubIdValid(I)Z

    move-result v1

    if-nez v1, :cond_21

    .line 3517
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "factoryReset: invalid sub id, can not reset siminfo db settings; subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 3519
    return-void

    .line 3522
    :cond_21
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 3524
    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    .line 3522
    const-string v4, "volte_vt_enabled"

    invoke-interface {v1, v0, v4, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 3527
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 3529
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    .line 3527
    const-string v4, "wfc_ims_enabled"

    invoke-interface {v1, v0, v4, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 3532
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 3534
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    .line 3532
    const-string v4, "wfc_ims_mode"

    invoke-interface {v1, v0, v4, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 3537
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 3539
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    .line 3537
    const-string v4, "wfc_ims_roaming_enabled"

    invoke-interface {v1, v0, v4, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 3542
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 3544
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    .line 3542
    const-string v4, "wfc_ims_roaming_mode"

    invoke-interface {v1, v0, v4, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 3548
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 3550
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 3548
    const-string v3, "vt_ims_enabled"

    invoke-interface {v1, v0, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 3553
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 3554
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 3553
    const-string v3, "ims_rcs_uce_enabled"

    invoke-interface {v1, v0, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 3558
    :try_start_70
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->reevaluateCapabilities()V
    :try_end_73
    .catch Lcom/android/ims/ImsException; {:try_start_70 .. :try_end_73} :catch_74

    .line 3561
    goto :goto_8b

    .line 3559
    :catch_74
    move-exception v1

    .line 3560
    .local v1, "e":Lcom/android/ims/ImsException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "factoryReset, exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 3562
    .end local v1    # "e":Lcom/android/ims/ImsException;
    :goto_8b
    return-void
.end method

.method protected blacklist getBooleanCarrierConfig(Ljava/lang/String;)Z
    .registers 5
    .param p1, "key"    # Ljava/lang/String;

    .line 3149
    const/4 v0, 0x0

    .line 3150
    .local v0, "b":Landroid/os/PersistableBundle;
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz v1, :cond_f

    .line 3152
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 3154
    :cond_f
    if-eqz v0, :cond_16

    .line 3155
    invoke-virtual {v0, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 3158
    :cond_16
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    return v1
.end method

.method public blacklist getConfigInt(I)I
    .registers 3
    .param p1, "key"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3653
    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->isLocalImsConfigKey(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 3654
    invoke-virtual {p0, p1}, Lcom/android/ims/ImsManager;->getLocalImsConfigKeyInt(I)I

    move-result v0

    return v0

    .line 3656
    :cond_b
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getConfigInterface()Lcom/android/ims/ImsConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/ims/ImsConfig;->getConfigInt(I)I

    move-result v0

    return v0
.end method

.method public greylist getConfigInterface()Lcom/android/ims/ImsConfig;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2738
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2740
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getConfig()Landroid/telephony/ims/aidl/IImsConfig;

    move-result-object v1

    .line 2741
    .local v1, "config":Landroid/telephony/ims/aidl/IImsConfig;
    if-eqz v1, :cond_10

    .line 2745
    new-instance v2, Lcom/android/ims/ImsConfig;

    invoke-direct {v2, v1}, Lcom/android/ims/ImsConfig;-><init>(Landroid/telephony/ims/aidl/IImsConfig;)V

    return-object v2

    .line 2742
    :cond_10
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getConfigInterface()"

    const/16 v4, 0x83

    invoke-direct {v2, v3, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method

.method public blacklist getConfigString(I)Ljava/lang/String;
    .registers 3
    .param p1, "key"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3661
    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->isLocalImsConfigKey(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 3662
    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->getLocalImsConfigKeyString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 3664
    :cond_b
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getConfigInterface()Lcom/android/ims/ImsConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/ims/ImsConfig;->getConfigString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getEcbmInterface()Lcom/android/ims/ImsEcbm;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3388
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3389
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getEcbmInterface()Lcom/android/ims/ImsEcbm;

    move-result-object v1

    .line 3391
    .local v1, "iEcbm":Lcom/android/ims/ImsEcbm;
    if-eqz v1, :cond_b

    .line 3395
    return-object v1

    .line 3392
    :cond_b
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getEcbmInterface()"

    const/16 v4, 0x385

    invoke-direct {v2, v3, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method

.method public blacklist getImsServiceState()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3087
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3088
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getFeatureState()I

    move-result v1

    return v1
.end method

.method public blacklist getImsServiceState(Ljava/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 3123
    .local p1, "result":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getImsThreadExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda8;-><init>(Lcom/android/ims/ImsManager;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 3131
    return-void
.end method

.method protected blacklist getImsThreadExecutor()Ljava/util/concurrent/Executor;
    .registers 2

    .line 3138
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mExecutor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method protected blacklist getIntArrayCarrierConfig(Ljava/lang/String;)[I
    .registers 5
    .param p1, "key"    # Ljava/lang/String;

    .line 3191
    const/4 v0, 0x0

    .line 3192
    .local v0, "b":Landroid/os/PersistableBundle;
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz v1, :cond_f

    .line 3194
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 3196
    :cond_f
    if-eqz v0, :cond_16

    .line 3197
    invoke-virtual {v0, p1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    return-object v1

    .line 3200
    :cond_16
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    return-object v1
.end method

.method protected blacklist getIntCarrierConfig(Ljava/lang/String;)I
    .registers 5
    .param p1, "key"    # Ljava/lang/String;

    .line 3170
    const/4 v0, 0x0

    .line 3171
    .local v0, "b":Landroid/os/PersistableBundle;
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz v1, :cond_f

    .line 3173
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 3175
    :cond_f
    if-eqz v0, :cond_16

    .line 3176
    invoke-virtual {v0, p1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 3179
    :cond_16
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    return v1
.end method

.method protected blacklist getLocalImsConfigKeyInt(I)I
    .registers 5
    .param p1, "key"    # I

    .line 3692
    const/4 v0, -0x1

    .line 3694
    .local v0, "result":I
    packed-switch p1, :pswitch_data_2c

    goto :goto_a

    .line 3696
    :pswitch_5
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVoImsOptInEnabled()Z

    move-result v1

    move v0, v1

    .line 3699
    :goto_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLocalImsConfigKeInt() for key:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 3700
    return v0

    nop

    :pswitch_data_2c
    .packed-switch 0x44
        :pswitch_5
    .end packed-switch
.end method

.method protected blacklist getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3211
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/ims/ImsManager;->isImsSupportedOnDevice(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 3215
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    .line 3216
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    const/16 v1, 0x6a

    if-eqz v0, :cond_55

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->isBinderAlive()Z

    move-result v2

    if-eqz v2, :cond_55

    .line 3220
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getSubId()I

    move-result v3

    if-ne v2, v3, :cond_25

    .line 3226
    return-object v0

    .line 3221
    :cond_25
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Trying to get MmTelFeature when it is still setting up, curr subId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", target subId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3222
    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getSubId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3221
    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->logi(Ljava/lang/String;)V

    .line 3223
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "Service is still initializing"

    invoke-direct {v2, v3, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2

    .line 3217
    :cond_55
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "Service is unavailable"

    invoke-direct {v2, v3, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2

    .line 3212
    .end local v0    # "c":Lcom/android/ims/MmTelFeatureConnection;
    :cond_5d
    new-instance v0, Lcom/android/ims/ImsException;

    const-string v1, "IMS not supported on device."

    const/16 v2, 0x96

    invoke-direct {v0, v1, v2}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method public blacklist getRegistrationTech()I
    .registers 3

    .line 2556
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getRegistrationTech()I

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 2557
    :catch_d
    move-exception v0

    .line 2558
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "getRegistrationTech: no connection to ImsService."

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 2559
    const/4 v1, -0x1

    return v1
.end method

.method public blacklist getRegistrationTech(Ljava/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 2564
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getImsThreadExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/ims/ImsManager;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 2573
    return-void
.end method

.method public blacklist getSmsFormat()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3445
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getSmsFormat()Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    .line 3446
    :catch_d
    move-exception v0

    .line 3447
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "getSmsFormat()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method protected blacklist getSubId()I
    .registers 3

    .line 1550
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-interface {v0, v1}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getSubscriptionId(I)I

    move-result v0

    return v0
.end method

.method protected blacklist getVonrSetting()Z
    .registers 2

    .line 3937
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getWfcMode()I
    .registers 2

    .line 1393
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getWfcMode(Z)I

    move-result v0

    return v0
.end method

.method public blacklist getWfcMode(Z)I
    .registers 5
    .param p1, "roaming"    # Z

    .line 1443
    if-nez p1, :cond_2e

    .line 1446
    const-string v0, "editable_wfc_mode_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "carrier_default_wfc_ims_mode_int"

    if-nez v0, :cond_11

    .line 1447
    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getIntCarrierConfig(Ljava/lang/String;)I

    move-result v0

    .local v0, "setting":I
    goto :goto_17

    .line 1451
    .end local v0    # "setting":I
    :cond_11
    const-string v0, "wfc_ims_mode"

    invoke-direct {p0, v0, v1}, Lcom/android/ims/ImsManager;->getSettingFromSubscriptionManager(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1454
    .restart local v0    # "setting":I
    :goto_17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getWfcMode - setting="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    goto :goto_74

    .line 1456
    .end local v0    # "setting":I
    :cond_2e
    const-string v0, "use_wfc_home_network_mode_in_roaming_network_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 1458
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getWfcMode(Z)I

    move-result v0

    .restart local v0    # "setting":I
    goto :goto_5e

    .line 1459
    .end local v0    # "setting":I
    :cond_3c
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->overrideWfcRoamingModeWhileUsingNTN()Z

    move-result v0

    if-eqz v0, :cond_49

    .line 1460
    const-string v0, "getWfcMode (roaming) - override Wfc roaming mode to WIFI_PREFERRED"

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1462
    const/4 v0, 0x2

    .restart local v0    # "setting":I
    goto :goto_5e

    .line 1463
    .end local v0    # "setting":I
    :cond_49
    const-string v0, "editable_wfc_roaming_mode_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "carrier_default_wfc_ims_roaming_mode_int"

    if-nez v0, :cond_58

    .line 1465
    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getIntCarrierConfig(Ljava/lang/String;)I

    move-result v0

    .restart local v0    # "setting":I
    goto :goto_5e

    .line 1468
    .end local v0    # "setting":I
    :cond_58
    const-string v0, "wfc_ims_roaming_mode"

    invoke-direct {p0, v0, v1}, Lcom/android/ims/ImsManager;->getSettingFromSubscriptionManager(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1472
    .restart local v0    # "setting":I
    :goto_5e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getWfcMode (roaming) - setting="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1474
    :goto_74
    return v0
.end method

.method public blacklist invalidate()V
    .registers 2

    .line 3290
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->onRemovedOrDied()V

    .line 3291
    return-void
.end method

.method public blacklist isBusinessOnlyCallComposerEnabledByUser()Z
    .registers 5

    .line 1093
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 1094
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    const/4 v1, 0x0

    if-nez v0, :cond_13

    .line 1095
    const-string v2, "isBusinessOnlyCallComposerEnabledByUser: TelephonyManager is null"

    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1096
    return v1

    .line 1098
    :cond_13
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getCallComposerStatus()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1b

    const/4 v1, 0x1

    :cond_1b
    return v1
.end method

.method public blacklist isCallComposerEnabledByUser()Z
    .registers 4

    .line 1081
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 1082
    const-string v0, "isCallComposerEnabledByUser: TelephonyManager is null, returning false"

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1083
    return v1

    .line 1085
    :cond_b
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getCallComposerStatus()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_15

    move v1, v2

    :cond_15
    return v1
.end method

.method public blacklist isCapable(J)Z
    .registers 8
    .param p1, "capabilities"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3008
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3010
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->isCapable(J)Z

    move-result v1
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_8} :catch_9

    return v1

    .line 3011
    :catch_9
    move-exception v1

    .line 3012
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "isCapable()"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist isCrossSimCallingEnabled()Z
    .registers 6

    .line 1299
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isCrossSimCallingEnabledByUser()Z

    move-result v0

    .line 1300
    .local v0, "userEnabled":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isCrossSimEnabledByPlatform()Z

    move-result v1

    .line 1301
    .local v1, "platformEnabled":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcProvisionedOnDevice()Z

    move-result v2

    .line 1303
    .local v2, "isProvisioned":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isCrossSimCallingEnabled: platformEnabled = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", provisioned = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", userEnabled = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1306
    if-eqz v0, :cond_3e

    if-eqz v1, :cond_3e

    if-eqz v2, :cond_3e

    const/4 v3, 0x1

    goto :goto_3f

    :cond_3e
    const/4 v3, 0x0

    :goto_3f
    return v3
.end method

.method public blacklist isCrossSimCallingEnabledByUser()Z
    .registers 5

    .line 1282
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1283
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v1

    .line 1282
    const-string v2, "cross_sim_calling_enabled"

    const/4 v3, -0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v0

    .line 1287
    .local v0, "setting":I
    const/4 v1, 0x0

    if-ne v0, v3, :cond_11

    .line 1288
    return v1

    .line 1290
    :cond_11
    const/4 v2, 0x1

    if-ne v0, v2, :cond_15

    move v1, v2

    :cond_15
    return v1
.end method

.method public blacklist isCrossSimEnabledByPlatform()Z
    .registers 2

    .line 1681
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatform()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1682
    const-string v0, "carrier_cross_sim_ims_available_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 1685
    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist isDataEnabled()Z
    .registers 3

    .line 3566
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_b

    .line 3567
    const-string v0, "isDataEnabled: TelephonyManager not available, returning false..."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 3568
    const/4 v0, 0x0

    return v0

    .line 3570
    :cond_b
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 3571
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->isDataConnectionAllowed()Z

    move-result v1

    return v1
.end method

.method public blacklist isEabProvisionedOnDevice()Z
    .registers 3

    .line 931
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/ims/ImsManager;->isRcsProvisioningRequired(II)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 932
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->isEabProvisioned()Z

    move-result v0

    return v0

    .line 935
    :cond_d
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist isEnhanced4gLteModeSettingEnabledByUser()Z
    .registers 8

    .line 621
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 622
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v1

    .line 621
    const-string v2, "volte_vt_enabled"

    const/4 v3, -0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v0

    .line 624
    .local v0, "setting":I
    const-string v1, "enhanced_4g_lte_on_by_default_bool"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    .line 626
    .local v1, "onByDefault":Z
    nop

    .line 627
    const-string v2, "editable_enhanced_4g_lte_bool"

    invoke-virtual {p0, v2}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_29

    .line 628
    const-string v2, "hide_enhanced_4g_lte_bool"

    invoke-virtual {p0, v2}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_27

    goto :goto_29

    :cond_27
    move v2, v4

    goto :goto_2a

    :cond_29
    :goto_29
    move v2, v5

    .line 629
    .local v2, "isUiUnEditable":Z
    :goto_2a
    if-ne v0, v3, :cond_2e

    move v3, v5

    goto :goto_2f

    :cond_2e
    move v3, v4

    .line 634
    .local v3, "isSettingNotInitialized":Z
    :goto_2f
    if-nez v2, :cond_33

    if-eqz v3, :cond_3a

    :cond_33
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVoImsOptInEnabled()Z

    move-result v6

    if-nez v6, :cond_3a

    .line 635
    return v1

    .line 637
    :cond_3a
    if-ne v0, v5, :cond_3d

    move v4, v5

    :cond_3d
    return v4
.end method

.method protected blacklist isGbaValid()Z
    .registers 6

    .line 1706
    const-string v0, "carrier_ims_gba_required_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_5e

    .line 1708
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    const/4 v2, 0x0

    if-nez v0, :cond_14

    .line 1709
    const-string v0, "isGbaValid: TelephonyManager is null, returning false."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1710
    return v2

    .line 1712
    :cond_14
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 1713
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getIsimIst()Ljava/lang/String;

    move-result-object v3

    .line 1714
    .local v3, "efIst":Ljava/lang/String;
    if-nez v3, :cond_2a

    .line 1715
    const-string v2, "isGbaValid - ISF is NULL"

    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1716
    return v1

    .line 1718
    :cond_2a
    if-eqz v3, :cond_3c

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v1, :cond_3c

    .line 1719
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    int-to-byte v4, v4

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_3c

    goto :goto_3d

    :cond_3c
    move v1, v2

    .line 1720
    .local v1, "result":Z
    :goto_3d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isGbaValid - GBA capable="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", ISF="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1721
    return v1

    .line 1723
    .end local v0    # "tm":Landroid/telephony/TelephonyManager;
    .end local v1    # "result":Z
    .end local v3    # "efIst":Ljava/lang/String;
    :cond_5e
    return v1
.end method

.method public blacklist isImsOverNrEnabledByPlatform()Z
    .registers 5

    .line 891
    const-string v0, "carrier_nr_availabilities_int_array"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getIntArrayCarrierConfig(Ljava/lang/String;)[I

    move-result-object v0

    .line 893
    .local v0, "nrCarrierCaps":[I
    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 894
    :cond_a
    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v2

    new-instance v3, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda1;-><init>()V

    .line 895
    invoke-interface {v2, v3}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result v2

    .line 896
    .local v2, "voNrCarrierSupported":Z
    if-nez v2, :cond_1a

    return v1

    .line 897
    :cond_1a
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isGbaValid()Z

    move-result v1

    return v1
.end method

.method public blacklist isNonTtyOrTtyOnVoWifiEnabled()Z
    .registers 4

    .line 775
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isTtyOnVoWifiCapable()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 776
    return v1

    .line 779
    :cond_8
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    const-class v2, Landroid/telecom/TelecomManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    .line 780
    .local v0, "tm":Landroid/telecom/TelecomManager;
    if-nez v0, :cond_1a

    .line 781
    const-string v2, "isNonTtyOrTtyOnVoWifiEnabled: telecom not available"

    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 782
    return v1

    .line 784
    :cond_1a
    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getCurrentTtyMode()I

    move-result v2

    if-nez v2, :cond_21

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    :goto_22
    return v1
.end method

.method public blacklist isNonTtyOrTtyOnVolteEnabled()Z
    .registers 4

    .line 753
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isTtyOnVoLteCapable()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 754
    return v1

    .line 757
    :cond_8
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    const-string v2, "telecom"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    .line 758
    .local v0, "tm":Landroid/telecom/TelecomManager;
    if-nez v0, :cond_1a

    .line 759
    const-string v2, "isNonTtyOrTtyOnVolteEnabled: telecom not available"

    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 760
    return v1

    .line 762
    :cond_1a
    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getCurrentTtyMode()I

    move-result v2

    if-nez v2, :cond_21

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    :goto_22
    return v1
.end method

.method public blacklist isServiceAvailable()Z
    .registers 2

    .line 2248
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->isBinderAlive()Z

    move-result v0

    return v0
.end method

.method public blacklist isServiceReady()Z
    .registers 2

    .line 2255
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->isBinderReady()Z

    move-result v0

    return v0
.end method

.method protected blacklist isSubIdValid(I)Z
    .registers 3
    .param p1, "subId"    # I

    .line 3852
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    invoke-interface {v0, p1}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_f

    const v0, 0x7fffffff

    if-eq p1, v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method public blacklist isSuppServicesOverUtEnabledByPlatform()Z
    .registers 4

    .line 1689
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->getSimState(I)I

    move-result v0

    .line 1690
    .local v0, "cardState":I
    const/4 v1, 0x5

    const/4 v2, 0x0

    if-eq v0, v1, :cond_d

    .line 1692
    return v2

    .line 1694
    :cond_d
    const-string v1, "carrier_supports_ss_over_ut_bool"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 1695
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isGbaValid()Z

    move-result v1

    if-eqz v1, :cond_1d

    const/4 v2, 0x1

    goto :goto_1e

    :cond_1d
    nop

    .line 1694
    :goto_1e
    return v2
.end method

.method public blacklist isSupported(IILjava/util/function/Consumer;)V
    .registers 6
    .param p1, "capability"    # I
    .param p2, "transportType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 812
    .local p3, "result":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getImsThreadExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2, p1, p3}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda3;-><init>(Lcom/android/ims/ImsManager;IILjava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 859
    return-void
.end method

.method public blacklist isTtyOnVoLteCapable()Z
    .registers 2

    .line 766
    const-string v0, "carrier_volte_tty_supported_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist isTtyOnVoWifiCapable()Z
    .registers 2

    .line 788
    const-string v0, "carrier_vowifi_tty_supported_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method protected blacklist isTurnOffImsAllowedByPlatform()Z
    .registers 5

    .line 1159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.dbg.allow_ims_off"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    .line 1160
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1159
    const/4 v2, -0x1

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_2f

    .line 1161
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_28

    goto :goto_2f

    .line 1166
    :cond_28
    const-string v0, "carrier_allow_turnoff_ims_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 1163
    :cond_2f
    :goto_2f
    return v3
.end method

.method protected blacklist isVoImsOptInEnabled()Z
    .registers 5

    .line 3793
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 3794
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v1

    .line 3793
    const-string v2, "voims_opt_in_status"

    const/4 v3, -0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v0

    .line 3796
    .local v0, "setting":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_11

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    return v1
.end method

.method public blacklist isVolteEnabledByPlatform()Z
    .registers 5

    .line 868
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.dbg.volte_avail_ovr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    .line 869
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 868
    const/4 v2, -0x1

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_51

    .line 871
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_28

    goto :goto_51

    .line 876
    :cond_28
    const/16 v0, 0x44

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getLocalImsConfigKeyInt(I)I

    move-result v0

    if-ne v0, v3, :cond_31

    .line 878
    return v3

    .line 881
    :cond_31
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x1110138

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 883
    const-string v0, "carrier_volte_available_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 884
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isGbaValid()Z

    move-result v0

    if-eqz v0, :cond_4f

    goto :goto_50

    :cond_4f
    const/4 v3, 0x0

    .line 881
    :goto_50
    return v3

    .line 873
    :cond_51
    :goto_51
    return v3
.end method

.method public blacklist isVolteProvisionedOnDevice()Z
    .registers 3

    .line 920
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, Lcom/android/ims/ImsManager;->isMmTelProvisioningRequired(II)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 921
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->isVolteProvisioned()Z

    move-result v0

    return v0

    .line 924
    :cond_d
    return v1
.end method

.method public blacklist isVtEnabledByPlatform()Z
    .registers 5

    .line 1033
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.dbg.vt_avail_ovr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    .line 1034
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1033
    const/4 v2, -0x1

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_48

    .line 1035
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_28

    goto :goto_48

    .line 1040
    :cond_28
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x1110139

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 1042
    const-string v0, "carrier_vt_available_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 1043
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isGbaValid()Z

    move-result v0

    if-eqz v0, :cond_46

    goto :goto_47

    :cond_46
    const/4 v3, 0x0

    .line 1040
    :goto_47
    return v3

    .line 1037
    :cond_48
    :goto_48
    return v3
.end method

.method public blacklist isVtEnabledByUser()Z
    .registers 5

    .line 1066
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1067
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v1

    .line 1066
    const-string v2, "vt_ims_enabled"

    const/4 v3, -0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v0

    .line 1071
    .local v0, "setting":I
    const/4 v1, 0x0

    if-ne v0, v3, :cond_17

    invoke-direct {p0}, Lcom/android/ims/ImsManager;->isVtDefaultOff()Z

    move-result v2

    if-eqz v2, :cond_17

    return v1

    .line 1073
    :cond_17
    const/4 v2, 0x1

    if-eq v0, v3, :cond_1c

    if-ne v0, v2, :cond_1d

    :cond_1c
    move v1, v2

    :cond_1d
    return v1
.end method

.method public blacklist isVtProvisionedOnDevice()Z
    .registers 3

    .line 998
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/ims/ImsManager;->isMmTelProvisioningRequired(II)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 999
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->isVtProvisioned()Z

    move-result v0

    return v0

    .line 1002
    :cond_d
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist isWfcEnabledByPlatform()Z
    .registers 5

    .line 1661
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.dbg.wfc_avail_ovr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    .line 1662
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1661
    const/4 v2, -0x1

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_48

    .line 1663
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_28

    goto :goto_48

    .line 1668
    :cond_28
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x111013a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 1670
    const-string v0, "carrier_wfc_ims_available_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 1672
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isGbaValid()Z

    move-result v0

    if-eqz v0, :cond_46

    goto :goto_47

    :cond_46
    const/4 v3, 0x0

    .line 1668
    :goto_47
    return v3

    .line 1665
    :cond_48
    :goto_48
    return v3
.end method

.method public blacklist isWfcEnabledByUser()Z
    .registers 5

    .line 1191
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1192
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v1

    .line 1191
    const-string v2, "wfc_ims_enabled"

    const/4 v3, -0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v0

    .line 1196
    .local v0, "setting":I
    if-ne v0, v3, :cond_16

    .line 1197
    const-string v1, "carrier_default_wfc_ims_enabled_bool"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 1200
    :cond_16
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    return v1
.end method

.method public blacklist isWfcProvisionedOnDevice()Z
    .registers 3

    .line 964
    const-string v0, "carrier_volte_override_wfc_provisioning_bool"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 966
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVolteProvisionedOnDevice()Z

    move-result v0

    if-nez v0, :cond_10

    .line 967
    const/4 v0, 0x0

    return v0

    .line 971
    :cond_10
    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lcom/android/ims/ImsManager;->isMmTelProvisioningRequired(II)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 972
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->isWfcProvisioned()Z

    move-result v0

    return v0

    .line 975
    :cond_1c
    return v0
.end method

.method public blacklist isWfcRoamingEnabledByUser()Z
    .registers 5

    .line 1586
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1587
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v1

    .line 1586
    const-string v2, "wfc_ims_roaming_enabled"

    const/4 v3, -0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v0

    .line 1589
    .local v0, "setting":I
    if-ne v0, v3, :cond_16

    .line 1590
    const-string v1, "carrier_default_wfc_ims_roaming_enabled_bool"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 1593
    :cond_16
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    return v1
.end method

.method public blacklist makeCall(Landroid/telephony/ims/ImsCallProfile;[Ljava/lang/String;Lcom/android/ims/ImsCall$Listener;)Lcom/android/ims/ImsCall;
    .registers 8
    .param p1, "profile"    # Landroid/telephony/ims/ImsCallProfile;
    .param p2, "callees"    # [Ljava/lang/String;
    .param p3, "listener"    # Lcom/android/ims/ImsCall$Listener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2672
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makeCall :: profile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2676
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 2678
    new-instance v0, Lcom/android/ims/ImsCall;

    iget-object v1, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/android/ims/ImsCall;-><init>(Landroid/content/Context;Landroid/telephony/ims/ImsCallProfile;)V

    .line 2680
    .local v0, "call":Lcom/android/ims/ImsCall;
    invoke-virtual {v0, p3}, Lcom/android/ims/ImsCall;->setListener(Lcom/android/ims/ImsCall$Listener;)V

    .line 2681
    invoke-virtual {p0, p1}, Lcom/android/ims/ImsManager;->createCallSession(Landroid/telephony/ims/ImsCallProfile;)Landroid/telephony/ims/ImsCallSession;

    move-result-object v1

    .line 2683
    .local v1, "session":Landroid/telephony/ims/ImsCallSession;
    if-eqz p2, :cond_3a

    array-length v2, p2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3a

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->isMultiparty()Z

    move-result v2

    if-nez v2, :cond_3a

    .line 2684
    const/4 v2, 0x0

    aget-object v2, p2, v2

    invoke-virtual {v0, v1, v2}, Lcom/android/ims/ImsCall;->start(Landroid/telephony/ims/ImsCallSession;Ljava/lang/String;)V

    goto :goto_3d

    .line 2686
    :cond_3a
    invoke-virtual {v0, v1, p2}, Lcom/android/ims/ImsCall;->start(Landroid/telephony/ims/ImsCallSession;[Ljava/lang/String;)V

    .line 2689
    :goto_3d
    return-object v0
.end method

.method public blacklist notifySrvccCanceled()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3062
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3064
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->notifySrvccCanceled()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_9

    .line 3068
    nop

    .line 3069
    return-void

    .line 3065
    :catch_9
    move-exception v1

    .line 3066
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "notifySrvccCanceled"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist notifySrvccCompleted()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3036
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3038
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->notifySrvccCompleted()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_9

    .line 3042
    nop

    .line 3043
    return-void

    .line 3039
    :catch_9
    move-exception v1

    .line 3040
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "notifySrvccCompleted"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist notifySrvccFailed()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3049
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3051
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->notifySrvccFailed()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_9

    .line 3055
    nop

    .line 3056
    return-void

    .line 3052
    :catch_9
    move-exception v1

    .line 3053
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "notifySrvccFailed"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist notifySrvccStarted(Landroid/telephony/ims/aidl/ISrvccStartedCallback;)V
    .registers 7
    .param p1, "cb"    # Landroid/telephony/ims/aidl/ISrvccStartedCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3023
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3025
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0, p1}, Lcom/android/ims/MmTelFeatureConnection;->notifySrvccStarted(Landroid/telephony/ims/aidl/ISrvccStartedCallback;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_9

    .line 3029
    nop

    .line 3030
    return-void

    .line 3026
    :catch_9
    move-exception v1

    .line 3027
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "notifySrvccStarted"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist onMemoryAvailable(I)V
    .registers 6
    .param p1, "token"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3409
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1}, Lcom/android/ims/MmTelFeatureConnection;->onMemoryAvailable(I)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 3413
    nop

    .line 3414
    return-void

    .line 3410
    :catch_d
    move-exception v0

    .line 3411
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "onMemoryAvailable()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist onSmsReady()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3463
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->onSmsReady()V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 3467
    nop

    .line 3468
    return-void

    .line 3464
    :catch_d
    move-exception v0

    .line 3465
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "onSmsReady()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist open(Landroid/telephony/ims/feature/MmTelFeature$Listener;Lcom/android/ims/ImsEcbmStateListener;Lcom/android/ims/ImsExternalCallStateListener;)V
    .registers 9
    .param p1, "listener"    # Landroid/telephony/ims/feature/MmTelFeature$Listener;
    .param p2, "ecbmListener"    # Lcom/android/ims/ImsEcbmStateListener;
    .param p3, "multiEndpointListener"    # Lcom/android/ims/ImsExternalCallStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2276
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2278
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    if-eqz p1, :cond_16

    .line 2283
    :try_start_6
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/ims/MmTelFeatureConnection;->openConnection(Landroid/telephony/ims/feature/MmTelFeature$Listener;Lcom/android/ims/ImsEcbmStateListener;Lcom/android/ims/ImsExternalCallStateListener;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_9} :catch_b

    .line 2286
    nop

    .line 2287
    return-void

    .line 2284
    :catch_b
    move-exception v1

    .line 2285
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "open()"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2

    .line 2279
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_16
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "listener can\'t be null"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public blacklist queryMediaQualityStatus(I)Landroid/telephony/ims/MediaQualityStatus;
    .registers 5
    .param p1, "sessionType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3103
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3105
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0, p1}, Lcom/android/ims/MmTelFeatureConnection;->queryMediaQualityStatus(I)Landroid/telephony/ims/MediaQualityStatus;

    move-result-object v1
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_8} :catch_9

    return-object v1

    .line 3106
    :catch_9
    move-exception v1

    .line 3107
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "queryMediaQualityStatus Failed."

    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 3108
    const/4 v2, 0x0

    return-object v2
.end method

.method public blacklist queryMmTelCapability(II)Z
    .registers 9
    .param p1, "capability"    # I
    .param p2, "radioTech"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2863
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2865
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    new-instance v1, Ljava/util/concurrent/LinkedBlockingDeque;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>(I)V

    .line 2868
    .local v1, "result":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Boolean;>;"
    :try_start_a
    new-instance v2, Lcom/android/ims/ImsManager$2;

    invoke-direct {v2, p0, p1, p2, v1}, Lcom/android/ims/ImsManager$2;-><init>(Lcom/android/ims/ImsManager;IILjava/util/concurrent/BlockingQueue;)V

    invoke-virtual {v0, p1, p2, v2}, Lcom/android/ims/MmTelFeatureConnection;->queryEnabledCapabilities(IILandroid/telephony/ims/aidl/IImsCapabilityCallback;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_12} :catch_2a

    .line 2891
    nop

    .line 2894
    :try_start_13
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xbb8

    invoke-interface {v1, v3, v4, v2}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_21} :catch_22

    return v2

    .line 2895
    :catch_22
    move-exception v2

    .line 2896
    .local v2, "e":Ljava/lang/InterruptedException;
    const-string v3, "queryMmTelCapability: interrupted while waiting for response"

    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->logw(Ljava/lang/String;)V

    .line 2898
    .end local v2    # "e":Ljava/lang/InterruptedException;
    const/4 v2, 0x0

    return v2

    .line 2888
    :catch_2a
    move-exception v2

    .line 2889
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Lcom/android/ims/ImsException;

    const-string v4, "queryMmTelCapability()"

    const/16 v5, 0x6a

    invoke-direct {v3, v4, v2, v5}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v3
.end method

.method public blacklist queryMmTelCapabilityStatus(II)Z
    .registers 8
    .param p1, "capability"    # I
    .param p2, "radioTech"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2904
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2906
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getRegistrationTech()I

    move-result v1

    if-eq v1, p2, :cond_c

    .line 2907
    const/4 v1, 0x0

    return v1

    .line 2911
    :cond_c
    nop

    .line 2912
    :try_start_d
    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->queryCapabilityStatus()Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;

    move-result-object v1

    .line 2914
    .local v1, "capabilities":Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    invoke-virtual {v1, p1}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;->isCapable(I)Z

    move-result v2
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_15} :catch_16

    return v2

    .line 2915
    .end local v1    # "capabilities":Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    :catch_16
    move-exception v1

    .line 2916
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "queryMmTelCapabilityStatus()"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist registerFeatureCallback(ILcom/android/ims/internal/IImsServiceFeatureCallback;)V
    .registers 6
    .param p1, "slotId"    # I
    .param p2, "cb"    # Lcom/android/ims/internal/IImsServiceFeatureCallback;

    .line 3232
    const/4 v0, 0x3

    :try_start_1
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mBinderCache:Landroid/telephony/BinderCacheManager;

    new-instance v2, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda12;

    invoke-direct {v2, p2}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda12;-><init>(Lcom/android/ims/internal/IImsServiceFeatureCallback;)V

    invoke-virtual {v1, p2, v2}, Landroid/telephony/BinderCacheManager;->listenOnBinder(Ljava/lang/Object;Ljava/lang/Runnable;)Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/ITelephony;

    .line 3239
    .local v1, "telephony":Lcom/android/internal/telephony/ITelephony;
    if-eqz v1, :cond_14

    .line 3240
    invoke-interface {v1, p1, p2}, Lcom/android/internal/telephony/ITelephony;->registerMmTelFeatureCallback(ILcom/android/ims/internal/IImsServiceFeatureCallback;)V

    goto :goto_30

    .line 3242
    :cond_14
    invoke-interface {p2, v0}, Lcom/android/ims/internal/IImsServiceFeatureCallback;->imsFeatureRemoved(I)V
    :try_end_17
    .catch Landroid/os/ServiceSpecificException; {:try_start_1 .. :try_end_17} :catch_1f
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_17} :catch_18

    goto :goto_30

    .line 3256
    .end local v1    # "telephony":Lcom/android/internal/telephony/ITelephony;
    :catch_18
    move-exception v1

    .line 3258
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_19
    invoke-interface {p2, v0}, Lcom/android/ims/internal/IImsServiceFeatureCallback;->imsFeatureRemoved(I)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_1c} :catch_1d

    .line 3259
    :goto_1c
    goto :goto_31

    :catch_1d
    move-exception v0

    goto :goto_1c

    .line 3244
    .end local v1    # "e":Landroid/os/RemoteException;
    :catch_1f
    move-exception v1

    .line 3246
    .local v1, "e":Landroid/os/ServiceSpecificException;
    :try_start_20
    iget v2, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    packed-switch v2, :pswitch_data_32

    .line 3251
    invoke-interface {p2, v0}, Lcom/android/ims/internal/IImsServiceFeatureCallback;->imsFeatureRemoved(I)V

    goto :goto_2f

    .line 3248
    :pswitch_29
    const/4 v0, 0x2

    invoke-interface {p2, v0}, Lcom/android/ims/internal/IImsServiceFeatureCallback;->imsFeatureRemoved(I)V
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_2d} :catch_2e

    .line 3249
    goto :goto_2f

    .line 3255
    :catch_2e
    move-exception v0

    :goto_2f
    nop

    .line 3260
    .end local v1    # "e":Landroid/os/ServiceSpecificException;
    :goto_30
    nop

    .line 3261
    :goto_31
    return-void

    :pswitch_data_32
    .packed-switch 0x2
        :pswitch_29
    .end packed-switch
.end method

.method public blacklist removeCapabilitiesCallback(Landroid/telephony/ims/ImsMmTelManager$CapabilityCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/ImsMmTelManager$CapabilityCallback;

    .line 2462
    if-eqz p1, :cond_26

    .line 2467
    :try_start_2
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2468
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    invoke-virtual {p1}, Landroid/telephony/ims/ImsMmTelManager$CapabilityCallback;->getBinder()Landroid/telephony/ims/aidl/IImsCapabilityCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/ims/MmTelFeatureConnection;->removeCapabilityCallback(Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V
    :try_end_d
    .catch Lcom/android/ims/ImsException; {:try_start_2 .. :try_end_d} :catch_e

    .line 2471
    .end local v0    # "c":Lcom/android/ims/MmTelFeatureConnection;
    goto :goto_25

    .line 2469
    :catch_e
    move-exception v0

    .line 2470
    .local v0, "e":Lcom/android/ims/ImsException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception removing Capability , exception="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2472
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_25
    return-void

    .line 2463
    :cond_26
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "capabilities callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist removeCapabilitiesCallbackForSubscription(Landroid/telephony/ims/aidl/IImsCapabilityCallback;I)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/aidl/IImsCapabilityCallback;
    .param p2, "subId"    # I

    .line 2497
    if-eqz p1, :cond_e

    .line 2500
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->removeCapabilityCallbackForSubscription(Landroid/telephony/ims/aidl/IImsCapabilityCallback;I)V

    .line 2501
    return-void

    .line 2498
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "capabilities callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist removeEmergencyRegistrationCallbackForSubscription(Landroid/telephony/ims/aidl/IImsRegistrationCallback;I)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/aidl/IImsRegistrationCallback;
    .param p2, "subId"    # I

    .line 2425
    if-eqz p1, :cond_e

    .line 2428
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->removeEmergencyRegistrationCallbackForSubscription(Landroid/telephony/ims/aidl/IImsRegistrationCallback;I)V

    .line 2430
    return-void

    .line 2426
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "emergency registration callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist removeProvisioningCallbackForSubscription(Landroid/telephony/ims/aidl/IImsConfigCallback;I)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/aidl/IImsConfigCallback;
    .param p2, "subId"    # I

    .line 2547
    if-eqz p1, :cond_e

    .line 2551
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->removeProvisioningCallbackForSubscription(Landroid/telephony/ims/aidl/IImsConfigCallback;I)V

    .line 2552
    return-void

    .line 2548
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "provisioning callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist removeRegistrationCallbackForSubscription(Landroid/telephony/ims/aidl/IImsRegistrationCallback;I)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/aidl/IImsRegistrationCallback;
    .param p2, "subId"    # I

    .line 2394
    if-eqz p1, :cond_e

    .line 2397
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->removeRegistrationCallbackForSubscription(Landroid/telephony/ims/aidl/IImsRegistrationCallback;I)V

    .line 2398
    return-void

    .line 2395
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "registration callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist removeRegistrationListener(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V
    .registers 4
    .param p1, "callback"    # Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 2362
    if-eqz p1, :cond_17

    .line 2365
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {p1}, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;->getBinder()Landroid/telephony/ims/aidl/IImsRegistrationCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/ims/MmTelFeatureConnection;->removeRegistrationCallback(Landroid/telephony/ims/aidl/IImsRegistrationCallback;)V

    .line 2366
    const-string v0, "Registration callback removed."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2367
    return-void

    .line 2363
    :cond_17
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "registration callback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist removeRegistrationListener(Lcom/android/ims/ImsConnectionStateListener;)V
    .registers 4
    .param p1, "listener"    # Lcom/android/ims/ImsConnectionStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2513
    if-eqz p1, :cond_13

    .line 2517
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2518
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    invoke-virtual {p1}, Lcom/android/ims/ImsConnectionStateListener;->getBinder()Landroid/telephony/ims/aidl/IImsRegistrationCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/ims/MmTelFeatureConnection;->removeRegistrationCallback(Landroid/telephony/ims/aidl/IImsRegistrationCallback;)V

    .line 2519
    const-string v1, "Registration Callback/Listener registered."

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 2521
    return-void

    .line 2514
    .end local v0    # "c":Lcom/android/ims/MmTelFeatureConnection;
    :cond_13
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "listener can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist sendSms(IILjava/lang/String;Ljava/lang/String;Z[B)V
    .registers 15
    .param p1, "token"    # I
    .param p2, "messageRef"    # I
    .param p3, "format"    # Ljava/lang/String;
    .param p4, "smsc"    # Ljava/lang/String;
    .param p5, "isRetry"    # Z
    .param p6, "pdu"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3401
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/android/ims/MmTelFeatureConnection;

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move-object v7, p6

    invoke-virtual/range {v1 .. v7}, Lcom/android/ims/MmTelFeatureConnection;->sendSms(IILjava/lang/String;Ljava/lang/String;Z[B)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_12} :catch_14

    .line 3404
    nop

    .line 3405
    return-void

    .line 3402
    :catch_14
    move-exception v0

    .line 3403
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "sendSms()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist setConfig(II)I
    .registers 4
    .param p1, "key"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3669
    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->isLocalImsConfigKey(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 3670
    invoke-direct {p0, p1, p2}, Lcom/android/ims/ImsManager;->setLocalImsConfigKeyInt(II)I

    move-result v0

    return v0

    .line 3672
    :cond_b
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getConfigInterface()Lcom/android/ims/ImsConfig;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/ImsConfig;->setConfig(II)I

    move-result v0

    return v0
.end method

.method public blacklist setConfig(ILjava/lang/String;)I
    .registers 4
    .param p1, "key"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3677
    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->isLocalImsConfigKey(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 3678
    invoke-direct {p0, p1, p2}, Lcom/android/ims/ImsManager;->setLocalImsConfigKeyString(ILjava/lang/String;)I

    move-result v0

    return v0

    .line 3680
    :cond_b
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getConfigInterface()Lcom/android/ims/ImsConfig;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/ImsConfig;->setConfig(ILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist setCrossSimCallingEnabled(Z)V
    .registers 6
    .param p1, "enabled"    # Z

    .line 1313
    if-eqz p1, :cond_e

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcProvisionedOnDevice()Z

    move-result v0

    if-nez v0, :cond_e

    .line 1314
    const-string v0, "setCrossSimCallingEnabled: Not possible to enable WFC due to provisioning."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1315
    return-void

    .line 1317
    :cond_e
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 1318
    .local v0, "subId":I
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->isSubIdValid(I)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 1319
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCrossSimCallingEnabled: invalid sub id, can not set Cross SIM setting in siminfo db; subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1322
    return-void

    .line 1324
    :cond_2f
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1325
    invoke-static {p1}, Lcom/android/ims/ImsManager;->booleanToPropertyString(Z)Ljava/lang/String;

    move-result-object v2

    .line 1324
    const-string v3, "cross_sim_calling_enabled"

    invoke-interface {v1, v0, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 1327
    if-eqz p1, :cond_4b

    .line 1328
    :try_start_3c
    new-instance v1, Landroid/telephony/ims/feature/CapabilityChangeRequest;

    invoke-direct {v1}, Landroid/telephony/ims/feature/CapabilityChangeRequest;-><init>()V

    .line 1329
    .local v1, "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->updateCrossSimFeatureAndProvisionedValues(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 1330
    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->changeMmTelCapability(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 1331
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->turnOnIms()V

    .line 1332
    .end local v1    # "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    goto :goto_4e

    .line 1334
    :cond_4b
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->reevaluateCapabilities()V
    :try_end_4e
    .catch Lcom/android/ims/ImsException; {:try_start_3c .. :try_end_4e} :catch_4f

    .line 1338
    :goto_4e
    goto :goto_55

    .line 1336
    :catch_4f
    move-exception v1

    .line 1337
    .local v1, "e":Lcom/android/ims/ImsException;
    const-string v2, "setCrossSimCallingEnabled(): "

    invoke-direct {p0, v2, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1339
    .end local v1    # "e":Lcom/android/ims/ImsException;
    :goto_55
    return-void
.end method

.method public blacklist setEnhanced4gLteModeSetting(Z)V
    .registers 9
    .param p1, "enabled"    # Z

    .line 664
    if-eqz p1, :cond_e

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVolteProvisionedOnDevice()Z

    move-result v0

    if-nez v0, :cond_e

    .line 665
    const-string v0, "setEnhanced4gLteModeSetting: Not possible to enable VoLTE due to provisioning."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 666
    return-void

    .line 668
    :cond_e
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 669
    .local v0, "subId":I
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->isSubIdValid(I)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 670
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setEnhanced4gLteModeSetting: invalid sub id, can not set property in  siminfo db; subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 672
    return-void

    .line 675
    :cond_2f
    nop

    .line 676
    const-string v1, "editable_enhanced_4g_lte_bool"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_45

    .line 677
    const-string v1, "hide_enhanced_4g_lte_bool"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_43

    goto :goto_45

    :cond_43
    move v1, v2

    goto :goto_46

    :cond_45
    :goto_45
    move v1, v3

    .line 681
    .local v1, "isUiUnEditable":Z
    :goto_46
    if-eqz v1, :cond_54

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVoImsOptInEnabled()Z

    move-result v4

    if-nez v4, :cond_54

    .line 682
    const-string v4, "enhanced_4g_lte_on_by_default_bool"

    invoke-virtual {p0, v4}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result p1

    .line 686
    :cond_54
    iget-object v4, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    const/4 v5, -0x1

    const-string v6, "volte_vt_enabled"

    invoke-interface {v4, v0, v6, v5}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v4

    .line 689
    .local v4, "prevSetting":I
    if-eqz p1, :cond_61

    move v2, v3

    goto :goto_62

    .line 690
    :cond_61
    nop

    :goto_62
    if-ne v4, v2, :cond_6b

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->shouldForceUpdated()Z

    move-result v2

    if-nez v2, :cond_6b

    .line 692
    return-void

    .line 696
    :cond_6b
    iget-object v2, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    const-class v3, Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 697
    .local v2, "tm":Landroid/telephony/TelephonyManager;
    if-eqz v2, :cond_89

    invoke-virtual {v2, v0}, Landroid/telephony/TelephonyManager;->getCallState(I)I

    move-result v3

    if-eqz v3, :cond_89

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->shouldForceUpdated()Z

    move-result v3

    if-nez v3, :cond_89

    .line 698
    const-string v3, "setEnhanced4gLteModeSetting: failed because of in call."

    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->logi(Ljava/lang/String;)V

    .line 699
    return-void

    .line 702
    :cond_89
    iget-object v3, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 704
    invoke-static {p1}, Lcom/android/ims/ImsManager;->booleanToPropertyString(Z)Ljava/lang/String;

    move-result-object v5

    .line 702
    invoke-interface {v3, v0, v6, v5}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 706
    invoke-virtual {p0, v0, p1}, Lcom/android/ims/ImsManager;->updateVonrSetting(IZ)V

    .line 709
    if-eqz p1, :cond_ad

    .line 710
    :try_start_97
    new-instance v3, Landroid/telephony/ims/feature/CapabilityChangeRequest;

    invoke-direct {v3}, Landroid/telephony/ims/feature/CapabilityChangeRequest;-><init>()V

    .line 711
    .local v3, "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVolteEnabled()Z

    move-result v5

    .line 713
    .local v5, "isNonTty":Z
    invoke-virtual {p0, v3, v5}, Lcom/android/ims/ImsManager;->updateVoiceCellFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 714
    invoke-virtual {p0, v3, v5}, Lcom/android/ims/ImsManager;->updateVideoCallFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 715
    invoke-virtual {p0, v3}, Lcom/android/ims/ImsManager;->changeMmTelCapability(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 717
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->turnOnIms()V

    .line 718
    .end local v3    # "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    .end local v5    # "isNonTty":Z
    goto :goto_b0

    .line 720
    :cond_ad
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->reevaluateCapabilities()V
    :try_end_b0
    .catch Lcom/android/ims/ImsException; {:try_start_97 .. :try_end_b0} :catch_b1

    .line 724
    :goto_b0
    goto :goto_c8

    .line 722
    :catch_b1
    move-exception v3

    .line 723
    .local v3, "e":Lcom/android/ims/ImsException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setEnhanced4gLteModeSetting couldn\'t set config: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 725
    .end local v3    # "e":Lcom/android/ims/ImsException;
    :goto_c8
    return-void
.end method

.method public blacklist setMediaThreshold(ILandroid/telephony/ims/MediaThreshold;)V
    .registers 6
    .param p1, "sessionType"    # I
    .param p2, "threshold"    # Landroid/telephony/ims/MediaThreshold;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3093
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3095
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->setMediaThreshold(ILandroid/telephony/ims/MediaThreshold;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    .line 3098
    goto :goto_e

    .line 3096
    :catch_8
    move-exception v1

    .line 3097
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "setMediaThreshold Failed."

    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 3099
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_e
    return-void
.end method

.method public blacklist setOfferedRtpHeaderExtensionTypes(Ljava/util/Set;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/telephony/ims/RtpHeaderExtensionType;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2649
    .local p1, "types":Ljava/util/Set;, "Ljava/util/Set<Landroid/telephony/ims/RtpHeaderExtensionType;>;"
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2652
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0, p1}, Lcom/android/ims/MmTelFeatureConnection;->changeOfferedRtpHeaderExtensionTypes(Ljava/util/Set;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_9

    .line 2656
    nop

    .line 2657
    return-void

    .line 2653
    :catch_9
    move-exception v1

    .line 2654
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "setOfferedRtpHeaderExtensionTypes()"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist setRttEnabled(Z)V
    .registers 3
    .param p1, "enabled"    # Z

    .line 2925
    if-eqz p1, :cond_6

    .line 2927
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->setEnhanced4gLteModeSetting(Z)V

    .line 2929
    :cond_6
    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->setRttConfig(Z)V

    .line 2930
    return-void
.end method

.method public blacklist setSmsListener(Landroid/telephony/ims/aidl/IImsSmsListener;)V
    .registers 6
    .param p1, "listener"    # Landroid/telephony/ims/aidl/IImsSmsListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3454
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1}, Lcom/android/ims/MmTelFeatureConnection;->setSmsListener(Landroid/telephony/ims/aidl/IImsSmsListener;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 3458
    nop

    .line 3459
    return-void

    .line 3455
    :catch_d
    move-exception v0

    .line 3456
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "setSmsListener()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist setTerminalBasedCallWaitingStatus(Z)V
    .registers 7
    .param p1, "enabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2985
    const-string v0, "setTerminalBasedCallWaitingStatus()"

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v1

    .line 2987
    .local v1, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_6
    invoke-virtual {v1, p1}, Lcom/android/ims/MmTelFeatureConnection;->setTerminalBasedCallWaitingStatus(Z)V
    :try_end_9
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_9} :catch_14
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_9} :catch_b

    .line 3000
    nop

    .line 3001
    return-void

    .line 2997
    :catch_b
    move-exception v2

    .line 2998
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Lcom/android/ims/ImsException;

    const/16 v4, 0x6a

    invoke-direct {v3, v0, v2, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v3

    .line 2988
    .end local v2    # "e":Landroid/os/RemoteException;
    :catch_14
    move-exception v2

    .line 2989
    .local v2, "se":Landroid/os/ServiceSpecificException;
    iget v3, v2, Landroid/os/ServiceSpecificException;->errorCode:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_22

    .line 2991
    new-instance v3, Lcom/android/ims/ImsException;

    const/16 v4, 0x96

    invoke-direct {v3, v0, v2, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v3

    .line 2994
    :cond_22
    new-instance v3, Lcom/android/ims/ImsException;

    const/16 v4, 0x67

    invoke-direct {v3, v0, v2, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v3
.end method

.method public blacklist setTtyMode(I)V
    .registers 6
    .param p1, "ttyMode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2936
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isTtyOnVoLteCapable()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_d

    if-nez p1, :cond_b

    goto :goto_d

    :cond_b
    move v0, v1

    goto :goto_e

    :cond_d
    :goto_d
    move v0, v2

    .line 2939
    .local v0, "isNonTtyOrTtyOnVolteEnabled":Z
    :goto_e
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isTtyOnVoWifiCapable()Z

    move-result v3

    if-nez v3, :cond_16

    if-nez p1, :cond_17

    :cond_16
    move v1, v2

    .line 2942
    .local v1, "isNonTtyOrTtyOnWifiEnabled":Z
    :cond_17
    new-instance v2, Landroid/telephony/ims/feature/CapabilityChangeRequest;

    invoke-direct {v2}, Landroid/telephony/ims/feature/CapabilityChangeRequest;-><init>()V

    .line 2943
    .local v2, "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    invoke-virtual {p0, v2, v0}, Lcom/android/ims/ImsManager;->updateVoiceCellFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 2944
    invoke-virtual {p0, v2, v0}, Lcom/android/ims/ImsManager;->updateVideoCallFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 2945
    invoke-direct {p0, v2, v1}, Lcom/android/ims/ImsManager;->updateVoiceWifiFeatureAndProvisionedValues(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 2947
    invoke-virtual {p0, v2}, Lcom/android/ims/ImsManager;->changeMmTelCapability(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 2948
    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->isImsNeeded(Landroid/telephony/ims/feature/CapabilityChangeRequest;)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 2950
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->turnOnIms()V

    .line 2952
    :cond_31
    return-void
.end method

.method public blacklist setUiTTYMode(Landroid/content/Context;ILandroid/os/Message;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uiTtyMode"    # I
    .param p3, "onComplete"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2970
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 2972
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0, p2, p3}, Lcom/android/ims/MmTelFeatureConnection;->setUiTTYMode(ILandroid/os/Message;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_9

    .line 2976
    nop

    .line 2977
    return-void

    .line 2973
    :catch_9
    move-exception v1

    .line 2974
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "setTTYMode()"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist setVonrSetting(Z)Z
    .registers 3
    .param p1, "enabled"    # Z

    .line 3944
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist setVtSetting(Z)V
    .registers 6
    .param p1, "enabled"    # Z

    .line 1119
    if-eqz p1, :cond_e

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVtProvisionedOnDevice()Z

    move-result v0

    if-nez v0, :cond_e

    .line 1120
    const-string v0, "setVtSetting: Not possible to enable Vt due to provisioning."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1121
    return-void

    .line 1124
    :cond_e
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 1125
    .local v0, "subId":I
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->isSubIdValid(I)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 1126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setVtSetting: sub id invalid, skip modifying vt state in subinfo db; subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1128
    return-void

    .line 1130
    :cond_2f
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1131
    invoke-static {p1}, Lcom/android/ims/ImsManager;->booleanToPropertyString(Z)Ljava/lang/String;

    move-result-object v2

    .line 1130
    const-string v3, "vt_ims_enabled"

    invoke-interface {v1, v0, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 1133
    if-eqz p1, :cond_4f

    .line 1134
    :try_start_3c
    new-instance v1, Landroid/telephony/ims/feature/CapabilityChangeRequest;

    invoke-direct {v1}, Landroid/telephony/ims/feature/CapabilityChangeRequest;-><init>()V

    .line 1135
    .local v1, "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVolteEnabled()Z

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/android/ims/ImsManager;->updateVideoCallFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 1136
    invoke-virtual {p0, v1}, Lcom/android/ims/ImsManager;->changeMmTelCapability(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 1138
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->turnOnIms()V

    .line 1139
    .end local v1    # "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    goto :goto_52

    .line 1141
    :cond_4f
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->reevaluateCapabilities()V
    :try_end_52
    .catch Lcom/android/ims/ImsException; {:try_start_3c .. :try_end_52} :catch_53

    .line 1148
    :goto_52
    goto :goto_59

    .line 1143
    :catch_53
    move-exception v1

    .line 1147
    .local v1, "e":Lcom/android/ims/ImsException;
    const-string v2, "setVtSetting(b): "

    invoke-direct {p0, v2, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1149
    .end local v1    # "e":Lcom/android/ims/ImsException;
    :goto_59
    return-void
.end method

.method public blacklist setWfcMode(I)V
    .registers 3
    .param p1, "wfcMode"    # I

    .line 1415
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/android/ims/ImsManager;->setWfcMode(IZ)V

    .line 1416
    return-void
.end method

.method public blacklist setWfcMode(IZ)V
    .registers 7
    .param p1, "wfcMode"    # I
    .param p2, "roaming"    # Z

    .line 1516
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 1517
    .local v0, "subId":I
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->isSubIdValid(I)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 1518
    if-nez p2, :cond_2e

    .line 1519
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWfcMode(i,b) - setting="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1520
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1521
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 1520
    const-string v3, "wfc_ims_mode"

    invoke-interface {v1, v0, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_66

    .line 1523
    :cond_2e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWfcMode(i,b) (roaming) - setting="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1524
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1525
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 1524
    const-string v3, "wfc_ims_roaming_mode"

    invoke-interface {v1, v0, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_66

    .line 1528
    :cond_50
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWfcMode(i,b): invalid sub id, skip setting setting in siminfo db; subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1532
    :goto_66
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-nez v1, :cond_70

    .line 1533
    const-string v1, "setWfcMode: TelephonyManager is null, can not set WFC."

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1534
    return-void

    .line 1536
    :cond_70
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v1

    .line 1540
    .local v1, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->isNetworkRoaming()Z

    move-result v2

    if-ne p2, v2, :cond_83

    .line 1541
    invoke-direct {p0, p1}, Lcom/android/ims/ImsManager;->setWfcModeInternal(I)V

    .line 1543
    :cond_83
    return-void
.end method

.method public blacklist setWfcNonPersistent(ZI)V
    .registers 6
    .param p1, "enabled"    # Z
    .param p2, "wfcMode"    # I

    .line 1352
    const/4 v0, 0x1

    if-eqz p1, :cond_5

    move v1, p2

    goto :goto_6

    :cond_5
    move v1, v0

    .line 1354
    .local v1, "imsWfcModeFeatureValue":I
    :goto_6
    :try_start_6
    filled-new-array {v0}, [I

    move-result-object v2

    invoke-virtual {p0, p1, v0, v2}, Lcom/android/ims/ImsManager;->changeMmTelCapability(ZI[I)V

    .line 1357
    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->setWfcModeInternal(I)V

    .line 1360
    if-eqz p1, :cond_19

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcRoamingEnabledByUser()Z

    move-result v2

    if-eqz v2, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->setWfcRoamingSettingInternal(Z)V

    .line 1363
    if-eqz p1, :cond_27

    .line 1364
    const-string v0, "setWfcNonPersistent() : turnOnIms"

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1366
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->turnOnIms()V
    :try_end_27
    .catch Lcom/android/ims/ImsException; {:try_start_6 .. :try_end_27} :catch_28

    .line 1370
    :cond_27
    goto :goto_2e

    .line 1368
    :catch_28
    move-exception v0

    .line 1369
    .local v0, "e":Lcom/android/ims/ImsException;
    const-string v2, "setWfcNonPersistent(): "

    invoke-direct {p0, v2, v0}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1371
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_2e
    return-void
.end method

.method public blacklist setWfcRoamingSetting(Z)V
    .registers 6
    .param p1, "enabled"    # Z

    .line 1613
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v1

    .line 1614
    invoke-static {p1}, Lcom/android/ims/ImsManager;->booleanToPropertyString(Z)Ljava/lang/String;

    move-result-object v2

    .line 1613
    const-string v3, "wfc_ims_roaming_enabled"

    invoke-interface {v0, v1, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 1617
    invoke-virtual {p0, p1}, Lcom/android/ims/ImsManager;->setWfcRoamingSettingInternal(Z)V

    .line 1618
    return-void
.end method

.method protected blacklist setWfcRoamingSettingInternal(Z)V
    .registers 5
    .param p1, "enabled"    # Z

    .line 1622
    if-eqz p1, :cond_4

    .line 1623
    const/4 v0, 0x1

    goto :goto_5

    .line 1624
    :cond_4
    const/4 v0, 0x0

    :goto_5
    nop

    .line 1625
    .local v0, "value":I
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getImsThreadExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/android/ims/ImsManager$$ExternalSyntheticLambda5;-><init>(Lcom/android/ims/ImsManager;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 1633
    return-void
.end method

.method public blacklist setWfcSetting(Z)V
    .registers 7
    .param p1, "enabled"    # Z

    .line 1230
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/android/ims/enterprise/MotoDevicePolicyDelegate;->isWifiCallingControlRestricted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1231
    const-string v0, "ImsManager"

    const-string v1, "setWfcSetting is restricted by IT admin"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1232
    return-void

    .line 1236
    :cond_10
    if-eqz p1, :cond_1e

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isWfcProvisionedOnDevice()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 1237
    const-string v0, "setWfcSetting: Not possible to enable WFC due to provisioning."

    invoke-direct {p0, v0}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1238
    return-void

    .line 1240
    :cond_1e
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 1241
    .local v0, "subId":I
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->isSubIdValid(I)Z

    move-result v1

    if-nez v1, :cond_3f

    .line 1242
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWfcSetting: invalid sub id, can not set WFC setting in siminfo db; subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1244
    return-void

    .line 1248
    :cond_3f
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    const-class v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 1249
    .local v1, "tm":Landroid/telephony/TelephonyManager;
    if-eqz v1, :cond_57

    invoke-virtual {v1, v0}, Landroid/telephony/TelephonyManager;->getCallState(I)I

    move-result v2

    if-eqz v2, :cond_57

    .line 1250
    const-string v2, "setWfcSetting: failed because of in call."

    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->logi(Ljava/lang/String;)V

    .line 1251
    return-void

    .line 1254
    :cond_57
    iget-object v2, p0, Lcom/android/ims/ImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1255
    invoke-static {p1}, Lcom/android/ims/ImsManager;->booleanToPropertyString(Z)Ljava/lang/String;

    move-result-object v3

    .line 1254
    const-string v4, "wfc_ims_enabled"

    invoke-interface {v2, v0, v4, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 1258
    if-eqz p1, :cond_77

    .line 1259
    :try_start_64
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVoWifiEnabled()Z

    move-result v2

    .line 1260
    .local v2, "isNonTtyWifi":Z
    new-instance v3, Landroid/telephony/ims/feature/CapabilityChangeRequest;

    invoke-direct {v3}, Landroid/telephony/ims/feature/CapabilityChangeRequest;-><init>()V

    .line 1261
    .local v3, "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    invoke-direct {p0, v3, v2}, Lcom/android/ims/ImsManager;->updateVoiceWifiFeatureAndProvisionedValues(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 1262
    invoke-virtual {p0, v3}, Lcom/android/ims/ImsManager;->changeMmTelCapability(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V

    .line 1264
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->turnOnIms()V

    .line 1265
    .end local v2    # "isNonTtyWifi":Z
    .end local v3    # "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    goto :goto_7a

    .line 1267
    :cond_77
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->reevaluateCapabilities()V
    :try_end_7a
    .catch Lcom/android/ims/ImsException; {:try_start_64 .. :try_end_7a} :catch_7b

    .line 1271
    :goto_7a
    goto :goto_92

    .line 1269
    :catch_7b
    move-exception v2

    .line 1270
    .local v2, "e":Lcom/android/ims/ImsException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setWfcSetting: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1273
    .end local v2    # "e":Lcom/android/ims/ImsException;
    :goto_92
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->updateViWifiFeatureValue()V

    .line 1275
    return-void
.end method

.method protected blacklist shouldEnableImsForIR()Z
    .registers 2

    .line 2086
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist shouldForceUpdated()Z
    .registers 2

    .line 728
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist shouldProcessCall(Z[Ljava/lang/String;)I
    .registers 7
    .param p1, "isEmergency"    # Z
    .param p2, "numbers"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3485
    :try_start_0
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3486
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->shouldProcessCall(Z[Ljava/lang/String;)I

    move-result v1
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return v1

    .line 3487
    .end local v0    # "c":Lcom/android/ims/MmTelFeatureConnection;
    :catch_9
    move-exception v0

    .line 3488
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "shouldProcessCall()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist takeCall(Lcom/android/ims/internal/IImsCallSession;Lcom/android/ims/ImsCall$Listener;)Lcom/android/ims/ImsCall;
    .registers 7
    .param p1, "session"    # Lcom/android/ims/internal/IImsCallSession;
    .param p2, "listener"    # Lcom/android/ims/ImsCall$Listener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2702
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 2704
    const/4 v0, 0x0

    if-eqz p1, :cond_3d

    .line 2709
    :try_start_6
    new-instance v1, Lcom/android/ims/ImsCall;

    iget-object v2, p0, Lcom/android/ims/ImsManager;->mContext:Landroid/content/Context;

    invoke-interface {p1}, Lcom/android/ims/internal/IImsCallSession;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsCall;-><init>(Landroid/content/Context;Landroid/telephony/ims/ImsCallProfile;)V

    .line 2711
    .local v1, "call":Lcom/android/ims/ImsCall;
    new-instance v2, Landroid/telephony/ims/ImsCallSession;

    invoke-direct {v2, p1}, Landroid/telephony/ims/ImsCallSession;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    invoke-virtual {v1, v2}, Lcom/android/ims/ImsCall;->attachSession(Landroid/telephony/ims/ImsCallSession;)V

    .line 2712
    invoke-virtual {v1, p2}, Lcom/android/ims/ImsCall;->setListener(Lcom/android/ims/ImsCall$Listener;)V

    .line 2714
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->ignoreAlreadyTerminatedIncomingCallBeforeRegisteringListener()Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 2717
    invoke-virtual {v1}, Lcom/android/ims/ImsCall;->getSession()Landroid/telephony/ims/ImsCallSession;

    move-result-object v2

    invoke-static {v2}, Lcom/android/ims/ImsCall;->isSessionAlive(Landroid/telephony/ims/ImsCallSession;)Z

    move-result v2

    if-eqz v2, :cond_2d

    goto :goto_3a

    .line 2718
    :cond_2d
    const-string v2, "takeCall : ImsCallSession is not alive"

    invoke-direct {p0, v2}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 2719
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "takeCall() : ImsCallSession is not alive"

    invoke-direct {v2, v3, v0}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsManager;
    .end local p1    # "session":Lcom/android/ims/internal/IImsCallSession;
    .end local p2    # "listener":Lcom/android/ims/ImsCall$Listener;
    throw v2

    .line 2723
    .restart local p0    # "this":Lcom/android/ims/ImsManager;
    .restart local p1    # "session":Lcom/android/ims/internal/IImsCallSession;
    .restart local p2    # "listener":Lcom/android/ims/ImsCall$Listener;
    :cond_3a
    :goto_3a
    return-object v1

    .line 2724
    .end local v1    # "call":Lcom/android/ims/ImsCall;
    :catchall_3b
    move-exception v1

    goto :goto_47

    .line 2705
    :cond_3d
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No pending session for the call"

    const/16 v3, 0x6b

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsManager;
    .end local p1    # "session":Lcom/android/ims/internal/IImsCallSession;
    .end local p2    # "listener":Lcom/android/ims/ImsCall$Listener;
    throw v1
    :try_end_47
    .catchall {:try_start_6 .. :try_end_47} :catchall_3b

    .line 2725
    .local v1, "t":Ljava/lang/Throwable;
    .restart local p0    # "this":Lcom/android/ims/ImsManager;
    .restart local p1    # "session":Lcom/android/ims/internal/IImsCallSession;
    .restart local p2    # "listener":Lcom/android/ims/ImsCall$Listener;
    :goto_47
    const-string v2, "takeCall caught: "

    invoke-direct {p0, v2, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2726
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "takeCall()"

    invoke-direct {v2, v3, v1, v0}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist triggerDeregistration(I)V
    .registers 7
    .param p1, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3077
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    move-result-object v0

    .line 3079
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    :try_start_4
    invoke-virtual {v0, p1}, Lcom/android/ims/MmTelFeatureConnection;->triggerDeregistration(I)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_9

    .line 3083
    nop

    .line 3084
    return-void

    .line 3080
    :catch_9
    move-exception v1

    .line 3081
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "triggerDeregistration"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method protected blacklist turnOffIms()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3376
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->disableIms(I)V

    .line 3377
    return-void
.end method

.method protected blacklist turnOnIms()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3361
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget v1, p0, Lcom/android/ims/ImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->enableIms(I)V

    .line 3362
    return-void
.end method

.method public blacklist unregisterFeatureCallback(Lcom/android/ims/internal/IImsServiceFeatureCallback;)V
    .registers 5
    .param p1, "cb"    # Lcom/android/ims/internal/IImsServiceFeatureCallback;

    .line 3266
    :try_start_0
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mBinderCache:Landroid/telephony/BinderCacheManager;

    invoke-virtual {v0, p1}, Landroid/telephony/BinderCacheManager;->removeRunnable(Ljava/lang/Object;)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/ITelephony;

    .line 3267
    .local v0, "telephony":Lcom/android/internal/telephony/ITelephony;
    if-eqz v0, :cond_d

    .line 3268
    invoke-interface {v0, p1}, Lcom/android/internal/telephony/ITelephony;->unregisterImsFeatureCallback(Lcom/android/ims/internal/IImsServiceFeatureCallback;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_d} :catch_e

    .line 3273
    .end local v0    # "telephony":Lcom/android/internal/telephony/ITelephony;
    :cond_d
    goto :goto_29

    .line 3270
    :catch_e
    move-exception v0

    .line 3272
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterImsFeatureCallback (MMTEL), RemoteException: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 3274
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_29
    return-void
.end method

.method public blacklist updateFeatureCapabilities(J)V
    .registers 4
    .param p1, "capabilities"    # J

    .line 3119
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1, p2}, Lcom/android/ims/MmTelFeatureConnection;->updateFeatureCapabilities(J)V

    .line 3120
    return-void
.end method

.method public blacklist updateFeatureState(I)V
    .registers 3
    .param p1, "state"    # I

    .line 3114
    iget-object v0, p0, Lcom/android/ims/ImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v0, p1}, Lcom/android/ims/MmTelFeatureConnection;->updateFeatureState(I)V

    .line 3115
    return-void
.end method

.method public blacklist updateImsServiceConfig()V
    .registers 4

    .line 1783
    :try_start_0
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getSubId()I

    move-result v0

    .line 1784
    .local v0, "subId":I
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsManager;->isSubIdValid(I)Z

    move-result v1

    if-nez v1, :cond_10

    .line 1785
    const-string v1, "updateImsServiceConfig: invalid sub id, skipping!"

    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;)V

    .line 1786
    return-void

    .line 1788
    :cond_10
    iget-object v1, p0, Lcom/android/ims/ImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    const-string v2, "ims."

    .line 1789
    invoke-virtual {v1, v2, v0}, Landroid/telephony/CarrierConfigManager;->getConfigByComponentForSubId(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object v1

    .line 1791
    .local v1, "imsCarrierConfigs":Landroid/os/PersistableBundle;
    invoke-direct {p0, v1}, Lcom/android/ims/ImsManager;->updateImsCarrierConfigs(Landroid/os/PersistableBundle;)V

    .line 1792
    invoke-direct {p0}, Lcom/android/ims/ImsManager;->reevaluateCapabilities()V

    .line 1793
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/android/ims/ImsManager;->mConfigUpdated:Z
    :try_end_21
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_21} :catch_22

    .line 1797
    .end local v0    # "subId":I
    .end local v1    # "imsCarrierConfigs":Landroid/os/PersistableBundle;
    goto :goto_2b

    .line 1794
    :catch_22
    move-exception v0

    .line 1795
    .local v0, "e":Lcom/android/ims/ImsException;
    const-string v1, "updateImsServiceConfig: "

    invoke-direct {p0, v1, v0}, Lcom/android/ims/ImsManager;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1796
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/ims/ImsManager;->mConfigUpdated:Z

    .line 1798
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_2b
    return-void
.end method

.method protected blacklist updateViWifiFeatureValue()V
    .registers 1

    .line 3953
    return-void
.end method

.method protected blacklist updateVideoCallFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V
    .registers 14
    .param p1, "request"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;
    .param p2, "isNonTty"    # Z

    .line 1931
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVtEnabledByPlatform()Z

    move-result v0

    .line 1932
    .local v0, "available":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVtEnabledByUser()Z

    move-result v1

    .line 1933
    .local v1, "vtEnabled":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUser()Z

    move-result v2

    .line 1934
    .local v2, "advancedEnabled":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isDataEnabled()Z

    move-result v3

    .line 1935
    .local v3, "isDataEnabled":Z
    const-string v4, "ignore_data_enabled_changed_for_video_calls"

    invoke-virtual {p0, v4}, Lcom/android/ims/ImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v4

    .line 1937
    .local v4, "ignoreDataEnabledChanged":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVtProvisionedOnDevice()Z

    move-result v5

    .line 1940
    .local v5, "isProvisioned":Z
    const/4 v6, 0x0

    if-eqz v0, :cond_2b

    if-eqz v1, :cond_2b

    if-eqz p2, :cond_2b

    if-eqz v5, :cond_2b

    if-eqz v2, :cond_2b

    if-nez v4, :cond_29

    if-eqz v3, :cond_2b

    :cond_29
    const/4 v7, 0x1

    goto :goto_2c

    :cond_2b
    move v7, v6

    .line 1942
    .local v7, "isLteFeatureOn":Z
    :goto_2c
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isImsOverNrEnabledByPlatform()Z

    move-result v8

    .line 1944
    .local v8, "nrAvailable":Z
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "updateVideoCallFeatureValue: available = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", vtenabled = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", advancedCallEnabled = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", nonTTY = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", data enabled = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", provisioned = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", isLteFeatureOn = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", nrAvailable = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1953
    const/4 v9, 0x2

    if-eqz v7, :cond_93

    .line 1954
    invoke-virtual {p1, v9, v6}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_96

    .line 1959
    :cond_93
    invoke-virtual {p1, v9, v6}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 1965
    :goto_96
    const/4 v6, 0x3

    if-eqz v7, :cond_9f

    if-eqz v8, :cond_9f

    .line 1966
    invoke-virtual {p1, v9, v6}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_a2

    .line 1970
    :cond_9f
    invoke-virtual {p1, v9, v6}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 1974
    :goto_a2
    return-void
.end method

.method protected blacklist updateVoiceCellFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V
    .registers 14
    .param p1, "request"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;
    .param p2, "isNonTty"    # Z

    .line 1879
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVolteEnabledByPlatform()Z

    move-result v0

    .line 1880
    .local v0, "available":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUser()Z

    move-result v1

    .line 1881
    .local v1, "enabled":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isVolteProvisionedOnDevice()Z

    move-result v2

    .line 1884
    .local v2, "isProvisioned":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->shouldEnableImsForIR()Z

    move-result v3

    .line 1885
    .local v3, "enableImsForIR":Z
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v0, :cond_1e

    if-eqz v1, :cond_1e

    if-eqz p2, :cond_1e

    if-eqz v2, :cond_1e

    if-eqz v3, :cond_1e

    move v6, v5

    goto :goto_1f

    :cond_1e
    move v6, v4

    .line 1888
    .local v6, "voLteFeatureOn":Z
    :goto_1f
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->isImsOverNrEnabledByPlatform()Z

    move-result v7

    .line 1890
    .local v7, "voNrAvailable":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getVonrSetting()Z

    move-result v8

    .line 1893
    .local v8, "isVonrEnabled":Z
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "updateVoiceCellFeatureValue: available = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", enabled = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", nonTTY = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", provisioned = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", voLteFeatureOn = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", voNrAvailable = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lcom/android/ims/ImsManager;->log(Ljava/lang/String;)V

    .line 1900
    if-eqz v6, :cond_75

    .line 1901
    invoke-virtual {p1, v5, v4}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_78

    .line 1905
    :cond_75
    invoke-virtual {p1, v5, v4}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 1910
    :goto_78
    const/4 v4, 0x3

    if-eqz v6, :cond_83

    if-eqz v7, :cond_83

    if-eqz v8, :cond_83

    .line 1915
    invoke-virtual {p1, v5, v4}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_86

    .line 1919
    :cond_83
    invoke-virtual {p1, v5, v4}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 1923
    :goto_86
    return-void
.end method

.method protected blacklist updateVonrSetting(IZ)V
    .registers 3
    .param p1, "subId"    # I
    .param p2, "enabled"    # Z

    .line 3941
    return-void
.end method
