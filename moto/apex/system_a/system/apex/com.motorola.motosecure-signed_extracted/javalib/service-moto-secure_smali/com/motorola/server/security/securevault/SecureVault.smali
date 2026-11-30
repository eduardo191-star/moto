.class public Lcom/motorola/server/security/securevault/SecureVault;
.super Ljava/lang/Object;
.source "SecureVault.java"


# instance fields
.field private mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

.field private mCheckinPolicy:Lcom/motorola/server/security/securevault/CheckinPolicy;

.field private mContextPolicy:Lcom/motorola/server/security/securevault/ContextPolicy;

.field private mDumpPolicy:Lcom/motorola/server/security/securevault/DumpPolicy;

.field private mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

.field private mFacePolicy:Lcom/motorola/server/security/securevault/FacePolicy;

.field private mFailedActivityStartPolicy:Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;

.field private mFeatureAvailablePolicy:Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;

.field private mFingerprintPolicy:Lcom/motorola/server/security/securevault/FingerprintPolicy;

.field private mGoogleAccountPolicy:Lcom/motorola/server/security/securevault/GoogleAccountPolicy;

.field private mHideAppPolicy:Lcom/motorola/server/security/securevault/HideAppPolicy;

.field private mIconThemePolicy:Lcom/motorola/server/security/securevault/IconThemePolicy;

.field private mIntentPolicy:Lcom/motorola/server/security/securevault/IntentPolicy;

.field private mInvalidateBiometricPolicy:Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy;

.field private mInvisiblePatternPolicy:Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;

.field private mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

.field private mMoveAppPolicy:Lcom/motorola/server/security/securevault/MoveAppPolicy;

.field private mNotificationPolicy:Lcom/motorola/server/security/securevault/NotificationPolicy;

.field private mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;

.field private mProfileUnlockedPolicy:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;

.field private mQuietModeRevoker:Lcom/motorola/server/security/securevault/QuietModeRevoker;

.field private mResetCredentialsPolicy:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

.field private mRevokePermissionPolicy:Lcom/motorola/server/security/securevault/RevokePermissionPolicy;

.field private mSecureVaultAppPolicy:Lcom/motorola/server/security/securevault/SecureVaultAppPolicy;

.field private mSecureVaultReceiver:Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;

.field private mSharePolicy:Lcom/motorola/server/security/securevault/SharePolicy;

.field private mUsbPolicy:Lcom/motorola/server/security/securevault/UsbPolicy;

.field private mUserFilteringPolicy:Lcom/motorola/server/security/securevault/UserFilteringPolicy;

.field private mWifiBlockListPolicy:Lcom/motorola/server/security/securevault/WifiBlockListPolicy;


# direct methods
.method public static synthetic $r8$lambda$4Tby2SN7R_YyyFn_IoVurDPx5Og(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$dump$8(Ljava/lang/String;Ljava/io/PrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9CPGx-q-ICX_WVyuRTkTgWgYjTk(Ljava/util/Map;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$dump$10(Ljava/util/Map;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9yzXCLbnCmZC5gvPI0ya_rLZ8IQ(I)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$getPolicyString$5(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BdzlRMbpJIKknfPk6aowjlnRM8s()V
    .registers 0

    .line 0
    invoke-static {}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$dump$9()V

    return-void
.end method

.method public static synthetic $r8$lambda$E3pB-WetY9NkPsBJHHCUzZL8f88(II)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$setPolicyInt$2(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$FlJONqqpzIygyTDPCALJkV-u0sc(Lcom/motorola/server/security/securevault/SecureVault;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$getPolicyBoolean$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JEutorunmhEcRw8BHKSk_icHYH8(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$dump$7(Ljava/lang/String;Ljava/io/PrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QQk0dtZDH0dX99gL5RJELnQ43Qo(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$setupVaultProfileUserWithAccount$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WLJSaCXGn9_g-NjUxi0l3kNjgGI(ILjava/lang/String;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$setPolicyString$4(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WU4nklTdZThW8l97f1DqNgW5Z6k(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$dump$6(Ljava/lang/String;Ljava/io/PrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YjFW4gBAbQSZRZ5c37iS3tNUP44(I)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/security/securevault/SecureVault;->lambda$getPolicyInt$3(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleSecureVaultReceiver(Lcom/motorola/server/security/securevault/SecureVault;Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault;->handleSecureVaultReceiver(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/AppPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    .line 50
    new-instance v0, Lcom/motorola/server/security/securevault/CheckinPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/CheckinPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mCheckinPolicy:Lcom/motorola/server/security/securevault/CheckinPolicy;

    .line 51
    new-instance v0, Lcom/motorola/server/security/securevault/ContextPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/ContextPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mContextPolicy:Lcom/motorola/server/security/securevault/ContextPolicy;

    .line 52
    new-instance v0, Lcom/motorola/server/security/securevault/DumpPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/DumpPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mDumpPolicy:Lcom/motorola/server/security/securevault/DumpPolicy;

    .line 53
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    .line 54
    new-instance v0, Lcom/motorola/server/security/securevault/FacePolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/FacePolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mFacePolicy:Lcom/motorola/server/security/securevault/FacePolicy;

    .line 55
    new-instance v0, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mFailedActivityStartPolicy:Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;

    .line 56
    new-instance v0, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mFeatureAvailablePolicy:Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;

    .line 57
    new-instance v0, Lcom/motorola/server/security/securevault/FingerprintPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/FingerprintPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mFingerprintPolicy:Lcom/motorola/server/security/securevault/FingerprintPolicy;

    .line 58
    new-instance v0, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mGoogleAccountPolicy:Lcom/motorola/server/security/securevault/GoogleAccountPolicy;

    .line 59
    new-instance v0, Lcom/motorola/server/security/securevault/HideAppPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/HideAppPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mHideAppPolicy:Lcom/motorola/server/security/securevault/HideAppPolicy;

    .line 60
    new-instance v0, Lcom/motorola/server/security/securevault/IconThemePolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/IconThemePolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mIconThemePolicy:Lcom/motorola/server/security/securevault/IconThemePolicy;

    .line 61
    new-instance v0, Lcom/motorola/server/security/securevault/IntentPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/IntentPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mIntentPolicy:Lcom/motorola/server/security/securevault/IntentPolicy;

    .line 62
    new-instance v0, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mInvisiblePatternPolicy:Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;

    .line 63
    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/LockPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    .line 64
    new-instance v0, Lcom/motorola/server/security/securevault/NotificationPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/NotificationPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mNotificationPolicy:Lcom/motorola/server/security/securevault/NotificationPolicy;

    .line 65
    new-instance v0, Lcom/motorola/server/security/securevault/ProfilePolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/ProfilePolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;

    .line 66
    new-instance v0, Lcom/motorola/server/security/securevault/RevokePermissionPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/RevokePermissionPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mRevokePermissionPolicy:Lcom/motorola/server/security/securevault/RevokePermissionPolicy;

    .line 67
    new-instance v0, Lcom/motorola/server/security/securevault/QuietModeRevoker;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/QuietModeRevoker;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mQuietModeRevoker:Lcom/motorola/server/security/securevault/QuietModeRevoker;

    .line 68
    new-instance v0, Lcom/motorola/server/security/securevault/SharePolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/SharePolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mSharePolicy:Lcom/motorola/server/security/securevault/SharePolicy;

    .line 69
    new-instance v0, Lcom/motorola/server/security/securevault/UsbPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/UsbPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mUsbPolicy:Lcom/motorola/server/security/securevault/UsbPolicy;

    .line 70
    new-instance v0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mWifiBlockListPolicy:Lcom/motorola/server/security/securevault/WifiBlockListPolicy;

    .line 71
    new-instance v0, Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mInvalidateBiometricPolicy:Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy;

    .line 72
    new-instance v0, Lcom/motorola/server/security/securevault/UserFilteringPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/UserFilteringPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mUserFilteringPolicy:Lcom/motorola/server/security/securevault/UserFilteringPolicy;

    .line 73
    new-instance v0, Lcom/motorola/server/security/securevault/MoveAppPolicy;

    iget-object v1, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    iget-object v2, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;

    iget-object v3, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-direct {v0, v1, v2, v3}, Lcom/motorola/server/security/securevault/MoveAppPolicy;-><init>(Lcom/motorola/server/security/securevault/AppPolicy;Lcom/motorola/server/security/securevault/ProfilePolicy;Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mMoveAppPolicy:Lcom/motorola/server/security/securevault/MoveAppPolicy;

    .line 75
    new-instance v0, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mResetCredentialsPolicy:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

    .line 76
    new-instance v0, Lcom/motorola/server/security/securevault/SecureVaultAppPolicy;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/SecureVaultAppPolicy;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mSecureVaultAppPolicy:Lcom/motorola/server/security/securevault/SecureVaultAppPolicy;

    .line 77
    new-instance v0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;

    iget-object v1, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-direct {v0, v1}, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;-><init>(Lcom/motorola/server/security/securevault/LockPolicy;)V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfileUnlockedPolicy:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;

    .line 80
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/security/securevault/Injector;->init(Landroid/content/Context;)V

    .line 81
    new-instance p1, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;-><init>(Lcom/motorola/server/security/securevault/SecureVault;Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver-IA;)V

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->setSecureVaultReceiver(Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;)V

    .line 82
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->registerReceivers()V

    .line 83
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->initPolicies()V

    return-void
.end method

.method private buildBaseIntentFilter()Landroid/content/IntentFilter;
    .registers 2

    .line 502
    new-instance p0, Landroid/content/IntentFilter;

    invoke-direct {p0}, Landroid/content/IntentFilter;-><init>()V

    const/16 v0, 0x3e7

    .line 503
    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->setPriority(I)V

    return-object p0
.end method

.method private buildBootIntentFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;
    .registers 2

    .line 548
    const-string p0, "android.intent.action.LOCKED_BOOT_COMPLETED"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object p1
.end method

.method private buildDeviceLockFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;
    .registers 2

    .line 571
    const-string p0, "android.intent.action.DEVICE_LOCKED_CHANGED"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object p1
.end method

.method private buildLockScreenIntentFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;
    .registers 2

    .line 533
    const-string p0, "android.intent.action.USER_PRESENT"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 534
    const-string p0, "android.intent.action.SCREEN_ON"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 535
    const-string p0, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object p1
.end method

.method private buildNewManagedProfileFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;
    .registers 2

    .line 561
    const-string p0, "android.intent.action.MANAGED_PROFILE_ADDED"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object p1
.end method

.method private buildPackageUpdatedIntentFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;
    .registers 2

    .line 516
    const-string p0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 517
    const-string p0, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 518
    const-string p0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 519
    const-string p0, "package"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    return-object p1
.end method

.method private buildShutdownIntentFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;
    .registers 2

    .line 566
    const-string p0, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object p1
.end method

.method private getSecureVaultReceiver()Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;
    .registers 1

    .line 98
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mSecureVaultReceiver:Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;

    return-object p0
.end method

.method private handleSecureVaultReceiver(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 14

    .line 580
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 581
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_12

    .line 582
    const-string v1, "android.intent.extra.UID"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    goto :goto_13

    :cond_12
    move v1, v0

    :goto_13
    if-eqz p1, :cond_1b

    .line 584
    invoke-static {v1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    move v5, v3

    goto :goto_1c

    :cond_1b
    move v5, v0

    :goto_1c
    if-eqz p1, :cond_26

    .line 586
    const-string v3, "android.intent.extra.REPLACING"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    move v6, p1

    goto :goto_27

    :cond_26
    move v6, v0

    .line 589
    :goto_27
    const-string p1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "android.intent.action.PACKAGE_REMOVED"

    if-nez v3, :cond_3a

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    goto :goto_3a

    :cond_38
    const/4 v3, 0x0

    goto :goto_42

    .line 590
    :cond_3a
    :goto_3a
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object v3

    :goto_42
    if-nez v5, :cond_60

    .line 592
    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_60

    .line 593
    const-string v7, "com.motorola.securevault"

    invoke-virtual {v3, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_60

    if-nez v5, :cond_60

    if-eqz v6, :cond_60

    .line 595
    iget-object v7, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {v7}, Lcom/motorola/server/security/securevault/AppPolicy;->setupNotAllowedAppstoInstallLists()V

    .line 596
    iget-object v7, p0, Lcom/motorola/server/security/securevault/SecureVault;->mUserFilteringPolicy:Lcom/motorola/server/security/securevault/UserFilteringPolicy;

    invoke-virtual {v7}, Lcom/motorola/server/security/securevault/UserFilteringPolicy;->setupVaultProfileFilterList()V

    .line 599
    :cond_60
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v7

    invoke-virtual {v7}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v7

    .line 600
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v8

    .line 599
    invoke-static {v7, v8}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v7

    .line 602
    const-string v8, "android.intent.action.LOCKED_BOOT_COMPLETED"

    invoke-virtual {v8, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_80

    const-string v9, "android.intent.action.MANAGED_PROFILE_ADDED"

    invoke-virtual {v9, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_85

    .line 603
    :cond_80
    iget-object v9, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {v9}, Lcom/motorola/server/security/securevault/AppPolicy;->maybeInstallVaultInManagedProfile()V

    :cond_85
    if-ltz v7, :cond_151

    if-eqz v5, :cond_8d

    if-eq v5, v7, :cond_8d

    goto/16 :goto_151

    .line 609
    :cond_8d
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v9

    const/4 v10, -0x1

    sparse-switch v9, :sswitch_data_152

    goto/16 :goto_f7

    :sswitch_97
    const-string p1, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f7

    const/16 p1, 0x8

    goto :goto_f8

    :sswitch_a2
    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f7

    move p1, v0

    goto :goto_f8

    :sswitch_aa
    const-string p1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f7

    const/4 p1, 0x6

    goto :goto_f8

    :sswitch_b4
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f7

    const/4 p1, 0x1

    goto :goto_f8

    :sswitch_bc
    const-string p1, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f7

    const/4 p1, 0x2

    goto :goto_f8

    :sswitch_c6
    const-string p1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f7

    const/4 p1, 0x3

    goto :goto_f8

    :sswitch_d0
    invoke-virtual {v2, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f7

    const/4 p1, 0x7

    goto :goto_f8

    :sswitch_d8
    const-string p1, "android.intent.action.DEVICE_LOCKED_CHANGED"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f7

    const/16 p1, 0x9

    goto :goto_f8

    :sswitch_e3
    const-string p1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f7

    const/4 p1, 0x4

    goto :goto_f8

    :sswitch_ed
    const-string p1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f7

    const/4 p1, 0x5

    goto :goto_f8

    :cond_f7
    :goto_f7
    move p1, v10

    :goto_f8
    packed-switch p1, :pswitch_data_17c

    goto :goto_151

    .line 636
    :pswitch_fc
    const-string p1, "android.intent.extra.user_handle"

    invoke-virtual {p2, p1, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-ltz p1, :cond_151

    if-ne p1, v7, :cond_151

    .line 638
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p0, v7}, Lcom/motorola/server/security/securevault/LockPolicy;->handleVaultLockedChanged(I)V

    goto :goto_151

    .line 633
    :pswitch_10c
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->handleShutdownBroadcast()V

    goto :goto_151

    .line 625
    :pswitch_112
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result p1

    if-ltz p1, :cond_151

    .line 626
    iget-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/AppPolicy;->handleLockedBootBroadcast()V

    .line 627
    iget-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/LockPolicy;->handleLockedBootBroadcast()V

    .line 628
    iget-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->handleLockedBootBroadcast()V

    .line 629
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mWifiBlockListPolicy:Lcom/motorola/server/security/securevault/WifiBlockListPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->handleLockedBootBroadcast()V

    goto :goto_151

    .line 622
    :pswitch_135
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p0, v7}, Lcom/motorola/server/security/securevault/LockPolicy;->handleScreenBroadcast(I)V

    goto :goto_151

    .line 612
    :pswitch_13b
    iget-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault;->mWifiBlockListPolicy:Lcom/motorola/server/security/securevault/WifiBlockListPolicy;

    invoke-virtual {p1, v2, v3, v1}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->handlePackageAddedOrRemoved(Ljava/lang/String;Ljava/lang/String;I)V

    .line 613
    iget-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p1, v3, v5, v6}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->handlePackageAddedOrRemoved(Ljava/lang/String;IZ)V

    .line 614
    iget-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p1, v5, v7}, Lcom/motorola/server/security/securevault/LockPolicy;->handlePackageAddedOrRemoved(II)V

    .line 617
    :pswitch_14a
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    move-object v1, p2

    move v4, v7

    invoke-virtual/range {v0 .. v6}, Lcom/motorola/server/security/securevault/AppPolicy;->handlePackageChanges(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;IIZ)V

    :cond_151
    :goto_151
    return-void

    :sswitch_data_152
    .sparse-switch
        -0x7ed8ea7f -> :sswitch_ed
        -0x56ac2893 -> :sswitch_e3
        -0x4e5b343d -> :sswitch_d8
        -0x35f22cb2 -> :sswitch_d0
        -0x304ed112 -> :sswitch_c6
        0xa480416 -> :sswitch_bc
        0x1f50b9c2 -> :sswitch_b4
        0x311a1d6c -> :sswitch_aa
        0x5c1076e2 -> :sswitch_a2
        0x741706da -> :sswitch_97
    .end sparse-switch

    :pswitch_data_17c
    .packed-switch 0x0
        :pswitch_13b
        :pswitch_13b
        :pswitch_14a
        :pswitch_14a
        :pswitch_135
        :pswitch_135
        :pswitch_135
        :pswitch_112
        :pswitch_10c
        :pswitch_fc
    .end packed-switch
.end method

.method private initPolicies()V
    .registers 2

    .line 87
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/AppPolicy;->setupNotAllowedAppstoInstallLists()V

    .line 88
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/AppPolicy;->setupAddAppBlocklist()V

    .line 89
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mUserFilteringPolicy:Lcom/motorola/server/security/securevault/UserFilteringPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/UserFilteringPolicy;->setupVaultProfileFilterList()V

    .line 90
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfileUnlockedPolicy:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;->resetUserAcessProperty()V

    return-void
.end method

.method private static synthetic lambda$dump$10(Ljava/util/Map;Ljava/lang/String;)V
    .registers 3

    .line 657
    new-instance v0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda10;-><init>()V

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private synthetic lambda$dump$6(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 5

    .line 653
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mDumpPolicy:Lcom/motorola/server/security/securevault/DumpPolicy;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/motorola/server/security/securevault/SecureVault;->getCheckinValues(Z)Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/motorola/server/security/securevault/DumpPolicy;->dumpCheckin(Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V

    return-void
.end method

.method private synthetic lambda$dump$7(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 4

    .line 654
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mDumpPolicy:Lcom/motorola/server/security/securevault/DumpPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getFeaturesValue()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/motorola/server/security/securevault/DumpPolicy;->dumpFeatures(Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V

    return-void
.end method

.method private synthetic lambda$dump$8(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 5

    .line 655
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mDumpPolicy:Lcom/motorola/server/security/securevault/DumpPolicy;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/motorola/server/security/securevault/SecureVault;->getCheckinValues(Z)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getFeaturesValue()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {v0, v1, p0, p1, p2}, Lcom/motorola/server/security/securevault/DumpPolicy;->dumpAllInfo(Landroid/os/Bundle;Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V

    return-void
.end method

.method private static synthetic lambda$dump$9()V
    .registers 0

    .line 0
    return-void
.end method

.method private synthetic lambda$getPolicyBoolean$1()Ljava/lang/Boolean;
    .registers 1

    .line 359
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->isReadyForEnabled()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$getPolicyInt$3(I)Ljava/lang/Integer;
    .registers 2

    .line 383
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$getPolicyString$5(I)Ljava/lang/String;
    .registers 2

    .line 398
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$setPolicyInt$2(II)V
    .registers 3

    .line 375
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(II)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 376
    :cond_f
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Could not apply policy"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static synthetic lambda$setPolicyString$4(ILjava/lang/String;)V
    .registers 3

    .line 390
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(ILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 391
    :cond_f
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Could not apply policy"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$setupVaultProfileUserWithAccount$0(Ljava/lang/String;)V
    .registers 2

    .line 208
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mGoogleAccountPolicy:Lcom/motorola/server/security/securevault/GoogleAccountPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->migrateGoogleAccountUnchecked(Ljava/lang/String;)V

    return-void
.end method

.method private registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    .registers 4

    .line 576
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v0}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private registerReceivers()V
    .registers 4

    .line 480
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getSecureVaultReceiver()Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;

    move-result-object v0

    .line 481
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->buildBaseIntentFilter()Landroid/content/IntentFilter;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/motorola/server/security/securevault/SecureVault;->buildPackageUpdatedIntentFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;

    move-result-object v1

    .line 480
    invoke-direct {p0, v0, v1}, Lcom/motorola/server/security/securevault/SecureVault;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 482
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->getSecureVaultReceiver()Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;

    move-result-object v0

    .line 483
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->buildBaseIntentFilter()Landroid/content/IntentFilter;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/motorola/server/security/securevault/SecureVault;->buildLockScreenIntentFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;

    move-result-object v1

    .line 482
    invoke-direct {p0, v0, v1}, Lcom/motorola/server/security/securevault/SecureVault;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 484
    new-instance v0, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;-><init>(Lcom/motorola/server/security/securevault/SecureVault;Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver-IA;)V

    .line 485
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 486
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->buildBaseIntentFilter()Landroid/content/IntentFilter;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/motorola/server/security/securevault/SecureVault;->buildBootIntentFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;

    move-result-object v2

    .line 485
    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 487
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 488
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->buildBaseIntentFilter()Landroid/content/IntentFilter;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/motorola/server/security/securevault/SecureVault;->buildNewManagedProfileFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;

    move-result-object v2

    .line 487
    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 489
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 490
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->buildBaseIntentFilter()Landroid/content/IntentFilter;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/motorola/server/security/securevault/SecureVault;->buildShutdownIntentFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;

    move-result-object v2

    .line 489
    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 491
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 492
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/SecureVault;->buildBaseIntentFilter()Landroid/content/IntentFilter;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/motorola/server/security/securevault/SecureVault;->buildDeviceLockFilter(Landroid/content/IntentFilter;)Landroid/content/IntentFilter;

    move-result-object p0

    .line 491
    invoke-virtual {v1, v0, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private setSecureVaultReceiver(Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault;->mSecureVaultReceiver:Lcom/motorola/server/security/securevault/SecureVault$SecureVaultReceiver;

    return-void
.end method


# virtual methods
.method public addAppToFolder(Ljava/lang/String;Z)V
    .registers 3

    .line 226
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mMoveAppPolicy:Lcom/motorola/server/security/securevault/MoveAppPolicy;

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/MoveAppPolicy;->addAppToFolder(Ljava/lang/String;Z)V

    return-void
.end method

.method public buildAppNotification(Landroid/app/Notification;)Landroid/app/Notification;
    .registers 2

    .line 148
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mNotificationPolicy:Lcom/motorola/server/security/securevault/NotificationPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/NotificationPolicy;->buildAppNotification(Landroid/app/Notification;)Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method public canAppBeInstalled(Ljava/lang/String;)Z
    .registers 2

    .line 191
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mMoveAppPolicy:Lcom/motorola/server/security/securevault/MoveAppPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/MoveAppPolicy;->canAppBeInstalled(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public changeSecureVaultIconAndLabel(Landroid/content/ComponentName;II)Z
    .registers 4

    .line 120
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->changeSecureVaultIconAndLabel(Landroid/content/ComponentName;II)Z

    move-result p0

    return p0
.end method

.method public changeSecureVaultIconAndLabel(Landroid/content/ComponentName;ILjava/lang/String;)Z
    .registers 4

    .line 124
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->changeSecureVaultIconAndLabel(Landroid/content/ComponentName;ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public clearResetPasswordToken()Z
    .registers 1

    .line 456
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mResetCredentialsPolicy:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;->clearResetPasswordToken()Z

    move-result p0

    return p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 648
    sget-boolean p1, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-nez p1, :cond_5

    return-void

    .line 650
    :cond_5
    new-instance p1, Ljava/util/HashSet;

    invoke-static {p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    invoke-direct {p1, p3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 652
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    .line 653
    new-instance v0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p4, p2}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;Ljava/io/PrintWriter;)V

    const-string v1, "--checkin"

    invoke-interface {p3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    new-instance v0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p4, p2}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;Ljava/io/PrintWriter;)V

    const-string v1, "--features"

    invoke-interface {p3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 655
    new-instance v0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p4, p2}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda7;-><init>(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;Ljava/io/PrintWriter;)V

    const-string p0, "--all"

    invoke-interface {p3, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 657
    new-instance p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda8;

    invoke-direct {p0, p3}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda8;-><init>(Ljava/util/Map;)V

    invoke-interface {p1, p0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public getAvailableAppsToVaultProfile()Ljava/util/List;
    .registers 1

    .line 175
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->getAvailableAppsToVaultProfile()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getCheckinValues(Z)Landroid/os/Bundle;
    .registers 2

    .line 472
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mCheckinPolicy:Lcom/motorola/server/security/securevault/CheckinPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/CheckinPolicy;->getCheckinValues(Z)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public getFeaturesValue()Landroid/os/Bundle;
    .registers 1

    .line 476
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/PersistenceController;->getPreferenceValues()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public getGoogleAccounts()[Landroid/accounts/Account;
    .registers 1

    .line 424
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mGoogleAccountPolicy:Lcom/motorola/server/security/securevault/GoogleAccountPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->getGoogleAccounts()[Landroid/accounts/Account;

    move-result-object p0

    return-object p0
.end method

.method public getIconId()I
    .registers 1

    .line 128
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getIconId()I

    move-result p0

    return p0
.end method

.method public getLabelId()I
    .registers 1

    .line 132
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getLabelId()I

    move-result p0

    return p0
.end method

.method public getLabelString()Ljava/lang/String;
    .registers 1

    .line 136
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getLabelString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLockTimeout()J
    .registers 3

    .line 195
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->getLockTimeout()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMainUserApps()Ljava/util/List;
    .registers 1

    .line 179
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->getMainUserApps()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getPolicyBoolean(I)Z
    .registers 3

    const/16 v0, 0x8

    if-eq p1, v0, :cond_3d

    const/16 v0, 0xa

    if-eq p1, v0, :cond_36

    const/16 v0, 0xb

    if-eq p1, v0, :cond_2f

    const/16 v0, 0xf

    if-eq p1, v0, :cond_28

    const/16 v0, 0x10

    if-eq p1, v0, :cond_21

    .line 370
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->getBoolean(I)Z

    move-result p0

    return p0

    .line 368
    :cond_21
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mFacePolicy:Lcom/motorola/server/security/securevault/FacePolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/FacePolicy;->hasFaceId()Z

    move-result p0

    return p0

    .line 366
    :cond_28
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mFacePolicy:Lcom/motorola/server/security/securevault/FacePolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/FacePolicy;->hasEnrolledFace()Z

    move-result p0

    return p0

    .line 364
    :cond_2f
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mInvisiblePatternPolicy:Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;->isLockPatternEnabled()Z

    move-result p0

    return p0

    .line 362
    :cond_36
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mInvisiblePatternPolicy:Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;->isPatternInvisible()Z

    move-result p0

    return p0

    .line 358
    :cond_3d
    new-instance p1, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/server/security/securevault/SecureVault;)V

    invoke-static {p1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method public getPolicyInt(I)I
    .registers 2

    .line 382
    new-instance p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda9;

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda9;-><init>(I)V

    invoke-static {p0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingReturnable(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_12

    .line 385
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method public getPolicyString(I)Ljava/lang/String;
    .registers 2

    .line 397
    new-instance p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda1;

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-static {p0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingReturnable(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 400
    const-string p1, "0"

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    const-string p0, ""

    :cond_15
    return-object p0
.end method

.method public getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 436
    invoke-static {p1}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getUid()I
    .registers 1

    .line 152
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->getUid()I

    move-result p0

    return p0
.end method

.method public getUserIconBadgeResId(I)I
    .registers 2

    .line 309
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/utils/Utils;->getUserIconBadgeResId(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public getVaultProfileActivityInfos()Ljava/util/List;
    .registers 1

    .line 187
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->getVaultProfileActivityInfos()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getVaultProfileApps()Ljava/util/List;
    .registers 1

    .line 183
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->getVaultProfileApps()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public handleFailedActivityStart(Landroid/content/Intent;)V
    .registers 2

    .line 305
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mFailedActivityStartPolicy:Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;->handleFailedActivityStart(Landroid/content/Intent;)V

    return-void
.end method

.method public hasLauncherActivityEnabledInMainUser()Z
    .registers 1

    .line 258
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->hasLauncherActivityEnabledInMainUser()Z

    move-result p0

    return p0
.end method

.method public hasVaultProfile()Z
    .registers 1

    .line 199
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->hasVaultProfile()Z

    move-result p0

    return p0
.end method

.method public hideApp(Z)Z
    .registers 2

    .line 246
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mHideAppPolicy:Lcom/motorola/server/security/securevault/HideAppPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/HideAppPolicy;->hideApp(Z)Z

    move-result p0

    return p0
.end method

.method public installExistingPackageToVaultProfile(Ljava/lang/String;)V
    .registers 2

    .line 230
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->installExistingPackageToVaultProfile(Ljava/lang/String;)V

    return-void
.end method

.method public invalidateSecureVaultBiometricAuthentication()V
    .registers 1

    .line 313
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mInvalidateBiometricPolicy:Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy;->invalidateSecureVaultBiometricAuthentication()V

    return-void
.end method

.method public isFaceEnabled()Z
    .registers 1

    .line 408
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mFacePolicy:Lcom/motorola/server/security/securevault/FacePolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/FacePolicy;->isFaceEnabled()Z

    move-result p0

    return p0
.end method

.method public isFeatureUnavailableForVaultApp(Ljava/lang/String;I)Z
    .registers 3

    .line 171
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mFeatureAvailablePolicy:Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;->isFeatureUnavailableForVaultApp(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public isFingerprintEnabled()Z
    .registers 1

    .line 404
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mFingerprintPolicy:Lcom/motorola/server/security/securevault/FingerprintPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/FingerprintPolicy;->isFingerprintEnabled()Z

    move-result p0

    return p0
.end method

.method public isFullUserContext()Z
    .registers 1

    .line 218
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mContextPolicy:Lcom/motorola/server/security/securevault/ContextPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ContextPolicy;->isFullUserContext()Z

    move-result p0

    return p0
.end method

.method public isIconThemeEnabled()Z
    .registers 1

    .line 285
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mIconThemePolicy:Lcom/motorola/server/security/securevault/IconThemePolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/IconThemePolicy;->isIconThemeEnabled()Z

    move-result p0

    return p0
.end method

.method public isLastResumedActivityOfVaultProfile()Z
    .registers 1

    .line 250
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->isLastResumedActivityOfVaultProfile()Z

    move-result p0

    return p0
.end method

.method public isMigratingGoogleAccount()Z
    .registers 1

    .line 432
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mGoogleAccountPolicy:Lcom/motorola/server/security/securevault/GoogleAccountPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->isMigratingGoogleAccount()Z

    move-result p0

    return p0
.end method

.method public isResetPasswordTokenActive()Z
    .registers 1

    .line 448
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mResetCredentialsPolicy:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;->isResetPasswordTokenActive()Z

    move-result p0

    return p0
.end method

.method public isSecureVaultFileTransferSupported()Z
    .registers 1

    .line 297
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mUsbPolicy:Lcom/motorola/server/security/securevault/UsbPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->isSecureVaultFileTransferSupported()Z

    move-result p0

    return p0
.end method

.method public isUsbFileTransferEnabled()Z
    .registers 1

    .line 293
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mUsbPolicy:Lcom/motorola/server/security/securevault/UsbPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/UsbPolicy;->isUsbFileTransferEnabled()Z

    move-result p0

    return p0
.end method

.method public isVaultProfileContext()Z
    .registers 1

    .line 222
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mContextPolicy:Lcom/motorola/server/security/securevault/ContextPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ContextPolicy;->isVaultProfileContext()Z

    move-result p0

    return p0
.end method

.method public isVaultProfileUnlocked()Z
    .registers 1

    .line 254
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->isVaultProfileUnlocked()Z

    move-result p0

    return p0
.end method

.method public migrateGoogleAccount(Ljava/lang/String;)V
    .registers 2

    .line 428
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mGoogleAccountPolicy:Lcom/motorola/server/security/securevault/GoogleAccountPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->migrateGoogleAccount(Ljava/lang/String;)V

    return-void
.end method

.method public onBootPhase(I)V
    .registers 2

    .line 112
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mRevokePermissionPolicy:Lcom/motorola/server/security/securevault/RevokePermissionPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/RevokePermissionPolicy;->onBootPhase(I)V

    return-void
.end method

.method public onDestroy()V
    .registers 1

    .line 108
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfileUnlockedPolicy:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;->disableProfileUnlockedReceiver()V

    return-void
.end method

.method public onStart()V
    .registers 2

    .line 102
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/LockPolicy;->onStart()V

    .line 103
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mQuietModeRevoker:Lcom/motorola/server/security/securevault/QuietModeRevoker;

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/QuietModeRevoker;->revokeQuietModeIfNeeded()V

    .line 104
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfileUnlockedPolicy:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;->enableProfileUnlockedReceiver()V

    return-void
.end method

.method public processShareIntentQueryList(Ljava/util/List;Landroid/content/Intent;JII)Ljava/util/List;
    .registers 15

    .line 157
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mCheckinPolicy:Lcom/motorola/server/security/securevault/CheckinPolicy;

    invoke-virtual {v0, p6}, Lcom/motorola/server/security/securevault/CheckinPolicy;->maybeRegisterShareEvent(I)V

    .line 158
    iget-object v1, p0, Lcom/motorola/server/security/securevault/SecureVault;->mSharePolicy:Lcom/motorola/server/security/securevault/SharePolicy;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move v6, p5

    move v7, p6

    invoke-virtual/range {v1 .. v7}, Lcom/motorola/server/security/securevault/SharePolicy;->processShareIntentQueryList(Ljava/util/List;Landroid/content/Intent;JII)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public registerEventToCheckinAnalytics(I)V
    .registers 2

    .line 465
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mCheckinPolicy:Lcom/motorola/server/security/securevault/CheckinPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/CheckinPolicy;->registerEventToCheckinAnalytics(I)V

    return-void
.end method

.method public removeVaultProfileUser()V
    .registers 1

    .line 214
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->removeVaultProfileUser()V

    return-void
.end method

.method public resetPasswordWithToken()Z
    .registers 1

    .line 452
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mResetCredentialsPolicy:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;->resetPasswordWithToken()Z

    move-result p0

    return p0
.end method

.method public sendIntentAsParentUser(Landroid/content/Intent;)V
    .registers 2

    .line 163
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mIntentPolicy:Lcom/motorola/server/security/securevault/IntentPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/IntentPolicy;->sendIntentAsParentUser(Landroid/content/Intent;)V

    return-void
.end method

.method public sendIntentAsVaultProfile(Landroid/content/Intent;)V
    .registers 2

    .line 167
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mIntentPolicy:Lcom/motorola/server/security/securevault/IntentPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/IntentPolicy;->sendIntentAsVaultProfile(Landroid/content/Intent;)V

    return-void
.end method

.method public setCustomIcon(ILjava/lang/String;Landroid/net/Uri;Z)Z
    .registers 5

    .line 140
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setCustomIcon(ILjava/lang/String;Landroid/net/Uri;Z)Z

    move-result p0

    return p0
.end method

.method public setLauncherActivitiesEnabledSettingInMainUser(Z)V
    .registers 2

    .line 273
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setLauncherActivitiesEnabledSettingInMainUser(Z)V

    return-void
.end method

.method public setPolicy(IZ)V
    .registers 6

    .line 330
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 332
    :try_start_4
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lcom/motorola/server/security/securevault/PersistenceController;->put(IZ)Z

    move-result v2
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_3b

    if-eqz v2, :cond_33

    .line 336
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 v0, 0x7

    if-eq p1, v0, :cond_2d

    const/16 v0, 0xa

    if-eq p1, v0, :cond_27

    const/16 p2, 0xc

    if-eq p1, p2, :cond_21

    goto :goto_32

    .line 347
    :cond_21
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->updateShareActivitiesState()V

    goto :goto_32

    .line 344
    :cond_27
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mInvisiblePatternPolicy:Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;

    invoke-virtual {p0, p2}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;->setPatternInvisible(Z)V

    goto :goto_32

    .line 341
    :cond_2d
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mWifiBlockListPolicy:Lcom/motorola/server/security/securevault/WifiBlockListPolicy;

    invoke-virtual {p0, p2}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->blockAllAppsOnUnsecureNetworks(Z)V

    :goto_32
    return-void

    .line 333
    :cond_33
    :try_start_33
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Could not apply policy"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3b
    .catchall {:try_start_33 .. :try_end_3b} :catchall_3b

    :catchall_3b
    move-exception p0

    .line 336
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 337
    throw p0
.end method

.method public setPolicyInt(II)V
    .registers 3

    .line 374
    new-instance p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda0;

    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda0;-><init>(II)V

    invoke-static {p0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public setPolicyString(ILjava/lang/String;)V
    .registers 3

    .line 389
    new-instance p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda3;

    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda3;-><init>(ILjava/lang/String;)V

    invoke-static {p0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public setResetPasswordToken([B)Z
    .registers 2

    .line 444
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mResetCredentialsPolicy:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;->setResetPasswordToken([B)Z

    move-result p0

    return p0
.end method

.method public setSecureVaultAppNotificationState(I)Z
    .registers 2

    .line 144
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mNotificationPolicy:Lcom/motorola/server/security/securevault/NotificationPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/NotificationPolicy;->setSecureVaultAppNotificationState(I)Z

    move-result p0

    return p0
.end method

.method public setSecureVaultLockOnScreenLock(Z)V
    .registers 2

    .line 277
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->setSecureVaultLockOnScreenLock(Z)V

    return-void
.end method

.method public setSecureVaultLockTimeout(J)V
    .registers 3

    .line 281
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/LockPolicy;->setSecureVaultLockTimeout(J)V

    return-void
.end method

.method public setUsbFileTransferEnabled(Z)V
    .registers 2

    .line 289
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mUsbPolicy:Lcom/motorola/server/security/securevault/UsbPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/UsbPolicy;->setUsbFileTransferEnabled(Z)V

    return-void
.end method

.method public setUsbFunctionsAuthenticated(JZ)V
    .registers 4

    .line 301
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mUsbPolicy:Lcom/motorola/server/security/securevault/UsbPolicy;

    invoke-virtual {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/UsbPolicy;->setUsbFunctionsAuthenticated(JZ)V

    return-void
.end method

.method public setWiFiBlocklistController(Lcom/motorola/server/security/WiFiBlocklistController;)V
    .registers 2

    .line 116
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/Injector;->setWiFiBlocklistController(Lcom/motorola/server/security/WiFiBlocklistController;)V

    return-void
.end method

.method public setupVaultProfileUser(Landroid/content/ComponentName;)V
    .registers 2

    .line 420
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/ProfilePolicy;->setupVaultProfileUser(Landroid/content/ComponentName;)V

    return-void
.end method

.method public declared-synchronized setupVaultProfileUserWithAccount(Landroid/content/ComponentName;Ljava/lang/String;)V
    .registers 4

    monitor-enter p0

    .line 205
    :try_start_1
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/security/securevault/ProfilePolicy;->setupVaultProfileUserWithAccount(Landroid/content/ComponentName;Ljava/lang/String;)V

    if-eqz p2, :cond_18

    .line 207
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2}, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 209
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_16

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_1a

    .line 211
    :cond_18
    :goto_18
    monitor-exit p0

    return-void

    :goto_1a
    monitor-exit p0

    throw p1
.end method

.method public shouldExcludeVaultProfile(I)Z
    .registers 2

    .line 440
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mUserFilteringPolicy:Lcom/motorola/server/security/securevault/UserFilteringPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/UserFilteringPolicy;->shouldExcludeVaultProfile(I)Z

    move-result p0

    return p0
.end method

.method public startActivityAsVaultProfile(Ljava/lang/String;)V
    .registers 2

    .line 242
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mIntentPolicy:Lcom/motorola/server/security/securevault/IntentPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/IntentPolicy;->startActivityAsVaultProfile(Ljava/lang/String;)V

    return-void
.end method

.method public uninstallAppInVaultProfile(Ljava/lang/String;)V
    .registers 2

    .line 234
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->uninstallAppInVaultProfile(Ljava/lang/String;)V

    return-void
.end method

.method public uninstallAppsFromPrimaryProfile(Ljava/util/List;)V
    .registers 2

    .line 238
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->uninstallAppsFromPrimaryProfile(Ljava/util/List;)V

    return-void
.end method
