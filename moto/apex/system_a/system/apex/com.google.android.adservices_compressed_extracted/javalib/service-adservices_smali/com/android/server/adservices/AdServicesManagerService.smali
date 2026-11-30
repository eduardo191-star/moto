.class public final Lcom/android/server/adservices/AdServicesManagerService;
.super Landroid/app/adservices/IAdServicesManager$Stub;
.source "AdServicesManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;,
        Lcom/android/server/adservices/AdServicesManagerService$Lifecycle;
    }
.end annotation


# static fields
.field public static ADSERVICES_BASE_DIR:Ljava/lang/String; = "/data/system/adservices"


# instance fields
.field private mAdServicesModuleName:Ljava/lang/String;

.field private mAdServicesModuleVersion:I

.field private final mAdServicesPackagesRolledBackFrom:Landroid/util/SparseArray;

.field private final mAdServicesPackagesRolledBackTo:Landroid/util/SparseArray;

.field private final mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private final mOnFlagsChangedListener:Landroid/provider/DeviceConfig$OnPropertiesChangedListener;

.field private final mRegisterReceiverLock:Ljava/lang/Object;

.field private final mRollbackCheckLock:Ljava/lang/Object;

.field private final mSetPackageVersionLock:Ljava/lang/Object;

.field private final mShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mSystemServicePackageChangedReceiver:Landroid/content/BroadcastReceiver;

.field private mSystemServiceUserActionReceiver:Landroid/content/BroadcastReceiver;

.field private final mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;


# direct methods
.method public static synthetic $r8$lambda$0r4kwPmzH_k-lPJkmDt5KrQ4YFI(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getTopicsDefaultConsent$5(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9koE9QDZsDFcJHnG186JMKIeAF4(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$isU18Account$20(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CNs0X8eVVt8ezbOmK02FNQU75Mg(Lcom/android/server/adservices/AdServicesManagerService;Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$new$0(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DmdwPAOzmUm3wcqC3UNqCzo4tyQ(Lcom/android/server/adservices/AdServicesManagerService;Ljava/util/List;I)Ljava/util/List;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getKnownAppsWithConsent$14(Ljava/util/List;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$F5bXR5lrxfBd3-3Uu8biQJ7RdP0(Lcom/android/server/adservices/AdServicesManagerService;II)Ljava/lang/Integer;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getPreviousStoredVersion$17(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$L_A4S0bxp7feE8p-9YrRriAsDMY(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getModuleEnrollmentState$26(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LtLVq-nwx4SYyumLU-ChewLyySE(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getUserManualInteractionWithConsent$9(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PX1FdETN5ytZnqqoT2D6uErGD90(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$isAdIdEnabled$19(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PsSSkXVFQVo59nIHOuMc5sUJKiU(Lcom/android/server/adservices/AdServicesManagerService;II)Landroid/app/adservices/consent/ConsentParcel;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getConsentNullable$2(II)Landroid/app/adservices/consent/ConsentParcel;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$SaH4FBljoiAghKTNFy1BnXO7Mgo(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$isMeasurementDataReset$24(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$U-UmNMSv0bCogWDGqGKU0LYzLe8(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$wasPasNotificationOpened$12(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UWYNxVIVqYmPvoilhbeMGyb7ydc(Lcom/android/server/adservices/AdServicesManagerService;II)Landroid/app/adservices/consent/ConsentParcel;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getConsent$1(II)Landroid/app/adservices/consent/ConsentParcel;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$V0MaNEgxGwW9FG1K0uNtRLTyQ9M(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$wasU18NotificationDisplayed$23(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VTyTaf2Rl65n0XYzBBrXMEtFlEY(Lcom/android/server/adservices/AdServicesManagerService;Ljava/util/List;I)Ljava/util/List;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getAppsWithRevokedConsent$15(Ljava/util/List;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Y-WjbBv2wuU7PMfAEbObJk2E8qs(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getDefaultConsent$13(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$YnkjnzJyPDQPowJH8lXBm45S2ow(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getDefaultAdIdState$8(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ZMr6OTIjoYQETGfekD_dG9nheKM(Lcom/android/server/adservices/AdServicesManagerService;Landroid/content/pm/PackageInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$setAdServicesApexVersion$18(Landroid/content/pm/PackageInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bnyG-X2ibKvVFTf1bZFTSZ4J1ug(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$wasNotificationDisplayed$4(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$cI2vADeOW_CCpgYnfUtXbzLDQz4(Lcom/android/server/adservices/AdServicesManagerService;II)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$hasAdServicesDeletionOccurred$16(II)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$cxkz06MC8i0ljNnhKgODuCw57sE(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$isAdultAccount$22(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$d7rtunX1Y5F7W7YI47Rv5WmgKgU(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$isPaDataReset$25(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$d_aCtBPDag8-LpBF-y6_JaIDczA(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getMeasurementDefaultConsent$7(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$eUcLIr_3wZ9aAReNwW0zfC2EjKQ(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$getFledgeDefaultConsent$6(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hP8idWEwWoBqM1oOaBlxKoQsk30(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$wasPasNotificationDisplayed$11(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oE7KH46OXllMqEa7h978WtR1xmU(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$isEntryPointEnabled$21(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$pSAgEqT3i2KErrxBQjHMALq3zWM(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$retrieveAllBlockedTopics$3(I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rDEfxNZ2omfIN3GnW72kZHUda0s(Lcom/android/server/adservices/AdServicesManagerService;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->lambda$wasGaUxNotificationDisplayed$10(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/adservices/AdServicesManagerService;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/adservices/UserInstanceManager;)V
    .registers 5

    .line 151
    invoke-direct {p0}, Landroid/app/adservices/IAdServicesManager$Stub;-><init>()V

    .line 78
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mRegisterReceiverLock:Ljava/lang/Object;

    .line 79
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mRollbackCheckLock:Ljava/lang/Object;

    .line 80
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSetPackageVersionLock:Ljava/lang/Object;

    .line 121
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesPackagesRolledBackFrom:Landroid/util/SparseArray;

    .line 125
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesPackagesRolledBackTo:Landroid/util/SparseArray;

    .line 130
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 133
    new-instance v0, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    iput-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mOnFlagsChangedListener:Landroid/provider/DeviceConfig$OnPropertiesChangedListener;

    .line 152
    iput-object p1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    .line 153
    iput-object p2, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 156
    const-string p2, "adservices"

    .line 158
    invoke-static {}, Lcom/android/adservices/jarjar/server/module/utils/BackgroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    .line 156
    invoke-static {p2, v1, v0}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 161
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->registerReceivers()V

    .line 162
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->setAdServicesApexVersion()V

    .line 163
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->setRollbackStatus()V

    .line 165
    const-string p0, "AdServicesManagerService constructed (context=%s)!"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method private executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;
    .registers 6

    .line 1507
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1509
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result p0

    .line 1511
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/adservices/AdServicesManagerService;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1512
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s called. User id: %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1515
    :try_start_29
    invoke-interface {p2, p0}, Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;->apply(I)Ljava/lang/Object;

    move-result-object p0
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2d} :catch_2e

    return-object p0

    :catch_2e
    move-exception p0

    .line 1517
    const-string p2, "%s failed."

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, p2, v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-object p1
.end method

.method private getUserIdFromBinderCallingUid()I
    .registers 1

    .line 288
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    return p0
.end method

.method private static isShellCmdEnabled()Z
    .registers 1

    .line 859
    invoke-static {}, Lcom/android/server/adservices/DebugFlags;->getInstance()Lcom/android/server/adservices/DebugFlags;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/adservices/service/CommonDebugFlags;->getAdServicesShellCommandEnabled()Z

    move-result v0

    return v0
.end method

.method private synthetic lambda$getAppsWithRevokedConsent$15(Ljava/util/List;I)Ljava/util/List;
    .registers 3

    .line 684
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 685
    invoke-virtual {p0, p2}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserAppConsentManagerInstance(I)Lcom/android/server/adservices/consent/AppConsentManager;

    move-result-object p0

    .line 686
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/AppConsentManager;->getAppsWithRevokedConsent(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getConsent$1(II)Landroid/app/adservices/consent/ConsentParcel;
    .registers 3

    .line 270
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 271
    invoke-virtual {p0, p2}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 272
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->getConsent(I)Landroid/app/adservices/consent/ConsentParcel;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getConsentNullable$2(II)Landroid/app/adservices/consent/ConsentParcel;
    .registers 3

    .line 281
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 282
    invoke-virtual {p0, p2}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 283
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->getConsentNullable(I)Landroid/app/adservices/consent/ConsentParcel;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDefaultAdIdState$8(I)Ljava/lang/Boolean;
    .registers 2

    .line 543
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 544
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 545
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->getDefaultAdIdState()Z

    move-result p0

    .line 543
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDefaultConsent$13(I)Ljava/lang/Boolean;
    .registers 2

    .line 626
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 627
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 628
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->getDefaultConsent()Z

    move-result p0

    .line 626
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getFledgeDefaultConsent$6(I)Ljava/lang/Boolean;
    .registers 2

    .line 525
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 526
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 527
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->getFledgeDefaultConsent()Z

    move-result p0

    .line 525
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getKnownAppsWithConsent$14(Ljava/util/List;I)Ljava/util/List;
    .registers 3

    .line 675
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 676
    invoke-virtual {p0, p2}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserAppConsentManagerInstance(I)Lcom/android/server/adservices/consent/AppConsentManager;

    move-result-object p0

    .line 677
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/AppConsentManager;->getKnownAppsWithConsent(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getMeasurementDefaultConsent$7(I)Ljava/lang/Boolean;
    .registers 2

    .line 534
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 535
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 536
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->getMeasurementDefaultConsent()Z

    move-result p0

    .line 534
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getModuleEnrollmentState$26(I)Ljava/lang/String;
    .registers 2

    .line 1479
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1480
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1481
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->getModuleEnrollmentState()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getPreviousStoredVersion$17(II)Ljava/lang/Integer;
    .registers 4

    .line 962
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 963
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getAdServicesApexVersion()I

    move-result p0

    .line 962
    invoke-virtual {v0, p2, p0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserRollbackHandlingManagerInstance(II)Lcom/android/server/adservices/rollback/RollbackHandlingManager;

    move-result-object p0

    .line 964
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->getPreviousStoredVersion(I)I

    move-result p0

    .line 962
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getTopicsDefaultConsent$5(I)Ljava/lang/Boolean;
    .registers 2

    .line 516
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 517
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 518
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->getTopicsDefaultConsent()Z

    move-result p0

    .line 516
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getUserManualInteractionWithConsent$9(I)Ljava/lang/Integer;
    .registers 2

    .line 552
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 553
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 554
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->getUserManualInteractionWithConsent()I

    move-result p0

    .line 552
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$hasAdServicesDeletionOccurred$16(II)Ljava/lang/Boolean;
    .registers 4

    .line 938
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 939
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getAdServicesApexVersion()I

    move-result p0

    .line 938
    invoke-virtual {v0, p2, p0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserRollbackHandlingManagerInstance(II)Lcom/android/server/adservices/rollback/RollbackHandlingManager;

    move-result-object p0

    .line 940
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->wasAdServicesDataDeleted(I)Z

    move-result p0

    .line 938
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isAdIdEnabled$19(I)Ljava/lang/Boolean;
    .registers 2

    .line 1231
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1232
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->isAdIdEnabled()Z

    move-result p0

    .line 1231
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isAdultAccount$22(I)Ljava/lang/Boolean;
    .registers 2

    .line 1306
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1307
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->isAdultAccount()Z

    move-result p0

    .line 1306
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isEntryPointEnabled$21(I)Ljava/lang/Boolean;
    .registers 2

    .line 1281
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1282
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->isEntryPointEnabled()Z

    move-result p0

    .line 1281
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isMeasurementDataReset$24(I)Ljava/lang/Boolean;
    .registers 2

    .line 1423
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1424
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1425
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->isMeasurementDataReset()Z

    move-result p0

    .line 1423
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isPaDataReset$25(I)Ljava/lang/Boolean;
    .registers 2

    .line 1451
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1452
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1453
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->isPaDataReset()Z

    move-result p0

    .line 1451
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isU18Account$20(I)Ljava/lang/Boolean;
    .registers 2

    .line 1256
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1257
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->isU18Account()Z

    move-result p0

    .line 1256
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$new$0(Landroid/provider/DeviceConfig$Properties;)V
    .registers 3

    .line 135
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 140
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getKeyset()Ljava/util/Set;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 137
    const-string p1, "onPropertiesChanged(%s): ignoring because service already shut down (should only happen on unit tests)"

    invoke-static {p1, p0}, Lcom/android/server/adservices/LogUtil;->w(Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 143
    :cond_16
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->registerReceivers()V

    .line 144
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->setAdServicesApexVersion()V

    .line 145
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->setRollbackStatus()V

    return-void
.end method

.method private synthetic lambda$retrieveAllBlockedTopics$3(I)Ljava/util/List;
    .registers 2

    .line 368
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 369
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserBlockedTopicsManagerInstance(I)Lcom/android/server/adservices/BlockedTopicsManager;

    move-result-object p0

    .line 370
    invoke-virtual {p0}, Lcom/android/server/adservices/BlockedTopicsManager;->retrieveAllBlockedTopics()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setAdServicesApexVersion$18(Landroid/content/pm/PackageInfo;)V
    .registers 4

    .line 1027
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const-string v1, "adservices"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-boolean v0, p1, Landroid/content/pm/PackageInfo;->isApex:Z

    if-eqz v0, :cond_19

    .line 1028
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesModuleName:Ljava/lang/String;

    .line 1029
    invoke-virtual {p1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    long-to-int p1, v0

    iput p1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesModuleVersion:I

    :cond_19
    return-void
.end method

.method private synthetic lambda$wasGaUxNotificationDisplayed$10(I)Ljava/lang/Boolean;
    .registers 2

    .line 561
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 562
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 563
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->wasGaUxNotificationDisplayed()Z

    move-result p0

    .line 561
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$wasNotificationDisplayed$4(I)Ljava/lang/Boolean;
    .registers 2

    .line 390
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 391
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 392
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->wasNotificationDisplayed()Z

    move-result p0

    .line 390
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$wasPasNotificationDisplayed$11(I)Ljava/lang/Boolean;
    .registers 2

    .line 588
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 589
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 590
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->wasPasNotificationDisplayed()Z

    move-result p0

    .line 588
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$wasPasNotificationOpened$12(I)Ljava/lang/Boolean;
    .registers 2

    .line 615
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 616
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 617
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->wasPasNotificationOpened()Z

    move-result p0

    .line 615
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$wasU18NotificationDisplayed$23(I)Ljava/lang/Boolean;
    .registers 2

    .line 1331
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1332
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->wasU18NotificationDisplayed()Z

    move-result p0

    .line 1331
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private registerPackagedChangedBroadcastReceiversLocked()V
    .registers 5

    .line 1147
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSystemServicePackageChangedReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_a

    .line 1149
    const-string p0, "SystemServicePackageChangedReceiver is already registered."

    invoke-static {p0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    return-void

    .line 1153
    :cond_a
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1154
    const-string v1, "android.intent.action.PACKAGE_FULLY_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1155
    const-string v1, "android.intent.action.PACKAGE_DATA_CLEARED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1156
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1157
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 1159
    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$2;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$2;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    iput-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSystemServicePackageChangedReceiver:Landroid/content/BroadcastReceiver;

    .line 1167
    iget-object v2, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1, v0, v3, p0}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 1172
    const-string p0, "Package changed broadcast receivers registered."

    invoke-static {p0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    return-void
.end method

.method private registerUserActionBroadcastReceiverLocked()V
    .registers 5

    .line 1101
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSystemServiceUserActionReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_a

    .line 1103
    const-string p0, "SystemServiceUserActionReceiver is already registered."

    invoke-static {p0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    return-void

    .line 1106
    :cond_a
    new-instance v0, Lcom/android/server/adservices/AdServicesManagerService$1;

    invoke-direct {v0, p0}, Lcom/android/server/adservices/AdServicesManagerService$1;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    iput-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSystemServiceUserActionReceiver:Landroid/content/BroadcastReceiver;

    .line 1113
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.USER_REMOVED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, v3, p0}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 1118
    const-string p0, "SystemServiceUserActionReceiver registered."

    invoke-static {p0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    return-void
.end method

.method private resetRollbackArraysRCLocked()V
    .registers 2

    .line 1081
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesPackagesRolledBackFrom:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 1082
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesPackagesRolledBackTo:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method


# virtual methods
.method public clearAllAppConsentData()V
    .registers 4

    .line 735
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 737
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 738
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "clearAllAppConsentData() for user identifier %d."

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 741
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 742
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserAppConsentManagerInstance(I)Lcom/android/server/adservices/consent/AppConsentManager;

    move-result-object p0

    .line 743
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/AppConsentManager;->clearAllAppConsentData()V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 745
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Failed to clearAllAppConsentData() for user identifier %d"

    invoke-static {p0, v1, v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public clearAllBlockedTopics()V
    .registers 4

    .line 377
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 379
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 380
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "clearAllBlockedTopics() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 381
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 382
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserBlockedTopicsManagerInstance(I)Lcom/android/server/adservices/BlockedTopicsManager;

    move-result-object p0

    .line 383
    invoke-virtual {p0}, Lcom/android/server/adservices/BlockedTopicsManager;->clearAllBlockedTopics()V

    return-void
.end method

.method public clearConsentForUninstalledApp(Ljava/lang/String;I)V
    .registers 6

    .line 808
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 810
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 814
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, p1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 811
    const-string v2, "clearConsentForUninstalledApp() for user identifier %d, package name %s, and package uid %d."

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 816
    :try_start_18
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 817
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserAppConsentManagerInstance(I)Lcom/android/server/adservices/consent/AppConsentManager;

    move-result-object p0

    .line 818
    invoke-virtual {p0, p1, p2}, Lcom/android/server/adservices/consent/AppConsentManager;->clearConsentForUninstalledApp(Ljava/lang/String;I)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_21} :catch_22

    return-void

    :catch_22
    move-exception p0

    .line 824
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 826
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v0, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 820
    const-string p2, "Failed to clearConsentForUninstalledApp() for user identifier %d, package name %s, and package uid %d."

    invoke-static {p0, p2, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public clearKnownAppsWithConsent()V
    .registers 4

    .line 719
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 721
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 722
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "clearKnownAppsWithConsent() for user identifier %d."

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 724
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 725
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserAppConsentManagerInstance(I)Lcom/android/server/adservices/consent/AppConsentManager;

    move-result-object p0

    .line 726
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/AppConsentManager;->clearKnownAppsWithConsent()V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 728
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Failed to clearKnownAppsWithConsent() for user identifier %d"

    invoke-static {p0, v1, v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 833
    iget-object p1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.DUMP"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 834
    iget-object p1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSetPackageVersionLock:Ljava/lang/Object;

    monitor-enter p1

    .line 835
    :try_start_b
    const-string v0, "mAdServicesModuleName: %s\n"

    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesModuleName:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 836
    const-string v0, "mAdServicesModuleVersion: %d\n"

    iget v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesModuleVersion:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 837
    monitor-exit p1
    :try_end_26
    .catchall {:try_start_b .. :try_end_26} :catchall_81

    .line 838
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mRegisterReceiverLock:Ljava/lang/Object;

    monitor-enter v0

    .line 839
    :try_start_29
    const-string p1, "mHandlerThread: %s\n"

    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandlerThread:Landroid/os/HandlerThread;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, p1, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 840
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_29 .. :try_end_35} :catchall_7e

    .line 841
    iget-object p1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mRollbackCheckLock:Ljava/lang/Object;

    monitor-enter p1

    .line 842
    :try_start_38
    const-string v0, "mAdServicesPackagesRolledBackFrom: %s\n"

    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesPackagesRolledBackFrom:Landroid/util/SparseArray;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 843
    const-string v0, "mAdServicesPackagesRolledBackTo: %s\n"

    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesPackagesRolledBackTo:Landroid/util/SparseArray;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 844
    monitor-exit p1
    :try_end_4f
    .catchall {:try_start_38 .. :try_end_4f} :catchall_7b

    .line 845
    const-string p1, "ShellCmd enabled: %b\n"

    invoke-static {}, Lcom/android/server/adservices/AdServicesManagerService;->isShellCmdEnabled()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 847
    const-string p1, "SystemContextSingleton: "

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 849
    :try_start_65
    invoke-static {}, Lcom/android/adservices/shared/system/SystemContextSingleton;->get()Landroid/content/Context;

    move-result-object p1

    .line 850
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V
    :try_end_6c
    .catch Ljava/lang/RuntimeException; {:try_start_65 .. :try_end_6c} :catch_6d

    goto :goto_75

    :catch_6d
    move-exception p1

    .line 852
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 855
    :goto_75
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    invoke-virtual {p0, p2, p3}, Lcom/android/server/adservices/UserInstanceManager;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void

    :catchall_7b
    move-exception p0

    .line 844
    :try_start_7c
    monitor-exit p1
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_7b

    throw p0

    :catchall_7e
    move-exception p0

    .line 840
    :try_start_7f
    monitor-exit v0
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_7e

    throw p0

    :catchall_81
    move-exception p0

    .line 837
    :try_start_82
    monitor-exit p1
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_81

    throw p0
.end method

.method enforceAdServicesManagerPermission()V
    .registers 3

    .line 1222
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.ACCESS_ADSERVICES_MANAGER"

    const-string v1, "Unauthorized caller. Permission to call AdServicesManager API is not granted in System Server."

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method getAdServicesApexVersion()I
    .registers 1

    .line 1037
    iget p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesModuleVersion:I

    return p0
.end method

.method getAdServicesPackagesRolledBackFrom()Landroid/util/SparseArray;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Landroid/content/pm/VersionedPackage;",
            ">;"
        }
    .end annotation

    .line 1087
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesPackagesRolledBackFrom:Landroid/util/SparseArray;

    return-object p0
.end method

.method getAdServicesPackagesRolledBackTo()Landroid/util/SparseArray;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Landroid/content/pm/VersionedPackage;",
            ">;"
        }
    .end annotation

    .line 1092
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesPackagesRolledBackTo:Landroid/util/SparseArray;

    return-object p0
.end method

.method public getAppsWithRevokedConsent(Ljava/util/List;)Ljava/util/List;
    .registers 4

    .line 683
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/adservices/AdServicesManagerService;Ljava/util/List;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getConsent(I)Landroid/app/adservices/consent/ConsentParcel;
    .registers 4

    .line 268
    invoke-static {p1}, Landroid/app/adservices/consent/ConsentParcel;->createRevokedConsent(I)Landroid/app/adservices/consent/ConsentParcel;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/adservices/AdServicesManagerService;I)V

    .line 267
    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/adservices/consent/ConsentParcel;

    return-object p0
.end method

.method public getConsentNullable(I)Landroid/app/adservices/consent/ConsentParcel;
    .registers 3

    .line 278
    new-instance v0, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/adservices/AdServicesManagerService;I)V

    const/4 p1, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/adservices/consent/ConsentParcel;

    return-object p0
.end method

.method public getCurrentPrivacySandboxFeature()Ljava/lang/String;
    .registers 7

    .line 634
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 636
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 637
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getCurrentPrivacySandboxFeature() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 639
    :try_start_14
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->values()[Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v2, :cond_40

    aget-object v4, v1, v3

    .line 640
    iget-object v5, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 641
    invoke-virtual {v5, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object v5

    .line 642
    invoke-virtual {v5, v4}, Lcom/android/server/adservices/consent/ConsentManager;->isPrivacySandboxFeatureEnabled(Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;)Z

    move-result v5

    if-eqz v5, :cond_2f

    .line 643
    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_2e} :catch_32

    return-object p0

    :cond_2f
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :catch_32
    move-exception p0

    .line 647
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Fail to get the privacy sandbox feature state: %s"

    invoke-static {p0, v1, v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 649
    :cond_40
    sget-object p0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_UNSUPPORTED:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultAdIdState()Z
    .registers 3

    .line 542
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getDefaultConsent()Z
    .registers 3

    .line 624
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    .line 623
    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getEnrollmentChannel()Ljava/lang/String;
    .registers 4

    .line 1386
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1388
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1389
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getUx() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1391
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1392
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1393
    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->getEnrollmentChannel()Ljava/lang/String;

    move-result-object p0
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1e} :catch_1f

    return-object p0

    :catch_1f
    move-exception p0

    .line 1395
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Fail to get current enrollment channel: %s"

    invoke-static {p0, v1, v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1397
    sget-object p0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->UNSUPPORTED_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getFledgeDefaultConsent()Z
    .registers 3

    .line 524
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getKnownAppsWithConsent(Ljava/util/List;)Ljava/util/List;
    .registers 4

    .line 673
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/adservices/AdServicesManagerService;Ljava/util/List;)V

    .line 672
    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getMeasurementDefaultConsent()Z
    .registers 3

    .line 533
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getModuleEnrollmentState()Ljava/lang/String;
    .registers 3

    .line 1476
    new-instance v0, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    const-string v1, ""

    invoke-direct {p0, v1, v0}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method getPreviousStoredVersion(I)I
    .registers 4

    const/4 v0, 0x0

    .line 961
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p1}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/adservices/AdServicesManagerService;I)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getTopicsDefaultConsent()Z
    .registers 3

    .line 515
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getUserManualInteractionWithConsent()I
    .registers 3

    const/4 v0, 0x0

    .line 551
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getUx()Ljava/lang/String;
    .registers 4

    .line 1355
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1357
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1358
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getUx() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1360
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/adservices/consent/ConsentManager;->getUx()Ljava/lang/String;

    move-result-object p0
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1e} :catch_1f

    return-object p0

    :catch_1f
    move-exception p0

    .line 1362
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Fail to get current UX: %s"

    invoke-static {p0, v1, v0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1364
    sget-object p0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->UNSUPPORTED_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 13

    .line 869
    invoke-static {}, Lcom/android/server/adservices/AdServicesManagerService;->isShellCmdEnabled()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 872
    invoke-static {p4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "adservices_shell_command_enabled"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 870
    const-string v1, "handleShellCommand(%s): disabled by flag %s"

    invoke-static {v1, v0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 873
    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/adservices/IAdServicesManager$Stub;->handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0

    .line 876
    :cond_1a
    invoke-static {p4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Executing shell cmd: %s"

    invoke-static {v1, v0}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 877
    new-instance v2, Lcom/android/server/adservices/AdServicesShellCommand;

    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    invoke-direct {v2, v0}, Lcom/android/server/adservices/AdServicesShellCommand;-><init>(Landroid/content/Context;)V

    .line 880
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    .line 881
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    .line 882
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v6

    move-object v3, p0

    move-object v7, p4

    .line 878
    invoke-virtual/range {v2 .. v7}, Lcom/android/adservices/jarjar/server/module/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method hasAdServicesDeletionOccurred(I)Z
    .registers 4

    .line 937
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p1}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/adservices/AdServicesManagerService;I)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isAdIdEnabled()Z
    .registers 3

    .line 1230
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isAdultAccount()Z
    .registers 3

    .line 1305
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isConsentRevokedForApp(Ljava/lang/String;I)Z
    .registers 6

    .line 753
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 755
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 759
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, p1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 756
    const-string v2, "isConsentRevokedForApp() for user identifier %d, package name %s, and package uid %d."

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 761
    :try_start_18
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 762
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserAppConsentManagerInstance(I)Lcom/android/server/adservices/consent/AppConsentManager;

    move-result-object p0

    .line 763
    invoke-virtual {p0, p1, p2}, Lcom/android/server/adservices/consent/AppConsentManager;->isConsentRevokedForApp(Ljava/lang/String;I)Z

    move-result p0
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_22} :catch_23

    return p0

    :catch_23
    move-exception p0

    .line 769
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 771
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v0, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 765
    const-string p2, "Failed to call isConsentRevokedForApp() for user identifier %d, package name %s, and package uid %d."

    invoke-static {p0, p2, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 p0, 0x1

    return p0
.end method

.method public isEntryPointEnabled()Z
    .registers 3

    .line 1280
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isMeasurementDataReset()Z
    .registers 3

    .line 1421
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    .line 1420
    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isPaDataReset()Z
    .registers 3

    .line 1449
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    .line 1448
    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isU18Account()Z
    .registers 3

    .line 1255
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public needsToHandleRollbackReconciliation(I)Z
    .registers 12

    .line 908
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getAdServicesPackagesRolledBackFrom()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 913
    :cond_c
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->hasAdServicesDeletionOccurred(I)Z

    move-result v0

    if-nez v0, :cond_13

    return v1

    .line 919
    :cond_13
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->getPreviousStoredVersion(I)I

    move-result v0

    .line 920
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getAdServicesPackagesRolledBackFrom()Landroid/util/SparseArray;

    move-result-object v2

    .line 921
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getAdServicesPackagesRolledBackTo()Landroid/util/SparseArray;

    move-result-object v3

    move v4, v1

    .line 922
    :goto_20
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_54

    .line 923
    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    .line 924
    invoke-virtual {v2, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/VersionedPackage;

    invoke-virtual {v6}, Landroid/content/pm/VersionedPackage;->getLongVersionCode()J

    move-result-wide v6

    int-to-long v8, v0

    cmp-long v6, v6, v8

    if-nez v6, :cond_51

    .line 925
    invoke-virtual {v3, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/VersionedPackage;

    invoke-virtual {v5}, Landroid/content/pm/VersionedPackage;->getLongVersionCode()J

    move-result-wide v5

    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getAdServicesApexVersion()I

    move-result v7

    int-to-long v7, v7

    cmp-long v5, v5, v7

    if-nez v5, :cond_51

    .line 926
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->resetAdServicesDeletionOccurred(I)V

    const/4 p0, 0x1

    return p0

    :cond_51
    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    :cond_54
    return v1
.end method

.method public onPackageChange(Landroid/content/Intent;Landroid/os/UserHandle;)V
    .registers 10

    .line 1178
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1179
    const-string v1, "com.android.adservices.PACKAGE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1180
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1182
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1183
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    .line 1184
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-wide/16 v3, 0x2

    .line 1187
    invoke-static {v3, v4}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v3

    .line 1185
    invoke-virtual {v1, v2, v3, p2}, Landroid/content/pm/PackageManager;->queryBroadcastReceiversAsUser(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_c3

    .line 1189
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_c3

    .line 1190
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_32
    :goto_32
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 1191
    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1193
    const-string v2, "android.intent.extra.UID"

    const/4 v3, -0x1

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 1194
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Package changed with UID %d"

    invoke-static {v6, v5}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1195
    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1196
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x0

    sparse-switch v4, :sswitch_data_c4

    goto :goto_8e

    :sswitch_6e
    const-string v4, "android.intent.action.PACKAGE_FULLY_REMOVED"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_77

    goto :goto_8e

    :cond_77
    const/4 v3, 0x2

    goto :goto_8e

    :sswitch_79
    const-string v4, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_82

    goto :goto_8e

    :cond_82
    const/4 v3, 0x1

    goto :goto_8e

    :sswitch_84
    const-string v4, "android.intent.action.PACKAGE_DATA_CLEARED"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8d

    goto :goto_8e

    :cond_8d
    move v3, v5

    :goto_8e
    const-string v2, "action"

    packed-switch v3, :pswitch_data_d2

    goto :goto_32

    .line 1203
    :pswitch_94
    const-string v3, "package_fully_removed"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1204
    iget-object v2, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v0, p2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    goto :goto_32

    .line 1207
    :pswitch_9f
    const-string v3, "package_added"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1210
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "android.intent.extra.REPLACING"

    invoke-virtual {v2, v3, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_32

    .line 1211
    iget-object v2, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v0, p2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    goto/16 :goto_32

    .line 1198
    :pswitch_b7
    const-string v3, "package_data_cleared"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1199
    iget-object v2, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v0, p2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    goto/16 :goto_32

    :cond_c3
    return-void

    :sswitch_data_c4
    .sparse-switch
        0xff13fb5 -> :sswitch_84
        0x5c1076e2 -> :sswitch_79
        0x5e33a4ad -> :sswitch_6e
    .end sparse-switch

    :pswitch_data_d2
    .packed-switch 0x0
        :pswitch_b7
        :pswitch_9f
        :pswitch_94
    .end packed-switch
.end method

.method onUserRemoved(Landroid/content/Intent;)V
    .registers 4

    .line 1124
    const-string v0, "android.intent.action.USER_REMOVED"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 1125
    const-class v0, Landroid/os/UserHandle;

    const-string v1, "android.intent.extra.USER"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    if-nez v0, :cond_22

    .line 1127
    const-string p0, "Extra %s is missing in the intent: %s"

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 1130
    :cond_22
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    .line 1131
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Deleting user instance with user id: %d"

    invoke-static {v1, v0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1133
    :try_start_33
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->deleteUserInstance(I)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_38} :catch_39

    return-void

    :catch_39
    move-exception p0

    .line 1136
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 1135
    const-string v0, "Failed to delete the consent manager directory for user id %d"

    invoke-static {p0, v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_47
    return-void
.end method

.method public recordAdServicesDeletionOccurred(I)V
    .registers 6

    .line 889
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 891
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 893
    :try_start_7
    const-string v1, "recordAdServicesDeletionOccurred() for user identifier %d, api type %d"

    .line 895
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 893
    invoke-static {v1, v2}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 896
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 898
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getAdServicesApexVersion()I

    move-result p0

    .line 897
    invoke-virtual {v1, v0, p0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserRollbackHandlingManagerInstance(II)Lcom/android/server/adservices/rollback/RollbackHandlingManager;

    move-result-object p0

    .line 899
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->recordAdServicesDataDeletion(I)V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_25} :catch_26

    return-void

    :catch_26
    move-exception p0

    .line 901
    const-string p1, "Failed to persist the deletion status."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public recordBlockedTopic(Ljava/util/List;)V
    .registers 5

    .line 333
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 335
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 336
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recordBlockedTopic() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 337
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 338
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserBlockedTopicsManagerInstance(I)Lcom/android/server/adservices/BlockedTopicsManager;

    move-result-object p0

    .line 339
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/BlockedTopicsManager;->recordBlockedTopic(Ljava/util/List;)V

    return-void
.end method

.method public recordDefaultAdIdState(Z)V
    .registers 5

    .line 478
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 480
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 481
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recordDefaultAdIdState() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 483
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 484
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 485
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->recordDefaultAdIdState(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 487
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Fail to record default AdId state: %s"

    invoke-static {p0, v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public recordDefaultConsent(Z)V
    .registers 5

    .line 414
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 416
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 417
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recordDefaultConsent() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 419
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 420
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 421
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->recordDefaultConsent(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 423
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Fail to record default consent: %s"

    invoke-static {p0, v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public recordFledgeDefaultConsent(Z)V
    .registers 5

    .line 446
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 448
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 449
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recordFledgeDefaultConsent() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 451
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 452
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 453
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->recordFledgeDefaultConsent(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 455
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Fail to record fledge default consent: %s"

    invoke-static {p0, v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public recordGaUxNotificationDisplayed(Z)V
    .registers 5

    .line 398
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 400
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 401
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recordGaUxNotificationDisplayed() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 403
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 404
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 405
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->recordGaUxNotificationDisplayed(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 407
    const-string p1, "Fail to Record GA UX Notification Displayed."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public recordMeasurementDefaultConsent(Z)V
    .registers 5

    .line 462
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 464
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 465
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recordMeasurementDefaultConsent() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 467
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 468
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 469
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->recordMeasurementDefaultConsent(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 471
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Fail to record measurement default consent: %s"

    invoke-static {p0, v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public recordNotificationDisplayed(Z)V
    .registers 5

    .line 312
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 314
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 315
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recordNotificationDisplayed() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 317
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 318
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 319
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->recordNotificationDisplayed(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 321
    const-string p1, "Failed to Record Notification Displayed."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public recordPasNotificationDisplayed(Z)V
    .registers 5

    .line 569
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 571
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 572
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recordPasNotificationDisplayed() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 574
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 575
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 576
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->recordPasNotificationDisplayed(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 578
    const-string p1, "Fail to Record PAS Notification Displayed."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public recordPasNotificationOpened(Z)V
    .registers 5

    .line 596
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 598
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 599
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recordPasNotificationOpened() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 601
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 602
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 603
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->recordPasNotificationOpened(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 605
    const-string p1, "Fail to Record PAS Notification Opened."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public recordTopicsDefaultConsent(Z)V
    .registers 5

    .line 430
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 432
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 433
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recordTopicsDefaultConsent() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 435
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 436
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 437
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->recordTopicsDefaultConsent(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 439
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Fail to record topics default consent: %s"

    invoke-static {p0, v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public recordUserManualInteractionWithConsent(I)V
    .registers 5

    .line 494
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 496
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 499
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 497
    const-string v2, "recordUserManualInteractionWithConsent() for User Identifier %d, interaction %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 501
    :try_start_18
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 502
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 503
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->recordUserManualInteractionWithConsent(I)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_21} :catch_22

    return-void

    :catch_22
    move-exception p0

    .line 508
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 505
    const-string v0, "Fail to record default manual interaction with consent: %s"

    invoke-static {p0, v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method registerReceivers()V
    .registers 5

    .line 971
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mRegisterReceiverLock:Ljava/lang/Object;

    monitor-enter v0

    .line 972
    :try_start_3
    invoke-static {}, Lcom/android/server/adservices/FlagsFactory;->getFlags()Lcom/android/server/adservices/Flags;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/adservices/Flags;->getAdServicesSystemServiceEnabled()Z

    move-result v1

    if-nez v1, :cond_47

    .line 973
    const-string v1, "AdServicesSystemServiceEnabled is FALSE."

    invoke-static {v1}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    .line 975
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSystemServicePackageChangedReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x0

    if-eqz v1, :cond_28

    .line 976
    const-string v1, "Unregistering the existing SystemServicePackageChangeReceiver"

    invoke-static {v1}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    .line 977
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSystemServicePackageChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 978
    iput-object v2, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSystemServicePackageChangedReceiver:Landroid/content/BroadcastReceiver;

    goto :goto_28

    :catchall_26
    move-exception p0

    goto :goto_6c

    .line 982
    :cond_28
    :goto_28
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSystemServiceUserActionReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_3a

    .line 983
    const-string v1, "Unregistering the existing SystemServiceUserActionReceiver"

    invoke-static {v1}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    .line 984
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSystemServiceUserActionReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 985
    iput-object v2, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSystemServiceUserActionReceiver:Landroid/content/BroadcastReceiver;

    .line 988
    :cond_3a
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandler:Landroid/os/Handler;

    if-eqz v1, :cond_45

    .line 989
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 990
    iput-object v2, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandler:Landroid/os/Handler;

    .line 992
    :cond_45
    monitor-exit v0

    return-void

    .line 996
    :cond_47
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandler:Landroid/os/Handler;

    if-nez v1, :cond_64

    .line 997
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "AdServicesManagerServiceHandler"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandlerThread:Landroid/os/HandlerThread;

    .line 998
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 999
    new-instance v1, Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mHandler:Landroid/os/Handler;

    .line 1001
    :cond_64
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->registerPackagedChangedBroadcastReceiversLocked()V

    .line 1002
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->registerUserActionBroadcastReceiverLocked()V

    .line 1003
    monitor-exit v0

    return-void

    :goto_6c
    monitor-exit v0
    :try_end_6d
    .catchall {:try_start_3 .. :try_end_6d} :catchall_26

    throw p0
.end method

.method public removeBlockedTopic(Landroid/app/adservices/topics/TopicParcel;)V
    .registers 5

    .line 350
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 352
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 353
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "removeBlockedTopic() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 354
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 355
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserBlockedTopicsManagerInstance(I)Lcom/android/server/adservices/BlockedTopicsManager;

    move-result-object p0

    .line 356
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/BlockedTopicsManager;->removeBlockedTopic(Landroid/app/adservices/topics/TopicParcel;)V

    return-void
.end method

.method resetAdServicesDeletionOccurred(I)V
    .registers 5

    .line 945
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 947
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 949
    :try_start_7
    const-string v1, "resetMeasurementDeletionOccurred() for user identifier %d"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 950
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 952
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getAdServicesApexVersion()I

    move-result p0

    .line 951
    invoke-virtual {v1, v0, p0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserRollbackHandlingManagerInstance(II)Lcom/android/server/adservices/rollback/RollbackHandlingManager;

    move-result-object p0

    .line 953
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->resetAdServicesDataDeletion(I)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_21} :catch_22

    return-void

    :catch_22
    move-exception p0

    .line 955
    const-string p1, "Failed to remove the fmeasurement deletion status."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public retrieveAllBlockedTopics()Ljava/util/List;
    .registers 3

    .line 367
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public setAdIdEnabled(Z)V
    .registers 5

    .line 1238
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1240
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1241
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setAdIdEnabled() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1244
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1245
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1246
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setAdIdEnabled(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 1248
    const-string p1, "Failed to call setAdIdEnabled()."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method setAdServicesApexVersion()V
    .registers 5

    .line 1013
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mSetPackageVersionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1014
    :try_start_3
    invoke-static {}, Lcom/android/server/adservices/FlagsFactory;->getFlags()Lcom/android/server/adservices/Flags;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/adservices/Flags;->getAdServicesSystemServiceEnabled()Z

    move-result v1

    if-nez v1, :cond_16

    .line 1015
    const-string p0, "AdServicesSystemServiceEnabled is FALSE."

    invoke-static {p0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    .line 1016
    monitor-exit v0

    return-void

    :catchall_14
    move-exception p0

    goto :goto_31

    .line 1019
    :cond_16
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-wide/32 v2, 0x40000000

    .line 1023
    invoke-static {v2, v3}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v2

    .line 1022
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledPackages(Landroid/content/pm/PackageManager$PackageInfoFlags;)Ljava/util/List;

    move-result-object v1

    .line 1025
    new-instance v2, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-interface {v1, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1032
    monitor-exit v0

    return-void

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_14

    throw p0
.end method

.method public setAdultAccount(Z)V
    .registers 5

    .line 1313
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1315
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1316
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setAdultAccount() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1319
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1320
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1321
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setAdultAccount(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 1323
    const-string p1, "Failed to call setAdultAccount()."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public setConsent(Landroid/app/adservices/consent/ConsentParcel;)V
    .registers 5

    .line 294
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 296
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 299
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setConsent() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 301
    :try_start_17
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 302
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 303
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setConsent(Landroid/app/adservices/consent/ConsentParcel;)V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception p0

    .line 305
    const-string p1, "Failed to persist the consent."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public setConsentForApp(Ljava/lang/String;IZ)V
    .registers 8

    .line 692
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 694
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 699
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v1, p1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 696
    const-string v2, "setConsentForApp() for User Identifier %d, package name %s, and package uid %d to %s."

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 701
    :try_start_1c
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 702
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserAppConsentManagerInstance(I)Lcom/android/server/adservices/consent/AppConsentManager;

    move-result-object p0

    .line 703
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/adservices/consent/AppConsentManager;->setConsentForApp(Ljava/lang/String;IZ)V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_25} :catch_26

    return-void

    :catch_26
    move-exception p0

    .line 709
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 711
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 712
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    filled-new-array {v0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    .line 705
    const-string p2, "Failed to setConsentForApp() for User Identifier %d, package name %s, and package uid %d to %s."

    invoke-static {p0, p2, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public setConsentForAppIfNew(Ljava/lang/String;IZ)Z
    .registers 8

    .line 781
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 783
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 787
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v1, p1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 784
    const-string v2, "setConsentForAppIfNew() for user identifier %d, package name %s, and package uid %d to %s."

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 789
    :try_start_1c
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 790
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserAppConsentManagerInstance(I)Lcom/android/server/adservices/consent/AppConsentManager;

    move-result-object p0

    .line 791
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/adservices/consent/AppConsentManager;->setConsentForAppIfNew(Ljava/lang/String;IZ)Z

    move-result p0
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_26} :catch_27

    return p0

    :catch_27
    move-exception p0

    .line 797
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 799
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 800
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    filled-new-array {v0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    .line 793
    const-string p2, "Failed to setConsentForAppIfNew() for user identifier %d, package name %s, and package uid %d to %s."

    invoke-static {p0, p2, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 p0, 0x1

    return p0
.end method

.method public setCurrentPrivacySandboxFeature(Ljava/lang/String;)V
    .registers 5

    .line 656
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 658
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 659
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setCurrentPrivacySandboxFeature() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 661
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 662
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 663
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setCurrentPrivacySandboxFeature(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 665
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Fail to set current privacy sandbox feature: %s"

    invoke-static {p0, v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public setEnrollmentChannel(Ljava/lang/String;)V
    .registers 5

    .line 1404
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1406
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1407
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setUx() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1409
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1410
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1411
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setEnrollmentChannel(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 1413
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Fail to set current enrollment channel: %s"

    invoke-static {p0, v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public setEntryPointEnabled(Z)V
    .registers 5

    .line 1288
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1290
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1291
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setEntryPointEnabled() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1294
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1295
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1296
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setEntryPointEnabled(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 1298
    const-string p1, "Failed to call setEntryPointEnabled()."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public setMeasurementDataReset(Z)V
    .registers 5

    .line 1431
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1433
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1434
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "isMeasurementDataReset() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1437
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1438
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1439
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setMeasurementDataReset(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 1441
    const-string p1, "Failed to call isMeasurementDataReset()."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public setModuleEnrollmentState(Ljava/lang/String;)V
    .registers 5

    .line 1487
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1489
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1490
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setModuleEnrollmentState() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1493
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1494
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1495
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setModuleEnrollmentState(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 1497
    const-string p1, "Failed to call setModuleEnrollmentState()."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public setPaDataReset(Z)V
    .registers 5

    .line 1459
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1461
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1462
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "isPaDataReset() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1465
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1466
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1467
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setPaDataReset(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 1469
    const-string p1, "Failed to call isPaDataReset()."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method setRollbackStatus()V
    .registers 10

    .line 1043
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mRollbackCheckLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1044
    :try_start_3
    invoke-static {}, Lcom/android/server/adservices/FlagsFactory;->getFlags()Lcom/android/server/adservices/Flags;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/adservices/Flags;->getAdServicesSystemServiceEnabled()Z

    move-result v1

    if-nez v1, :cond_1a

    .line 1045
    const-string v1, "AdServicesSystemServiceEnabled is FALSE."

    invoke-static {v1}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    .line 1046
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->resetRollbackArraysRCLocked()V

    .line 1047
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    goto/16 :goto_a2

    .line 1050
    :cond_1a
    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService;->mContext:Landroid/content/Context;

    const-class v2, Landroid/content/rollback/RollbackManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/rollback/RollbackManager;

    if-nez v1, :cond_30

    .line 1052
    const-string v1, "Failed to get the RollbackManager service."

    invoke-static {v1}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    .line 1053
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->resetRollbackArraysRCLocked()V

    .line 1054
    monitor-exit v0

    return-void

    .line 1057
    :cond_30
    invoke-virtual {v1}, Landroid/content/rollback/RollbackManager;->getRecentlyCommittedRollbacks()Ljava/util/List;

    move-result-object v1

    .line 1059
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_38
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/rollback/RollbackInfo;

    .line 1060
    invoke-virtual {v2}, Landroid/content/rollback/RollbackInfo;->getPackages()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4c
    :goto_4c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_38

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/rollback/PackageRollbackInfo;

    .line 1061
    invoke-virtual {v4}, Landroid/content/rollback/PackageRollbackInfo;->getPackageName()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesModuleName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4c

    .line 1062
    iget-object v5, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesPackagesRolledBackFrom:Landroid/util/SparseArray;

    .line 1063
    invoke-virtual {v2}, Landroid/content/rollback/RollbackInfo;->getRollbackId()I

    move-result v6

    .line 1064
    invoke-virtual {v4}, Landroid/content/rollback/PackageRollbackInfo;->getVersionRolledBackFrom()Landroid/content/pm/VersionedPackage;

    move-result-object v7

    .line 1062
    invoke-virtual {v5, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1065
    iget-object v5, p0, Lcom/android/server/adservices/AdServicesManagerService;->mAdServicesPackagesRolledBackTo:Landroid/util/SparseArray;

    .line 1066
    invoke-virtual {v2}, Landroid/content/rollback/RollbackInfo;->getRollbackId()I

    move-result v6

    .line 1067
    invoke-virtual {v4}, Landroid/content/rollback/PackageRollbackInfo;->getVersionRolledBackTo()Landroid/content/pm/VersionedPackage;

    move-result-object v7

    .line 1065
    invoke-virtual {v5, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1068
    const-string v5, "Rollback of AdServices module occurred, from version %d to version %d"

    .line 1071
    invoke-virtual {v4}, Landroid/content/rollback/PackageRollbackInfo;->getVersionRolledBackFrom()Landroid/content/pm/VersionedPackage;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/pm/VersionedPackage;->getLongVersionCode()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 1072
    invoke-virtual {v4}, Landroid/content/rollback/PackageRollbackInfo;->getVersionRolledBackTo()Landroid/content/pm/VersionedPackage;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/VersionedPackage;->getLongVersionCode()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v6, v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 1068
    invoke-static {v5, v4}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_4c

    .line 1076
    :cond_a0
    monitor-exit v0

    return-void

    :goto_a2
    monitor-exit v0
    :try_end_a3
    .catchall {:try_start_3 .. :try_end_a3} :catchall_17

    throw p0
.end method

.method public setU18Account(Z)V
    .registers 5

    .line 1263
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1265
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1266
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setU18Account() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1269
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1270
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1271
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setU18Account(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 1273
    const-string p1, "Failed to call setU18Account()."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public setU18NotificationDisplayed(Z)V
    .registers 5

    .line 1338
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1340
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1341
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setU18NotificationDisplayed() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1344
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    .line 1345
    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    .line 1346
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setU18NotificationDisplayed(Z)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 1348
    const-string p1, "Failed to call setU18NotificationDisplayed()."

    invoke-static {p0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;)I

    return-void
.end method

.method public setUx(Ljava/lang/String;)V
    .registers 5

    .line 1371
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService;->enforceAdServicesManagerPermission()V

    .line 1373
    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesManagerService;->getUserIdFromBinderCallingUid()I

    move-result v0

    .line 1374
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setUx() for User Identifier %d"

    invoke-static {v2, v1}, Lcom/android/server/adservices/LogUtil;->v(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 1376
    :try_start_14
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mUserInstanceManager:Lcom/android/server/adservices/UserInstanceManager;

    invoke-virtual {p0, v0}, Lcom/android/server/adservices/UserInstanceManager;->getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->setUx(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 1378
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Fail to set current UX: %s"

    invoke-static {p0, v0, p1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method tearDownForTesting()V
    .registers 3

    .line 174
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 175
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mOnFlagsChangedListener:Landroid/provider/DeviceConfig$OnPropertiesChangedListener;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "shutdown(): calling DeviceConfig.removeOnPropertiesChangedListener(%s)"

    invoke-static {v1, v0}, Lcom/android/server/adservices/LogUtil;->i(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 179
    :try_start_11
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mOnFlagsChangedListener:Landroid/provider/DeviceConfig$OnPropertiesChangedListener;

    invoke-static {v0}, Landroid/provider/DeviceConfig;->removeOnPropertiesChangedListener(Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception v0

    .line 181
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService;->mOnFlagsChangedListener:Landroid/provider/DeviceConfig$OnPropertiesChangedListener;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Call to DeviceConfig.removeOnPropertiesChangedListener(%s) failed"

    invoke-static {v0, v1, p0}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method

.method public wasGaUxNotificationDisplayed()Z
    .registers 3

    .line 560
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public wasNotificationDisplayed()Z
    .registers 3

    .line 389
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public wasPasNotificationDisplayed()Z
    .registers 3

    .line 586
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    .line 585
    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public wasPasNotificationOpened()Z
    .registers 3

    .line 613
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    .line 612
    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public wasU18NotificationDisplayed()Z
    .registers 3

    .line 1330
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda26;-><init>(Lcom/android/server/adservices/AdServicesManagerService;)V

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService;->executeGetter(Ljava/lang/Object;Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
