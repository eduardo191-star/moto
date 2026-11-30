.class final Lcom/android/server/pm/VerifyingSession;
.super Ljava/lang/Object;
.source "VerifyingSession.java"


# static fields
.field private static final DEFAULT_ENABLE_ROLLBACK_TIMEOUT_MILLIS:J = 0x2710L

.field private static final DEFAULT_INTEGRITY_VERIFICATION_TIMEOUT:J = 0x7530L

.field private static final DEFAULT_INTEGRITY_VERIFY_ENABLE:Z = true

.field private static final DEFAULT_VERIFY_ENABLE:Z = true

.field private static final PROPERTY_ENABLE_ROLLBACK_TIMEOUT_MILLIS:Ljava/lang/String; = "enable_rollback_timeout"


# instance fields
.field private final mDataLoaderType:I

.field private mErrorMessage:Ljava/lang/String;

.field private final mInstallFlags:I

.field private final mInstallReason:I

.field private final mInstallSource:Lcom/android/server/pm/InstallSource;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mIsInherit:Z

.field private final mIsStaged:Z

.field final mObserver:Landroid/content/pm/IPackageInstallObserver2;

.field final mOriginInfo:Lcom/android/server/pm/OriginInfo;

.field private final mPackageAbiOverride:Ljava/lang/String;

.field private final mPackageLite:Landroid/content/pm/parsing/PackageLite;

.field mParentVerifyingSession:Lcom/android/server/pm/MultiPackageVerifyingSession;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mPm:Lcom/android/server/pm/PackageManagerService;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mRequiredInstalledVersionCode:J

.field private mRet:I

.field private final mSessionId:I

.field private final mSigningDetails:Landroid/content/pm/SigningDetails;

.field private final mUser:Landroid/os/UserHandle;

.field private final mUserActionRequired:Z

.field private final mUserActionRequiredType:I

.field private final mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

.field private mWaitForEnableRollbackToComplete:Z

.field private mWaitForIntegrityVerificationToComplete:Z

.field private mWaitForVerificationToComplete:Z


# direct methods
.method public static synthetic $r8$lambda$xNyXQ1No_dHYiE45ZanZzyDqER8(Lcom/android/server/pm/VerifyingSession;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/VerifyingSession;->start()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmPm(Lcom/android/server/pm/VerifyingSession;)Lcom/android/server/pm/PackageManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetIntegrityVerificationTimeout(Lcom/android/server/pm/VerifyingSession;)J
    .registers 3

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/VerifyingSession;->getIntegrityVerificationTimeout()J

    move-result-wide v0

    return-wide v0
.end method

.method constructor <init>(Landroid/os/UserHandle;Ljava/io/File;Landroid/content/pm/IPackageInstallObserver2;Landroid/content/pm/PackageInstaller$SessionParams;Lcom/android/server/pm/InstallSource;ILandroid/content/pm/SigningDetails;ILandroid/content/pm/parsing/PackageLite;ZLcom/android/server/pm/PackageManagerService;)V
    .registers 27
    .param p1, "user"    # Landroid/os/UserHandle;
    .param p2, "stagedDir"    # Ljava/io/File;
    .param p3, "observer"    # Landroid/content/pm/IPackageInstallObserver2;
    .param p4, "sessionParams"    # Landroid/content/pm/PackageInstaller$SessionParams;
    .param p5, "installSource"    # Lcom/android/server/pm/InstallSource;
    .param p6, "installerUid"    # I
    .param p7, "signingDetails"    # Landroid/content/pm/SigningDetails;
    .param p8, "sessionId"    # I
    .param p9, "lite"    # Landroid/content/pm/parsing/PackageLite;
    .param p10, "userActionRequired"    # Z
    .param p11, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 149
    move-object v0, p0

    move-object/from16 v1, p4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    const/4 v2, 0x1

    iput v2, v0, Lcom/android/server/pm/VerifyingSession;->mRet:I

    .line 135
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/android/server/pm/VerifyingSession;->mErrorMessage:Ljava/lang/String;

    .line 150
    move-object/from16 v3, p11

    iput-object v3, v0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 151
    move-object/from16 v4, p1

    iput-object v4, v0, Lcom/android/server/pm/VerifyingSession;->mUser:Landroid/os/UserHandle;

    .line 152
    invoke-static/range {p2 .. p2}, Lcom/android/server/pm/OriginInfo;->fromStagedFile(Ljava/io/File;)Lcom/android/server/pm/OriginInfo;

    move-result-object v5

    iput-object v5, v0, Lcom/android/server/pm/VerifyingSession;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    .line 153
    move-object/from16 v5, p3

    iput-object v5, v0, Lcom/android/server/pm/VerifyingSession;->mObserver:Landroid/content/pm/IPackageInstallObserver2;

    .line 154
    iget v6, v1, Landroid/content/pm/PackageInstaller$SessionParams;->installFlags:I

    iput v6, v0, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    .line 155
    move-object/from16 v6, p5

    iput-object v6, v0, Lcom/android/server/pm/VerifyingSession;->mInstallSource:Lcom/android/server/pm/InstallSource;

    .line 156
    iget-object v7, v1, Landroid/content/pm/PackageInstaller$SessionParams;->abiOverride:Ljava/lang/String;

    iput-object v7, v0, Lcom/android/server/pm/VerifyingSession;->mPackageAbiOverride:Ljava/lang/String;

    .line 157
    new-instance v7, Lcom/android/server/pm/VerificationInfo;

    iget-object v8, v1, Landroid/content/pm/PackageInstaller$SessionParams;->originatingUri:Landroid/net/Uri;

    iget-object v9, v1, Landroid/content/pm/PackageInstaller$SessionParams;->referrerUri:Landroid/net/Uri;

    iget v10, v1, Landroid/content/pm/PackageInstaller$SessionParams;->originatingUid:I

    move/from16 v11, p6

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/android/server/pm/VerificationInfo;-><init>(Landroid/net/Uri;Landroid/net/Uri;II)V

    iput-object v7, v0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    .line 163
    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/android/server/pm/VerifyingSession;->mSigningDetails:Landroid/content/pm/SigningDetails;

    .line 164
    iget-wide v8, v1, Landroid/content/pm/PackageInstaller$SessionParams;->requiredInstalledVersionCode:J

    iput-wide v8, v0, Lcom/android/server/pm/VerifyingSession;->mRequiredInstalledVersionCode:J

    .line 165
    iget-object v8, v1, Landroid/content/pm/PackageInstaller$SessionParams;->dataLoaderParams:Landroid/content/pm/DataLoaderParams;

    const/4 v9, 0x0

    if-eqz v8, :cond_4d

    .line 166
    iget-object v8, v1, Landroid/content/pm/PackageInstaller$SessionParams;->dataLoaderParams:Landroid/content/pm/DataLoaderParams;

    invoke-virtual {v8}, Landroid/content/pm/DataLoaderParams;->getType()I

    move-result v8

    goto :goto_4e

    :cond_4d
    move v8, v9

    :goto_4e
    iput v8, v0, Lcom/android/server/pm/VerifyingSession;->mDataLoaderType:I

    .line 167
    move/from16 v8, p8

    iput v8, v0, Lcom/android/server/pm/VerifyingSession;->mSessionId:I

    .line 168
    move-object/from16 v10, p9

    iput-object v10, v0, Lcom/android/server/pm/VerifyingSession;->mPackageLite:Landroid/content/pm/parsing/PackageLite;

    .line 169
    move/from16 v12, p10

    iput-boolean v12, v0, Lcom/android/server/pm/VerifyingSession;->mUserActionRequired:Z

    .line 170
    iget v13, v1, Landroid/content/pm/PackageInstaller$SessionParams;->requireUserAction:I

    iput v13, v0, Lcom/android/server/pm/VerifyingSession;->mUserActionRequiredType:I

    .line 171
    iget v13, v1, Landroid/content/pm/PackageInstaller$SessionParams;->mode:I

    const/4 v14, 0x2

    if-ne v13, v14, :cond_66

    goto :goto_67

    :cond_66
    move v2, v9

    :goto_67
    iput-boolean v2, v0, Lcom/android/server/pm/VerifyingSession;->mIsInherit:Z

    .line 172
    iget-boolean v2, v1, Landroid/content/pm/PackageInstaller$SessionParams;->isStaged:Z

    iput-boolean v2, v0, Lcom/android/server/pm/VerifyingSession;->mIsStaged:Z

    .line 173
    iget v2, v1, Landroid/content/pm/PackageInstaller$SessionParams;->installReason:I

    iput v2, v0, Lcom/android/server/pm/VerifyingSession;->mInstallReason:I

    .line 174
    return-void
.end method

.method private getIntegrityVerificationTimeout()J
    .registers 5

    .line 340
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "app_integrity_verification_timeout"

    const-wide/16 v2, 0x7530

    invoke-static {v0, v1, v2, v3}, Landroid/provider/Settings$Global;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v0

    .line 345
    .local v0, "timeout":J
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    return-wide v2
.end method

.method private isARollback()Z
    .registers 3

    .line 209
    iget v0, p0, Lcom/android/server/pm/VerifyingSession;->mInstallReason:I

    const/4 v1, 0x5

    nop

    if-ne v0, v1, :cond_14

    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mInstallSource:Lcom/android/server/pm/InstallSource;

    iget-object v0, v0, Lcom/android/server/pm/InstallSource;->mInitiatingPackageName:Ljava/lang/String;

    .line 210
    const-string v1, "android"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 209
    :goto_15
    return v0
.end method

.method private isAdbVerificationEnabled(Landroid/content/pm/PackageInfoLite;IZ)Z
    .registers 9
    .param p1, "pkgInfoLite"    # Landroid/content/pm/PackageInfoLite;
    .param p2, "userId"    # I
    .param p3, "requestedDisableVerification"    # Z

    .line 662
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 663
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 662
    const-string/jumbo v1, "verifier_verify_adb_installs"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    move v0, v2

    goto :goto_16

    :cond_15
    move v0, v1

    .line 666
    .local v0, "verifierIncludeAdb":Z
    :goto_16
    iget-object v3, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v4, "ensure_verify_apps"

    invoke-virtual {v3, p2, v4}, Lcom/android/server/pm/PackageManagerService;->isUserRestricted(ILjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 667
    if-nez v0, :cond_29

    .line 668
    const-string v1, "PackageManager"

    const-string v3, "Force verification of ADB install because of user restriction."

    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    :cond_29
    return v2

    .line 674
    :cond_2a
    if-nez v0, :cond_2d

    .line 675
    return v1

    .line 679
    :cond_2d
    if-eqz p3, :cond_3c

    .line 680
    iget-object v1, p1, Landroid/content/pm/PackageInfoLite;->packageName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/pm/VerifyingSession;->packageExists(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_38

    .line 682
    return v2

    .line 685
    :cond_38
    iget-boolean v1, p1, Landroid/content/pm/PackageInfoLite;->debuggable:Z

    xor-int/2addr v1, v2

    return v1

    .line 688
    :cond_3c
    return v2
.end method

.method private isIntegrityVerificationEnabled()Z
    .registers 2

    .line 354
    const/4 v0, 0x1

    return v0
.end method

.method private isVerificationEnabled(Landroid/content/pm/PackageInfoLite;ILjava/util/List;)Z
    .registers 13
    .param p1, "pkgInfoLite"    # Landroid/content/pm/PackageInfoLite;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageInfoLite;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 702
    .local p3, "requiredVerifierPackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    if-nez v0, :cond_6

    const/4 v0, -0x1

    goto :goto_a

    :cond_6
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    iget v0, v0, Lcom/android/server/pm/VerificationInfo;->mInstallerUid:I

    .line 703
    .local v0, "installerUid":I
    :goto_a
    iget v1, p0, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    const/high16 v2, 0x80000

    and-int/2addr v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_15

    move v1, v2

    goto :goto_16

    :cond_15
    move v1, v3

    .line 707
    .local v1, "requestedDisableVerification":Z
    :goto_16
    iget v4, p0, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    and-int/lit8 v4, v4, 0x20

    if-eqz v4, :cond_21

    .line 708
    invoke-direct {p0, p1, p2, v1}, Lcom/android/server/pm/VerifyingSession;->isAdbVerificationEnabled(Landroid/content/pm/PackageInfoLite;IZ)Z

    move-result v2

    return v2

    .line 709
    :cond_21
    if-eqz v1, :cond_24

    .line 711
    return v3

    .line 716
    :cond_24
    invoke-virtual {p0}, Lcom/android/server/pm/VerifyingSession;->isInstant()Z

    move-result v4

    if-eqz v4, :cond_6c

    iget-object v4, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    if-eqz v4, :cond_6c

    .line 717
    iget-object v4, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 718
    .local v4, "installerPackage":Ljava/lang/String;
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    nop

    if-eqz v6, :cond_6c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 719
    .local v6, "requiredVerifierPackage":Ljava/lang/String;
    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6b

    .line 721
    :try_start_4d
    iget-object v7, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v8, Landroid/app/AppOpsManager;

    invoke-virtual {v7, v8}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/AppOpsManager;

    .line 722
    invoke-virtual {v7, v0, v6}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 723
    sget-boolean v7, Lcom/android/server/pm/PackageManagerService;->DEBUG_VERIFY:Z

    if-eqz v7, :cond_6a

    .line 724
    const-string v7, "PackageManager"

    const-string v8, "disable verification for instant app"

    invoke-static {v7, v8}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_67
    .catch Ljava/lang/SecurityException; {:try_start_4d .. :try_end_67} :catch_68

    goto :goto_6a

    .line 727
    :catch_68
    move-exception v7

    goto :goto_6b

    .line 726
    :cond_6a
    :goto_6a
    return v3

    .line 730
    .end local v6    # "requiredVerifierPackage":Ljava/lang/String;
    :cond_6b
    :goto_6b
    goto :goto_3a

    .line 732
    .end local v4    # "installerPackage":Ljava/lang/String;
    :cond_6c
    return v2
.end method

.method private static matchComponentForVerifier(Ljava/lang/String;Ljava/util/List;)Landroid/content/ComponentName;
    .registers 7
    .param p0, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;)",
            "Landroid/content/ComponentName;"
        }
    .end annotation

    .line 770
    .local p1, "receivers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    const/4 v0, 0x0

    .line 772
    .local v0, "targetReceiver":Landroid/content/pm/ActivityInfo;
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    .line 773
    .local v1, "nr":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_6
    if-ge v2, v1, :cond_23

    .line 774
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 775
    .local v3, "info":Landroid/content/pm/ResolveInfo;
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v4, :cond_13

    .line 776
    goto :goto_20

    .line 779
    :cond_13
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    .line 780
    iget-object v0, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 781
    goto :goto_23

    .line 773
    .end local v3    # "info":Landroid/content/pm/ResolveInfo;
    :cond_20
    :goto_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 785
    .end local v2    # "i":I
    :cond_23
    :goto_23
    if-nez v0, :cond_27

    .line 786
    const/4 v2, 0x0

    return-object v2

    .line 789
    :cond_27
    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v4, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method private matchVerifiers(Landroid/content/pm/PackageInfoLite;Ljava/util/List;Lcom/android/server/pm/PackageVerificationState;)Ljava/util/List;
    .registers 12
    .param p1, "pkgInfo"    # Landroid/content/pm/PackageInfoLite;
    .param p3, "verificationState"    # Lcom/android/server/pm/PackageVerificationState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageInfoLite;",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;",
            "Lcom/android/server/pm/PackageVerificationState;",
            ")",
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation

    .line 737
    .local p2, "receivers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    iget-object v0, p1, Landroid/content/pm/PackageInfoLite;->verifiers:[Landroid/content/pm/VerifierInfo;

    if-eqz v0, :cond_9

    iget-object v0, p1, Landroid/content/pm/PackageInfoLite;->verifiers:[Landroid/content/pm/VerifierInfo;

    array-length v0, v0

    if-nez v0, :cond_a

    :cond_9
    goto :goto_5a

    .line 741
    :cond_a
    iget-object v0, p1, Landroid/content/pm/PackageInfoLite;->verifiers:[Landroid/content/pm/VerifierInfo;

    array-length v0, v0

    .line 742
    .local v0, "n":I
    new-instance v1, Ljava/util/ArrayList;

    add-int/lit8 v2, v0, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 743
    .local v1, "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_15
    if-ge v2, v0, :cond_58

    .line 744
    iget-object v3, p1, Landroid/content/pm/PackageInfoLite;->verifiers:[Landroid/content/pm/VerifierInfo;

    aget-object v3, v3, v2

    .line 746
    .local v3, "verifierInfo":Landroid/content/pm/VerifierInfo;
    iget-object v4, v3, Landroid/content/pm/VerifierInfo;->packageName:Ljava/lang/String;

    invoke-static {v4, p2}, Lcom/android/server/pm/VerifyingSession;->matchComponentForVerifier(Ljava/lang/String;Ljava/util/List;)Landroid/content/ComponentName;

    move-result-object v4

    .line 748
    .local v4, "comp":Landroid/content/ComponentName;
    if-nez v4, :cond_24

    .line 749
    goto :goto_55

    .line 752
    :cond_24
    iget-object v5, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5, v3}, Lcom/android/server/pm/PackageManagerService;->getUidForVerifier(Landroid/content/pm/VerifierInfo;)I

    move-result v5

    .line 753
    .local v5, "verifierUid":I
    const/4 v6, -0x1

    if-ne v5, v6, :cond_2e

    .line 754
    goto :goto_55

    .line 757
    :cond_2e
    sget-boolean v6, Lcom/android/server/pm/PackageManagerService;->DEBUG_VERIFY:Z

    if-eqz v6, :cond_4f

    .line 758
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Added sufficient verifier "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v3, Landroid/content/pm/VerifierInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " with the correct signature"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "PackageManager"

    invoke-static {v7, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    :cond_4f
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 762
    invoke-virtual {p3, v5}, Lcom/android/server/pm/PackageVerificationState;->addSufficientVerifier(I)V

    .line 743
    .end local v3    # "verifierInfo":Landroid/content/pm/VerifierInfo;
    .end local v4    # "comp":Landroid/content/ComponentName;
    .end local v5    # "verifierUid":I
    :goto_55
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_58
    nop

    .line 765
    .end local v2    # "i":I
    return-object v1

    .line 738
    .end local v0    # "n":I
    .end local v1    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    :goto_5a
    const/4 v0, 0x0

    return-object v0
.end method

.method private packageExists(Ljava/lang/String;)Z
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 656
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    .line 657
    .local v0, "snapshot":Lcom/android/server/pm/Computer;
    invoke-interface {v0, p1}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v1

    if-eqz v1, :cond_e

    const/4 v1, 0x1

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    return v1
.end method

.method private sendApkVerificationRequest(Landroid/content/pm/PackageInfoLite;)V
    .registers 5
    .param p1, "pkgLite"    # Landroid/content/pm/PackageInfoLite;

    .line 214
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v1, v0, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    add-int/lit8 v2, v1, 0x1

    iput v2, v0, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    move v0, v1

    .line 216
    .local v0, "verificationId":I
    new-instance v1, Lcom/android/server/pm/PackageVerificationState;

    invoke-direct {v1, p0}, Lcom/android/server/pm/PackageVerificationState;-><init>(Lcom/android/server/pm/VerifyingSession;)V

    .line 218
    .local v1, "verificationState":Lcom/android/server/pm/PackageVerificationState;
    iget-object v2, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mPendingVerification:Landroid/util/SparseArray;

    invoke-virtual {v2, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 220
    invoke-virtual {p0, v0, p1, v1}, Lcom/android/server/pm/VerifyingSession;->sendIntegrityVerificationRequest(ILandroid/content/pm/PackageInfoLite;Lcom/android/server/pm/PackageVerificationState;)V

    .line 221
    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/pm/VerifyingSession;->sendPackageVerificationRequest(ILandroid/content/pm/PackageInfoLite;Lcom/android/server/pm/PackageVerificationState;)V

    .line 225
    invoke-virtual {v1}, Lcom/android/server/pm/PackageVerificationState;->areAllVerificationsComplete()Z

    move-result v2

    if-eqz v2, :cond_28

    .line 226
    iget-object v2, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mPendingVerification:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 228
    :cond_28
    return-void
.end method

.method private sendPackageVerificationRequest(ILandroid/content/pm/PackageInfoLite;Lcom/android/server/pm/PackageVerificationState;)V
    .registers 52
    .param p1, "verificationId"    # I
    .param p2, "pkgLite"    # Landroid/content/pm/PackageInfoLite;
    .param p3, "verificationState"    # Lcom/android/server/pm/PackageVerificationState;

    .line 366
    move-object/from16 v6, p0

    move/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/VerifyingSession;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    .line 367
    .local v0, "verifierUser":Landroid/os/UserHandle;
    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    if-ne v0, v1, :cond_1c

    .line 368
    iget-object v1, v6, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v1

    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 373
    :cond_1c
    iget-boolean v1, v8, Landroid/content/pm/PackageInfoLite;->isSdkLibrary:Z

    if-eqz v1, :cond_24

    .line 374
    sget-object v0, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    move-object v15, v0

    goto :goto_25

    .line 373
    :cond_24
    move-object v15, v0

    .line 376
    .end local v0    # "verifierUser":Landroid/os/UserHandle;
    .local v15, "verifierUser":Landroid/os/UserHandle;
    :goto_25
    invoke-virtual {v15}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v14

    .line 378
    .local v14, "verifierUserId":I
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, v6, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mRequiredVerifierPackages:[Ljava/lang/String;

    .line 379
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 380
    .local v0, "requiredVerifierPackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .line 384
    .local v1, "requiredVerifierPackagesOverridden":Z
    iget v2, v6, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    const/16 v13, 0x20

    and-int/2addr v2, v13

    if-eqz v2, :cond_89

    iget v2, v6, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    const/high16 v4, 0x80000

    and-int/2addr v2, v4

    if-nez v2, :cond_89

    .line 386
    const-string v2, "debug.pm.adb_verifier_override_packages"

    const-string v4, ""

    invoke-static {v2, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 387
    .local v2, "property":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_89

    .line 388
    const-string v4, ";"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 389
    .local v4, "verifierPackages":[Ljava/lang/String;
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 390
    .local v5, "adbVerifierOverridePackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    array-length v10, v4

    const/4 v11, 0x0

    :goto_60
    if-ge v11, v10, :cond_76

    aget-object v12, v4, v11

    .line 391
    .local v12, "verifierPackage":Ljava/lang/String;
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_73

    invoke-direct {v6, v12}, Lcom/android/server/pm/VerifyingSession;->packageExists(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_73

    .line 392
    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 390
    .end local v12    # "verifierPackage":Ljava/lang/String;
    :cond_73
    add-int/lit8 v11, v11, 0x1

    goto :goto_60

    .line 396
    :cond_76
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-lez v10, :cond_89

    .line 398
    const/4 v10, 0x1

    .line 401
    .local v10, "requestedDisableVerification":Z
    invoke-direct {v6, v8, v14, v10}, Lcom/android/server/pm/VerifyingSession;->isAdbVerificationEnabled(Landroid/content/pm/PackageInfoLite;IZ)Z

    move-result v11

    if-nez v11, :cond_89

    .line 403
    move-object v0, v5

    .line 404
    const/4 v1, 0x1

    move-object v12, v0

    move/from16 v25, v1

    goto :goto_8c

    .line 410
    .end local v2    # "property":Ljava/lang/String;
    .end local v4    # "verifierPackages":[Ljava/lang/String;
    .end local v5    # "adbVerifierOverridePackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "requestedDisableVerification":Z
    :cond_89
    move-object v12, v0

    move/from16 v25, v1

    .end local v0    # "requiredVerifierPackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "requiredVerifierPackagesOverridden":Z
    .local v12, "requiredVerifierPackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v25, "requiredVerifierPackagesOverridden":Z
    :goto_8c
    iget-object v0, v6, Lcom/android/server/pm/VerifyingSession;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-boolean v0, v0, Lcom/android/server/pm/OriginInfo;->mExisting:Z

    if-nez v0, :cond_411

    invoke-direct {v6, v8, v14, v12}, Lcom/android/server/pm/VerifyingSession;->isVerificationEnabled(Landroid/content/pm/PackageInfoLite;ILjava/util/List;)Z

    move-result v0

    if-nez v0, :cond_9f

    move v8, v7

    move-object v5, v12

    move/from16 v47, v14

    move-object v2, v15

    goto/16 :goto_416

    .line 420
    :cond_9f
    iget-object v0, v6, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v11

    .line 422
    .local v11, "snapshot":Lcom/android/server/pm/Computer;
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v26

    .line 423
    .local v26, "numRequiredVerifierPackages":I
    add-int/lit8 v0, v26, -0x1

    .local v0, "i":I
    :goto_ab
    const-string v1, "PackageManager"

    if-ltz v0, :cond_e0

    .line 424
    invoke-interface {v12, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v11, v2, v15}, Lcom/android/server/pm/Computer;->isApplicationEffectivelyEnabled(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v2

    if-nez v2, :cond_dd

    .line 426
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Required verifier: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 427
    invoke-interface {v12, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is disabled"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 426
    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    invoke-interface {v12, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 423
    :cond_dd
    add-int/lit8 v0, v0, -0x1

    goto :goto_ab

    :cond_e0
    nop

    .line 432
    .end local v0    # "i":I
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-wide/32 v4, 0x10000000

    if-eqz v2, :cond_fc

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 433
    .local v2, "requiredVerifierPackage":Ljava/lang/String;
    invoke-interface {v11, v2, v4, v5, v14}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v4

    .line 435
    .local v4, "requiredUid":I
    invoke-virtual {v9, v4}, Lcom/android/server/pm/PackageVerificationState;->addRequiredVerifierUid(I)V

    .line 436
    .end local v2    # "requiredVerifierPackage":Ljava/lang/String;
    .end local v4    # "requiredUid":I
    goto :goto_e5

    .line 438
    :cond_fc
    new-instance v0, Landroid/content/Intent;

    const-string v10, "android.intent.action.PACKAGE_NEEDS_VERIFICATION"

    invoke-direct {v0, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v2, v0

    .line 439
    .local v2, "verification":Landroid/content/Intent;
    const/high16 v0, 0x10000000

    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 440
    new-instance v3, Ljava/io/File;

    iget-object v13, v6, Lcom/android/server/pm/VerifyingSession;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v13, v13, Lcom/android/server/pm/OriginInfo;->mResolvedPath:Ljava/lang/String;

    invoke-direct {v3, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    const-string v13, "application/vnd.android.package-archive"

    invoke-virtual {v2, v3, v13}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 442
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 445
    iget-object v0, v6, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v19, "application/vnd.android.package-archive"

    const-wide/16 v20, 0x0

    move-object/from16 v16, v0

    move-object/from16 v17, v11

    move-object/from16 v18, v2

    move/from16 v22, v14

    invoke-virtual/range {v16 .. v22}, Lcom/android/server/pm/PackageManagerService;->queryIntentReceivers(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JI)Landroid/content/pm/ParceledListSlice;

    move-result-object v29

    .line 448
    .local v29, "receivers":Landroid/content/pm/ParceledListSlice;, "Landroid/content/pm/ParceledListSlice<Landroid/content/pm/ResolveInfo;>;"
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_VERIFY:Z

    if-eqz v0, :cond_16d

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Found "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v29 .. v29}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " verifiers for intent "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 450
    invoke-virtual {v2}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " with "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v8, Landroid/content/pm/PackageInfoLite;->verifiers:[Landroid/content/pm/VerifierInfo;

    array-length v4, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " optional verifiers"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 449
    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    :cond_16d
    const-string v4, "android.content.pm.extra.VERIFICATION_ID"

    invoke-virtual {v2, v4, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 456
    const-string v0, "android.content.pm.extra.VERIFICATION_INSTALL_FLAGS"

    iget v5, v6, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    invoke-virtual {v2, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 459
    const-string v0, "android.content.pm.extra.VERIFICATION_PACKAGE_NAME"

    iget-object v5, v8, Landroid/content/pm/PackageInfoLite;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 462
    const-string v0, "android.content.pm.extra.VERIFICATION_VERSION_CODE"

    iget v5, v8, Landroid/content/pm/PackageInfoLite;->versionCode:I

    invoke-virtual {v2, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 465
    nop

    .line 467
    move-object v5, v4

    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/PackageInfoLite;->getLongVersionCode()J

    move-result-wide v3

    .line 465
    const-string v0, "android.content.pm.extra.VERIFICATION_LONG_VERSION_CODE"

    invoke-virtual {v2, v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 469
    iget-object v0, v6, Lcom/android/server/pm/VerifyingSession;->mPackageLite:Landroid/content/pm/parsing/PackageLite;

    invoke-virtual {v0}, Landroid/content/pm/parsing/PackageLite;->getBaseApkPath()Ljava/lang/String;

    move-result-object v4

    .line 470
    .local v4, "baseCodePath":Ljava/lang/String;
    iget-object v0, v6, Lcom/android/server/pm/VerifyingSession;->mPackageLite:Landroid/content/pm/parsing/PackageLite;

    invoke-virtual {v0}, Landroid/content/pm/parsing/PackageLite;->getSplitApkPaths()[Ljava/lang/String;

    move-result-object v3

    .line 473
    .local v3, "splitCodePaths":[Ljava/lang/String;
    invoke-static {v4}, Landroid/os/incremental/IncrementalManager;->isIncrementalPath(Ljava/lang/String;)Z

    move-result v0

    move-object/from16 v32, v5

    const-string v5, "android.content.pm.extra.VERIFICATION_ROOT_HASH"

    if-eqz v0, :cond_1b0

    .line 474
    invoke-static {v4, v3}, Lcom/android/server/pm/PackageManagerServiceUtils;->buildVerificationRootHashString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 476
    .local v0, "rootHashString":Ljava/lang/String;
    invoke-virtual {v2, v5, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_1b1

    .line 478
    .end local v0    # "rootHashString":Ljava/lang/String;
    :cond_1b0
    const/4 v0, 0x0

    .line 481
    .restart local v0    # "rootHashString":Ljava/lang/String;
    :goto_1b1
    move-object/from16 v17, v0

    .end local v0    # "rootHashString":Ljava/lang/String;
    .local v17, "rootHashString":Ljava/lang/String;
    iget v0, v6, Lcom/android/server/pm/VerifyingSession;->mDataLoaderType:I

    move-object/from16 v33, v4

    .end local v4    # "baseCodePath":Ljava/lang/String;
    .local v33, "baseCodePath":Ljava/lang/String;
    const-string v4, "android.content.pm.extra.DATA_LOADER_TYPE"

    invoke-virtual {v2, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 483
    iget v0, v6, Lcom/android/server/pm/VerifyingSession;->mSessionId:I

    move-object/from16 v34, v3

    .end local v3    # "splitCodePaths":[Ljava/lang/String;
    .local v34, "splitCodePaths":[Ljava/lang/String;
    const-string v3, "android.content.pm.extra.SESSION_ID"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 485
    const-string v0, "android.content.pm.extra.USER_ACTION_REQUIRED"

    iget-boolean v7, v6, Lcom/android/server/pm/VerifyingSession;->mUserActionRequired:Z

    invoke-virtual {v2, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 487
    invoke-virtual {v6, v2}, Lcom/android/server/pm/VerifyingSession;->populateInstallerExtras(Landroid/content/Intent;)V

    .line 492
    iget v0, v6, Lcom/android/server/pm/VerifyingSession;->mDataLoaderType:I

    const/4 v7, 0x2

    if-ne v0, v7, :cond_1ef

    iget-object v0, v6, Lcom/android/server/pm/VerifyingSession;->mSigningDetails:Landroid/content/pm/SigningDetails;

    .line 493
    invoke-virtual {v0}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v0

    const/4 v7, 0x4

    if-ne v0, v7, :cond_1ec

    .line 494
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/VerifyingSession;->getDefaultVerificationResponse()I

    move-result v0

    const/4 v7, 0x1

    if-ne v0, v7, :cond_1e9

    move-object/from16 v7, v17

    .end local v17    # "rootHashString":Ljava/lang/String;
    .local v7, "rootHashString":Ljava/lang/String;
    const/16 v23, 0x1

    goto :goto_1f3

    .end local v7    # "rootHashString":Ljava/lang/String;
    .restart local v17    # "rootHashString":Ljava/lang/String;
    :cond_1e9
    move-object/from16 v7, v17

    .end local v17    # "rootHashString":Ljava/lang/String;
    .restart local v7    # "rootHashString":Ljava/lang/String;
    goto :goto_1f1

    .line 493
    .end local v7    # "rootHashString":Ljava/lang/String;
    .restart local v17    # "rootHashString":Ljava/lang/String;
    :cond_1ec
    move-object/from16 v7, v17

    .end local v17    # "rootHashString":Ljava/lang/String;
    .restart local v7    # "rootHashString":Ljava/lang/String;
    goto :goto_1f1

    .line 492
    .end local v7    # "rootHashString":Ljava/lang/String;
    .restart local v17    # "rootHashString":Ljava/lang/String;
    :cond_1ef
    move-object/from16 v7, v17

    .line 494
    .end local v17    # "rootHashString":Ljava/lang/String;
    .restart local v7    # "rootHashString":Ljava/lang/String;
    :goto_1f1
    const/16 v23, 0x0

    :goto_1f3
    move/from16 v35, v23

    .line 496
    .local v35, "streaming":Z
    iget-object v0, v6, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    move-object/from16 v37, v5

    move/from16 v5, v35

    .end local v35    # "streaming":Z
    .local v5, "streaming":Z
    invoke-static {v0, v5}, Lcom/android/server/pm/VerificationUtils;->getVerificationTimeout(Landroid/content/Context;Z)J

    move-result-wide v38

    .line 499
    .local v38, "verificationTimeout":J
    nop

    .line 500
    invoke-virtual/range {v29 .. v29}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0

    .line 499
    invoke-direct {v6, v8, v0, v9}, Lcom/android/server/pm/VerifyingSession;->matchVerifiers(Landroid/content/pm/PackageInfoLite;Ljava/util/List;Lcom/android/server/pm/PackageVerificationState;)Ljava/util/List;

    move-result-object v0

    .line 503
    .local v0, "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    nop

    .end local v5    # "streaming":Z
    .restart local v35    # "streaming":Z
    iget-boolean v5, v8, Landroid/content/pm/PackageInfoLite;->isSdkLibrary:Z

    if-eqz v5, :cond_231

    .line 504
    if-nez v0, :cond_217

    .line 505
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v5

    .line 507
    :cond_217
    new-instance v5, Landroid/content/ComponentName;

    move-object/from16 v40, v7

    .end local v7    # "rootHashString":Ljava/lang/String;
    .local v40, "rootHashString":Ljava/lang/String;
    const-string v7, "android"

    move-object/from16 v41, v4

    const-string v4, "com.android.server.sdksandbox.SdkSandboxVerifierReceiver"

    invoke-direct {v5, v7, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v4, v5

    .line 509
    .local v4, "sdkSandboxComponentName":Landroid/content/ComponentName;
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 512
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v5

    invoke-virtual {v9, v5}, Lcom/android/server/pm/PackageVerificationState;->addSufficientVerifier(I)V

    move-object v7, v0

    goto :goto_236

    .line 503
    .end local v4    # "sdkSandboxComponentName":Landroid/content/ComponentName;
    .end local v40    # "rootHashString":Ljava/lang/String;
    .restart local v7    # "rootHashString":Ljava/lang/String;
    :cond_231
    move-object/from16 v41, v4

    move-object/from16 v40, v7

    .end local v7    # "rootHashString":Ljava/lang/String;
    .restart local v40    # "rootHashString":Ljava/lang/String;
    move-object v7, v0

    .line 515
    .end local v0    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    .local v7, "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    :goto_236
    iget-object v0, v6, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v4, Lcom/android/server/DeviceIdleInternal;

    .line 516
    invoke-virtual {v0, v4}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v42, v0

    check-cast v42, Lcom/android/server/DeviceIdleInternal;

    .line 517
    .local v42, "idleController":Lcom/android/server/DeviceIdleInternal;
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v43

    .line 518
    .local v43, "options":Landroid/app/BroadcastOptions;
    const/16 v20, 0x131

    const-string v21, ""

    const/16 v19, 0x0

    move-object/from16 v16, v43

    move-wide/from16 v17, v38

    invoke-virtual/range {v16 .. v21}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V

    .line 526
    if-eqz v7, :cond_2b3

    .line 527
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    .line 528
    .local v0, "n":I
    if-nez v0, :cond_26a

    .line 529
    const-string v4, "Additional verifiers required, but none installed."

    .line 530
    .local v4, "errorMsg":Ljava/lang/String;
    invoke-static {v1, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    const/16 v5, -0x16

    invoke-virtual {v6, v5, v4}, Lcom/android/server/pm/VerifyingSession;->setReturnCode(ILjava/lang/String;)V

    .line 532
    .end local v4    # "errorMsg":Ljava/lang/String;
    move-object/from16 v44, v7

    goto :goto_2b5

    .line 533
    :cond_26a
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_26b
    if-ge v4, v0, :cond_2ae

    .line 534
    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/ComponentName;

    .line 535
    .local v5, "verifierComponent":Landroid/content/ComponentName;
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v17

    .line 536
    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v18

    .line 535
    const/16 v22, 0x0

    const/16 v23, 0x131

    const-string/jumbo v24, "package verifier"

    move-object/from16 v16, v42

    move-wide/from16 v19, v38

    move/from16 v21, v14

    invoke-interface/range {v16 .. v24}, Lcom/android/server/DeviceIdleInternal;->addPowerSaveTempWhitelistApp(ILjava/lang/String;JIZILjava/lang/String;)V

    .line 540
    move/from16 v16, v0

    .end local v0    # "n":I
    .local v16, "n":I
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 541
    .local v0, "sufficientIntent":Landroid/content/Intent;
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 542
    move-object/from16 v17, v5

    .end local v5    # "verifierComponent":Landroid/content/ComponentName;
    .local v17, "verifierComponent":Landroid/content/ComponentName;
    iget-object v5, v6, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 544
    move-object/from16 v44, v7

    .end local v7    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    .local v44, "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    invoke-virtual/range {v43 .. v43}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v7

    .line 542
    const/4 v9, 0x0

    invoke-virtual {v5, v0, v15, v9, v7}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 533
    .end local v0    # "sufficientIntent":Landroid/content/Intent;
    .end local v17    # "verifierComponent":Landroid/content/ComponentName;
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v9, p3

    move/from16 v0, v16

    move-object/from16 v7, v44

    goto :goto_26b

    .end local v16    # "n":I
    .end local v44    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    .local v0, "n":I
    .restart local v7    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    :cond_2ae
    move/from16 v16, v0

    move-object/from16 v44, v7

    .end local v0    # "n":I
    .end local v7    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    .restart local v16    # "n":I
    .restart local v44    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    goto :goto_2b5

    .line 526
    .end local v4    # "i":I
    .end local v16    # "n":I
    .end local v44    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    .restart local v7    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    :cond_2b3
    move-object/from16 v44, v7

    .line 549
    .end local v7    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    .restart local v44    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    :goto_2b5
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2c1

    .line 550
    const-string v0, "No required verifiers"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    return-void

    .line 557
    :cond_2c1
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->emergencyInstallPermission()Z

    move-result v0

    if-eqz v0, :cond_2d2

    iget-object v0, v8, Landroid/content/pm/PackageInfoLite;->packageName:Ljava/lang/String;

    invoke-interface {v12, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d2

    .line 559
    const/4 v0, 0x2

    move v7, v0

    .local v0, "verificationCodeAtTimeout":I
    goto :goto_2de

    .line 560
    .end local v0    # "verificationCodeAtTimeout":I
    :cond_2d2
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/VerifyingSession;->getDefaultVerificationResponse()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2dc

    .line 561
    const/4 v1, 0x2

    move v7, v1

    .local v1, "verificationCodeAtTimeout":I
    goto :goto_2de

    .line 563
    .end local v1    # "verificationCodeAtTimeout":I
    :cond_2dc
    const/4 v1, -0x1

    move v7, v1

    .line 566
    .local v7, "verificationCodeAtTimeout":I
    :goto_2de
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2e2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_402

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    .line 567
    .local v4, "requiredVerifierPackage":Ljava/lang/String;
    move-object/from16 v36, v9

    const-wide/32 v8, 0x10000000

    invoke-interface {v11, v4, v8, v9, v14}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v5

    .line 572
    .local v5, "requiredUid":I
    if-eqz v25, :cond_359

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v1

    const/4 v0, 0x1

    if-ne v1, v0, :cond_306

    move/from16 v8, p1

    move-object/from16 v9, v32

    goto :goto_35d

    .line 586
    :cond_306
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 587
    .local v1, "requiredIntent":Landroid/content/Intent;
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 588
    const/high16 v0, 0x10000000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 589
    const/16 v8, 0x20

    invoke-virtual {v1, v8}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 590
    new-instance v9, Ljava/io/File;

    iget-object v0, v6, Lcom/android/server/pm/VerifyingSession;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v0, v0, Lcom/android/server/pm/OriginInfo;->mResolvedPath:Ljava/lang/String;

    invoke-direct {v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v9}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0, v13}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 592
    iget v0, v6, Lcom/android/server/pm/VerifyingSession;->mSessionId:I

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 593
    iget v0, v6, Lcom/android/server/pm/VerifyingSession;->mDataLoaderType:I

    move-object/from16 v9, v41

    invoke-virtual {v1, v9, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 594
    if-eqz v40, :cond_33e

    .line 595
    move-object/from16 v0, v37

    move-object/from16 v8, v40

    .end local v40    # "rootHashString":Ljava/lang/String;
    .local v8, "rootHashString":Ljava/lang/String;
    invoke-virtual {v1, v0, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_342

    .line 594
    .end local v8    # "rootHashString":Ljava/lang/String;
    .restart local v40    # "rootHashString":Ljava/lang/String;
    :cond_33e
    move-object/from16 v0, v37

    move-object/from16 v8, v40

    .line 598
    .end local v40    # "rootHashString":Ljava/lang/String;
    .restart local v8    # "rootHashString":Ljava/lang/String;
    :goto_342
    invoke-virtual {v1, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 600
    move-object/from16 v37, v0

    move-object/from16 v40, v8

    move/from16 v8, p1

    .end local v8    # "rootHashString":Ljava/lang/String;
    .restart local v40    # "rootHashString":Ljava/lang/String;
    neg-int v0, v8

    move-object/from16 v41, v9

    move-object/from16 v9, v32

    invoke-virtual {v1, v9, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 602
    const/4 v0, 0x0

    move-object/from16 v31, v0

    move-object/from16 v32, v1

    .local v0, "receiverPermission":Ljava/lang/String;
    goto :goto_37b

    .line 572
    .end local v0    # "receiverPermission":Ljava/lang/String;
    .end local v1    # "requiredIntent":Landroid/content/Intent;
    :cond_359
    move/from16 v8, p1

    move-object/from16 v9, v32

    .line 574
    :goto_35d
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    move-object v1, v0

    .line 575
    .restart local v1    # "requiredIntent":Landroid/content/Intent;
    if-nez v25, :cond_372

    .line 576
    nop

    .line 577
    invoke-virtual/range {v29 .. v29}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0

    .line 576
    invoke-static {v4, v0}, Lcom/android/server/pm/VerifyingSession;->matchComponentForVerifier(Ljava/lang/String;Ljava/util/List;)Landroid/content/ComponentName;

    move-result-object v0

    .line 578
    .local v0, "requiredVerifierComponent":Landroid/content/ComponentName;
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 579
    .end local v0    # "requiredVerifierComponent":Landroid/content/ComponentName;
    goto :goto_375

    .line 580
    :cond_372
    invoke-virtual {v1, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 582
    :goto_375
    const-string v0, "android.permission.PACKAGE_VERIFICATION_AGENT"

    move-object/from16 v31, v0

    move-object/from16 v32, v1

    .line 605
    .end local v1    # "requiredIntent":Landroid/content/Intent;
    .local v31, "receiverPermission":Ljava/lang/String;
    .local v32, "requiredIntent":Landroid/content/Intent;
    :goto_37b
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v17

    const/16 v23, 0x131

    const-string/jumbo v24, "package verifier"

    const/16 v22, 0x0

    move-object/from16 v16, v42

    move-object/from16 v18, v4

    move-wide/from16 v19, v38

    move/from16 v21, v14

    invoke-interface/range {v16 .. v24}, Lcom/android/server/DeviceIdleInternal;->addPowerSaveTempWhitelistApp(ILjava/lang/String;JIZILjava/lang/String;)V

    .line 609
    new-instance v0, Lcom/android/server/pm/PackageVerificationResponse;

    invoke-direct {v0, v7, v5}, Lcom/android/server/pm/PackageVerificationResponse;-><init>(II)V

    move-object/from16 v22, v3

    move-object/from16 v21, v34

    const/4 v1, 0x1

    .end local v34    # "splitCodePaths":[Ljava/lang/String;
    .local v21, "splitCodePaths":[Ljava/lang/String;
    move-object v3, v0

    .line 612
    .local v3, "response":Lcom/android/server/pm/PackageVerificationResponse;
    move-object/from16 v16, v37

    const/high16 v23, 0x10000000

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v24, v2

    .end local v2    # "verification":Landroid/content/Intent;
    .local v24, "verification":Landroid/content/Intent;
    move/from16 v2, v35

    move/from16 v45, v5

    move-object/from16 v30, v16

    move-object/from16 v28, v33

    move/from16 v37, v35

    move-object/from16 v35, v41

    const-wide/32 v33, 0x10000000

    move-object/from16 v41, v4

    .end local v4    # "requiredVerifierPackage":Ljava/lang/String;
    .end local v5    # "requiredUid":I
    .end local v33    # "baseCodePath":Ljava/lang/String;
    .end local v35    # "streaming":Z
    .local v28, "baseCodePath":Ljava/lang/String;
    .local v37, "streaming":Z
    .local v41, "requiredVerifierPackage":Ljava/lang/String;
    .local v45, "requiredUid":I
    move-wide/from16 v4, v38

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/VerifyingSession;->startVerificationTimeoutCountdown(IZLcom/android/server/pm/PackageVerificationResponse;J)V

    .line 617
    iget-object v0, v6, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 618
    invoke-virtual/range {v43 .. v43}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    .line 617
    const/4 v2, -0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v4, v10

    move-object v10, v0

    move-object v0, v11

    .end local v11    # "snapshot":Lcom/android/server/pm/Computer;
    .local v0, "snapshot":Lcom/android/server/pm/Computer;
    move-object/from16 v11, v32

    move-object v5, v12

    .end local v12    # "requiredVerifierPackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v5, "requiredVerifierPackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object v12, v15

    move-object/from16 v46, v13

    const/16 v27, 0x20

    move-object/from16 v13, v31

    move/from16 v47, v14

    .end local v14    # "verifierUserId":I
    .local v47, "verifierUserId":I
    move v14, v2

    move-object v2, v15

    .end local v15    # "verifierUser":Landroid/os/UserHandle;
    .local v2, "verifierUser":Landroid/os/UserHandle;
    move-object v15, v1

    invoke-virtual/range {v10 .. v20}, Landroid/content/Context;->sendOrderedBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;ILandroid/os/Bundle;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V

    .line 620
    .end local v3    # "response":Lcom/android/server/pm/PackageVerificationResponse;
    .end local v31    # "receiverPermission":Ljava/lang/String;
    .end local v32    # "requiredIntent":Landroid/content/Intent;
    .end local v41    # "requiredVerifierPackage":Ljava/lang/String;
    .end local v45    # "requiredUid":I
    move-object/from16 v8, p2

    move-object v11, v0

    move-object v15, v2

    move-object v10, v4

    move-object v12, v5

    move-object/from16 v32, v9

    move-object/from16 v34, v21

    move-object/from16 v3, v22

    move-object/from16 v2, v24

    move-object/from16 v33, v28

    move-object/from16 v41, v35

    move-object/from16 v9, v36

    move/from16 v35, v37

    move-object/from16 v13, v46

    move/from16 v14, v47

    move-object/from16 v37, v30

    goto/16 :goto_2e2

    .line 622
    .end local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .end local v5    # "requiredVerifierPackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v21    # "splitCodePaths":[Ljava/lang/String;
    .end local v24    # "verification":Landroid/content/Intent;
    .end local v28    # "baseCodePath":Ljava/lang/String;
    .end local v37    # "streaming":Z
    .end local v47    # "verifierUserId":I
    .local v2, "verification":Landroid/content/Intent;
    .restart local v11    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v12    # "requiredVerifierPackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v14    # "verifierUserId":I
    .restart local v15    # "verifierUser":Landroid/os/UserHandle;
    .restart local v33    # "baseCodePath":Ljava/lang/String;
    .restart local v34    # "splitCodePaths":[Ljava/lang/String;
    .restart local v35    # "streaming":Z
    :cond_402
    move/from16 v8, p1

    const-wide/32 v3, 0x40000

    const-string/jumbo v1, "verification"

    invoke-static {v3, v4, v1, v8}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 628
    const/4 v1, 0x1

    iput-boolean v1, v6, Lcom/android/server/pm/VerifyingSession;->mWaitForVerificationToComplete:Z

    .line 629
    return-void

    .line 410
    .end local v2    # "verification":Landroid/content/Intent;
    .end local v7    # "verificationCodeAtTimeout":I
    .end local v11    # "snapshot":Lcom/android/server/pm/Computer;
    .end local v26    # "numRequiredVerifierPackages":I
    .end local v29    # "receivers":Landroid/content/pm/ParceledListSlice;, "Landroid/content/pm/ParceledListSlice<Landroid/content/pm/ResolveInfo;>;"
    .end local v33    # "baseCodePath":Ljava/lang/String;
    .end local v34    # "splitCodePaths":[Ljava/lang/String;
    .end local v35    # "streaming":Z
    .end local v38    # "verificationTimeout":J
    .end local v40    # "rootHashString":Ljava/lang/String;
    .end local v42    # "idleController":Lcom/android/server/DeviceIdleInternal;
    .end local v43    # "options":Landroid/app/BroadcastOptions;
    .end local v44    # "sufficientVerifiers":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    :cond_411
    move v8, v7

    move-object v5, v12

    move/from16 v47, v14

    move-object v2, v15

    .line 412
    .end local v12    # "requiredVerifierPackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v14    # "verifierUserId":I
    .end local v15    # "verifierUser":Landroid/os/UserHandle;
    .local v2, "verifierUser":Landroid/os/UserHandle;
    .restart local v5    # "requiredVerifierPackages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v47    # "verifierUserId":I
    :goto_416
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/pm/PackageVerificationState;->passRequiredVerification()V

    .line 413
    return-void
.end method

.method private sendVerificationCompleteNotification()V
    .registers 6

    .line 854
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mParentVerifyingSession:Lcom/android/server/pm/MultiPackageVerifyingSession;

    if-eqz v0, :cond_a

    .line 855
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mParentVerifyingSession:Lcom/android/server/pm/MultiPackageVerifyingSession;

    invoke-virtual {v0, p0}, Lcom/android/server/pm/MultiPackageVerifyingSession;->trySendVerificationCompleteNotification(Lcom/android/server/pm/VerifyingSession;)V

    goto :goto_22

    .line 858
    :cond_a
    :try_start_a
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mObserver:Landroid/content/pm/IPackageInstallObserver2;

    iget v1, p0, Lcom/android/server/pm/VerifyingSession;->mRet:I

    iget-object v2, p0, Lcom/android/server/pm/VerifyingSession;->mErrorMessage:Ljava/lang/String;

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const/4 v4, 0x0

    invoke-interface {v0, v4, v1, v2, v3}, Landroid/content/pm/IPackageInstallObserver2;->onPackageInstalled(Ljava/lang/String;ILjava/lang/String;Landroid/os/Bundle;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_19} :catch_1a

    .line 862
    goto :goto_22

    .line 860
    :catch_1a
    move-exception v0

    .line 861
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "PackageManager"

    const-string v2, "Observer no longer exists."

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 864
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_22
    return-void
.end method

.method private start()V
    .registers 5

    .line 867
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "start "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/pm/VerifyingSession;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PackageManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 868
    :cond_25
    nop

    .line 869
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 868
    const-wide/32 v1, 0x40000

    const-string/jumbo v3, "queueVerify"

    invoke-static {v1, v2, v3, v0}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 870
    const-string/jumbo v0, "start"

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 871
    invoke-virtual {p0}, Lcom/android/server/pm/VerifyingSession;->handleStartVerify()V

    .line 872
    invoke-virtual {p0}, Lcom/android/server/pm/VerifyingSession;->handleReturnCode()V

    .line 873
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 874
    return-void
.end method

.method private startVerificationTimeoutCountdown(IZLcom/android/server/pm/PackageVerificationResponse;J)V
    .registers 8
    .param p1, "verificationId"    # I
    .param p2, "streaming"    # Z
    .param p3, "response"    # Lcom/android/server/pm/PackageVerificationResponse;
    .param p4, "verificationTimeout"    # J

    .line 633
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 634
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 635
    iput p2, v0, Landroid/os/Message;->arg2:I

    .line 636
    iput-object p3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 637
    iget-object v1, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0, p4, p5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 638
    return-void
.end method


# virtual methods
.method public getDataLoaderType()I
    .registers 2

    .line 902
    iget v0, p0, Lcom/android/server/pm/VerifyingSession;->mDataLoaderType:I

    return v0
.end method

.method getDefaultVerificationResponse()I
    .registers 4

    .line 646
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    .line 647
    invoke-virtual {p0}, Lcom/android/server/pm/VerifyingSession;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    .line 646
    const-string v2, "ensure_verify_apps"

    invoke-virtual {v0, v2, v1}, Lcom/android/server/pm/UserManagerService;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 648
    const/4 v0, -0x1

    return v0

    .line 650
    :cond_16
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "verifier_default_response"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getErrorMessage()Ljava/lang/String;
    .registers 2

    .line 893
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mErrorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getInstallerPackageUid()I
    .registers 2

    .line 914
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mInstallSource:Lcom/android/server/pm/InstallSource;

    iget v0, v0, Lcom/android/server/pm/InstallSource;->mInstallerPackageUid:I

    return v0
.end method

.method public getRet()I
    .registers 2

    .line 890
    iget v0, p0, Lcom/android/server/pm/VerifyingSession;->mRet:I

    return v0
.end method

.method public getSessionId()I
    .registers 2

    .line 899
    iget v0, p0, Lcom/android/server/pm/VerifyingSession;->mSessionId:I

    return v0
.end method

.method public getUser()Landroid/os/UserHandle;
    .registers 2

    .line 896
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mUser:Landroid/os/UserHandle;

    return-object v0
.end method

.method public getUserActionRequiredType()I
    .registers 2

    .line 905
    iget v0, p0, Lcom/android/server/pm/VerifyingSession;->mUserActionRequiredType:I

    return v0
.end method

.method handleIntegrityVerificationFinished()V
    .registers 2

    .line 831
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/pm/VerifyingSession;->mWaitForIntegrityVerificationToComplete:Z

    .line 832
    invoke-virtual {p0}, Lcom/android/server/pm/VerifyingSession;->handleReturnCode()V

    .line 833
    return-void
.end method

.method handleReturnCode()V
    .registers 3

    .line 843
    iget-boolean v0, p0, Lcom/android/server/pm/VerifyingSession;->mWaitForVerificationToComplete:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/android/server/pm/VerifyingSession;->mWaitForIntegrityVerificationToComplete:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/android/server/pm/VerifyingSession;->mWaitForEnableRollbackToComplete:Z

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_19

    .line 847
    :cond_d
    invoke-direct {p0}, Lcom/android/server/pm/VerifyingSession;->sendVerificationCompleteNotification()V

    .line 848
    iget v0, p0, Lcom/android/server/pm/VerifyingSession;->mRet:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_18

    .line 849
    invoke-static {p0}, Lcom/android/server/pm/PackageMetrics;->onVerificationFailed(Lcom/android/server/pm/VerifyingSession;)V

    .line 851
    :cond_18
    return-void

    .line 845
    :goto_19
    return-void
.end method

.method handleRollbackEnabled()V
    .registers 2

    .line 838
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/pm/VerifyingSession;->mWaitForEnableRollbackToComplete:Z

    .line 839
    invoke-virtual {p0}, Lcom/android/server/pm/VerifyingSession;->handleReturnCode()V

    .line 840
    return-void
.end method

.method public handleStartVerify()V
    .registers 6

    .line 183
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/pm/VerifyingSession;->mPackageLite:Landroid/content/pm/parsing/PackageLite;

    iget-object v2, p0, Lcom/android/server/pm/VerifyingSession;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v2, v2, Lcom/android/server/pm/OriginInfo;->mResolvedPath:Ljava/lang/String;

    iget v3, p0, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    iget-object v4, p0, Lcom/android/server/pm/VerifyingSession;->mPackageAbiOverride:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/android/server/pm/PackageManagerServiceUtils;->getMinimalPackageInfo(Landroid/content/Context;Landroid/content/pm/parsing/PackageLite;Ljava/lang/String;ILjava/lang/String;)Landroid/content/pm/PackageInfoLite;

    move-result-object v0

    .line 186
    .local v0, "pkgLite":Landroid/content/pm/PackageInfoLite;
    iget-object v1, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-wide v2, p0, Lcom/android/server/pm/VerifyingSession;->mRequiredInstalledVersionCode:J

    iget v4, p0, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/android/server/pm/PackageManagerService;->verifyReplacingVersionCode(Landroid/content/pm/PackageInfoLite;JI)Landroid/util/Pair;

    move-result-object v1

    .line 188
    .local v1, "ret":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v2, v3}, Lcom/android/server/pm/VerifyingSession;->setReturnCode(ILjava/lang/String;)V

    .line 189
    iget v2, p0, Lcom/android/server/pm/VerifyingSession;->mRet:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_31

    .line 190
    return-void

    .line 195
    :cond_31
    iget-object v2, p0, Lcom/android/server/pm/VerifyingSession;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-boolean v2, v2, Lcom/android/server/pm/OriginInfo;->mExisting:Z

    if-nez v2, :cond_61

    .line 196
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->recoverabilityDetection()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 197
    invoke-direct {p0}, Lcom/android/server/pm/VerifyingSession;->isARollback()Z

    move-result v2

    if-nez v2, :cond_44

    :cond_43
    goto :goto_45

    :cond_44
    const/4 v3, 0x0

    :goto_45
    move v2, v3

    .line 198
    .local v2, "verifyForRollback":Z
    invoke-virtual {p0}, Lcom/android/server/pm/VerifyingSession;->isApex()Z

    move-result v3

    if-nez v3, :cond_57

    invoke-virtual {p0}, Lcom/android/server/pm/VerifyingSession;->isArchivedInstallation()Z

    move-result v3

    if-nez v3, :cond_57

    if-eqz v2, :cond_57

    .line 200
    invoke-direct {p0, v0}, Lcom/android/server/pm/VerifyingSession;->sendApkVerificationRequest(Landroid/content/pm/PackageInfoLite;)V

    .line 202
    :cond_57
    iget v3, p0, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    const/high16 v4, 0x40000

    and-int/2addr v3, v4

    if-eqz v3, :cond_61

    .line 203
    invoke-virtual {p0}, Lcom/android/server/pm/VerifyingSession;->sendEnableRollbackRequest()V

    .line 206
    .end local v2    # "verifyForRollback":Z
    :cond_61
    return-void
.end method

.method handleVerificationFinished()V
    .registers 2

    .line 826
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/pm/VerifyingSession;->mWaitForVerificationToComplete:Z

    .line 827
    invoke-virtual {p0}, Lcom/android/server/pm/VerifyingSession;->handleReturnCode()V

    .line 828
    return-void
.end method

.method public isApex()Z
    .registers 3

    .line 917
    iget v0, p0, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    const/high16 v1, 0x20000

    and-int/2addr v0, v1

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public isArchivedInstallation()Z
    .registers 3

    .line 920
    iget v0, p0, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    const/high16 v1, 0x8000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public isInherit()Z
    .registers 2

    .line 911
    iget-boolean v0, p0, Lcom/android/server/pm/VerifyingSession;->mIsInherit:Z

    return v0
.end method

.method public isInstant()Z
    .registers 2

    .line 908
    iget v0, p0, Lcom/android/server/pm/VerifyingSession;->mInstallFlags:I

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public isStaged()Z
    .registers 2

    .line 923
    iget-boolean v0, p0, Lcom/android/server/pm/VerifyingSession;->mIsStaged:Z

    return v0
.end method

.method populateInstallerExtras(Landroid/content/Intent;)V
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 793
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mInstallSource:Lcom/android/server/pm/InstallSource;

    iget-object v0, v0, Lcom/android/server/pm/InstallSource;->mInitiatingPackageName:Ljava/lang/String;

    const-string v1, "android.content.pm.extra.VERIFICATION_INSTALLER_PACKAGE"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 796
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    if-eqz v0, :cond_49

    .line 797
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    iget-object v0, v0, Lcom/android/server/pm/VerificationInfo;->mOriginatingUri:Landroid/net/Uri;

    if-eqz v0, :cond_1c

    .line 798
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    iget-object v0, v0, Lcom/android/server/pm/VerificationInfo;->mOriginatingUri:Landroid/net/Uri;

    const-string v1, "android.intent.extra.ORIGINATING_URI"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 801
    :cond_1c
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    iget-object v0, v0, Lcom/android/server/pm/VerificationInfo;->mReferrer:Landroid/net/Uri;

    if-eqz v0, :cond_2b

    .line 802
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    iget-object v0, v0, Lcom/android/server/pm/VerificationInfo;->mReferrer:Landroid/net/Uri;

    const-string v1, "android.intent.extra.REFERRER"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 805
    :cond_2b
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    iget v0, v0, Lcom/android/server/pm/VerificationInfo;->mOriginatingUid:I

    if-ltz v0, :cond_3a

    .line 806
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    iget v0, v0, Lcom/android/server/pm/VerificationInfo;->mOriginatingUid:I

    const-string v1, "android.intent.extra.ORIGINATING_UID"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 809
    :cond_3a
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    iget v0, v0, Lcom/android/server/pm/VerificationInfo;->mInstallerUid:I

    if-ltz v0, :cond_49

    .line 810
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mVerificationInfo:Lcom/android/server/pm/VerificationInfo;

    iget v0, v0, Lcom/android/server/pm/VerificationInfo;->mInstallerUid:I

    const-string v1, "android.content.pm.extra.VERIFICATION_INSTALLER_UID"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 814
    :cond_49
    return-void
.end method

.method sendEnableRollbackRequest()V
    .registers 7

    .line 231
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v1, v0, Lcom/android/server/pm/PackageManagerService;->mPendingEnableRollbackToken:I

    add-int/lit8 v2, v1, 0x1

    iput v2, v0, Lcom/android/server/pm/PackageManagerService;->mPendingEnableRollbackToken:I

    move v0, v1

    .line 232
    .local v0, "enableRollbackToken":I
    const-wide/32 v1, 0x40000

    const-string v3, "enable_rollback"

    invoke-static {v1, v2, v3, v0}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 234
    iget-object v1, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mPendingEnableRollback:Landroid/util/SparseArray;

    invoke-virtual {v1, v0, p0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 236
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.PACKAGE_ENABLE_ROLLBACK"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 237
    .local v1, "enableRollbackIntent":Landroid/content/Intent;
    const-string v2, "android.content.pm.extra.ENABLE_ROLLBACK_TOKEN"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 240
    const-string v2, "android.content.pm.extra.ENABLE_ROLLBACK_SESSION_ID"

    iget v3, p0, Lcom/android/server/pm/VerifyingSession;->mSessionId:I

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 243
    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 244
    const v2, 0x10000001

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 252
    const/high16 v2, 0x4000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 254
    iget-object v2, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    sget-object v3, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    const-string v4, "android.permission.PACKAGE_ROLLBACK_AGENT"

    invoke-virtual {v2, v1, v3, v4}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 257
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/android/server/pm/VerifyingSession;->mWaitForEnableRollbackToComplete:Z

    .line 260
    const-string v2, "enable_rollback_timeout"

    const-wide/16 v3, 0x2710

    const-string/jumbo v5, "rollback"

    invoke-static {v5, v2, v3, v4}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v2

    .line 264
    .local v2, "rollbackTimeout":J
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-gez v4, :cond_5c

    .line 265
    const-wide/16 v2, 0x2710

    .line 267
    :cond_5c
    iget-object v4, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v5, 0x16

    invoke-virtual {v4, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 268
    .local v4, "msg":Landroid/os/Message;
    iput v0, v4, Landroid/os/Message;->arg1:I

    .line 269
    iget v5, p0, Lcom/android/server/pm/VerifyingSession;->mSessionId:I

    iput v5, v4, Landroid/os/Message;->arg2:I

    .line 270
    iget-object v5, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v5, v4, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 271
    return-void
.end method

.method sendIntegrityVerificationRequest(ILandroid/content/pm/PackageInfoLite;Lcom/android/server/pm/PackageVerificationState;)V
    .registers 23
    .param p1, "verificationId"    # I
    .param p2, "pkgLite"    # Landroid/content/pm/PackageInfoLite;
    .param p3, "verificationState"    # Lcom/android/server/pm/PackageVerificationState;

    .line 280
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/VerifyingSession;->isIntegrityVerificationEnabled()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_13

    .line 282
    move-object/from16 v3, p3

    invoke-virtual {v3, v4}, Lcom/android/server/pm/PackageVerificationState;->setIntegrityVerificationResult(I)V

    .line 284
    return-void

    .line 287
    :cond_13
    move-object/from16 v3, p3

    new-instance v5, Landroid/content/Intent;

    const-string v6, "android.intent.action.PACKAGE_NEEDS_INTEGRITY_VERIFICATION"

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 290
    .local v5, "integrityVerification":Landroid/content/Intent;
    new-instance v6, Ljava/io/File;

    iget-object v7, v0, Lcom/android/server/pm/VerifyingSession;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v7, v7, Lcom/android/server/pm/OriginInfo;->mResolvedPath:Ljava/lang/String;

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v6

    const-string v7, "application/vnd.android.package-archive"

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 293
    const v6, 0x50000001

    .line 296
    .local v6, "flags":I
    const v7, 0x50000001

    invoke-virtual {v5, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 298
    const-string v7, "android.content.pm.extra.VERIFICATION_ID"

    invoke-virtual {v5, v7, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 299
    iget-object v7, v2, Landroid/content/pm/PackageInfoLite;->packageName:Ljava/lang/String;

    const-string v8, "android.intent.extra.PACKAGE_NAME"

    invoke-virtual {v5, v8, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 300
    const-string v7, "android.intent.extra.VERSION_CODE"

    iget v8, v2, Landroid/content/pm/PackageInfoLite;->versionCode:I

    invoke-virtual {v5, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 301
    const-string v7, "android.intent.extra.LONG_VERSION_CODE"

    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/PackageInfoLite;->getLongVersionCode()J

    move-result-wide v8

    invoke-virtual {v5, v7, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 302
    invoke-virtual {v0, v5}, Lcom/android/server/pm/VerifyingSession;->populateInstallerExtras(Landroid/content/Intent;)V

    .line 305
    const-string v7, "android"

    invoke-virtual {v5, v7}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 307
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v18

    .line 309
    .local v18, "options":Landroid/app/BroadcastOptions;
    iget-object v7, v0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    sget-object v9, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    .line 312
    invoke-virtual/range {v18 .. v18}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v12

    new-instance v13, Lcom/android/server/pm/VerifyingSession$1;

    invoke-direct {v13, v0, v1}, Lcom/android/server/pm/VerifyingSession$1;-><init>(Lcom/android/server/pm/VerifyingSession;I)V

    .line 309
    const/4 v10, 0x0

    const/4 v11, -0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v8, v5

    invoke-virtual/range {v7 .. v17}, Landroid/content/Context;->sendOrderedBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;ILandroid/os/Bundle;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V

    .line 326
    const-wide/32 v7, 0x40000

    const-string/jumbo v9, "integrity_verification"

    invoke-static {v7, v8, v9, v1}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 330
    iput-boolean v4, v0, Lcom/android/server/pm/VerifyingSession;->mWaitForIntegrityVerificationToComplete:Z

    .line 331
    return-void
.end method

.method setReturnCode(ILjava/lang/String;)V
    .registers 5
    .param p1, "ret"    # I
    .param p2, "message"    # Ljava/lang/String;

    .line 817
    iget v0, p0, Lcom/android/server/pm/VerifyingSession;->mRet:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_9

    .line 820
    iput p1, p0, Lcom/android/server/pm/VerifyingSession;->mRet:I

    .line 821
    iput-object p2, p0, Lcom/android/server/pm/VerifyingSession;->mErrorMessage:Ljava/lang/String;

    .line 823
    :cond_9
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VerifyingSession{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " file="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/pm/VerifyingSession;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v1, v1, Lcom/android/server/pm/OriginInfo;->mFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public verifyStage()V
    .registers 5

    .line 877
    nop

    .line 878
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 877
    const-wide/32 v1, 0x40000

    const-string/jumbo v3, "queueVerify"

    invoke-static {v1, v2, v3, v0}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 879
    iget-object v0, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/VerifyingSession$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/pm/VerifyingSession$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/pm/VerifyingSession;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 880
    return-void
.end method

.method public verifyStage(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/pm/VerifyingSession;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    .line 884
    .local p1, "children":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/VerifyingSession;>;"
    new-instance v0, Lcom/android/server/pm/MultiPackageVerifyingSession;

    invoke-direct {v0, p0, p1}, Lcom/android/server/pm/MultiPackageVerifyingSession;-><init>(Lcom/android/server/pm/VerifyingSession;Ljava/util/List;)V

    .line 886
    .local v0, "multiPackageVerifyingSession":Lcom/android/server/pm/MultiPackageVerifyingSession;
    iget-object v1, p0, Lcom/android/server/pm/VerifyingSession;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/pm/VerifyingSession$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/android/server/pm/VerifyingSession$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/MultiPackageVerifyingSession;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 887
    return-void
.end method
