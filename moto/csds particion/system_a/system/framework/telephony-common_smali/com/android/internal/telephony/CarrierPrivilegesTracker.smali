.class public Lcom/android/internal/telephony/CarrierPrivilegesTracker;
.super Landroid/os/Handler;
.source "CarrierPrivilegesTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;
    }
.end annotation


# static fields
.field private static final blacklist CLEAR_UICC_RULES_DELAY_MILLIS:J

.field private static final blacklist TAG:Ljava/lang/String; = "CarrierPrivilegesTracker"


# instance fields
.field private final blacklist mCachedUids:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

.field private final blacklist mCarrierConfigRules:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/UiccAccessRule;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mClearUiccRulesUptimeMillis:J

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mInstalledPackageCerts:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mPackageManager:Landroid/content/pm/PackageManager;

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private blacklist mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mPrivilegedPackageInfoLock.readLock()",
            "mPrivilegedPackageInfoLock.writeLock()"
        }
    .end annotation
.end field

.field private final blacklist mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSimIsReadyButNotLoaded:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mPrivilegedPackageInfoLock.readLock()",
            "mPrivilegedPackageInfoLock.writeLock()"
        }
    .end annotation
.end field

.field private final blacklist mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final blacklist mTelephonyRegistryManager:Landroid/telephony/TelephonyRegistryManager;

.field private blacklist mTestOverrideCarrierServicePackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mTestOverrideRules:Ljava/util/List;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/UiccAccessRule;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mUiccRules:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/UiccAccessRule;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mUserManager:Landroid/os/UserManager;


# direct methods
.method public static synthetic blacklist $r8$lambda$BUG9f5Dd0V4Ppvzb0mCn5MJgYN4(Lcom/android/internal/telephony/CarrierPrivilegesTracker;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->lambda$new$0(IIII)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPackageManager(Lcom/android/internal/telephony/CarrierPrivilegesTracker;)Landroid/content/pm/PackageManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smgetObfuscatedPackages(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getObfuscatedPackages(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 116
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->CLEAR_UICC_RULES_DELAY_MILLIS:J

    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Looper;Lcom/android/internal/telephony/Phone;Landroid/content/Context;)V
    .registers 6
    .param p1    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 341
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 186
    new-instance p1, Lcom/android/internal/telephony/LocalLog;

    const/16 v0, 0x40

    invoke-direct {p1, v0}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 188
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCarrierConfigRules:Ljava/util/List;

    .line 190
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mUiccRules:Ljava/util/List;

    const/4 p1, 0x0

    .line 195
    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTestOverrideRules:Ljava/util/List;

    .line 196
    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTestOverrideCarrierServicePackage:Ljava/lang/String;

    .line 198
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mInstalledPackageCerts:Ljava/util/Map;

    .line 200
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCachedUids:Ljava/util/Map;

    .line 205
    new-instance p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 207
    new-instance p1, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    invoke-direct {p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    const-wide/16 v0, -0x1

    .line 212
    iput-wide v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mClearUiccRulesUptimeMillis:J

    const/4 p1, 0x0

    .line 222
    iput-boolean p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mSimIsReadyButNotLoaded:Z

    .line 278
    new-instance p1, Lcom/android/internal/telephony/CarrierPrivilegesTracker$1;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker$1;-><init>(Lcom/android/internal/telephony/CarrierPrivilegesTracker;)V

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 342
    iput-object p3, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mContext:Landroid/content/Context;

    .line 343
    iput-object p2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 344
    invoke-virtual {p3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 345
    const-string p2, "user"

    invoke-virtual {p3, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/UserManager;

    iput-object p2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mUserManager:Landroid/os/UserManager;

    .line 346
    const-string p2, "carrier_config"

    .line 347
    invoke-virtual {p3, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/CarrierConfigManager;

    iput-object p2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 349
    new-instance v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/CarrierPrivilegesTracker;)V

    new-instance v1, Lcom/android/internal/telephony/CarrierPrivilegesTracker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/CarrierPrivilegesTracker;)V

    invoke-virtual {p2, v0, v1}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    .line 352
    const-string p2, "phone"

    invoke-virtual {p3, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/TelephonyManager;

    iput-object p2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 353
    const-string p2, "telephony_registry"

    .line 355
    invoke-virtual {p3, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/TelephonyRegistryManager;

    iput-object p2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTelephonyRegistryManager:Landroid/telephony/TelephonyRegistryManager;

    .line 357
    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2}, Landroid/content/IntentFilter;-><init>()V

    .line 358
    const-string v0, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-virtual {p2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 359
    const-string v0, "android.telephony.action.SIM_APPLICATION_STATE_CHANGED"

    invoke-virtual {p2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 360
    invoke-virtual {p3, p1, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 362
    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2}, Landroid/content/IntentFilter;-><init>()V

    .line 363
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 364
    const-string v0, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {p2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 365
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 366
    const-string v0, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {p2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 370
    const-string v0, "package"

    invoke-virtual {p2, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 371
    invoke-virtual {p3, p1, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 p1, 0x7

    .line 373
    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private blacklist getCarrierConfigRules(I)Ljava/util/List;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/telephony/UiccAccessRule;",
            ">;"
        }
    .end annotation

    .line 443
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mContext:Landroid/content/Context;

    const-string v0, "carrier_certificate_string_array"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    .line 444
    invoke-static {p0, p1, v1}, Landroid/telephony/CarrierConfigManager;->getCarrierConfigSubset(Landroid/content/Context;I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    .line 447
    invoke-static {p0}, Landroid/telephony/CarrierConfigManager;->isConfigForIdentifiedCarrier(Landroid/os/PersistableBundle;)Z

    move-result p1

    if-nez p1, :cond_15

    .line 448
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 452
    :cond_15
    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1e

    .line 454
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 456
    :cond_1e
    invoke-static {p0}, Landroid/telephony/UiccAccessRule;->decodeRulesFromCarrierConfig([Ljava/lang/String;)[Landroid/telephony/UiccAccessRule;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getCarrierService(Ljava/util/Set;)Landroid/util/Pair;
    .registers 6
    .param p1    # Ljava/util/Set;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1031
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.service.carrier.CarrierService"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 1034
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 1035
    invoke-static {v1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getPackageName(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;

    move-result-object v1

    .line 1036
    iget-object v3, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTestOverrideCarrierServicePackage:Ljava/lang/String;

    if-eqz v3, :cond_2e

    .line 1037
    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2e

    goto :goto_12

    .line 1041
    :cond_2e
    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    goto :goto_36

    :cond_35
    move-object v1, v2

    :goto_36
    if-nez v1, :cond_43

    .line 1047
    new-instance p0, Landroid/util/Pair;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_51

    .line 1048
    :cond_43
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getPackageUid(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {p1, v1, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object p0, p1

    :goto_51
    return-object p0
.end method

.method private blacklist getCurrentPrivilegedPackagesForAllUsers()Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;
    .registers 8
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 708
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 709
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 710
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 711
    iget-object v3, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mInstalledPackageCerts:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_60

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 712
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Set;

    invoke-direct {p0, v5, v6}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getPackagePrivilegedStatus(Ljava/lang/String;Ljava/util/Set;)I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_48

    const/4 v6, 0x2

    if-eq v5, v6, :cond_3f

    const/4 v6, 0x3

    if-eq v5, v6, :cond_3f

    goto :goto_19

    .line 716
    :cond_3f
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 719
    :cond_48
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 721
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {p0, v4, v5}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getUidsForPackage(Ljava/lang/String;Z)Ljava/util/Set;

    move-result-object v4

    .line 720
    invoke-interface {v2, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_19

    .line 725
    :cond_60
    new-instance v3, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    .line 728
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getCarrierService(Ljava/util/Set;)Landroid/util/Pair;

    move-result-object p0

    invoke-direct {v3, v1, v2, p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;-><init>(Ljava/util/Set;Ljava/util/Set;Landroid/util/Pair;)V

    return-object v3
.end method

.method private static blacklist getObfuscatedPackages(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/lang/String;
    .registers 6
    .param p0    # Ljava/util/Collection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/util/function/Function;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Ljava/util/function/Function<",
            "TT;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 632
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "{"

    const-string v2, "}"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 633
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 634
    invoke-interface {p1, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_f

    .line 636
    :cond_23
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static blacklist getPackageName(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;
    .registers 2
    .param p0    # Landroid/content/pm/ResolveInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1023
    iget-object v0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v0, :cond_7

    iget-object p0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    return-object p0

    .line 1024
    :cond_7
    iget-object v0, p0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-eqz v0, :cond_e

    iget-object p0, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    return-object p0

    .line 1025
    :cond_e
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    if-eqz p0, :cond_15

    iget-object p0, p0, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    return-object p0

    :cond_15
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist getPackagePrivilegedStatus(Ljava/lang/String;Ljava/util/Set;)I
    .registers 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/Set;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 741
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 743
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTestOverrideRules:Ljava/util/List;

    const/4 v2, 0x2

    if-eqz v1, :cond_2c

    .line 744
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/UiccAccessRule;

    .line 745
    invoke-virtual {v3, v0, p1}, Landroid/telephony/UiccAccessRule;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_19

    return v2

    .line 750
    :cond_2c
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mUiccRules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_32
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/UiccAccessRule;

    .line 751
    invoke-virtual {v3, v0, p1}, Landroid/telephony/UiccAccessRule;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_32

    return v2

    .line 755
    :cond_45
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCarrierConfigRules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/UiccAccessRule;

    .line 756
    invoke-virtual {v2, v0, p1}, Landroid/telephony/UiccAccessRule;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 757
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTestOverrideCarrierServicePackage:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_67

    const/4 p0, 0x3

    goto :goto_68

    :cond_67
    const/4 p0, 0x1

    :goto_68
    return p0

    :cond_69
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist getPackageUid(Ljava/lang/String;)I
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 794
    :try_start_0
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result p0
    :try_end_7
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_1f

    .line 796
    :catch_8
    sget-object p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unable to find uid for package "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :goto_1f
    return p0
.end method

.method private blacklist getSimRules()Ljava/util/List;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/telephony/UiccAccessRule;",
            ">;"
        }
    .end annotation

    .line 515
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->hasIccCard(I)Z

    move-result v0

    if-nez v0, :cond_11

    .line 516
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 519
    :cond_11
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getUiccPort()Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object v0

    if-nez v0, :cond_38

    .line 521
    sget-object v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Null UiccPort, but hasIccCard was present for phoneId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 523
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 521
    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 527
    :cond_38
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccPort;->getUiccProfile()Lcom/android/internal/telephony/uicc/UiccProfile;

    move-result-object v0

    if-nez v0, :cond_5d

    .line 529
    sget-object v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Null UiccProfile, but hasIccCard was true for phoneId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 531
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 529
    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 534
    :cond_5d
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccProfile;->getCarrierPrivilegeAccessRules()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getUidsForPackage(Ljava/lang/String;Z)Ljava/util/Set;
    .registers 8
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
            "Z)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    if-eqz p2, :cond_7

    .line 770
    iget-object p2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCachedUids:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 772
    :cond_7
    iget-object p2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCachedUids:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_18

    .line 773
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCachedUids:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0

    .line 776
    :cond_18
    new-instance p2, Landroid/util/ArraySet;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/util/ArraySet;-><init>(I)V

    .line 777
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v0}, Landroid/os/UserManager;->getUsers()Ljava/util/List;

    move-result-object v0

    .line 778
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_69

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/UserInfo;

    .line 779
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    .line 781
    :try_start_3c
    iget-object v2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v2, p1, v1}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_49
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3c .. :try_end_49} :catch_4a

    goto :goto_28

    .line 784
    :catch_4a
    sget-object v2, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to find uid for package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " and user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_28

    .line 787
    :cond_69
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCachedUids:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method

.method private blacklist handleCarrierConfigUpdated(II)V
    .registers 7

    .line 423
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    if-eq p2, v0, :cond_9

    return-void

    .line 425
    :cond_9
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v1, -0x1

    if-eq p1, v1, :cond_12

    .line 431
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getCarrierConfigRules(I)Ljava/util/List;

    move-result-object v0

    .line 434
    :cond_12
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarrierConfigUpdated: subId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " slotIndex="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " updated CarrierConfig rules="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    .line 438
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCarrierConfigRules:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->maybeUpdateRulesAndNotifyRegistrants(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private blacklist handleClearUiccRules()V
    .registers 3

    const-wide/16 v0, -0x1

    .line 508
    iput-wide v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mClearUiccRulesUptimeMillis:J

    const/16 v0, 0x9

    .line 509
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 510
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mUiccRules:Ljava/util/List;

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->maybeUpdateRulesAndNotifyRegistrants(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private blacklist handleInitializeTracker()V
    .registers 3

    .line 593
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCarrierConfigRules:Ljava/util/List;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getCarrierConfigRules(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 596
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mUiccRules:Ljava/util/List;

    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getSimRules()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 599
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->refreshInstalledPackageCache()V

    .line 602
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->maybeUpdatePrivilegedPackagesAndNotifyRegistrants()V

    .line 604
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Initializing state: CarrierConfig rules="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCarrierConfigRules:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " SIM-loaded rules="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mUiccRules:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 614
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist handlePackageAddedReplacedOrChanged(Ljava/lang/String;)V
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-nez p1, :cond_3

    return-void

    .line 542
    :cond_3
    :try_start_3
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    const v1, 0x28008000

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1
    :try_end_c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_c} :catch_19

    .line 548
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->updateCertsForPackage(Landroid/content/pm/PackageInfo;)V

    .line 552
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getUidsForPackage(Ljava/lang/String;Z)Ljava/util/Set;

    .line 559
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->maybeUpdatePrivilegedPackagesAndNotifyRegistrants()V

    return-void

    :catch_19
    move-exception p0

    .line 544
    sget-object v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error getting installed package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private blacklist handlePackageRemovedOrDisabledByUser(Ljava/lang/String;)V
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-nez p1, :cond_3

    return-void

    .line 579
    :cond_3
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mInstalledPackageCerts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCachedUids:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_14

    goto :goto_18

    .line 588
    :cond_14
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->maybeUpdatePrivilegedPackagesAndNotifyRegistrants()V

    return-void

    .line 580
    :cond_18
    :goto_18
    sget-object p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown package was uninstalled or disabled by user: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist handleSetTestOverrideCarrierServicePackage(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 863
    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTestOverrideCarrierServicePackage:Ljava/lang/String;

    .line 864
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->refreshInstalledPackageCache()V

    .line 865
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->maybeUpdatePrivilegedPackagesAndNotifyRegistrants()V

    return-void
.end method

.method private blacklist handleSetTestOverrideRules(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-nez p1, :cond_6

    const/4 p1, 0x0

    .line 870
    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTestOverrideRules:Ljava/util/List;

    goto :goto_24

    .line 871
    :cond_6
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 872
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTestOverrideRules:Ljava/util/List;

    goto :goto_24

    .line 874
    :cond_13
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/telephony/UiccAccessRule;->decodeRulesFromCarrierConfig([Ljava/lang/String;)[Landroid/telephony/UiccAccessRule;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTestOverrideRules:Ljava/util/List;

    .line 880
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->refreshInstalledPackageCache()V

    .line 882
    :goto_24
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->maybeUpdatePrivilegedPackagesAndNotifyRegistrants()V

    return-void
.end method

.method private blacklist handleSimStateChanged(II)V
    .registers 7

    .line 460
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    if-eq p1, v0, :cond_9

    return-void

    .line 462
    :cond_9
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 464
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 p1, 0x5

    if-ne p2, p1, :cond_19

    const/4 p1, 0x1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    .line 466
    :goto_1a
    :try_start_1a
    iput-boolean p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mSimIsReadyButNotLoaded:Z
    :try_end_1c
    .catchall {:try_start_1a .. :try_end_1c} :catchall_8e

    .line 468
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/16 p1, 0xa

    if-ne p2, p1, :cond_34

    .line 473
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    const-string p2, "SIM fully loaded, handleUiccAccessRulesLoaded."

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    .line 474
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->handleUiccAccessRulesLoaded()V

    goto :goto_8d

    .line 476
    :cond_34
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mUiccRules:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_86

    iget-wide v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mClearUiccRulesUptimeMillis:J

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-nez p1, :cond_86

    .line 479
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->CLEAR_UICC_RULES_DELAY_MILLIS:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mClearUiccRulesUptimeMillis:J

    const/16 p1, 0x9

    .line 480
    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    iget-wide v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mClearUiccRulesUptimeMillis:J

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 482
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SIM is gone, simState="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Landroid/telephony/TelephonyManager;->simStateToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". Delay "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 483
    invoke-virtual {p2, v2, v3}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " seconds to clear UICC rules."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 482
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    goto :goto_8d

    .line 486
    :cond_86
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    const-string p1, "Ignore SIM gone event while UiccRules is empty or waiting to be emptied."

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    :goto_8d
    return-void

    :catchall_8e
    move-exception p1

    .line 468
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 469
    throw p1
.end method

.method private blacklist handleUiccAccessRulesLoaded()V
    .registers 5

    const-wide/16 v0, -0x1

    .line 493
    iput-wide v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mClearUiccRulesUptimeMillis:J

    const/16 v0, 0x9

    .line 494
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 496
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getSimRules()Ljava/util/List;

    move-result-object v0

    .line 497
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UiccAccessRules loaded: updated SIM-loaded rules="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    .line 499
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mUiccRules:Ljava/util/List;

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->maybeUpdateRulesAndNotifyRegistrants(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private synthetic blacklist lambda$new$0(IIII)V
    .registers 5

    .line 350
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->handleCarrierConfigUpdated(II)V

    return-void
.end method

.method private blacklist maybeUpdatePrivilegedPackagesAndNotifyRegistrants()V
    .registers 6

    .line 651
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getCurrentPrivilegedPackagesForAllUsers()Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    move-result-object v0

    .line 657
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 659
    :try_start_d
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_f8

    if-eqz v1, :cond_1f

    .line 672
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 661
    :cond_1f
    :try_start_1f
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Privileged packages info changed. New state = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    .line 664
    iget-object v1, v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mPackageNames:Ljava/util/Set;

    iget-object v2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v2, v2, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mPackageNames:Ljava/util/Set;

    .line 665
    invoke-interface {v1, v2}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 667
    iget-object v2, v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mUids:Ljava/util/Set;

    iget-object v3, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v3, v3, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mUids:Ljava/util/Set;

    .line 668
    invoke-interface {v2, v3}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    .line 669
    iget-object v3, v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mCarrierService:Landroid/util/Pair;

    iget-object v4, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v4, v4, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mCarrierService:Landroid/util/Pair;

    invoke-virtual {v3, v4}, Landroid/util/Pair;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_57
    .catchall {:try_start_1f .. :try_end_57} :catchall_f8

    xor-int/lit8 v3, v3, 0x1

    .line 672
    iget-object v4, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v4}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 675
    iget-object v4, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v4}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 677
    :try_start_6b
    iput-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;
    :try_end_6d
    .catchall {:try_start_6b .. :try_end_6d} :catchall_ed

    .line 679
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 682
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    if-nez v1, :cond_83

    if-eqz v2, :cond_9e

    .line 685
    :cond_83
    :try_start_83
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTelephonyRegistryManager:Landroid/telephony/TelephonyRegistryManager;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 686
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    iget-object v2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v2, v2, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mPackageNames:Ljava/util/Set;

    .line 687
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iget-object v4, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v4, v4, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mUids:Ljava/util/Set;

    .line 688
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    .line 685
    invoke-virtual {v0, v1, v2, v4}, Landroid/telephony/TelephonyRegistryManager;->notifyCarrierPrivilegesChanged(ILjava/util/Set;Ljava/util/Set;)V

    :cond_9e
    if-eqz v3, :cond_be

    .line 692
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTelephonyRegistryManager:Landroid/telephony/TelephonyRegistryManager;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    iget-object v2, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v2, v2, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mCarrierService:Landroid/util/Pair;

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    .line 694
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 692
    invoke-virtual {v0, v1, v3, v2}, Landroid/telephony/TelephonyRegistryManager;->notifyCarrierServiceChanged(ILjava/lang/String;I)V
    :try_end_bb
    .catchall {:try_start_83 .. :try_end_bb} :catchall_bc

    goto :goto_be

    :catchall_bc
    move-exception v0

    goto :goto_e3

    .line 697
    :cond_be
    :goto_be
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 701
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 702
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 703
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mContext:Landroid/content/Context;

    .line 702
    invoke-static {v0, v1, v2, p0}, Lcom/android/internal/telephony/CarrierAppUtils;->disableCarrierAppsUntilPrivileged(Ljava/lang/String;Landroid/telephony/TelephonyManager;ILandroid/content/Context;)V

    return-void

    .line 697
    :goto_e3
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 698
    throw v0

    :catchall_ed
    move-exception v0

    .line 679
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 680
    throw v0

    :catchall_f8
    move-exception v0

    .line 672
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 673
    throw v0
.end method

.method private blacklist maybeUpdateRulesAndNotifyRegistrants(Ljava/util/List;Ljava/util/List;)V
    .registers 4
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/UiccAccessRule;",
            ">;",
            "Ljava/util/List<",
            "Landroid/telephony/UiccAccessRule;",
            ">;)V"
        }
    .end annotation

    .line 641
    invoke-interface {p1, p2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 643
    :cond_7
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 644
    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 646
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->maybeUpdatePrivilegedPackagesAndNotifyRegistrants()V

    return-void
.end method

.method private blacklist refreshInstalledPackageCache()V
    .registers 4

    .line 618
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    sget-object v1, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    .line 620
    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    const v2, 0x28008000

    .line 619
    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getInstalledPackagesAsUser(II)Ljava/util/List;

    move-result-object v0

    .line 621
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 622
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->updateCertsForPackage(Landroid/content/pm/PackageInfo;)V

    .line 625
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getUidsForPackage(Ljava/lang/String;Z)Ljava/util/Set;

    goto :goto_13

    :cond_29
    return-void
.end method

.method private blacklist updateCertsForPackage(Landroid/content/pm/PackageInfo;)V
    .registers 7
    .param p1    # Landroid/content/pm/PackageInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 563
    new-instance v0, Landroid/util/ArraySet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(I)V

    .line 564
    invoke-static {p1}, Landroid/telephony/UiccAccessRule;->getSignatures(Landroid/content/pm/PackageInfo;)Ljava/util/List;

    move-result-object v1

    .line 565
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/Signature;

    .line 566
    const-string v3, "SHA-1"

    invoke-static {v2, v3}, Landroid/telephony/UiccAccessRule;->getCertHash(Landroid/content/pm/Signature;Ljava/lang/String;)[B

    move-result-object v3

    .line 567
    invoke-static {v3}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 569
    const-string v3, "SHA-256"

    invoke-static {v2, v3}, Landroid/telephony/UiccAccessRule;->getCertHash(Landroid/content/pm/Signature;Ljava/lang/String;)[B

    move-result-object v2

    .line 570
    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 573
    :cond_3f
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mInstalledPackageCerts:Ljava/util/Map;

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6
    .param p1    # Ljava/io/FileDescriptor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 805
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarrierPrivilegesTracker - phoneId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 806
    const-string v0, "CarrierPrivilegesTracker - Log Begin ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 807
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 808
    const-string p1, "CarrierPrivilegesTracker - Log End ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 809
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 811
    :try_start_32
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "CarrierPrivilegesTracker - Privileged package info: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 814
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mSimIsReadyButNotLoaded: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mSimIsReadyButNotLoaded:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_5e
    .catchall {:try_start_32 .. :try_end_5e} :catchall_c0

    .line 816
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 818
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "CarrierPrivilegesTracker - Test-override rules: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mTestOverrideRules:Ljava/util/List;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 819
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "CarrierPrivilegesTracker - SIM-loaded rules: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mUiccRules:Ljava/util/List;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 820
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "CarrierPrivilegesTracker - Carrier config rules: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mCarrierConfigRules:Ljava/util/List;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 828
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mClearUiccRulesUptimeMillis: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mClearUiccRulesUptimeMillis:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    :catchall_c0
    move-exception p1

    .line 816
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 817
    throw p1
.end method

.method public blacklist getCarrierPackageNamesForIntent(Landroid/content/Intent;)Ljava/util/List;
    .registers 6
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 984
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 986
    :try_start_9
    iget-boolean v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mSimIsReadyButNotLoaded:Z

    if-eqz v0, :cond_1e

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_1b

    .line 988
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_1b
    move-exception p1

    goto/16 :goto_ad

    :cond_1e
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 993
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 994
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 995
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 996
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 997
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->queryIntentContentProviders(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1000
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 1004
    :try_start_5a
    iget-boolean p1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mSimIsReadyButNotLoaded:Z

    if-eqz p1, :cond_6e

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1
    :try_end_62
    .catchall {:try_start_5a .. :try_end_62} :catchall_6c

    .line 1016
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_6c
    move-exception p1

    goto :goto_a3

    .line 1006
    :cond_6e
    :try_start_6e
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    .line 1007
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_77
    :goto_77
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_94

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 1008
    invoke-static {v1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getPackageName(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_77

    .line 1010
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getCarrierPrivilegeStatusForPackage(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-ne v3, v2, :cond_77

    .line 1011
    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_77

    .line 1014
    :cond_94
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_99
    .catchall {:try_start_6e .. :try_end_99} :catchall_6c

    .line 1016
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :goto_a3
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 1017
    throw p1

    .line 988
    :goto_ad
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 989
    throw p1
.end method

.method public blacklist getCarrierPrivilegeStatusForPackage(Ljava/lang/String;)I
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 894
    :cond_4
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 896
    :try_start_d
    iget-boolean v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mSimIsReadyButNotLoaded:Z
    :try_end_f
    .catchall {:try_start_d .. :try_end_f} :catchall_3b

    if-eqz v1, :cond_1c

    .line 904
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, -0x1

    return p0

    .line 898
    :cond_1c
    :try_start_1c
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v1, v1, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mPackageNames:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1
    :try_end_24
    .catchall {:try_start_1c .. :try_end_24} :catchall_3b

    if-eqz p1, :cond_31

    .line 904
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, 0x1

    return p0

    :cond_31
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v0

    :catchall_3b
    move-exception p1

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 905
    throw p1
.end method

.method public blacklist getCarrierPrivilegeStatusForUid(I)I
    .registers 3

    .line 929
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 931
    :try_start_9
    iget-boolean v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mSimIsReadyButNotLoaded:Z
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_3c

    if-eqz v0, :cond_18

    .line 939
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, -0x1

    return p0

    .line 933
    :cond_18
    :try_start_18
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v0, v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mUids:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1
    :try_end_24
    .catchall {:try_start_18 .. :try_end_24} :catchall_3c

    if-eqz p1, :cond_31

    .line 939
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, 0x1

    return p0

    :cond_31
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, 0x0

    return p0

    :catchall_3c
    move-exception p1

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 940
    throw p1
.end method

.method public blacklist getCarrierServicePackageName()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 950
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 954
    :try_start_9
    iget-boolean v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mSimIsReadyButNotLoaded:Z
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_2a

    if-eqz v0, :cond_18

    .line 958
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, 0x0

    return-object p0

    .line 956
    :cond_18
    :try_start_18
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v0, v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mCarrierService:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_2a

    .line 958
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_2a
    move-exception v0

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 959
    throw v0
.end method

.method public blacklist getCarrierServicePackageUid()I
    .registers 2

    .line 968
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 970
    :try_start_9
    iget-boolean v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mSimIsReadyButNotLoaded:Z
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_2e

    if-eqz v0, :cond_18

    .line 974
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p0, -0x1

    return p0

    .line 972
    :cond_18
    :try_start_18
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v0, v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mCarrierService:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_24
    .catchall {:try_start_18 .. :try_end_24} :catchall_2e

    .line 974
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v0

    :catchall_2e
    move-exception v0

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 975
    throw v0
.end method

.method public blacklist getPackagesWithCarrierPrivileges()Ljava/util/Set;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 911
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 913
    :try_start_9
    iget-boolean v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mSimIsReadyButNotLoaded:Z

    if-eqz v0, :cond_14

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    goto :goto_1c

    :catchall_12
    move-exception v0

    goto :goto_26

    .line 914
    :cond_14
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfo:Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;

    iget-object v0, v0, Lcom/android/internal/telephony/CarrierPrivilegesTracker$PrivilegedPackageInfo;->mPackageNames:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_9 .. :try_end_1c} :catchall_12

    .line 916
    :goto_1c
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :goto_26
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->mPrivilegedPackageInfoLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 917
    throw v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 378
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_52

    .line 416
    sget-object p0, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received unknown msg type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_51

    .line 411
    :pswitch_1e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 412
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->handleSetTestOverrideCarrierServicePackage(Ljava/lang/String;)V

    goto :goto_51

    .line 407
    :pswitch_26
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->handleUiccAccessRulesLoaded()V

    goto :goto_51

    .line 403
    :pswitch_2a
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->handleClearUiccRules()V

    goto :goto_51

    .line 398
    :pswitch_2e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 399
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->handleSetTestOverrideRules(Ljava/lang/String;)V

    goto :goto_51

    .line 394
    :pswitch_36
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->handleInitializeTracker()V

    goto :goto_51

    .line 389
    :pswitch_3a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 390
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->handlePackageRemovedOrDisabledByUser(Ljava/lang/String;)V

    goto :goto_51

    .line 384
    :pswitch_42
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 385
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->handlePackageAddedReplacedOrChanged(Ljava/lang/String;)V

    goto :goto_51

    .line 380
    :pswitch_4a
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->handleSimStateChanged(II)V

    :goto_51
    return-void

    :pswitch_data_52
    .packed-switch 0x4
        :pswitch_4a
        :pswitch_42
        :pswitch_3a
        :pswitch_36
        :pswitch_2e
        :pswitch_2a
        :pswitch_26
        :pswitch_1e
    .end packed-switch
.end method

.method public blacklist onUiccAccessRulesLoaded()V
    .registers 2

    const/16 v0, 0xa

    .line 504
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public blacklist setTestOverrideCarrierPrivilegeRules(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    const/16 v0, 0x8

    .line 841
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public blacklist setTestOverrideCarrierServicePackage(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    const/16 v0, 0xb

    .line 857
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
