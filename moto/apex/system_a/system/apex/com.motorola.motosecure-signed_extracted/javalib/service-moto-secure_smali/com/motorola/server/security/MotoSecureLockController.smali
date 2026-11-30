.class public Lcom/motorola/server/security/MotoSecureLockController;
.super Landroid/os/Handler;
.source "MotoSecureLockController.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MotoSecureLockController"


# instance fields
.field private mAllowedUids:Ljava/util/HashSet;

.field private final mAudioManager:Landroid/media/AudioManager;

.field private final mCallStateListener:Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;

.field private mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field private mIsMotoSecureLockEnabled:Ljava/lang/Boolean;

.field private mIsMotoSecureLockSupported:Z

.field private mIsOutgoingCall:Z

.field private final mKeyguardLockedStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

.field private final mKeyguardManager:Landroid/app/KeyguardManager;

.field private mPresetAllowedUids:Ljava/util/HashSet;

.field private mPreviousState:I

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mUidRemovedReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$XWw7bRMVaEPbhUtARqrcLyVwVko(Ljava/lang/Integer;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/security/MotoSecureLockController;->lambda$transformStringToUids$0(Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAudioManager(Lcom/motorola/server/security/MotoSecureLockController;)Landroid/media/AudioManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAudioManager:Landroid/media/AudioManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/motorola/server/security/MotoSecureLockController;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsOutgoingCall(Lcom/motorola/server/security/MotoSecureLockController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsOutgoingCall:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPreviousState(Lcom/motorola/server/security/MotoSecureLockController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mPreviousState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsOutgoingCall(Lcom/motorola/server/security/MotoSecureLockController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsOutgoingCall:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPreviousState(Lcom/motorola/server/security/MotoSecureLockController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mPreviousState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mforceUnlockDeviceInternal(Lcom/motorola/server/security/MotoSecureLockController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->forceUnlockDeviceInternal()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetPackageUid(Lcom/motorola/server/security/MotoSecureLockController;Landroid/content/Context;Ljava/lang/String;)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/MotoSecureLockController;->getPackageUid(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misMotoSecureLockEnabled(Lcom/motorola/server/security/MotoSecureLockController;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->isMotoSecureLockEnabled()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misOutgoingCall(Lcom/motorola/server/security/MotoSecureLockController;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/MotoSecureLockController;->isOutgoingCall(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monSecureLockSettingsToggleChange(Lcom/motorola/server/security/MotoSecureLockController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->onSecureLockSettingsToggleChange()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateAllowedUids(Lcom/motorola/server/security/MotoSecureLockController;IZ)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/MotoSecureLockController;->updateAllowedUids(IZ)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateSecureLockProperty(Lcom/motorola/server/security/MotoSecureLockController;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/MotoSecureLockController;->updateSecureLockProperty(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 5

    .line 145
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 71
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    .line 72
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lcom/motorola/server/security/MotoSecureLockController;->mPresetAllowedUids:Ljava/util/HashSet;

    const/4 p2, 0x0

    .line 73
    iput-boolean p2, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsMotoSecureLockSupported:Z

    .line 74
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsMotoSecureLockEnabled:Ljava/lang/Boolean;

    .line 76
    iput p2, p0, Lcom/motorola/server/security/MotoSecureLockController;->mPreviousState:I

    .line 77
    iput-boolean p2, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsOutgoingCall:Z

    .line 82
    new-instance v0, Lcom/motorola/server/security/MotoSecureLockController$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/MotoSecureLockController$1;-><init>(Lcom/motorola/server/security/MotoSecureLockController;)V

    iput-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mUidRemovedReceiver:Landroid/content/BroadcastReceiver;

    .line 130
    new-instance v0, Lcom/motorola/server/security/MotoSecureLockController$2;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/MotoSecureLockController$2;-><init>(Lcom/motorola/server/security/MotoSecureLockController;)V

    iput-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mKeyguardLockedStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    .line 146
    iput-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContext:Landroid/content/Context;

    .line 147
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    iput-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mKeyguardManager:Landroid/app/KeyguardManager;

    .line 148
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAudioManager:Landroid/media/AudioManager;

    .line 149
    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 150
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContentResolver:Landroid/content/ContentResolver;

    .line 151
    new-instance p1, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;-><init>(Lcom/motorola/server/security/MotoSecureLockController;Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener-IA;)V

    iput-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mCallStateListener:Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;

    .line 153
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->initPresetAllowedUids()V

    .line 155
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->getSecureLockSettingsToggle()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsMotoSecureLockEnabled:Ljava/lang/Boolean;

    .line 156
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->isConfigScreenPrivacyEnabled()Z

    move-result p1

    iput-boolean p1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsMotoSecureLockSupported:Z

    if-eqz p1, :cond_8a

    .line 159
    iget-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContentResolver:Landroid/content/ContentResolver;

    const-string p2, "secure_locked_state"

    .line 160
    invoke-static {p2}, Lcom/motorola/android/provider/MotorolaSettings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    new-instance v0, Lcom/motorola/server/security/MotoSecureLockController$3;

    invoke-direct {v0, p0, p0}, Lcom/motorola/server/security/MotoSecureLockController$3;-><init>(Lcom/motorola/server/security/MotoSecureLockController;Landroid/os/Handler;)V

    const/4 v1, 0x1

    .line 159
    invoke-virtual {p1, p2, v1, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 167
    iget-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsMotoSecureLockEnabled:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_8d

    .line 168
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->openController()V

    goto :goto_8d

    .line 171
    :cond_8a
    invoke-direct {p0, p2}, Lcom/motorola/server/security/MotoSecureLockController;->updateSecureLockProperty(Z)V

    :cond_8d
    :goto_8d
    return-void
.end method

.method private addKeyguardLockedStateListener()V
    .registers 3

    .line 352
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mKeyguardManager:Landroid/app/KeyguardManager;

    iget-object v1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mKeyguardLockedStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    invoke-virtual {v0, v1, p0}, Landroid/app/KeyguardManager;->addKeyguardLockedStateListener(Ljava/util/concurrent/Executor;Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    goto :goto_16

    :catch_e
    move-exception p0

    .line 355
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    const-string v1, "Exception in addKeyguardLockedStateListener()"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_16
    return-void
.end method

.method private callerHasAllowListPermission()Z
    .registers 2

    .line 441
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContext:Landroid/content/Context;

    const-string v0, "com.motorola.permission.MOTO_SECURE_LOCK_ALLOW_LIST"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private forceUnlockDeviceInternal()V
    .registers 5

    .line 285
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    const-string v1, "forceUnlockDeviceInternal()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 288
    :try_start_b
    invoke-static {}, Landroid/view/WindowManagerGlobal;->getWindowManagerService()Landroid/view/IWindowManager;

    move-result-object v2

    new-instance v3, Lcom/motorola/server/security/MotoSecureLockController$4;

    invoke-direct {v3, p0}, Lcom/motorola/server/security/MotoSecureLockController$4;-><init>(Lcom/motorola/server/security/MotoSecureLockController;)V

    const/4 p0, 0x0

    invoke-interface {v2, v3, p0}, Landroid/view/IWindowManager;->dismissKeyguard(Lcom/android/internal/policy/IKeyguardDismissCallback;Ljava/lang/CharSequence;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_18} :catch_19

    goto :goto_21

    :catch_19
    move-exception p0

    .line 305
    sget-object v2, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    const-string v3, "error calling dismissKeyguard"

    invoke-static {v2, v3, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 307
    :goto_21
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private getPackageUid(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5

    .line 451
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_27

    .line 453
    :try_start_6
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result p0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_f} :catch_10

    return p0

    :catch_10
    move-exception p0

    .line 455
    sget-object p1, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Could not get package uid for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_27
    const/4 p0, -0x1

    return p0
.end method

.method private getSecureLockSettingsToggle()Z
    .registers 3

    .line 311
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContentResolver:Landroid/content/ContentResolver;

    const-string v0, "secure_locked_state"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/motorola/android/provider/MotorolaSettings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_d

    move v1, v0

    :cond_d
    return v1
.end method

.method private initPresetAllowedUids()V
    .registers 4

    .line 251
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mPresetAllowedUids:Ljava/util/HashSet;

    const/16 v1, 0x3e8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 252
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mPresetAllowedUids:Ljava/util/HashSet;

    iget-object v1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContext:Landroid/content/Context;

    const-string v2, "com.motorola.faceunlock"

    invoke-direct {p0, v1, v2}, Lcom/motorola/server/security/MotoSecureLockController;->getPackageUid(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private isAudioOrCameraServiceCalling()Z
    .registers 2

    .line 446
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    const/16 v0, 0x411

    if-eq p0, v0, :cond_f

    const/16 v0, 0x417

    if-ne p0, v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 p0, 0x1

    :goto_10
    return p0
.end method

.method private isConfigScreenPrivacyEnabled()Z
    .registers 5

    .line 331
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "bool"

    const-string v2, "android"

    const-string v3, "config_screen_privacy_enabled"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_14

    const/4 p0, 0x0

    return p0

    .line 339
    :cond_14
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method private declared-synchronized isMotoSecureLockEnabled()Z
    .registers 2

    monitor-enter p0

    .line 256
    :try_start_1
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsMotoSecureLockEnabled:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return v0

    :catchall_9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private isOutgoingCall(I)Z
    .registers 3

    const/4 v0, 0x2

    if-ne v0, p1, :cond_9

    .line 220
    iget p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mPreviousState:I

    if-nez p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method

.method private isSecureLockPropertyEnabled()Z
    .registers 3

    .line 370
    sget-object p0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    const-string v0, "isSecureLockPropertyEnabled()"

    invoke-static {p0, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    :try_start_7
    const-string p0, "persist.motosecure.secure_lock_state"

    const-string v0, "0"

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "3"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_15} :catch_16

    return p0

    :catch_16
    move-exception p0

    .line 374
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    const-string v1, "Could not get PROPERTY_SECURE_LOCK"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method private isUidAllowed(I)Z
    .registers 3

    .line 214
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    monitor-enter v0

    .line 215
    :try_start_3
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    .line 216
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method private static synthetic lambda$transformStringToUids$0(Ljava/lang/Integer;)Z
    .registers 1

    .line 436
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->isApp(I)Z

    move-result p0

    return p0
.end method

.method private onSecureLockSettingsToggleChange()V
    .registers 3

    .line 317
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->getSecureLockSettingsToggle()Z

    move-result v0

    .line 318
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->isMotoSecureLockEnabled()Z

    move-result v1

    if-eq v0, v1, :cond_16

    .line 321
    invoke-direct {p0, v0}, Lcom/motorola/server/security/MotoSecureLockController;->setIsMotoSecureLockEnabled(Z)V

    if-eqz v0, :cond_13

    .line 323
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->openController()V

    goto :goto_16

    .line 325
    :cond_13
    invoke-virtual {p0}, Lcom/motorola/server/security/MotoSecureLockController;->closeController()V

    :cond_16
    :goto_16
    return-void
.end method

.method private openController()V
    .registers 5

    .line 225
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mUidRemovedReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.UID_REMOVED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 227
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/security/MotoSecureLockController;->mCallStateListener:Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 229
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->readAllowedUids()V

    .line 230
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->addKeyguardLockedStateListener()V

    .line 233
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mKeyguardManager:Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v0

    if-eqz v0, :cond_2e

    const/4 v0, 0x1

    .line 234
    invoke-direct {p0, v0}, Lcom/motorola/server/security/MotoSecureLockController;->updateSecureLockProperty(Z)V

    :cond_2e
    return-void
.end method

.method private readAllowedUids()V
    .registers 3

    .line 396
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "secure_locked_allowed_uids"

    invoke-static {v0, v1}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_1c

    if-nez v0, :cond_b

    return-void

    .line 405
    :cond_b
    iget-object v1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    monitor-enter v1

    .line 406
    :try_start_e
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    invoke-static {v0}, Lcom/motorola/server/security/MotoSecureLockController;->transformStringToUids(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 407
    monitor-exit v1

    return-void

    :catchall_19
    move-exception p0

    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_e .. :try_end_1b} :catchall_19

    throw p0

    :catchall_1c
    move-exception p0

    .line 399
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    const-string v1, "readAllowedUids() could not getString SECURE_LOCKED_ALLOWED_UIDS"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private removeKeyguardLockedStateListener()V
    .registers 3

    .line 344
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mKeyguardManager:Landroid/app/KeyguardManager;

    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mKeyguardLockedStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    invoke-virtual {v0, p0}, Landroid/app/KeyguardManager;->removeKeyguardLockedStateListener(Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_10

    :catch_8
    move-exception p0

    .line 346
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    const-string v1, "Exception in addKeyguardLockedStateListener()"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_10
    return-void
.end method

.method private declared-synchronized setIsMotoSecureLockEnabled(Z)V
    .registers 2

    monitor-enter p0

    .line 260
    :try_start_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsMotoSecureLockEnabled:Ljava/lang/Boolean;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 261
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static transformSetToString(Ljava/util/Set;)Ljava/lang/String;
    .registers 2

    .line 423
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/security/MotoSecureLockController$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/motorola/server/security/MotoSecureLockController$$ExternalSyntheticLambda0;-><init>()V

    .line 424
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v0, ","

    .line 425
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static transformStringToUids(Ljava/lang/String;)Ljava/util/Set;
    .registers 2

    .line 431
    const-string v0, "^\\d+(,\\d+)*$"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 432
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0

    .line 434
    :cond_e
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/security/MotoSecureLockController$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/motorola/server/security/MotoSecureLockController$$ExternalSyntheticLambda2;-><init>()V

    .line 435
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/security/MotoSecureLockController$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/motorola/server/security/MotoSecureLockController$$ExternalSyntheticLambda3;-><init>()V

    .line 436
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/security/MotoSecureLockController$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/motorola/server/security/MotoSecureLockController$$ExternalSyntheticLambda4;-><init>()V

    .line 437
    invoke-static {v0}, Ljava/util/stream/Collectors;->toCollection(Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method private updateAllowedUids(IZ)Z
    .registers 6

    .line 380
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateAllowedUids() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    monitor-enter v0

    if-eqz p2, :cond_30

    .line 384
    :try_start_23
    iget-object p2, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_3a

    :catchall_2e
    move-exception p0

    goto :goto_47

    .line 386
    :cond_30
    iget-object p2, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result p1

    :goto_3a
    if-eqz p1, :cond_45

    .line 388
    iget-object p2, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    invoke-static {p2}, Lcom/motorola/server/security/MotoSecureLockController;->transformSetToString(Ljava/util/Set;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/motorola/server/security/MotoSecureLockController;->writeAllowedUids(Ljava/lang/String;)V

    .line 389
    :cond_45
    monitor-exit v0

    return p1

    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_23 .. :try_end_48} :catchall_2e

    throw p0
.end method

.method private updateSecureLockProperty(Z)V
    .registers 4

    .line 360
    sget-object p0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSecureLockProperty() blocked "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    :try_start_16
    const-string p0, "persist.motosecure.secure_lock_state"

    if-eqz p1, :cond_1f

    const-string p1, "3"

    goto :goto_21

    :catch_1d
    move-exception p0

    goto :goto_25

    .line 363
    :cond_1f
    const-string p1, "0"

    .line 362
    :goto_21
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_24} :catch_1d

    goto :goto_2c

    .line 365
    :goto_25
    sget-object p1, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    const-string v0, "updateSecureLockProperty() could not set PROPERTY_SECURE_LOCK"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2c
    return-void
.end method

.method private writeAllowedUids(Ljava/lang/String;)V
    .registers 3

    .line 412
    :try_start_0
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContentResolver:Landroid/content/ContentResolver;

    const-string v0, "secure_locked_allowed_uids"

    invoke-static {p0, v0, p1}, Lcom/motorola/android/provider/MotorolaSettings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1a

    .line 414
    sget-object p0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    const-string p1, "writeAllowedUids() could not putString in SECURE_LOCKED_ALLOWED_UIDS"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    goto :goto_1a

    :catchall_12
    move-exception p0

    .line 417
    sget-object p1, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    const-string v0, "writeAllowedUids() could not putString"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1a
    :goto_1a
    return-void
.end method


# virtual methods
.method public closeController()V
    .registers 3

    .line 239
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mUidRemovedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 240
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mCallStateListener:Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    .line 241
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->removeKeyguardLockedStateListener()V

    const/4 v0, 0x0

    .line 242
    invoke-direct {p0, v0}, Lcom/motorola/server/security/MotoSecureLockController;->updateSecureLockProperty(Z)V

    return-void
.end method

.method public forceUnlockDevice()V
    .registers 2

    .line 264
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->isAudioOrCameraServiceCalling()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 269
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->forceUnlockDeviceInternal()V

    return-void

    .line 265
    :cond_a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "caller "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " cannot call forceUnlockDevice"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 266
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    new-instance v0, Ljava/lang/SecurityException;

    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getUidsAllowed()[I
    .registers 3

    .line 200
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->callerHasAllowListPermission()Z

    move-result v0

    if-nez v0, :cond_32

    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->isAudioOrCameraServiceCalling()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_32

    .line 201
    :cond_d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "caller "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " cannot call getUidsAllowed"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 202
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    new-instance v0, Ljava/lang/SecurityException;

    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 205
    :cond_32
    :goto_32
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 206
    iget-object v1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mPresetAllowedUids:Ljava/util/HashSet;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 207
    iget-object v1, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    monitor-enter v1

    .line 208
    :try_start_3f
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mAllowedUids:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 209
    monitor-exit v1
    :try_end_45
    .catchall {:try_start_3f .. :try_end_45} :catchall_57

    .line 210
    invoke-virtual {v0}, Ljava/util/HashSet;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/security/MotoSecureLockController$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/motorola/server/security/MotoSecureLockController$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p0

    return-object p0

    :catchall_57
    move-exception p0

    .line 209
    :try_start_58
    monitor-exit v1
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_57

    throw p0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 177
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1c

    goto :goto_27

    .line 180
    :cond_1c
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    if-eqz p1, :cond_23

    goto :goto_24

    :cond_23
    const/4 v1, 0x0

    :goto_24
    invoke-direct {p0, v0, v1}, Lcom/motorola/server/security/MotoSecureLockController;->updateAllowedUids(IZ)Z

    :goto_27
    return-void
.end method

.method public isEnforcedForUid(I)Z
    .registers 4

    .line 274
    iget-boolean v0, p0, Lcom/motorola/server/security/MotoSecureLockController;->mIsOutgoingCall:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 277
    :cond_6
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->isSecureLockPropertyEnabled()Z

    move-result v0

    if-nez v0, :cond_d

    return v1

    .line 281
    :cond_d
    invoke-direct {p0, p1}, Lcom/motorola/server/security/MotoSecureLockController;->isUidAllowed(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public setAllowedStateForUid(IZ)V
    .registers 6

    .line 186
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecureLockController;->callerHasAllowListPermission()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 191
    sget-object v0, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAllowedStateForUid(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " isAllowed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    invoke-static {p1}, Landroid/os/UserHandle;->isApp(I)Z

    move-result v1

    if-nez v1, :cond_44

    .line 193
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "unable to apply allowlist to UID "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; ignoring"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_44
    const/4 v0, 0x1

    .line 196
    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    .line 187
    :cond_4d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "caller "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " cannot call setAllowedStateForUid"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 188
    sget-object p1, Lcom/motorola/server/security/MotoSecureLockController;->TAG:Ljava/lang/String;

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    new-instance p1, Ljava/lang/SecurityException;

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
