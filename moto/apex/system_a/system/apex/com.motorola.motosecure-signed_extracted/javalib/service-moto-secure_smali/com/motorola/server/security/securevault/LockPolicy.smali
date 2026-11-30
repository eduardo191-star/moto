.class Lcom/motorola/server/security/securevault/LockPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "LockPolicy.java"


# instance fields
.field private mReadyForObserver:Landroid/view/IDisplayWindowListener;

.field private mReadyForState:Z

.field private mTaskStackListener:Landroid/app/TaskStackListener;

.field private mTopTask:Landroid/app/ActivityManager$RunningTaskInfo;

.field private mUnlockedTime:J


# direct methods
.method public static synthetic $r8$lambda$CNc6F9UXAOZCReccR-Pb5V3CjE4(Lcom/motorola/server/security/securevault/LockPolicy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$countUsageOfSecureFolderContext$12(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$HA2S8sZw2BP2jcCgfXVzUBmkZGA(Lcom/motorola/server/security/securevault/LockPolicy;JLandroid/content/Context;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$setSecureVaultLockTimeout$3(JLandroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TfxnY4Wblud5MnJ9FhpEUygM5Ns(Lcom/motorola/server/security/securevault/LockPolicy;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$isProfileScreenLockEnabled$7(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UvZDf2-3RIEaT08qn79j_3hxnsY(Lcom/motorola/server/security/securevault/LockPolicy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$refreshProfileLockTimeout$4(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$_9pCzeBLfOb0o8ZEK661Sg8pG_U(Lcom/motorola/server/security/securevault/LockPolicy;)Ljava/lang/Long;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$getLockTimeout$0()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$coZdOIY_GhtN5Ob7mQmEwhGNGgU(Lcom/motorola/server/security/securevault/LockPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$unregisterReadyForObserver$11()V

    return-void
.end method

.method public static synthetic $r8$lambda$e0rOD3pdXPiTsL58pNtwfmDzTN8(Lcom/motorola/server/security/securevault/LockPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$registerReadyForObserver$10()V

    return-void
.end method

.method public static synthetic $r8$lambda$fRCXJ4cSPlPQjDz1wZT7Tx6yCoI(Lcom/motorola/server/security/securevault/LockPolicy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$setSecureVaultLockOnScreenLock$2(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$jAojcIw5MdeoJ8mHSQ9a_FMEstU(Lcom/motorola/server/security/securevault/LockPolicy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$updateImmediateLock$6(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$k0ttIzHYsoz2WS0r_czfndRWhAg(Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$isVaultProfileUnlocked$1(Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$nL59B7nDBl-Tk2YoAKmyTvlZHec(Lcom/motorola/server/security/securevault/LockPolicy;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$isReadyForEnabled$8()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$suCB3e8N9UN7U1vxSSB6lkDFjVA(Lcom/motorola/server/security/securevault/LockPolicy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$onReadyForUpdated$9(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$z3SiazpBIRXrLo6THGJGo1QwvKI(Lcom/motorola/server/security/securevault/LockPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->lambda$onTaskStackUpdated$5()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmReadyForState(Lcom/motorola/server/security/securevault/LockPolicy;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mReadyForState:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTopTask(Lcom/motorola/server/security/securevault/LockPolicy;)Landroid/app/ActivityManager$RunningTaskInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mTopTask:Landroid/app/ActivityManager$RunningTaskInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmReadyForState(Lcom/motorola/server/security/securevault/LockPolicy;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mReadyForState:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTopTask(Lcom/motorola/server/security/securevault/LockPolicy;Landroid/app/ActivityManager$RunningTaskInfo;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mTopTask:Landroid/app/ActivityManager$RunningTaskInfo;

    return-void
.end method

.method static bridge synthetic -$$Nest$monReadyForUpdated(Lcom/motorola/server/security/securevault/LockPolicy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->onReadyForUpdated(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monTaskStackUpdated(Lcom/motorola/server/security/securevault/LockPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->onTaskStackUpdated()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateImmediateLock(Lcom/motorola/server/security/securevault/LockPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->updateImmediateLock()V

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 34
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mReadyForState:Z

    .line 48
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy$1;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;)V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mReadyForObserver:Landroid/view/IDisplayWindowListener;

    .line 89
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$2;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy$2;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;)V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mTaskStackListener:Landroid/app/TaskStackListener;

    return-void
.end method

.method private countUsageOfSecureFolderContext(Z)V
    .registers 3

    .line 403
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;Z)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private getLastResumedActivityUserId()I
    .registers 3

    .line 167
    :try_start_0
    invoke-static {}, Landroid/app/ActivityTaskManager;->getService()Landroid/app/IActivityTaskManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/app/IActivityTaskManager;->getLastResumedActivityUserId()I

    move-result p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_12

    :catch_9
    move-exception p0

    .line 169
    const-string v0, "SecureVault"

    const-string v1, "getLastResumedActivityUserId"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    :goto_12
    return p0
.end method

.method private isInSecureContext(I)Z
    .registers 4

    .line 284
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->getLastResumedActivityUserId()I

    move-result v0

    if-eq p1, v0, :cond_41

    iget-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mTopTask:Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz v0, :cond_3f

    iget v1, v0, Landroid/app/ActivityManager$RunningTaskInfo;->userId:I

    if-eq v1, p1, :cond_41

    iget-object p1, v0, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;

    const-string v0, "com.motorola.securevault"

    if-eqz p1, :cond_1e

    .line 285
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_41

    :cond_1e
    iget-object p1, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mTopTask:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-eqz p1, :cond_3f

    .line 286
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_41

    iget-object p0, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mTopTask:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    .line 287
    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "com.android.intentresolver"

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3f

    goto :goto_41

    :cond_3f
    const/4 p0, 0x0

    goto :goto_42

    :cond_41
    :goto_41
    const/4 p0, 0x1

    :goto_42
    return p0
.end method

.method private isProfileScreenLockEnabled()Z
    .registers 3

    .line 298
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v0

    .line 299
    new-instance v1, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, v0}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda9;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;I)V

    invoke-static {v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$countUsageOfSecureFolderContext$12(Z)V
    .registers 7

    .line 405
    :try_start_0
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getTimeOfLastAppResumedInSFContext()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    if-eqz p1, :cond_16

    cmp-long v4, v0, v2

    if-nez v4, :cond_16

    .line 407
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/utils/Utils;->registerTimeOfSFContextIsResumed(J)V

    goto :goto_2e

    :catch_14
    move-exception p0

    goto :goto_27

    :cond_16
    if-nez p1, :cond_2e

    cmp-long p1, v0, v2

    if-eqz p1, :cond_2e

    .line 409
    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->calculateTimeDifference(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->addSFContextUsageTime(J)V

    .line 410
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->resetTimeOfLastAppResumedInSFContext()V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_26} :catch_14

    goto :goto_2e

    .line 413
    :goto_27
    const-string p1, "SecureVault"

    const-string v0, "countUsageOfSecureFolderContext error"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2e
    :goto_2e
    return-void
.end method

.method private synthetic lambda$getLockTimeout$0()Ljava/lang/Long;
    .registers 3

    .line 141
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 142
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isProfileScreenLockEnabled$7(I)Ljava/lang/Boolean;
    .registers 4

    .line 300
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result p1

    if-ltz p1, :cond_33

    .line 302
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2d

    .line 303
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getKeyguardManager()Landroid/app/KeyguardManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/app/KeyguardManager;->isDeviceSecure(I)Z

    move-result p0

    if-eqz p0, :cond_2d

    goto :goto_2e

    :cond_2d
    const/4 v1, 0x0

    .line 302
    :goto_2e
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_33
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$isReadyForEnabled$8()Ljava/lang/Boolean;
    .registers 4

    .line 355
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.motorola.securevault"

    const-string v2, "keep_unlocked_in_ready_for"

    invoke-static {v0, v1, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationIntResource(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_22

    .line 357
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getMotoSecureProxyManager()Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->getReadyForDisplayCount()I

    move-result p0

    if-lez p0, :cond_22

    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    .line 355
    :goto_23
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$isVaultProfileUnlocked$1(Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 1

    .line 179
    invoke-virtual {p0}, Landroid/content/Context;->getUserId()I

    move-result p0

    .line 180
    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->isUserUnlockedInternal(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$onReadyForUpdated$9(Z)V
    .registers 6

    .line 363
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-gez v0, :cond_10

    return-void

    :cond_10
    if-eqz p1, :cond_25

    .line 367
    invoke-static {v0}, Lcom/motorola/server/security/securevault/utils/Utils;->isUserUnlockedInternal(I)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 368
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getPowerManagerInternal()Landroid/os/PowerManagerInternal;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/PowerManagerInternal;->setMaximumScreenOffTimeoutFromDeviceAdmin(IJ)V

    :cond_25
    if-nez p1, :cond_2a

    .line 372
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->refreshProfileLockTimeout()V

    .line 374
    :cond_2a
    new-instance p1, Landroid/content/Intent;

    const-string v1, "com.motorola.securevault.action.ACTION_READY_FOR_UPDATED"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 375
    const-string v1, "com.motorola.securevault"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 376
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    const-string v3, "com.motorola.permission.SECURE_VAULT"

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 378
    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/LockPolicy;->isInSecureContext(I)Z

    move-result p1

    if-nez p1, :cond_50

    .line 379
    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/LockPolicy;->lockSecureVaultProfile(I)V

    :cond_50
    return-void
.end method

.method private synthetic lambda$onTaskStackUpdated$5()V
    .registers 1

    .line 254
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->updateImmediateLock()V

    return-void
.end method

.method private synthetic lambda$refreshProfileLockTimeout$4(I)V
    .registers 7

    .line 222
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result p1

    if-gez p1, :cond_f

    return-void

    .line 226
    :cond_f
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_43

    .line 227
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_43

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    .line 228
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_37

    goto :goto_38

    :cond_37
    move-wide v0, v2

    .line 230
    :goto_38
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPowerManagerInternal()Landroid/os/PowerManagerInternal;

    move-result-object p0

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/PowerManagerInternal;->setMaximumScreenOffTimeoutFromDeviceAdmin(IJ)V

    :cond_43
    return-void
.end method

.method private synthetic lambda$registerReadyForObserver$10()V
    .registers 2

    .line 386
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getIWindowManager()Landroid/view/IWindowManager;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 388
    iget-object p0, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mReadyForObserver:Landroid/view/IDisplayWindowListener;

    invoke-interface {v0, p0}, Landroid/view/IWindowManager;->registerDisplayWindowListener(Landroid/view/IDisplayWindowListener;)[I

    :cond_f
    return-void
.end method

.method private synthetic lambda$setSecureVaultLockOnScreenLock$2(Z)V
    .registers 3

    .line 189
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    if-eqz p1, :cond_c

    const/4 p1, 0x2

    goto :goto_d

    :cond_c
    const/4 p1, 0x1

    :goto_d
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(II)Z

    return-void
.end method

.method private synthetic lambda$setSecureVaultLockTimeout$3(JLandroid/content/Context;)V
    .registers 4

    .line 200
    invoke-virtual {p3}, Landroid/content/Context;->getUserId()I

    move-result p3

    invoke-direct {p0, p3, p1, p2}, Lcom/motorola/server/security/securevault/LockPolicy;->setSecureVaultLockTimeoutInternal(IJ)V

    return-void
.end method

.method private synthetic lambda$unregisterReadyForObserver$11()V
    .registers 2

    .line 395
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getIWindowManager()Landroid/view/IWindowManager;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 397
    iget-object p0, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mReadyForObserver:Landroid/view/IDisplayWindowListener;

    invoke-interface {v0, p0}, Landroid/view/IWindowManager;->unregisterDisplayWindowListener(Landroid/view/IDisplayWindowListener;)V

    :cond_f
    return-void
.end method

.method private synthetic lambda$updateImmediateLock$6(I)V
    .registers 3

    .line 276
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->isInSecureContext(I)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 279
    :cond_7
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->lockSecureVaultProfile(I)V

    return-void
.end method

.method private lockSecureVaultProfile(I)V
    .registers 4

    .line 291
    const-string v0, "lockSecureVaultProfile"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 292
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getLockPatternUtils()Lcom/android/internal/widget/LockPatternUtils;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/widget/LockPatternUtils;->requireStrongAuth(II)V

    .line 294
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getTrustManager()Landroid/app/trust/TrustManager;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/app/trust/TrustManager;->setDeviceLockedForUser(IZ)V

    return-void
.end method

.method private onReadyForUpdated(Z)V
    .registers 3

    .line 362
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda10;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;Z)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private onTaskStackUpdated()V
    .registers 2

    .line 253
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda8;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private refreshProfileLockTimeout()V
    .registers 3

    .line 220
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v0

    .line 221
    new-instance v1, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;I)V

    invoke-static {v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private registerReadyForObserver()V
    .registers 2

    .line 385
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda11;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private registerTaskStackListener()V
    .registers 3

    .line 238
    :try_start_0
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mTaskStackListener:Landroid/app/TaskStackListener;

    invoke-interface {v0, v1}, Landroid/app/IActivityManager;->registerTaskStackListener(Landroid/app/ITaskStackListener;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_f

    .line 240
    :catch_a
    const-string v0, "Cannot register task listener"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    :goto_f
    return-void
.end method

.method private resetTimeOfLastAppResumedInSFContext()V
    .registers 4

    .line 419
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/motorola/server/security/securevault/PersistenceController;->putCheckinLong(IJ)Z

    return-void
.end method

.method private setSecureVaultLockTimeoutInternal(IJ)V
    .registers 9

    .line 205
    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    .line 206
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 209
    :try_start_8
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v3

    invoke-virtual {v3}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v3

    const/4 v4, 0x4

    invoke-virtual {v3, v4, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->put(ILjava/lang/String;)Z
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_31

    .line 211
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_24

    .line 214
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->isReadyForEnabled()Z

    move-result v2

    if-nez v2, :cond_24

    goto :goto_25

    :cond_24
    move-wide p2, v0

    .line 215
    :goto_25
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPowerManagerInternal()Landroid/os/PowerManagerInternal;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/PowerManagerInternal;->setMaximumScreenOffTimeoutFromDeviceAdmin(IJ)V

    return-void

    :catchall_31
    move-exception p0

    .line 211
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 212
    throw p0
.end method

.method private unregisterReadyForObserver()V
    .registers 2

    .line 394
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda7;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private unregisterTaskStackListener()V
    .registers 3

    .line 246
    :try_start_0
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mTaskStackListener:Landroid/app/TaskStackListener;

    invoke-interface {v0, v1}, Landroid/app/IActivityManager;->unregisterTaskStackListener(Landroid/app/ITaskStackListener;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_f

    .line 248
    :catch_a
    const-string v0, "Cannot unregister task listener"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    :goto_f
    return-void
.end method

.method private updateImmediateLock()V
    .registers 6

    .line 259
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-gez v0, :cond_10

    return-void

    .line 263
    :cond_10
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->getLockTimeout()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1b

    return-void

    .line 266
    :cond_1b
    invoke-static {v0}, Lcom/motorola/server/security/securevault/utils/Utils;->isUserUnlockedInternal(I)Z

    move-result v1

    if-nez v1, :cond_22

    return-void

    .line 269
    :cond_22
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->isReadyForEnabled()Z

    move-result v1

    if-eqz v1, :cond_29

    return-void

    .line 272
    :cond_29
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mUnlockedTime:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    cmp-long v1, v1, v3

    if-gez v1, :cond_37

    return-void

    .line 275
    :cond_37
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, v0}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda12;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 280
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public getLockTimeout()J
    .registers 3

    .line 139
    const-string v0, "getLockTimeout"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 140
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingReturnable(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    if-eqz p0, :cond_17

    .line 145
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_17
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public handleLockedBootBroadcast()V
    .registers 1

    .line 310
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->registerTaskStackListener()V

    .line 311
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->registerReadyForObserver()V

    return-void
.end method

.method public handlePackageAddedOrRemoved(II)V
    .registers 3

    if-ne p1, p2, :cond_8

    .line 349
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->isReadyForEnabled()Z

    move-result p1

    iput-boolean p1, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mReadyForState:Z

    :cond_8
    return-void
.end method

.method public handleScreenBroadcast(I)V
    .registers 8

    .line 334
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->isProfileScreenLockEnabled()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->isReadyForEnabled()Z

    move-result v0

    if-nez v0, :cond_28

    .line 335
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->getLockTimeout()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v2, v0

    if-nez v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    if-eqz v0, :cond_20

    const-wide/16 v4, 0x0

    .line 338
    invoke-direct {p0, p1, v4, v5}, Lcom/motorola/server/security/securevault/LockPolicy;->setSecureVaultLockTimeoutInternal(IJ)V

    .line 340
    :cond_20
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->lockSecureVaultProfile(I)V

    if-eqz v0, :cond_28

    .line 342
    invoke-direct {p0, p1, v2, v3}, Lcom/motorola/server/security/securevault/LockPolicy;->setSecureVaultLockTimeoutInternal(IJ)V

    :cond_28
    return-void
.end method

.method public handleShutdownBroadcast()V
    .registers 3

    .line 327
    const-string v0, "ACTION_SHUTDOWN"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 328
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->isLastResumedActivityOfVaultProfile()Z

    move-result p0

    if-eqz p0, :cond_16

    .line 329
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getTimeOfLastAppResumedInSFContext()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->calculateTimeDifference(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->addSFContextUsageTime(J)V

    :cond_16
    return-void
.end method

.method public handleVaultLockedChanged(I)V
    .registers 5

    .line 315
    invoke-static {p1}, Lcom/motorola/server/security/securevault/utils/Utils;->isUserUnlockedInternal(I)Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 316
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/motorola/server/security/securevault/LockPolicy;->mUnlockedTime:J

    .line 317
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$3;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy$3;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1e
    return-void
.end method

.method public isLastResumedActivityOfVaultProfile()Z
    .registers 4

    .line 151
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerPlatformApp()V

    .line 153
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->hasVaultProfile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_13

    return v1

    .line 156
    :cond_13
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    .line 157
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->getLastResumedActivityUserId()I

    move-result v2

    if-ne v2, v0, :cond_26

    const/4 v1, 0x1

    .line 159
    :cond_26
    invoke-direct {p0, v1}, Lcom/motorola/server/security/securevault/LockPolicy;->countUsageOfSecureFolderContext(Z)V

    return v1
.end method

.method public isReadyForEnabled()Z
    .registers 2

    .line 354
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method public isVaultProfileUnlocked()Z
    .registers 3

    .line 175
    const-string v0, "isVaultProfileUnlocked"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 177
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    new-instance v1, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v0, p0, v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContextWithBooleanReturn(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContext;)Z

    move-result p0

    return p0
.end method

.method protected onProfileCreated(I)V
    .registers 4

    .line 127
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->registerTaskStackListener()V

    .line 128
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->registerReadyForObserver()V

    const-wide/16 v0, -0x1

    .line 129
    invoke-direct {p0, p1, v0, v1}, Lcom/motorola/server/security/securevault/LockPolicy;->setSecureVaultLockTimeoutInternal(IJ)V

    return-void
.end method

.method protected onProfileRemoved()V
    .registers 1

    .line 134
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->unregisterTaskStackListener()V

    .line 135
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->unregisterReadyForObserver()V

    return-void
.end method

.method public onStart()V
    .registers 2

    .line 120
    const-string v0, "onStart()"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 121
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->refreshProfileLockTimeout()V

    .line 122
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->resetTimeOfLastAppResumedInSFContext()V

    return-void
.end method

.method public setSecureVaultLockOnScreenLock(Z)V
    .registers 4

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setProfileAutoLockEnabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 188
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;Z)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public setSecureVaultLockTimeout(J)V
    .registers 6

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSecureVaultLockTimeout: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 198
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    new-instance v2, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, p2}, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;J)V

    invoke-static {v0, v1, v2}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContext(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;)V

    return-void
.end method
