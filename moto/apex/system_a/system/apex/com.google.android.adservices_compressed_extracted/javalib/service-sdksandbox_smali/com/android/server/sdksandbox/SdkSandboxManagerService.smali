.class public Lcom/android/server/sdksandbox/SdkSandboxManagerService;
.super Landroid/app/sdksandbox/ISdkSandboxManager$Stub;
.source "SdkSandboxManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;,
        Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;,
        Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;,
        Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;,
        Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;,
        Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;,
        Lcom/android/server/sdksandbox/SdkSandboxManagerService$Lifecycle;,
        Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;
    }
.end annotation


# static fields
.field static final DEFAULT_ACTIVITY_ALLOWED_ACTIONS:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final DEFAULT_CONTENTPROVIDER_ALLOWED_AUTHORITIES:Landroid/util/ArraySet;

.field static final DUMP_AD_SERVICES_MESSAGE_HANDLED_BY_AD_SERVICES_ITSELF:Ljava/lang/String; = "Don\'t need to dump AdServices as it\'s available as adservices_manager"


# instance fields
.field private final mActivityManager:Landroid/app/ActivityManager;

.field private final mActivityManagerLocal:Lcom/android/server/am/ActivityManagerLocal;

.field private mAdServicesManager:Landroid/os/IBinder;

.field private mAdServicesManagerPublished:Z

.field private final mCallingInfosWithDeathRecipients:Landroid/util/ArrayMap;

.field private final mContext:Landroid/content/Context;

.field private mCurrentUserId:I

.field private final mHandler:Landroid/os/Handler;

.field private final mHeldInterfaces:Landroid/util/ArrayMap;

.field private mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

.field private final mLoadSdkSessions:Landroid/util/ArrayMap;

.field private final mLock:Ljava/lang/Object;

.field private mPackageAddedBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mPackageAddedBroadcastReceiverLock:Ljava/lang/Object;

.field private final mRunningInstrumentations:Ljava/util/Set;

.field private final mSandboxBindingCallbacks:Landroid/util/ArrayMap;

.field private final mSandboxLifecycleCallbacks:Landroid/util/ArrayMap;

.field private final mSdkSandboxPulledAtoms:Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;

.field private final mSdkSandboxRestrictionManager:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

.field private final mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

.field private final mSdkSandboxStatsdLogger:Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;

.field private final mSdkSandboxStorageManager:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

.field private final mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

.field private final mSyncDataCallbacks:Landroid/util/ArrayMap;

.field private final mUidImportanceListener:Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;


# direct methods
.method public static synthetic $r8$lambda$G1aY-UbJd7hCHNNJRbe-Vnj4WRI(Lcom/android/server/sdksandbox/CallingInfo;)Landroid/util/ArrayMap;
    .registers 1

    .line 696
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$GXegGJcDuJboPCHj38MaKlXdsww(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->lambda$onUserUnlocking$4(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$NkW1kiy0tLacNuuuCHvS_FOwQEM(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/ArrayList;
    .registers 1

    .line 1015
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$VpeUHjiN68bbmm4VvZ1RSPYfcPQ(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->lambda$registerForAppDeath$0(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZRfF3k13gEPdw6xI5HYbHqfNl94(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->lambda$onUserUnlocking$5(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$mq4DpizrpaOewSPF9YpRw5k_8bk(Lcom/android/server/sdksandbox/CallingInfo;)Landroid/util/ArrayMap;
    .registers 1

    .line 894
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmActivityManager(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/app/ActivityManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mActivityManager:Landroid/app/ActivityManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallingInfosWithDeathRecipients(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCallingInfosWithDeathRecipients:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSandboxBindingCallbacks(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxBindingCallbacks:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSdkSandboxPulledAtoms(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxPulledAtoms:Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSdkSandboxStorageManager(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxStorageManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStorageManager:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmServiceProvider(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcomputeSdkStorage(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/sdksandbox/ISdkSandboxService;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->computeSdkStorage(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/sdksandbox/ISdkSandboxService;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceAllowedToStartOrBindService(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->enforceAllowedToStartOrBindService(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetActivityAllowlist(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)Landroid/util/ArraySet;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getActivityAllowlist(I)Landroid/util/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetBroadcastReceiverAllowlist(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)Landroid/util/ArraySet;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getBroadcastReceiverAllowlist(I)Landroid/util/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetContentProviderAllowlist(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)Landroid/util/ArraySet;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getContentProviderAllowlist(I)Landroid/util/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetEffectiveTargetSdkVersion(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getEffectiveTargetSdkVersion(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetRegisteredAppOwnedSdkSandboxInterfacesForApp(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/ArrayList;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getRegisteredAppOwnedSdkSandboxInterfacesForApp(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetSdkSandboxApplicationInfoForInstrumentation(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/pm/ApplicationInfo;Z)Landroid/content/pm/ApplicationInfo;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getSdkSandboxApplicationInfoForInstrumentation(Landroid/content/pm/ApplicationInfo;Z)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleSandboxLifecycleCallbacksLocked(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->handleSandboxLifecycleCallbacksLocked(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minvalidateCachePostW(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->invalidateCachePostW(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minvalidateCachePreW(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->invalidateCachePreW(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misInstrumentationRunning(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isInstrumentationRunning(Lcom/android/server/sdksandbox/CallingInfo;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misSdkSandboxAllowedToStartActivities(Lcom/android/server/sdksandbox/SdkSandboxManagerService;II)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isSdkSandboxAllowedToStartActivities(II)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mloadSdkForService(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/LoadSdkSession;Lcom/android/sdksandbox/ISdkSandboxService;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->loadSdkForService(Lcom/android/server/sdksandbox/LoadSdkSession;Lcom/android/sdksandbox/ISdkSandboxService;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogSandboxActivityApiLatency(Lcom/android/server/sdksandbox/SdkSandboxManagerService;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxActivityApiLatency(IIII)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyInstrumentationFinished(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->notifyInstrumentationFinished(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyInstrumentationStarted(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->notifyInstrumentationStarted(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifySyncManagerSandboxStarted(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->notifySyncManagerSandboxStarted(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSdkSandboxDeath(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->onSdkSandboxDeath(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 235
    new-instance v0, Landroid/util/ArraySet;

    const-string v1, "android.intent.action.EDIT"

    const-string v2, "android.intent.action.INSERT"

    const-string v3, "android.intent.action.VIEW"

    const-string v4, "android.intent.action.DIAL"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 237
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->DEFAULT_ACTIVITY_ALLOWED_ACTIONS:Landroid/util/ArraySet;

    .line 243
    new-instance v0, Landroid/util/ArraySet;

    const-string v1, "com.android.textclassifier.icons"

    const-string v2, "downloads"

    const-string v3, "settings"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 245
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->DEFAULT_CONTENTPROVIDER_ALLOWED_AUTHORITIES:Landroid/util/ArraySet;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 374
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-direct {v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;-><init>(Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;)V
    .registers 5

    .line 378
    invoke-direct {p0}, Landroid/app/sdksandbox/ISdkSandboxManager$Stub;-><init>()V

    .line 151
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    .line 160
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    .line 169
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHeldInterfaces:Landroid/util/ArrayMap;

    .line 173
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCallingInfosWithDeathRecipients:Landroid/util/ArrayMap;

    .line 179
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mRunningInstrumentations:Ljava/util/Set;

    .line 182
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxLifecycleCallbacks:Landroid/util/ArrayMap;

    .line 188
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxBindingCallbacks:Landroid/util/ArrayMap;

    .line 192
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSyncDataCallbacks:Landroid/util/ArrayMap;

    .line 196
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;

    invoke-direct {v0, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mUidImportanceListener:Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;

    .line 220
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mPackageAddedBroadcastReceiverLock:Ljava/lang/Object;

    .line 379
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    .line 380
    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    .line 381
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;

    invoke-direct {v0, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V

    invoke-virtual {p2, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->setLocalManager(Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;)V

    .line 384
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    invoke-direct {v0, p1, p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;-><init>(Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V

    invoke-virtual {p2, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->setSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;)V

    .line 385
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getSdkSandboxServiceProvider()Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    .line 386
    const-class p2, Landroid/app/ActivityManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/ActivityManager;

    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mActivityManager:Landroid/app/ActivityManager;

    .line 387
    const-class p2, Lcom/android/server/am/ActivityManagerLocal;

    invoke-static {p2}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/am/ActivityManagerLocal;

    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mActivityManagerLocal:Lcom/android/server/am/ActivityManagerLocal;

    .line 388
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getSdkSandboxPulledAtoms()Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxPulledAtoms:Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;

    .line 389
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getSdkSandboxSettingsListener()Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 390
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getSdkSandboxStorageManager()Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStorageManager:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    .line 391
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getSdkSandboxStatsdLogger()Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStatsdLogger:Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;

    .line 392
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getSdkSandboxRestrictionManager()Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxRestrictionManager:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

    .line 393
    invoke-virtual {v1, v0}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->setSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;)V

    .line 396
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SdkSandboxManagerServiceHandler"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 397
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 398
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHandler:Landroid/os/Handler;

    .line 400
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->registerBroadcastReceivers()V

    .line 402
    invoke-virtual {p2, p1}, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->initialize(Landroid/content/Context;)V

    .line 404
    invoke-static {}, Lcom/android/sdksandbox/build/SdkLevel;->isAtLeastU()Z

    move-result p1

    if-eqz p1, :cond_ca

    .line 405
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->registerSandboxActivityInterceptor()V

    :cond_ca
    return-void
.end method

.method private addSandboxBindingCallback(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;)V
    .registers 6

    .line 1014
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1015
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxBindingCallbacks:Landroid/util/ArrayMap;

    new-instance v2, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v1, p1, v2}, Landroid/util/ArrayMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 1016
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxBindingCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1017
    monitor-exit v0

    return-void

    :catchall_1a
    move-exception p0

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1a

    throw p0
.end method

.method private computeSdkStorage(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/sdksandbox/ISdkSandboxService;)V
    .registers 6

    .line 1782
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStorageManager:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    .line 1783
    invoke-virtual {v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getInternalStorageDirInfo(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/List;

    move-result-object v0

    .line 1784
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStorageManager:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    .line 1785
    invoke-virtual {v1, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkStorageDirInfo(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/List;

    move-result-object v1

    .line 1789
    :try_start_c
    invoke-virtual {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getListOfStoragePaths(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 1790
    invoke-virtual {p0, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getListOfStoragePaths(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/android/server/sdksandbox/SdkSandboxManagerService$4;

    invoke-direct {v2, p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$4;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1788
    invoke-interface {p2, v0, v1, v2}, Lcom/android/sdksandbox/ISdkSandboxService;->computeSdkStorage(Ljava/util/List;Ljava/util/List;Lcom/android/sdksandbox/IComputeSdkStorageCallback;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_1c} :catch_1d

    return-void

    .line 1799
    :catch_1d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Error while computing sdk storage for CallingInfo: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SdkSandboxManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private createSdkLoadCallback(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;
    .registers 3

    .line 929
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$2;

    invoke-direct {v0, p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$2;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/LoadSdkSession;)V

    return-object v0
.end method

.method private dumpAdServices(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;Z)V
    .registers 7

    .line 1298
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1299
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mAdServicesManagerPublished:Z

    if-eqz v1, :cond_1a

    if-eqz p4, :cond_13

    .line 1302
    const-string p0, "SdkSandboxManager"

    const-string p1, "Don\'t need to dump AdServices as it\'s available as adservices_manager"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_18

    :catchall_11
    move-exception p0

    goto :goto_55

    .line 1304
    :cond_13
    const-string p0, "Don\'t need to dump AdServices as it\'s available as adservices_manager"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1306
    :goto_18
    monitor-exit v0

    return-void

    .line 1308
    :cond_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_11

    .line 1310
    const-string p4, "AdServices:"

    invoke-virtual {p2, p4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1311
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getAdServicesManager()Landroid/os/IBinder;

    move-result-object p0

    if-nez p0, :cond_33

    .line 1314
    const-string p0, "SdkSandboxManager"

    const-string p1, "dumpAdServices(): mAdServicesManager not set"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1315
    const-string p0, " N/A"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1318
    :cond_33
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 1319
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 1320
    invoke-virtual {p2}, Ljava/io/PrintWriter;->flush()V

    .line 1322
    :try_start_3c
    invoke-interface {p0, p1, p3}, Landroid/os/IBinder;->dump(Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    :try_end_3f
    .catch Landroid/os/RemoteException; {:try_start_3c .. :try_end_3f} :catch_40

    goto :goto_51

    :catch_40
    move-exception p0

    .line 1324
    const-string p1, "SdkSandboxManager"

    const-string p3, "Failed to dump AdServices"

    invoke-static {p1, p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1326
    const-string p1, "Failed to dump Adservices: %s\n"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p2, p1, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 1328
    :goto_51
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    return-void

    .line 1308
    :goto_55
    :try_start_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_11

    throw p0
.end method

.method private enforceAllowedToStartOrBindService(Landroid/content/Intent;)V
    .registers 3

    .line 1869
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 1870
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->areRestrictionsEnforced()Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_30

    .line 1873
    :cond_13
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 1876
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 1878
    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isComponentAllowedToStartOrBind(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_30

    .line 1883
    :cond_26
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isIntentAllowedPerAllowList(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_2d

    goto :goto_30

    .line 1888
    :cond_2d
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->failStartOrBindService(Landroid/content/Intent;)V

    :cond_30
    :goto_30
    return-void
.end method

.method private enforceCallerHasNetworkAccess(Ljava/lang/String;)V
    .registers 5

    .line 1111
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " does not hold INTERNET permission"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.permission.INTERNET"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1113
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " does not hold ACCESS_NETWORK_STATE permission"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.permission.ACCESS_NETWORK_STATE"

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceCallerOrItsSandboxRunInForeground(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 7

    .line 1094
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1095
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1097
    :try_start_8
    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mActivityManager:Landroid/app/ActivityManager;

    .line 1099
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/app/ActivityManager;->getUidImportance(I)I

    move-result v3

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mActivityManager:Landroid/app/ActivityManager;

    .line 1101
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->toSdkSandboxUid(I)I

    move-result p1

    .line 1100
    invoke-virtual {p0, p1}, Landroid/app/ActivityManager;->getUidImportance(I)I

    move-result p0

    .line 1098
    invoke-static {v3, p0}, Ljava/lang/Math;->min(II)I

    move-result p0
    :try_end_24
    .catchall {:try_start_8 .. :try_end_24} :catchall_43

    const/16 p1, 0x64

    if-gt p0, p1, :cond_2c

    .line 1106
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 1103
    :cond_2c
    :try_start_2c
    new-instance p0, Ljava/lang/SecurityException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " does not run in the foreground"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_43
    .catchall {:try_start_2c .. :try_end_43} :catchall_43

    :catchall_43
    move-exception p0

    .line 1106
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1107
    throw p0
.end method

.method private enforceCallingPackageBelongsToUid(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 5

    .line 1078
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v0

    .line 1079
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 1081
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    .line 1082
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v1

    const/4 v2, 0x0

    .line 1081
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 1082
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 1084
    :try_start_17
    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result p0
    :try_end_1b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_17 .. :try_end_1b} :catch_38

    if-ne p0, v0, :cond_1e

    return-void

    .line 1089
    :cond_1e
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " does not belong to uid "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1086
    :catch_38
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not found"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private failStartOrBindService(Landroid/content/Intent;)V
    .registers 4

    .line 1864
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SDK sandbox uid may not bind to or start to this service: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1865
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getActivityAllowlist(I)Landroid/util/ArraySet;
    .registers 3

    .line 2370
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->applySdkSandboxRestrictionsNext()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 2371
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextActivityAllowlist()Landroid/util/ArraySet;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 2372
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextActivityAllowlist()Landroid/util/ArraySet;

    move-result-object p0

    return-object p0

    .line 2374
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getActivityAllowlistForTargetSdk(I)Landroid/util/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method private getActivityAllowlistForTargetSdk(I)Landroid/util/ArraySet;
    .registers 3

    .line 2379
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 2380
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getActivityAllowlistPerTargetSdkVersion()Landroid/util/ArrayMap;

    move-result-object v0

    if-nez v0, :cond_b

    .line 2382
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->DEFAULT_ACTIVITY_ALLOWED_ACTIONS:Landroid/util/ArraySet;

    return-object p0

    .line 2386
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getEffectiveTargetSdkVersionForRestrictions(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 2385
    invoke-virtual {v0, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/ArraySet;

    if-nez p0, :cond_1d

    .line 2388
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->DEFAULT_ACTIVITY_ALLOWED_ACTIONS:Landroid/util/ArraySet;

    :cond_1d
    return-object p0
.end method

.method private getBroadcastReceiverAllowlist(I)Landroid/util/ArraySet;
    .registers 3

    .line 2353
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->applySdkSandboxRestrictionsNext()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 2354
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextBroadcastReceiverAllowlist()Landroid/util/ArraySet;

    move-result-object p0

    return-object p0

    .line 2357
    :cond_f
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 2358
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getBroadcastReceiverAllowlistPerTargetSdkVersion()Landroid/util/ArrayMap;

    move-result-object v0

    if-nez v0, :cond_19

    const/4 p0, 0x0

    return-object p0

    .line 2365
    :cond_19
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getEffectiveTargetSdkVersionForRestrictions(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 2364
    invoke-virtual {v0, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/ArraySet;

    return-object p0
.end method

.method private getContentProviderAllowlist(I)Landroid/util/ArraySet;
    .registers 9

    .line 2321
    invoke-static {}, Landroid/webkit/WebViewUpdateService;->getCurrentWebViewPackageName()Ljava/lang/String;

    move-result-object v0

    .line 2322
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 2325
    const-string v2, "DeveloperModeContentProvider"

    const-string v3, "SafeModeContentProvider"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_12
    const/4 v4, 0x2

    if-ge v3, v4, :cond_31

    aget-object v4, v2, v3

    .line 2328
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x2e

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 2331
    :cond_31
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->applySdkSandboxRestrictionsNext()Z

    move-result v0

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 2332
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextContentProviderAllowlist()Landroid/util/ArraySet;

    move-result-object v0

    if-eqz v0, :cond_4b

    .line 2333
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 2334
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextContentProviderAllowlist()Landroid/util/ArraySet;

    move-result-object p0

    .line 2333
    invoke-virtual {v1, p0}, Landroid/util/ArraySet;->addAll(Landroid/util/ArraySet;)V

    return-object v1

    .line 2338
    :cond_4b
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 2340
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getContentProviderAllowlistPerTargetSdkVersion()Landroid/util/ArrayMap;

    move-result-object v0

    .line 2341
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getEffectiveTargetSdkVersionForRestrictions(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/ArraySet;

    if-eqz p0, :cond_65

    .line 2343
    invoke-virtual {v1, p0}, Landroid/util/ArraySet;->addAll(Landroid/util/ArraySet;)V

    return-object v1

    .line 2345
    :cond_65
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->DEFAULT_CONTENTPROVIDER_ALLOWED_AUTHORITIES:Landroid/util/ArraySet;

    invoke-virtual {v1, p0}, Landroid/util/ArraySet;->addAll(Landroid/util/ArraySet;)V

    return-object v1
.end method

.method private getEffectiveTargetSdkVersion(I)I
    .registers 2

    .line 2454
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxRestrictionManager:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

    .line 2455
    invoke-static {p1}, Landroid/os/Process;->getAppUidForSdkSandboxUid(I)I

    move-result p1

    .line 2454
    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->getEffectiveTargetSdkVersion(I)I

    move-result p0

    return p0
.end method

.method private getEffectiveTargetSdkVersionForRestrictions(I)I
    .registers 3

    .line 2444
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getEffectiveTargetSdkVersion(I)I

    move-result p0
    :try_end_4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    .line 2446
    :catch_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Client package not found for sdk sandbox uid: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SdkSandboxManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0x22

    return p0
.end method

.method private getLoadedSdksForApp(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/ArrayList;
    .registers 7

    .line 582
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 583
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 584
    :try_start_8
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 585
    new-instance v2, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    .line 586
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 p0, 0x0

    .line 587
    :goto_22
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge p0, p1, :cond_3e

    .line 588
    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/sdksandbox/LoadSdkSession;

    .line 589
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3b

    .line 590
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    :catchall_39
    move-exception p0

    goto :goto_40

    :cond_3b
    :goto_3b
    add-int/lit8 p0, p0, 0x1

    goto :goto_22

    .line 594
    :cond_3e
    monitor-exit v1

    return-object v0

    :goto_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_8 .. :try_end_41} :catchall_39

    throw p0
.end method

.method private getRegisteredAppOwnedSdkSandboxInterfacesForApp(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/ArrayList;
    .registers 4

    .line 573
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 574
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHeldInterfaces:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    .line 575
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v0

    return-object p0

    :catchall_12
    move-exception p0

    goto :goto_27

    .line 577
    :cond_14
    new-instance v1, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHeldInterfaces:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 578
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_12

    throw p0
.end method

.method private getSdkSandboxApplicationInfoForInstrumentation(Landroid/content/pm/ApplicationInfo;Z)Landroid/content/pm/ApplicationInfo;
    .registers 8

    .line 1914
    iget v0, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1915
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1918
    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->getSdkSandboxPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 1920
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v4

    .line 1917
    invoke-virtual {v1, v2, v3, v4}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    if-eqz p2, :cond_24

    .line 1923
    new-instance p2, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    iget-object v2, v1, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->deviceProtectedDataDir:Ljava/lang/String;

    invoke-direct {p2, v2, v1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->createCustomizedApplicationInfo(Landroid/content/pm/ApplicationInfo;Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 1931
    :cond_24
    invoke-static {v0}, Landroid/os/Process;->toSdkSandboxUid(I)I

    move-result p2

    iput p2, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1934
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getLocalManager()Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;->getSdkSandboxProcessNameForInstrumentation(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Landroid/content/pm/ApplicationInfo;->processName:Ljava/lang/String;

    return-object v1
.end method

.method private handleSandboxLifecycleCallbacksLocked(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 6

    .line 1609
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxLifecycleCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/RemoteCallbackList;

    if-nez p0, :cond_b

    return-void

    .line 1615
    :cond_b
    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result p1

    const/4 v0, 0x0

    :goto_10
    if-ge v0, p1, :cond_27

    .line 1618
    :try_start_12
    invoke-virtual {p0, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;

    invoke-interface {v1}, Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;->onSdkSandboxDied()V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_1b} :catch_1c

    goto :goto_24

    :catch_1c
    move-exception v1

    .line 1620
    const-string v2, "SdkSandboxManager"

    const-string v3, "Unable to send sdk sandbox death event to app"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 1623
    :cond_27
    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private invalidateCachePostW(I)V
    .registers 2

    .line 470
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxRestrictionManager:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->clearEffectiveTargetSdkVersion(I)V

    return-void
.end method

.method private invalidateCachePreW(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 8

    .line 474
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    .line 475
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 476
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getDeclaredSharedLibraries(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 478
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 480
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxRestrictionManager:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->clearEffectiveTargetSdkVersion(I)V

    return-void

    .line 484
    :cond_1f
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_23
    :goto_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/SharedLibraryInfo;

    .line 485
    invoke-virtual {v0}, Landroid/content/pm/SharedLibraryInfo;->getType()I

    move-result v1

    const/4 v3, 0x3

    if-eq v1, v3, :cond_37

    goto :goto_23

    .line 488
    :cond_37
    invoke-virtual {v0}, Landroid/content/pm/SharedLibraryInfo;->getDependentPackages()Ljava/util/List;

    move-result-object v0

    .line 490
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/VersionedPackage;

    .line 492
    :try_start_4b
    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    .line 493
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 494
    invoke-virtual {v1}, Landroid/content/pm/VersionedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result v3

    .line 495
    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxRestrictionManager:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

    invoke-virtual {v4, v3}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->clearEffectiveTargetSdkVersion(I)V
    :try_end_5e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4b .. :try_end_5e} :catch_5f

    goto :goto_3f

    :catch_5f
    move-exception v3

    .line 497
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not find UID for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 499
    invoke-virtual {v1}, Landroid/content/pm/VersionedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 497
    const-string v4, "SdkSandboxManager"

    invoke-static {v4, v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3f

    :cond_7b
    return-void
.end method

.method private isComponentAllowedToStartOrBind(Ljava/lang/String;)Z
    .registers 3

    .line 1892
    invoke-static {}, Landroid/webkit/WebViewUpdateService;->getCurrentWebViewPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    .line 1893
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getAdServicesPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    .line 1894
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getOnDevicePersonalizationPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_23

    goto :goto_25

    :cond_23
    const/4 p0, 0x0

    return p0

    :cond_25
    :goto_25
    const/4 p0, 0x1

    return p0
.end method

.method private isInstrumentationRunning(Lcom/android/server/sdksandbox/CallingInfo;)Z
    .registers 3

    .line 2060
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mRunningInstrumentations:Ljava/util/Set;

    monitor-enter v0

    .line 2061
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mRunningInstrumentations:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 2062
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method private isIntentAllowedPerAllowList(Landroid/content/Intent;)Z
    .registers 9

    .line 2395
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7e

    .line 2396
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_14

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_14

    goto :goto_7e

    .line 2402
    :cond_14
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->applySdkSandboxRestrictionsNext()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 2403
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextServiceAllowlist()Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    move-result-object p0

    goto :goto_2b

    .line 2404
    :cond_23
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getServiceAllowlistForTargetSdkVersion(I)Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    move-result-object p0

    :goto_2b
    if-nez p0, :cond_2e

    return v1

    .line 2411
    :cond_2e
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    move v2, v1

    .line 2413
    :goto_33
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->getAllowedServicesCount()I

    move-result v3

    if-ge v2, v3, :cond_7e

    .line 2414
    invoke-virtual {p0, v2}, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->getAllowedServices(I)Lcom/android/server/sdksandbox/proto/Services$AllowedService;

    move-result-object v3

    .line 2416
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    .line 2415
    invoke-static {v4, v5, v6}, Lcom/android/server/sdksandbox/helpers/StringHelper;->doesInputMatchWildcardPattern(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_4d

    goto :goto_7b

    .line 2421
    :cond_4d
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 2422
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v5

    .line 2420
    invoke-static {v4, v5, v6}, Lcom/android/server/sdksandbox/helpers/StringHelper;->doesInputMatchWildcardPattern(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_5c

    return v6

    :cond_5c
    if-eqz v0, :cond_7b

    .line 2427
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->getComponentClassName()Ljava/lang/String;

    move-result-object v4

    .line 2428
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v5

    .line 2426
    invoke-static {v4, v5, v6}, Lcom/android/server/sdksandbox/helpers/StringHelper;->doesInputMatchWildcardPattern(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_7b

    .line 2431
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/proto/Services$AllowedService;->getComponentPackageName()Ljava/lang/String;

    move-result-object v3

    .line 2432
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 2430
    invoke-static {v3, v4, v6}, Lcom/android/server/sdksandbox/helpers/StringHelper;->doesInputMatchWildcardPattern(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_7b

    return v6

    :cond_7b
    :goto_7b
    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    :cond_7e
    :goto_7e
    return v1
.end method

.method private isSdkSandboxAllowedToStartActivities(II)Z
    .registers 4

    .line 2066
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.START_ACTIVITIES_FROM_SDK_SANDBOX"

    invoke-virtual {p0, v0, p1, p2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private killAppOnSandboxDeathIfNeededLocked(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 3

    .line 1588
    invoke-static {}, Lcom/android/sdksandbox/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCallingInfosWithDeathRecipients:Landroid/util/ArrayMap;

    .line 1589
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxLifecycleCallbacks:Landroid/util/ArrayMap;

    .line 1590
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 1591
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getLoadedSdksForApp(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_21

    goto :goto_2a

    .line 1603
    :cond_21
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mActivityManagerLocal:Lcom/android/server/am/ActivityManagerLocal;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getAppProcessToken()Landroid/os/IBinder;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/am/ActivityManagerLocal;->killSdkSandboxClientAppProcess(Landroid/os/IBinder;)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method private synthetic lambda$onUserUnlocking$4(I)V
    .registers 2

    .line 1239
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStorageManager:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->onUserUnlocking(I)V

    return-void
.end method

.method private synthetic lambda$onUserUnlocking$5(I)V
    .registers 2

    .line 1243
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStorageManager:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->onUserUnlocking(I)V

    return-void
.end method

.method private synthetic lambda$registerForAppDeath$0(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 2

    .line 634
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->onAppDeath(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method private loadSdkForService(Lcom/android/server/sdksandbox/LoadSdkSession;Lcom/android/sdksandbox/ISdkSandboxService;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 7

    .line 1833
    iget-object v0, p1, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 1835
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStorageManager:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    iget-object v2, p1, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkProviderInfo:Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;

    .line 1837
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->getSdkInfo()Landroid/content/pm/SharedLibraryInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/SharedLibraryInfo;->getName()Ljava/lang/String;

    move-result-object v2

    .line 1836
    invoke-virtual {v1, v0, v2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkStorageDirInfo(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    move-result-object v1

    .line 1840
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/LoadSdkSession;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    invoke-virtual {p0, v2, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->createCustomizedApplicationInfo(Landroid/content/pm/ApplicationInfo;Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 1842
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sandbox now exists, loading SDK for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SdkSandboxManager"

    invoke-static {v1, v0}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1843
    invoke-virtual {p1, p2, p0, p3}, Lcom/android/server/sdksandbox/LoadSdkSession;->load(Lcom/android/sdksandbox/ISdkSandboxService;Landroid/content/pm/ApplicationInfo;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void
.end method

.method private loadSdkWithClearIdentity(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 16

    const/4 v1, 0x3

    .line 820
    :try_start_1
    new-instance v2, Lcom/android/server/sdksandbox/LoadSdkSession;

    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;
    :try_end_7
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_7} :catch_15c

    move-object v4, p0

    move-object v7, p1

    move-object v6, p2

    move-object v8, p3

    move-object v9, p4

    :try_start_c
    invoke-direct/range {v2 .. v9}, Lcom/android/server/sdksandbox/LoadSdkSession;-><init>(Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;Ljava/lang/String;Lcom/android/server/sdksandbox/CallingInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;)V
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_c .. :try_end_f} :catch_159

    .line 843
    iget-object p0, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 846
    :try_start_12
    iget-object p1, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {p1, v7}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 847
    iget-object p1, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {p1, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/ArrayMap;

    invoke-virtual {p1, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/sdksandbox/LoadSdkSession;

    goto :goto_2e

    :catchall_29
    move-exception v0

    move-object p1, v0

    goto/16 :goto_157

    :cond_2d
    const/4 p1, 0x0

    :goto_2e
    const/16 p2, 0x65

    if-eqz p1, :cond_83

    .line 852
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result p3

    const/4 p4, 0x2

    if-ne p3, p4, :cond_83

    .line 853
    iget-object p1, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p3

    invoke-virtual {p5, p3, p4}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 854
    invoke-virtual {p5, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 856
    const-string p1, "SdkSandboxManager"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "SDK "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " is already loaded for "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p4, ", failing load request"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 863
    new-instance p1, Landroid/app/sdksandbox/LoadSdkException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " has been loaded already"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, p1, p5}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleLoadFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    .line 868
    monitor-exit p0

    return-void

    :cond_83
    if-eqz p1, :cond_d6

    .line 873
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_d6

    .line 874
    iget-object p1, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p3

    invoke-virtual {p5, p3, p4}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 875
    invoke-virtual {p5, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 877
    const-string p1, "SdkSandboxManager"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "SDK "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " is already being loaded for "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p4, ", failing load request"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 884
    new-instance p1, Landroid/app/sdksandbox/LoadSdkException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " is currently being loaded"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, p1, p5}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleLoadFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    .line 889
    monitor-exit p0

    return-void

    .line 894
    :cond_d6
    iget-object p1, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    new-instance p2, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda5;

    invoke-direct {p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {p1, v7, p2}, Landroid/util/ArrayMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 895
    iget-object p1, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {p1, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/ArrayMap;

    invoke-virtual {p1, v6, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 896
    monitor-exit p0
    :try_end_ec
    .catchall {:try_start_12 .. :try_end_ec} :catchall_29

    .line 898
    iget-object p1, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 899
    :try_start_ef
    invoke-virtual {v7}, Lcom/android/server/sdksandbox/CallingInfo;->isCallFromSdkSandbox()Z

    move-result p0

    if-nez p0, :cond_12e

    .line 902
    iget-object p0, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mUidImportanceListener:Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->startListening()V

    .line 903
    invoke-interface {v9}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-direct {v4, v7, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->registerForAppDeath(Lcom/android/server/sdksandbox/CallingInfo;Landroid/os/IBinder;)Z

    move-result p0

    if-nez p0, :cond_12e

    .line 904
    iget-object p0, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p2

    invoke-virtual {p5, p2, p3}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 905
    invoke-virtual {p5, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 908
    const-string p0, "SdkSandboxManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " is dead, failing load request for SDK "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 911
    monitor-exit p1

    return-void

    :catchall_12b
    move-exception v0

    move-object p0, v0

    goto :goto_155

    .line 914
    :cond_12e
    monitor-exit p1
    :try_end_12f
    .catchall {:try_start_ef .. :try_end_12f} :catchall_12b

    .line 916
    const-string p0, "SdkSandboxManager"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "No LoadSdkSession exists for "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", continuing to load SDK "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 924
    invoke-direct {v4, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->createSdkLoadCallback(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;

    move-result-object p0

    .line 925
    invoke-virtual {v4, v7, p0, p5}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->startSdkSandboxIfNeeded(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void

    .line 914
    :goto_155
    :try_start_155
    monitor-exit p1
    :try_end_156
    .catchall {:try_start_155 .. :try_end_156} :catchall_12b

    throw p0

    .line 896
    :goto_157
    :try_start_157
    monitor-exit p0
    :try_end_158
    .catchall {:try_start_157 .. :try_end_158} :catchall_29

    throw p1

    :catch_159
    move-exception v0

    :goto_15a
    move-object p0, v0

    goto :goto_160

    :catch_15c
    move-exception v0

    move-object v4, p0

    move-object v9, p4

    goto :goto_15a

    .line 824
    :goto_160
    const-string p1, "SdkSandboxManager"

    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 825
    iget-object p1, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p1

    invoke-virtual {p5, p1, p2}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 826
    invoke-virtual {p5, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 829
    new-instance p1, Landroid/app/sdksandbox/LoadSdkException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 831
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not found"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p2, 0x64

    invoke-direct {p1, p2, p0}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;)V

    .line 832
    iget-object p0, v4, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p2

    invoke-virtual {p5, p2, p3}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCalledApp(J)V

    .line 834
    :try_start_19a
    invoke-interface {v9, p1, p5}, Landroid/app/sdksandbox/ILoadSdkCallback;->onLoadSdkFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_19d
    .catch Landroid/os/RemoteException; {:try_start_19a .. :try_end_19d} :catch_19e

    goto :goto_1a7

    :catch_19e
    move-exception v0

    move-object p0, v0

    .line 836
    const-string p1, "SdkSandboxManager"

    const-string p2, "Failed to send onLoadSdkFailure"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1a7
    return-void
.end method

.method private logSandboxActivityApiLatency(IIII)V
    .registers 5

    .line 1409
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStatsdLogger:Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxActivityApiLatency(IIII)V

    return-void
.end method

.method private notifyInstrumentationFinished(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 5

    .line 2052
    const-string v0, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyInstrumentationFinished: clientApp = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " clientAppUid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2053
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2052
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2054
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mRunningInstrumentations:Ljava/util/Set;

    monitor-enter v0

    .line 2055
    :try_start_29
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mRunningInstrumentations:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 2056
    monitor-exit v0

    return-void

    :catchall_30
    move-exception p0

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_29 .. :try_end_32} :catchall_30

    throw p0
.end method

.method private notifyInstrumentationStarted(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 6

    .line 2034
    const-string v0, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyInstrumentationStarted: clientApp = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2037
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " clientAppUid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2039
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2034
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2040
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mRunningInstrumentations:Ljava/util/Set;

    monitor-enter v0

    .line 2041
    :try_start_29
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {v1, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->unbindService(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 2042
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v1

    invoke-static {v1}, Landroid/os/Process;->toSdkSandboxUid(I)I

    move-result v1

    .line 2043
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mActivityManager:Landroid/app/ActivityManager;

    const-string v3, "instrumentation started"

    invoke-virtual {v2, v1, v3}, Landroid/app/ActivityManager;->killUid(ILjava/lang/String;)V

    .line 2044
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mRunningInstrumentations:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2045
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_29 .. :try_end_43} :catchall_49

    .line 2048
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStorageManager:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->notifyInstrumentationStarted(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void

    :catchall_49
    move-exception p0

    .line 2045
    :try_start_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_49

    throw p0
.end method

.method private notifySyncManagerSandboxStarted(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 4

    .line 1816
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1817
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSyncDataCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_11

    if-eqz v1, :cond_13

    .line 1820
    :try_start_d
    invoke-interface {v1}, Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;->onSandboxStart()V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_10} :catch_13
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    goto :goto_13

    :catchall_11
    move-exception p0

    goto :goto_1a

    .line 1825
    :catch_13
    :cond_13
    :goto_13
    :try_start_13
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSyncDataCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1826
    monitor-exit v0

    return-void

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_11

    throw p0
.end method

.method private onAppDeath(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 7

    .line 1118
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 1119
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getStopSandboxDeadlockFix()Z

    move-result v0

    .line 1120
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1121
    :try_start_9
    const-string v2, "SdkSandboxManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "App "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " has died, cleaning up associated sandbox info"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1122
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxLifecycleCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1123
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxBindingCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1124
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCallingInfosWithDeathRecipients:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1125
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCallingInfosWithDeathRecipients:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-nez v2, :cond_43

    .line 1126
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mUidImportanceListener:Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;

    invoke-virtual {v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->stopListening()V

    goto :goto_43

    :catchall_41
    move-exception p0

    goto :goto_94

    .line 1128
    :cond_43
    :goto_43
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSyncDataCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1129
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1130
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHeldInterfaces:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v0, :cond_72

    .line 1132
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Caller "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " has died"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopSdkSandboxService(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)V

    .line 1133
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {v2, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->onAppDeath(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1135
    :cond_72
    monitor-exit v1
    :try_end_73
    .catchall {:try_start_9 .. :try_end_73} :catchall_41

    if-eqz v0, :cond_93

    .line 1137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Caller "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " has died"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopSdkSandboxService(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)V

    .line 1138
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->onAppDeath(Lcom/android/server/sdksandbox/CallingInfo;)V

    :cond_93
    return-void

    .line 1135
    :goto_94
    :try_start_94
    monitor-exit v1
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_41

    throw p0
.end method

.method private onSdkSandboxDeath(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 6

    .line 1561
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1562
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->killAppOnSandboxDeathIfNeededLocked(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1563
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxBindingCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1566
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {v1, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->getSandboxStatusForApp(Lcom/android/server/sdksandbox/CallingInfo;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_22

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    .line 1568
    invoke-interface {v1, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->isSandboxBoundForApp(Lcom/android/server/sdksandbox/CallingInfo;)Z

    move-result v1

    if-nez v1, :cond_22

    .line 1569
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->handleSandboxLifecycleCallbacksLocked(Lcom/android/server/sdksandbox/CallingInfo;)V

    goto :goto_22

    :catchall_20
    move-exception p0

    goto :goto_5a

    .line 1572
    :cond_22
    :goto_22
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {v1, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->onSandboxDeath(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1574
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    .line 1575
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    .line 1576
    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v2, 0x0

    .line 1577
    :goto_41
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_53

    .line 1578
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/sdksandbox/LoadSdkSession;

    .line 1579
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/LoadSdkSession;->onSandboxDeath()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_41

    .line 1581
    :cond_53
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1583
    :cond_58
    monitor-exit v0

    return-void

    :goto_5a
    monitor-exit v0
    :try_end_5b
    .catchall {:try_start_3 .. :try_end_5b} :catchall_20

    throw p0
.end method

.method private registerBroadcastReceivers()V
    .registers 1

    .line 410
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->registerPackageUpdateBroadcastReceiver()V

    .line 412
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->registerVerifierBroadcastReceiver()V

    return-void
.end method

.method private registerForAppDeath(Lcom/android/server/sdksandbox/CallingInfo;Landroid/os/IBinder;)Z
    .registers 8

    const/4 v0, 0x0

    .line 631
    :try_start_1
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_4} :catch_3c

    .line 632
    :try_start_4
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCallingInfosWithDeathRecipients:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_37

    .line 633
    const-string v2, "SdkSandboxManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Registering "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " for death notification"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    new-instance v2, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V

    invoke-interface {p2, v2, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 635
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCallingInfosWithDeathRecipients:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_37

    :catchall_35
    move-exception p2

    goto :goto_3a

    .line 637
    :cond_37
    :goto_37
    monitor-exit v1

    const/4 p0, 0x1

    return p0

    :goto_3a
    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_4 .. :try_end_3b} :catchall_35

    :try_start_3b
    throw p2
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_3c} :catch_3c

    .line 640
    :catch_3c
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->onAppDeath(Lcom/android/server/sdksandbox/CallingInfo;)V

    return v0
.end method

.method private registerSandboxActivityInterceptor()V
    .registers 4

    .line 566
    invoke-static {}, Lcom/android/server/wm/ActivityInterceptorCallbackRegistry;->getInstance()Lcom/android/server/wm/ActivityInterceptorCallbackRegistry;

    move-result-object v0

    .line 567
    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/SdkSandboxManagerService-IA;)V

    const/16 p0, 0x3e9

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wm/ActivityInterceptorCallbackRegistry;->registerActivityInterceptorCallback(ILcom/android/server/wm/ActivityInterceptorCallback;)V

    return-void
.end method

.method private registerVerifierBroadcastReceiver()V
    .registers 7

    .line 508
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 510
    :try_start_5
    const-string v0, "application/vnd.android.package-archive"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addDataType(Ljava/lang/String;)V

    .line 511
    const-string v0, "android.intent.action.PACKAGE_NEEDS_VERIFICATION"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 513
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;

    invoke-direct {v1}, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_1c
    .catch Landroid/content/IntentFilter$MalformedMimeTypeException; {:try_start_5 .. :try_end_1c} :catch_1d

    return-void

    .line 520
    :catch_1d
    const-string p0, "SdkSandboxManager"

    const-string v0, "Could not register verifier"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private requestSurfacePackageWithClearIdentity(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;Landroid/os/IBinder;IIILandroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V
    .registers 12

    .line 1203
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1204
    :try_start_3
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 1205
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/sdksandbox/LoadSdkSession;

    goto :goto_1e

    :catchall_1a
    move-exception v0

    move-object p0, v0

    goto :goto_7c

    :cond_1d
    const/4 v0, 0x0

    .line 1207
    :goto_1e
    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1a

    if-nez v0, :cond_70

    .line 1209
    const-string p3, "SdkSandboxManager"

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " requested surface package, but could not find SDK "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1213
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p0

    .line 1214
    invoke-virtual {p7, p0, p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 1215
    invoke-virtual {p7, p0, p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCalledApp(J)V

    const/4 p0, 0x3

    .line 1216
    invoke-virtual {p7, p0}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 1220
    :try_start_4a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "SDK "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not loaded"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2bd

    invoke-interface {p9, p1, p0, p7}, Landroid/app/sdksandbox/IRequestSurfacePackageCallback;->onSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_65
    .catch Landroid/os/RemoteException; {:try_start_4a .. :try_end_65} :catch_66

    return-void

    :catch_66
    move-exception v0

    move-object p0, v0

    .line 1225
    const-string p1, "SdkSandboxManager"

    const-string p2, "Failed to send onSurfacePackageError"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_70
    move-object p1, p3

    move p2, p4

    move p3, p5

    move p4, p6

    move-object p5, p7

    move-object p6, p8

    move-object p7, p9

    move-object p0, v0

    .line 1230
    invoke-virtual/range {p0 .. p7}, Lcom/android/server/sdksandbox/LoadSdkSession;->requestSurfacePackage(Landroid/os/IBinder;IIILandroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V

    return-void

    .line 1207
    :goto_7c
    :try_start_7c
    monitor-exit v1
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_1a

    throw p0
.end method

.method private syncDataFromClientInternal(Lcom/android/server/sdksandbox/CallingInfo;Landroid/app/sdksandbox/SharedPreferencesUpdate;Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;)V
    .registers 5

    .line 1366
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->getSdkSandboxServiceForApp(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/sdksandbox/ISdkSandboxService;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 1369
    :try_start_8
    invoke-interface {v0, p2}, Lcom/android/sdksandbox/ISdkSandboxService;->syncDataFromClient(Landroid/app/sdksandbox/SharedPreferencesUpdate;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p2

    .line 1371
    invoke-virtual {p2}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p3, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->syncDataOnError(Lcom/android/server/sdksandbox/CallingInfo;Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;Ljava/lang/String;)V

    return-void

    .line 1374
    :cond_15
    const-string p2, "Sandbox not available"

    invoke-direct {p0, p1, p3, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->syncDataOnError(Lcom/android/server/sdksandbox/CallingInfo;Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;Ljava/lang/String;)V

    return-void
.end method

.method private syncDataOnError(Lcom/android/server/sdksandbox/CallingInfo;Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;Ljava/lang/String;)V
    .registers 5

    .line 1382
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1383
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSyncDataCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1384
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_e

    const/4 p0, 0x1

    .line 1386
    :try_start_a
    invoke-interface {p2, p0, p3}, Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;->onError(ILjava/lang/String;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_d} :catch_d

    :catch_d
    return-void

    :catchall_e
    move-exception p0

    .line 1384
    :try_start_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw p0
.end method

.method private unloadSdkWithClearIdentity(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 6

    .line 1040
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1045
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 1046
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/ArrayMap;

    invoke-virtual {v1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/LoadSdkSession;

    goto :goto_1d

    :catchall_1a
    move-exception p0

    goto :goto_6b

    :cond_1c
    const/4 v1, 0x0

    .line 1048
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1a

    if-nez v1, :cond_3f

    .line 1054
    const-string p0, "SdkSandboxManager"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SDK "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " is not loaded for "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1058
    :cond_3f
    new-instance p2, Lcom/android/server/sdksandbox/SdkSandboxManagerService$3;

    invoke-direct {p2, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$3;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V

    .line 1068
    invoke-virtual {v1, p3, p2}, Lcom/android/server/sdksandbox/LoadSdkSession;->unload(Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IUnloadSdkCallback;)V

    .line 1070
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getLoadedSdksForApp(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/ArrayList;

    move-result-object p2

    .line 1071
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_6a

    .line 1072
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Caller "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " has no remaining SDKS loaded."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopSdkSandboxService(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)V

    :cond_6a
    return-void

    .line 1048
    :goto_6b
    :try_start_6b
    monitor-exit v0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_1a

    throw p0
.end method


# virtual methods
.method public addSdkSandboxProcessDeathCallback(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;)V
    .registers 7

    .line 603
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromApp(J)V

    .line 605
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    .line 606
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 607
    :try_start_12
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxLifecycleCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 608
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxLifecycleCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p3}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    goto :goto_35

    :catchall_26
    move-exception p0

    goto :goto_4a

    .line 610
    :cond_28
    new-instance v1, Landroid/os/RemoteCallbackList;

    invoke-direct {v1}, Landroid/os/RemoteCallbackList;-><init>()V

    .line 612
    invoke-virtual {v1, p3}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 613
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxLifecycleCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 615
    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_12 .. :try_end_36} :catchall_26

    .line 619
    invoke-interface {p3}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p3

    invoke-direct {p0, p1, p3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->registerForAppDeath(Lcom/android/server/sdksandbox/CallingInfo;Landroid/os/IBinder;)Z

    .line 620
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 621
    invoke-virtual {p0, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void

    .line 615
    :goto_4a
    :try_start_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_26

    throw p0
.end method

.method clearSdkSandboxState()V
    .registers 3

    .line 1698
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1699
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getSdkSandboxSettingsListener()Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->setKillSwitchState(Z)V

    .line 1700
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method createCustomizedApplicationInfo(Landroid/content/pm/ApplicationInfo;Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;)Landroid/content/pm/ApplicationInfo;
    .registers 4

    .line 1849
    new-instance v0, Landroid/content/pm/ApplicationInfo;

    invoke-direct {v0, p1}, Landroid/content/pm/ApplicationInfo;-><init>(Landroid/content/pm/ApplicationInfo;)V

    .line 1852
    invoke-virtual {p2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getCeDataDir()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    .line 1853
    invoke-virtual {p2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getCeDataDir()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/content/pm/ApplicationInfo;->credentialProtectedDataDir:Ljava/lang/String;

    .line 1854
    invoke-virtual {p2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getDeDataDir()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/content/pm/ApplicationInfo;->deviceProtectedDataDir:Ljava/lang/String;

    .line 1858
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->getSdkSandboxPackageName()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 12

    .line 1250
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DUMP"

    const-string v2, "Can\'t dump SdkSandboxManager"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p3, :cond_1d

    .line 1253
    array-length v1, p3

    if-lez v1, :cond_1d

    aget-object v1, p3, v0

    const-string v2, "--AdServices"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 1254
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->dumpAdServices(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;Z)V

    return-void

    .line 1259
    :cond_1d
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1260
    :try_start_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Killswitch enabled: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 1261
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->isKillSwitchEnabled()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1260
    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1262
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mLoadSdkSessions size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1263
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_af

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/sdksandbox/CallingInfo;

    .line 1264
    const-string v4, "Caller: %s has following SDKs"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p2, v4, v5}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 1265
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 1266
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    .line 1267
    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move v3, v0

    .line 1268
    :goto_88
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_5e

    .line 1269
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/sdksandbox/LoadSdkSession;

    .line 1270
    const-string v6, "SDK: %s Status: %s"

    iget-object v7, v5, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {v5}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v7, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p2, v6, v5}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 1271
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_88

    :catchall_ad
    move-exception p0

    goto :goto_10e

    .line 1274
    :cond_af
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 1276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AdServicesManager binder published: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mAdServicesManagerPublished:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1277
    monitor-exit v1
    :try_end_c9
    .catchall {:try_start_20 .. :try_end_c9} :catchall_ad

    .line 1278
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->isAdServiceApkPresent()Z

    move-result v0

    if-eqz v0, :cond_ec

    .line 1279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AdService package name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getAdServicesPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_f1

    .line 1281
    :cond_ec
    const-string v0, "AdService apk not present."

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1283
    :goto_f1
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 1285
    const-string v0, "mServiceProvider:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1286
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {v0, p2}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->dump(Ljava/io/PrintWriter;)V

    .line 1287
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 1289
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxRestrictionManager:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

    invoke-virtual {v0, p2}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->dump(Ljava/io/PrintWriter;)V

    .line 1290
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    const/4 v0, 0x1

    .line 1292
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->dumpAdServices(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;Z)V

    return-void

    .line 1277
    :goto_10e
    :try_start_10e
    monitor-exit v1
    :try_end_10f
    .catchall {:try_start_10e .. :try_end_10f} :catchall_ad

    throw p0
.end method

.method forceEnableSandbox()V
    .registers 3

    .line 1708
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1709
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getSdkSandboxSettingsListener()Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->setKillSwitchState(Z)V

    .line 1710
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public getAdServicesManager()Landroid/os/IBinder;
    .registers 2

    .line 1656
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1657
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mAdServicesManager:Landroid/os/IBinder;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 1658
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getAppOwnedSdkSandboxInterfaces(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)Ljava/util/List;
    .registers 5

    .line 669
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromApp(J)V

    .line 670
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    .line 672
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getRegisteredAppOwnedSdkSandboxInterfacesForApp(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/ArrayList;

    move-result-object p1

    .line 673
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 674
    invoke-virtual {p0, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-object p1
.end method

.method getCurrentUserId()I
    .registers 1

    .line 1690
    iget p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCurrentUserId:I

    return p0
.end method

.method getListOfStoragePaths(Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1805
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 1807
    :goto_6
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 1808
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getCeDataDir()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1809
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getDeDataDir()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_29
    return-object p0
.end method

.method getLocalManager()Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;
    .registers 1

    .line 2030
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getLocalManager()Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    move-result-object p0

    return-object p0
.end method

.method public getSandboxedActivityHandlerKey()Ljava/lang/String;
    .registers 1

    .line 2317
    const-string p0, "android.app.sdksandbox.extra.SANDBOXED_ACTIVITY_HANDLER"

    return-object p0
.end method

.method public getSandboxedSdks(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)Ljava/util/List;
    .registers 10

    .line 527
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromApp(J)V

    .line 529
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 531
    invoke-static {v0}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 532
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    .line 535
    invoke-static {v0}, Landroid/os/Process;->getAppUidForSdkSandboxUid(I)I

    move-result v0

    .line 533
    invoke-static {v1, v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromExternal(Landroid/content/Context;ILjava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    goto :goto_24

    .line 538
    :cond_1e
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    .line 541
    :goto_24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 542
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 543
    :try_start_2c
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getLoadedSdksForApp(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/ArrayList;

    move-result-object p1

    const/4 v2, 0x0

    .line 544
    :goto_31
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_69

    .line 545
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/sdksandbox/LoadSdkSession;

    .line 546
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/LoadSdkSession;->getSandboxedSdk()Landroid/app/sdksandbox/SandboxedSdk;

    move-result-object v4

    if-eqz v4, :cond_49

    .line 548
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_66

    :catchall_47
    move-exception p0

    goto :goto_77

    .line 550
    :cond_49
    const-string v4, "SdkSandboxManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SandboxedSdk is null for SDK "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v3, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " despite being loaded"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_66
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    .line 557
    :cond_69
    monitor-exit v1
    :try_end_6a
    .catchall {:try_start_2c .. :try_end_6a} :catchall_47

    .line 558
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 559
    invoke-virtual {p0, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-object v0

    .line 557
    :goto_77
    :try_start_77
    monitor-exit v1
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_47

    throw p0
.end method

.method getSdkSandboxSettingsListener()Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;
    .registers 2

    .line 1715
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1716
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 1717
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method handleFailedSandboxInitialization(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 4

    .line 1555
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to initialize sandbox for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SdkSandboxManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1557
    const-string v0, "Failed to initialize sandbox"

    invoke-virtual {p0, p1, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopSdkSandboxService(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)V

    return-void
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 14

    .line 1900
    iget-boolean v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mAdServicesManagerPublished:Z

    xor-int/lit8 v0, v0, 0x1

    .line 1901
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    .line 1902
    invoke-virtual {v1, p0, v2, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->createShellCommand(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/Context;Z)Lcom/android/server/sdksandbox/SdkSandboxShellCommand;

    move-result-object v3

    .line 1905
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    .line 1906
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v6

    .line 1907
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v7

    move-object v4, p0

    move-object v8, p4

    .line 1903
    invoke-virtual/range {v3 .. v8}, Lcom/android/sdksandbox/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method isSdkSandboxDisabled()Z
    .registers 4

    .line 1671
    invoke-static {}, Lcom/android/sdksandbox/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 1675
    :cond_8
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1676
    :try_start_b
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->isAdServiceApkPresent()Z

    move-result v2

    if-nez v2, :cond_17

    .line 1677
    monitor-exit v0

    return v1

    :catchall_15
    move-exception p0

    goto :goto_2c

    .line 1681
    :cond_17
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->isEmulator()Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 p0, 0x0

    .line 1682
    monitor-exit v0

    return p0

    .line 1685
    :cond_22
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getSdkSandboxSettingsListener()Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->isKillSwitchEnabled()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1686
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_b .. :try_end_2d} :catchall_15

    throw p0
.end method

.method isSdkSandboxServiceRunning(Lcom/android/server/sdksandbox/CallingInfo;)Z
    .registers 2

    .line 1775
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->getSandboxStatusForApp(Lcom/android/server/sdksandbox/CallingInfo;)I

    move-result p0

    const/4 p1, 0x3

    if-eq p0, p1, :cond_f

    const/4 p1, 0x2

    if-ne p0, p1, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public isSdkSandboxServiceRunning(Ljava/lang/String;)Z
    .registers 4

    .line 1628
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    .line 1630
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1632
    :try_start_a
    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isSdkSandboxServiceRunning(Lcom/android/server/sdksandbox/CallingInfo;)Z

    move-result p0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_12

    .line 1634
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_12
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1635
    throw p0
.end method

.method public loadSdk(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;)V
    .registers 16

    .line 739
    const-string v1, "SdkSandboxManager"

    const/4 v2, 0x3

    :try_start_3
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {p4, v3, v4}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromApp(J)V

    .line 741
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Starting to load SDK for app: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", sdk: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 745
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 747
    invoke-static {v0}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v3
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_bb

    if-eqz v3, :cond_46

    .line 748
    :try_start_32
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    .line 751
    invoke-static {v0}, Landroid/os/Process;->getAppUidForSdkSandboxUid(I)I

    move-result v0

    .line 749
    invoke-static {p2, v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromExternal(Landroid/content/Context;ILjava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p2
    :try_end_3c
    .catchall {:try_start_32 .. :try_end_3c} :catchall_3e

    :goto_3c
    move-object v4, p2

    goto :goto_4d

    :catchall_3e
    move-exception v0

    move-object p1, v0

    move-object v3, p0

    move-object v5, p3

    move-object v8, p4

    move-object v7, p6

    goto/16 :goto_cd

    .line 754
    :cond_46
    :try_start_46
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    .line 755
    invoke-static {v0, p1, p2}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinderWithApplicationThread(Landroid/content/Context;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p2

    goto :goto_3c

    .line 758
    :goto_4d
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->enforceCallerHasNetworkAccess(Ljava/lang/String;)V

    .line 759
    invoke-direct {p0, v4}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->enforceCallerOrItsSandboxRunInForeground(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 760
    invoke-direct {p0, v4}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isInstrumentationRunning(Lcom/android/server/sdksandbox/CallingInfo;)Z

    move-result p2

    if-nez p2, :cond_c1

    .line 765
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isSdkSandboxDisabled()Z

    move-result p2
    :try_end_5d
    .catchall {:try_start_46 .. :try_end_5d} :catchall_bb

    if-eqz p2, :cond_86

    .line 766
    :try_start_5f
    const-string p1, "Not loading an SDK as the SDK sandbox is disabled"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p1

    invoke-virtual {p4, p1, p2}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 768
    invoke-virtual {p4, v2}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 770
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p1

    invoke-virtual {p4, p1, p2}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCalledApp(J)V

    .line 771
    new-instance p1, Landroid/app/sdksandbox/LoadSdkException;

    const-string p2, "SDK sandbox is disabled"

    const/16 p5, 0x67

    invoke-direct {p1, p5, p2}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;)V

    invoke-interface {p6, p1, p4}, Landroid/app/sdksandbox/ILoadSdkCallback;->onLoadSdkFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_85
    .catchall {:try_start_5f .. :try_end_85} :catchall_3e

    return-void

    .line 777
    :cond_86
    :try_start_86
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "App "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " passes basic requirements to load SDK "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 784
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p1
    :try_end_a6
    .catchall {:try_start_86 .. :try_end_a6} :catchall_bb

    move-object v3, p0

    move-object v5, p3

    move-object v8, p4

    move-object v6, p5

    move-object v7, p6

    .line 786
    :try_start_ab
    invoke-direct/range {v3 .. v8}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->loadSdkWithClearIdentity(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_b5

    .line 793
    :try_start_ae
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_b2
    move-exception v0

    :goto_b3
    move-object p1, v0

    goto :goto_cd

    :catchall_b5
    move-exception v0

    move-object p0, v0

    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 794
    throw p0

    :catchall_bb
    move-exception v0

    move-object v3, p0

    move-object v5, p3

    move-object v8, p4

    move-object v7, p6

    goto :goto_b3

    :cond_c1
    move-object v3, p0

    move-object v5, p3

    move-object v8, p4

    move-object v7, p6

    .line 761
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Currently running instrumentation of this sdk sandbox process"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_cd
    .catchall {:try_start_ae .. :try_end_cd} :catchall_b2

    .line 797
    :goto_cd
    :try_start_cd
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Failed to load SDK "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 798
    iget-object p0, v3, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p2

    invoke-virtual {v8, p2, p3}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 799
    invoke-virtual {v8, v2}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 801
    iget-object p0, v3, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p2

    invoke-virtual {v8, p2, p3}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCalledApp(J)V

    .line 802
    new-instance p0, Landroid/app/sdksandbox/LoadSdkException;

    .line 803
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x1f4

    invoke-direct {p0, p3, p2, p1}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 802
    invoke-interface {v7, p0, v8}, Landroid/app/sdksandbox/ILoadSdkCallback;->onLoadSdkFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_104
    .catch Landroid/os/RemoteException; {:try_start_cd .. :try_end_104} :catch_105

    goto :goto_10a

    .line 806
    :catch_105
    const-string p0, "Failed to send onLoadSdkFailure"

    invoke-static {v1, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_10a
    return-void
.end method

.method public logSandboxActivityApiLatency(III)V
    .registers 6

    .line 1399
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1400
    invoke-static {v0}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 1401
    invoke-static {v0}, Landroid/os/Process;->getAppUidForSdkSandboxUid(I)I

    move-result v0

    .line 1403
    :cond_e
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxActivityApiLatency(IIII)V

    return-void
.end method

.method public logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 2

    .line 1394
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStatsdLogger:Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void
.end method

.method onUserUnlocking(I)V
    .registers 4

    .line 1235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onUserUnlocking "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SdkSandboxManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1236
    iput p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCurrentUserId:I

    .line 1237
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getSdkSandboxSettingsListener()Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->reconcileOnVolumeMount()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1238
    invoke-static {}, Lcom/android/sdksandbox/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)V

    .line 1239
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1242
    :cond_2f
    invoke-static {}, Lcom/android/sdksandbox/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)V

    const-wide/16 p0, 0x4e20

    .line 1243
    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method registerAdServicesManagerService(Landroid/os/IBinder;Z)V
    .registers 6

    .line 1663
    const-string v0, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerAdServicesManagerService(): published="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1664
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1665
    :try_start_19
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mAdServicesManager:Landroid/os/IBinder;

    .line 1666
    iput-boolean p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mAdServicesManagerPublished:Z

    .line 1667
    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p0

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_19 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method public registerAppOwnedSdkSandboxInterface(Ljava/lang/String;Landroid/app/sdksandbox/AppOwnedSdkSandboxInterface;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 7

    .line 683
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromApp(J)V

    .line 684
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    .line 686
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 687
    :try_start_12
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHeldInterfaces:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 688
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHeldInterfaces:Landroid/util/ArrayMap;

    .line 689
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/ArrayMap;

    .line 690
    invoke-virtual {p2}, Landroid/app/sdksandbox/AppOwnedSdkSandboxInterface;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_4a

    .line 691
    :cond_2d
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Already registered interface of name "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 693
    invoke-virtual {p2}, Landroid/app/sdksandbox/AppOwnedSdkSandboxInterface;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_48
    move-exception p0

    goto :goto_7f

    .line 696
    :cond_4a
    :goto_4a
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHeldInterfaces:Landroid/util/ArrayMap;

    new-instance v2, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v1, p1, v2}, Landroid/util/ArrayMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 697
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHeldInterfaces:Landroid/util/ArrayMap;

    .line 698
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/ArrayMap;

    .line 699
    invoke-virtual {p2}, Landroid/app/sdksandbox/AppOwnedSdkSandboxInterface;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 700
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_12 .. :try_end_64} :catchall_48

    .line 704
    invoke-virtual {p2}, Landroid/app/sdksandbox/AppOwnedSdkSandboxInterface;->getInterface()Landroid/os/IBinder;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->registerForAppDeath(Lcom/android/server/sdksandbox/CallingInfo;Landroid/os/IBinder;)Z

    move-result p1

    .line 706
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    if-nez p1, :cond_7b

    const/4 p1, 0x3

    .line 708
    invoke-virtual {p3, p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 711
    :cond_7b
    invoke-virtual {p0, p3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void

    .line 700
    :goto_7f
    :try_start_7f
    monitor-exit v0
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_48

    throw p0
.end method

.method registerPackageUpdateBroadcastReceiver()V
    .registers 8

    .line 418
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 419
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 420
    const-string v0, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 421
    const-string v0, "package"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 422
    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;

    invoke-direct {v1, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V

    .line 444
    iget-object v6, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mPackageAddedBroadcastReceiverLock:Ljava/lang/Object;

    monitor-enter v6

    .line 446
    :try_start_1c
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mPackageAddedBroadcastReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_29

    .line 447
    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    goto :goto_29

    :catchall_26
    move-exception v0

    move-object p0, v0

    goto :goto_47

    .line 450
    :cond_29
    :goto_29
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getEnableHsumSupportForSdkStorage()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 451
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHandler:Landroid/os/Handler;

    const/4 v5, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    goto :goto_43

    .line 458
    :cond_3b
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 465
    :goto_43
    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mPackageAddedBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 466
    monitor-exit v6

    return-void

    :goto_47
    monitor-exit v6
    :try_end_48
    .catchall {:try_start_1c .. :try_end_48} :catchall_26

    throw p0
.end method

.method public removeSdkSandboxProcessDeathCallback(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;)V
    .registers 6

    .line 652
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromApp(J)V

    .line 654
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    .line 655
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 656
    :try_start_12
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSandboxLifecycleCallbacks:Landroid/util/ArrayMap;

    .line 657
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/RemoteCallbackList;

    if-eqz p1, :cond_22

    .line 659
    invoke-virtual {p1, p3}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    goto :goto_22

    :catchall_20
    move-exception p0

    goto :goto_30

    .line 661
    :cond_22
    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_12 .. :try_end_23} :catchall_20

    .line 662
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 663
    invoke-virtual {p0, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void

    .line 661
    :goto_30
    :try_start_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_20

    throw p0
.end method

.method public requestSurfacePackage(Ljava/lang/String;Ljava/lang/String;Landroid/os/IBinder;IIILandroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V
    .registers 14

    .line 1154
    const-string v1, "SdkSandboxManager"

    :try_start_2
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {p7, v2, v3}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromApp(J)V

    .line 1156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestSurfacePackage call received. callingPackageName: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1161
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 1162
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    .line 1163
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->enforceCallerOrItsSandboxRunInForeground(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1165
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2
    :try_end_2f
    .catchall {:try_start_2 .. :try_end_2f} :catchall_36

    .line 1167
    :try_start_2f
    invoke-direct/range {p0 .. p9}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->requestSurfacePackageWithClearIdentity(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;Landroid/os/IBinder;IIILandroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_39

    .line 1178
    :try_start_32
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_36
    move-exception v0

    move-object p0, v0

    goto :goto_3f

    :catchall_39
    move-exception v0

    move-object p0, v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1179
    throw p0
    :try_end_3f
    .catchall {:try_start_32 .. :try_end_3f} :catchall_36

    .line 1184
    :goto_3f
    :try_start_3f
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    .line 1182
    invoke-interface {p9, p2, p1, p7}, Landroid/app/sdksandbox/IRequestSurfacePackageCallback;->onSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_47
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_47} :catch_48

    goto :goto_4d

    .line 1187
    :catch_48
    const-string p1, "Failed to send onRequestSurfacePackageError"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4d
    return-void
.end method

.method startSdkSandboxIfNeeded(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 7

    .line 955
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 957
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {v1, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->getSandboxStatusForApp(Lcom/android/server/sdksandbox/CallingInfo;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_21

    .line 964
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->isCallFromSdkSandbox()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 965
    const-string p0, "SdkSandboxManager"

    const-string p1, "Load SDK request is from sandbox, ignoring startSdkSandbox request"

    invoke-static {p0, p1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 968
    monitor-exit v0

    return-void

    :catchall_1b
    move-exception p0

    goto :goto_8e

    .line 970
    :cond_1d
    invoke-direct {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->addSandboxBindingCallback(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;)V

    goto :goto_45

    :cond_21
    const/4 v2, 0x2

    if-ne v1, v2, :cond_44

    .line 973
    const-string p3, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sandbox is currently being created for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", queueing load SDK request"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 978
    invoke-direct {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->addSandboxBindingCallback(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;)V

    .line 980
    monitor-exit v0

    return-void

    :cond_44
    const/4 v2, 0x0

    .line 982
    :goto_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_3 .. :try_end_46} :catchall_1b

    if-nez v2, :cond_6e

    .line 985
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->getSdkSandboxServiceForApp(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/sdksandbox/ISdkSandboxService;

    move-result-object p0

    if-nez p0, :cond_63

    .line 987
    new-instance p1, Landroid/app/sdksandbox/LoadSdkException;

    const/16 v0, 0x1f7

    const-string v1, "Sandbox is unavailable"

    invoke-direct {p1, v0, v1}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;)V

    .line 990
    const-string v0, "SdkSandboxManager"

    const-string v1, "Sandbox process was previously created, but is not available. Failing start of sandbox"

    invoke-static {v0, v1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 994
    invoke-interface {p2, p1, p3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;->onBindingFailed(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    .line 996
    :cond_63
    const-string p1, "SdkSandboxManager"

    const-string v0, "Sandbox process already exists, proceeding to load SDK"

    invoke-static {p1, v0}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 997
    invoke-interface {p2, p0, p3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;->onBindingSuccessful(Lcom/android/sdksandbox/ISdkSandboxService;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void

    .line 1004
    :cond_6e
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxStorageManager:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    invoke-virtual {p2, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->prepareSdkDataOnLoad(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1005
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeLoadSandboxStarted(J)V

    .line 1006
    const-string p2, "SdkSandboxManager"

    const-string v0, "Sandbox process does not exist, proceeding to start it."

    invoke-static {p2, v0}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1007
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;

    invoke-direct {v0, p0, p2, p1, p3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;Lcom/android/server/sdksandbox/CallingInfo;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    invoke-interface {p2, p1, v0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->bindService(Lcom/android/server/sdksandbox/CallingInfo;Landroid/content/ServiceConnection;)V

    return-void

    .line 982
    :goto_8e
    :try_start_8e
    monitor-exit v0
    :try_end_8f
    .catchall {:try_start_8e .. :try_end_8f} :catchall_1b

    throw p0
.end method

.method stopAllSandboxes()V
    .registers 4

    .line 1721
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 1722
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getStopSandboxDeadlockFix()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1724
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1725
    :try_start_b
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopAllSandboxesLocked()V

    .line 1726
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_10

    throw p0

    .line 1729
    :cond_13
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1730
    :try_start_16
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 1731
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_16 .. :try_end_1d} :catchall_34

    .line 1732
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/CallingInfo;

    .line 1733
    const-string v2, "SDK sandbox killswitch enabled"

    invoke-virtual {p0, v1, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopSdkSandboxService(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)V

    goto :goto_21

    :cond_33
    return-void

    :catchall_34
    move-exception p0

    .line 1731
    :try_start_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_34

    throw p0
.end method

.method stopAllSandboxesLocked()V
    .registers 4

    .line 1741
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_1a

    .line 1742
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLoadSdkSessions:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/CallingInfo;

    const-string v2, "SDK sandbox killswitch enabled"

    invoke-virtual {p0, v1, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopSdkSandboxService(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_1a
    return-void
.end method

.method public stopSdkSandbox(Ljava/lang/String;)V
    .registers 5

    .line 1640
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object v0

    .line 1642
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " does not have permission to stop their sandbox"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "com.android.app.sdksandbox.permission.STOP_SDK_SANDBOX"

    invoke-virtual {v1, v2, p1}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1646
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1648
    :try_start_22
    const-string p1, "App requesting sandbox kill"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopSdkSandboxService(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)V
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_2b

    .line 1650
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_2b
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1651
    throw p0
.end method

.method stopSdkSandboxService(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)V
    .registers 8

    .line 1747
    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isSdkSandboxServiceRunning(Lcom/android/server/sdksandbox/CallingInfo;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 1748
    const-string p0, "SdkSandboxManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot kill sandbox for "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", already dead"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1752
    :cond_22
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->unbindService(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1755
    invoke-static {}, Lcom/android/sdksandbox/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 1756
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->stopSandboxService(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void

    .line 1760
    :cond_33
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1761
    :goto_37
    :try_start_37
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCallingInfosWithDeathRecipients:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_5c

    .line 1762
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mCallingInfosWithDeathRecipients:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/sdksandbox/CallingInfo;

    .line 1763
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v3

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v4

    if-ne v3, v4, :cond_59

    .line 1764
    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    invoke-interface {v3, v2}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->unbindService(Lcom/android/server/sdksandbox/CallingInfo;)V

    goto :goto_59

    :catchall_57
    move-exception p0

    goto :goto_81

    :cond_59
    :goto_59
    add-int/lit8 v1, v1, 0x1

    goto :goto_37

    .line 1767
    :cond_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_37 .. :try_end_5d} :catchall_57

    .line 1768
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->toSdkSandboxUid(I)I

    move-result p1

    .line 1769
    const-string v0, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Killing sdk sandbox/s with uid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1770
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {p0, p1, p2}, Landroid/app/ActivityManager;->killUid(ILjava/lang/String;)V

    return-void

    .line 1767
    :goto_81
    :try_start_81
    monitor-exit v0
    :try_end_82
    .catchall {:try_start_81 .. :try_end_82} :catchall_57

    throw p0
.end method

.method public syncDataFromClient(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/SharedPreferencesUpdate;Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;)V
    .registers 7

    .line 1338
    :try_start_0
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromApp(J)V

    .line 1339
    invoke-virtual {p0, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    .line 1341
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    .line 1342
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->enforceCallingPackageBelongsToUid(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1344
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_20

    .line 1346
    :try_start_19
    invoke-direct {p0, p1, p3, p4}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->syncDataFromClientInternal(Lcom/android/server/sdksandbox/CallingInfo;Landroid/app/sdksandbox/SharedPreferencesUpdate;Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;)V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_22

    .line 1348
    :try_start_1c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_20
    move-exception p0

    goto :goto_27

    :catchall_22
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1349
    throw p0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_20

    .line 1354
    :goto_27
    :try_start_27
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    .line 1352
    invoke-interface {p4, p2, p1}, Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;->onError(ILjava/lang/String;)V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2f} :catch_30

    goto :goto_37

    .line 1356
    :catch_30
    const-string p1, "SdkSandboxManager"

    const-string p2, "Failed to send ISharedPreferencesSyncCallback.onError"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_37
    return-void
.end method

.method public unloadSdk(Ljava/lang/String;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 6

    .line 1023
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromApp(J)V

    .line 1025
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 1026
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    .line 1027
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->enforceCallerOrItsSandboxRunInForeground(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1029
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1031
    :try_start_19
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->unloadSdkWithClearIdentity(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_20

    .line 1033
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_20
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1034
    throw p0
.end method

.method public unregisterAppOwnedSdkSandboxInterface(Ljava/lang/String;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 6

    .line 717
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromApp(J)V

    .line 718
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p1

    .line 720
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 721
    :try_start_12
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHeldInterfaces:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 722
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mHeldInterfaces:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/ArrayMap;

    invoke-virtual {p1, p2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    :catchall_26
    move-exception p0

    goto :goto_36

    .line 724
    :cond_28
    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_12 .. :try_end_29} :catchall_26

    .line 726
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p1

    invoke-virtual {p3, p1, p2}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 727
    invoke-virtual {p0, p3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void

    .line 724
    :goto_36
    :try_start_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_26

    throw p0
.end method
