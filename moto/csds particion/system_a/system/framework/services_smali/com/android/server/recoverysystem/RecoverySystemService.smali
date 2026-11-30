.class public Lcom/android/server/recoverysystem/RecoverySystemService;
.super Landroid/os/IRecoverySystem$Stub;
.source "RecoverySystemService.java"

# interfaces
.implements Lcom/android/internal/widget/RebootEscrowListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/recoverysystem/RecoverySystemService$Injector;,
        Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;,
        Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;,
        Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;,
        Lcom/android/server/recoverysystem/RecoverySystemService$Lifecycle;,
        Lcom/android/server/recoverysystem/RecoverySystemService$ResumeOnRebootActionsOnClear;,
        Lcom/android/server/recoverysystem/RecoverySystemService$ResumeOnRebootActionsOnRequest;
    }
.end annotation


# static fields
.field static final AB_UPDATE:Ljava/lang/String; = "ro.build.ab_update"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final APEX_INFO_SIZE_LIMIT:J = 0x258000L

.field private static final DEBUG:Z = false

.field static final FATAL_ARM_ESCROW_ERRORS:Landroid/util/FastImmutableArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/FastImmutableArraySet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static final INIT_SERVICE_CLEAR_BCB:Ljava/lang/String; = "init.svc.clear-bcb"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final INIT_SERVICE_SETUP_BCB:Ljava/lang/String; = "init.svc.setup-bcb"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final INIT_SERVICE_UNCRYPT:Ljava/lang/String; = "init.svc.uncrypt"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final LSKF_CAPTURED_COUNT_PREF:Ljava/lang/String; = "lskf_captured_count"

.field static final LSKF_CAPTURED_TIMESTAMP_PREF:Ljava/lang/String; = "lskf_captured_timestamp"

.field private static final REBOOT_WATCHDOG_PAUSE_DURATION_MS:I = 0x4e20

.field static final RECOVERY_WIPE_DATA_COMMAND:Ljava/lang/String; = "--wipe_data"

.field static final REQUEST_LSKF_COUNT_PREF_SUFFIX:Ljava/lang/String; = "_request_lskf_count"

.field static final REQUEST_LSKF_TIMESTAMP_PREF_SUFFIX:Ljava/lang/String; = "_request_lskf_timestamp"

.field private static final ROR_NEED_PREPARATION:I = 0x0

.field private static final ROR_NOT_REQUESTED:I = 0x0

.field private static final ROR_REQUESTED_NEED_CLEAR:I = 0x1

.field private static final ROR_REQUESTED_SKIP_CLEAR:I = 0x2

.field private static final ROR_SKIP_PREPARATION_AND_NOTIFY:I = 0x1

.field private static final ROR_SKIP_PREPARATION_NOT_NOTIFY:I = 0x2

.field private static final SOCKET_CONNECTION_MAX_RETRY:I = 0x1e

.field private static final TAG:Ljava/lang/String; = "RecoverySystemService"

.field private static final UNCRYPT_SOCKET:Ljava/lang/String; = "uncrypt"

.field private static final sRequestLock:Ljava/lang/Object;


# instance fields
.field private final mCallerPendingRequest:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/content/IntentSender;",
            ">;"
        }
    .end annotation
.end field

.field private final mCallerPreparedForReboot:Landroid/util/ArraySet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;


# direct methods
.method public static synthetic $r8$lambda$7tKeJyLjs6InXh4MDrJ9aFW6-1Y(Landroid/ota/nano/OtaPackageMetadata$ApexInfo;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->lambda$getCompressedApexInfoList$0(Landroid/ota/nano/OtaPackageMetadata$ApexInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$9YaBRC9xFwBx5Uacz0_s2CFo5Ws(Landroid/ota/nano/OtaPackageMetadata$ApexInfo;)Landroid/apex/CompressedApexInfo;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->lambda$getCompressedApexInfoList$1(Landroid/ota/nano/OtaPackageMetadata$ApexInfo;)Landroid/apex/CompressedApexInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$aCcdPPfc6F5DG_3isM92-9pxwAA(I)[Landroid/apex/CompressedApexInfo;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->lambda$getCompressedApexInfoList$2(I)[Landroid/apex/CompressedApexInfo;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 6

    .line 116
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/recoverysystem/RecoverySystemService;->sRequestLock:Ljava/lang/Object;

    .line 188
    new-instance v0, Landroid/util/FastImmutableArraySet;

    .line 190
    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 191
    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 192
    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 193
    const/4 v4, 0x5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 194
    const/4 v5, 0x6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/FastImmutableArraySet;-><init>([Ljava/lang/Object;)V

    sput-object v0, Lcom/android/server/recoverysystem/RecoverySystemService;->FATAL_ARM_ESCROW_ERRORS:Landroid/util/FastImmutableArraySet;

    .line 188
    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 411
    new-instance v0, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-direct {v0, p1}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/android/server/recoverysystem/RecoverySystemService;-><init>(Lcom/android/server/recoverysystem/RecoverySystemService$Injector;)V

    .line 412
    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/android/server/recoverysystem/RecoverySystemService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/recoverysystem/RecoverySystemService;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/recoverysystem/RecoverySystemService$Injector;)V
    .registers 3
    .param p1, "injector"    # Lcom/android/server/recoverysystem/RecoverySystemService$Injector;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 415
    invoke-direct {p0}, Landroid/os/IRecoverySystem$Stub;-><init>()V

    .line 134
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    .line 136
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    .line 416
    iput-object p1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    .line 417
    invoke-virtual {p1}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mContext:Landroid/content/Context;

    .line 418
    return-void
.end method

.method private armRebootEscrow(Ljava/lang/String;Z)Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;
    .registers 10
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "slotSwitch"    # Z

    .line 843
    const-string v0, "RecoverySystemService"

    const/4 v1, 0x0

    if-nez p1, :cond_12

    .line 844
    const-string v2, "Missing packageName when rebooting with lskf."

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    new-instance v0, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;

    const/16 v2, 0x7d0

    invoke-direct {v0, v2, v1}, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;-><init>(II)V

    return-object v0

    .line 848
    :cond_12
    invoke-virtual {p0, p1}, Lcom/android/server/recoverysystem/RecoverySystemService;->isLskfCaptured(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_20

    .line 849
    new-instance v0, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;

    const/16 v2, 0xbb8

    invoke-direct {v0, v2, v1}, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;-><init>(II)V

    return-object v0

    .line 853
    :cond_20
    invoke-direct {p0, p2}, Lcom/android/server/recoverysystem/RecoverySystemService;->verifySlotForNextBoot(Z)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 854
    new-instance v0, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;

    const/16 v2, 0xfa0

    invoke-direct {v0, v2, v1}, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;-><init>(II)V

    return-object v0

    .line 858
    :cond_2e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 861
    .local v2, "origId":J
    :try_start_32
    iget-object v4, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v4}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getLockSettingsService()Lcom/android/internal/widget/LockSettingsInternal;

    move-result-object v4

    .line 862
    .local v4, "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    const/16 v5, 0x1388

    if-nez v4, :cond_4d

    .line 863
    const-string v1, "Failed to get lock settings service, skipping armRebootEscrow"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 865
    new-instance v0, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;

    const/4 v1, 0x3

    invoke-direct {v0, v5, v1}, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;-><init>(II)V
    :try_end_47
    .catchall {:try_start_32 .. :try_end_47} :catchall_4b

    .line 871
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 865
    return-object v0

    .line 871
    .end local v4    # "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    :catchall_4b
    move-exception v0

    goto :goto_78

    .line 869
    .restart local v4    # "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    :cond_4d
    :try_start_4d
    invoke-virtual {v4}, Lcom/android/internal/widget/LockSettingsInternal;->armRebootEscrow()I

    move-result v6
    :try_end_51
    .catchall {:try_start_4d .. :try_end_51} :catchall_4b

    move v4, v6

    .line 871
    .local v4, "providerErrorCode":I
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 872
    nop

    .line 874
    if-eqz v4, :cond_72

    .line 875
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failure to escrow key for reboot, providerErrorCode: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 877
    new-instance v0, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;

    invoke-direct {v0, v5, v4}, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;-><init>(II)V

    return-object v0

    .line 881
    :cond_72
    new-instance v0, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;

    invoke-direct {v0, v1, v1}, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;-><init>(II)V

    return-object v0

    .line 871
    .end local v4    # "providerErrorCode":I
    :goto_78
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 872
    throw v0
.end method

.method private checkAndWaitForUncryptService()Z
    .registers 9

    .line 1069
    const/4 v0, 0x0

    .local v0, "retry":I
    :goto_1
    const/16 v1, 0x1e

    const/4 v2, 0x0

    if-ge v0, v1, :cond_4f

    .line 1070
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    const-string/jumbo v3, "init.svc.uncrypt"

    invoke-virtual {v1, v3}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->systemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1071
    .local v1, "uncryptService":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    const-string/jumbo v4, "init.svc.setup-bcb"

    invoke-virtual {v3, v4}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->systemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1072
    .local v3, "setupBcbService":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    const-string/jumbo v5, "init.svc.clear-bcb"

    invoke-virtual {v4, v5}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->systemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1073
    .local v4, "clearBcbService":Ljava/lang/String;
    const-string/jumbo v5, "running"

    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x1

    nop

    if-nez v6, :cond_38

    .line 1074
    invoke-virtual {v5, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_38

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_39

    :cond_38
    move v2, v7

    .line 1082
    .local v2, "busy":Z
    :cond_39
    if-nez v2, :cond_3c

    .line 1083
    return v7

    .line 1087
    :cond_3c
    :try_start_3c
    iget-object v5, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    const-wide/16 v6, 0x3e8

    invoke-virtual {v5, v6, v7}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->threadSleep(J)V
    :try_end_43
    .catch Ljava/lang/InterruptedException; {:try_start_3c .. :try_end_43} :catch_44

    .line 1090
    goto :goto_4c

    .line 1088
    :catch_44
    move-exception v5

    .line 1089
    .local v5, "e":Ljava/lang/InterruptedException;
    const-string v6, "RecoverySystemService"

    const-string v7, "Interrupted:"

    invoke-static {v6, v7, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1069
    .end local v1    # "uncryptService":Ljava/lang/String;
    .end local v2    # "busy":Z
    .end local v3    # "setupBcbService":Ljava/lang/String;
    .end local v4    # "clearBcbService":Ljava/lang/String;
    .end local v5    # "e":Ljava/lang/InterruptedException;
    :goto_4c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4f
    nop

    .line 1093
    .end local v0    # "retry":I
    return v2
.end method

.method private declared-synchronized clearRoRPreparationState()V
    .registers 2

    monitor-enter p0

    .line 925
    :try_start_1
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 926
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->clear()V
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 927
    monitor-exit p0

    return-void

    .line 924
    .end local p0    # "this":Lcom/android/server/recoverysystem/RecoverySystemService;
    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private clearRoRPreparationStateOnRebootFailure(Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;)V
    .registers 4
    .param p1, "escrowError"    # Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;

    .line 930
    sget-object v0, Lcom/android/server/recoverysystem/RecoverySystemService;->FATAL_ARM_ESCROW_ERRORS:Landroid/util/FastImmutableArraySet;

    iget v1, p1, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;->mProviderErrorCode:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/FastImmutableArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 931
    return-void

    .line 934
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Clearing resume on reboot states for all clients on arm escrow error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;->mProviderErrorCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RecoverySystemService"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 936
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->clearRoRPreparationState()V

    .line 937
    return-void
.end method

.method private static deleteSecrets()V
    .registers 3

    .line 555
    const-string v0, "deleteSecrets"

    const-string v1, "RecoverySystemService"

    invoke-static {v1, v0}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    :try_start_7
    invoke-static {}, Landroid/security/AndroidKeyStoreMaintenance;->deleteAllKeys()V
    :try_end_a
    .catch Landroid/security/KeyStoreException; {:try_start_7 .. :try_end_a} :catch_b

    .line 560
    goto :goto_11

    .line 558
    :catch_b
    move-exception v0

    .line 559
    .local v0, "e":Landroid/security/KeyStoreException;
    const-string v2, "Failed to delete all keys from keystore."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 563
    .end local v0    # "e":Landroid/security/KeyStoreException;
    :goto_11
    :try_start_11
    invoke-static {}, Lcom/android/server/recoverysystem/RecoverySystemService;->getSecretKeeper()Landroid/hardware/security/secretkeeper/ISecretkeeper;

    move-result-object v0

    .line 564
    .local v0, "secretKeeper":Landroid/hardware/security/secretkeeper/ISecretkeeper;
    if-eqz v0, :cond_22

    .line 565
    const-string v2, "ISecretkeeper.deleteAll();"

    invoke-static {v1, v2}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    invoke-interface {v0}, Landroid/hardware/security/secretkeeper/ISecretkeeper;->deleteAll()V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_1f} :catch_20

    goto :goto_22

    .line 568
    .end local v0    # "secretKeeper":Landroid/hardware/security/secretkeeper/ISecretkeeper;
    :catch_20
    move-exception v0

    goto :goto_23

    .line 570
    :cond_22
    :goto_22
    goto :goto_29

    .line 568
    :goto_23
    nop

    .line 569
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "Failed to delete all secrets from secretkeeper."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 571
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_29
    return-void
.end method

.method private enforcePermissionForResumeOnReboot()V
    .registers 3

    .line 586
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECOVERY"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    nop

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mContext:Landroid/content/Context;

    .line 588
    const-string v1, "android.permission.REBOOT"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_16

    goto :goto_1e

    .line 590
    :cond_16
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Caller must have android.permission.RECOVERY or android.permission.REBOOT for resume on reboot."

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 593
    :cond_1e
    :goto_1e
    return-void
.end method

.method private enforceShell()V
    .registers 3

    .line 1250
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->isCallerShell()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1253
    return-void

    .line 1251
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Caller must be shell"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static getCompressedApexInfoList(Ljava/lang/String;)Landroid/apex/CompressedApexInfoList;
    .registers 10
    .param p0, "packageFile"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 979
    const-string v0, "RecoverySystemService"

    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 980
    .local v1, "zipFile":Ljava/util/zip/ZipFile;
    :try_start_7
    const-string v2, "apex_info.pb"

    invoke-virtual {v1, v2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_39

    .line 981
    .local v2, "entry":Ljava/util/zip/ZipEntry;
    if-nez v2, :cond_15

    .line 982
    nop

    .line 1017
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 982
    const/4 v0, 0x0

    return-object v0

    .line 984
    :cond_15
    :try_start_15
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v3

    const-wide/32 v5, 0x258000

    cmp-long v3, v3, v5

    if-gez v3, :cond_d1

    .line 989
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_3c

    .line 990
    new-instance v0, Landroid/apex/CompressedApexInfoList;

    invoke-direct {v0}, Landroid/apex/CompressedApexInfoList;-><init>()V

    .line 991
    .local v0, "infoList":Landroid/apex/CompressedApexInfoList;
    const/4 v3, 0x0

    new-array v3, v3, [Landroid/apex/CompressedApexInfo;

    iput-object v3, v0, Landroid/apex/CompressedApexInfoList;->apexInfos:[Landroid/apex/CompressedApexInfo;
    :try_end_34
    .catchall {:try_start_15 .. :try_end_34} :catchall_39

    .line 992
    nop

    .line 1017
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 992
    return-object v0

    .line 979
    .end local v0    # "infoList":Landroid/apex/CompressedApexInfoList;
    .end local v2    # "entry":Ljava/util/zip/ZipEntry;
    :catchall_39
    move-exception v0

    goto/16 :goto_f4

    .line 994
    .restart local v2    # "entry":Ljava/util/zip/ZipEntry;
    :cond_3c
    :try_start_3c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Allocating "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " bytes of memory to store OTA Metadata"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 996
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v3

    long-to-int v3, v3

    new-array v3, v3, [B

    .line 998
    .local v3, "data":[B
    invoke-virtual {v1, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_64
    .catchall {:try_start_3c .. :try_end_64} :catchall_39

    .line 999
    .local v4, "is":Ljava/io/InputStream;
    :try_start_64
    invoke-virtual {v4, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    .line 1000
    .local v5, "bytesRead":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Read "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " when expecting "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v7, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1001
    .local v6, "msg":Ljava/lang/String;
    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1002
    array-length v0, v3
    :try_end_86
    .catchall {:try_start_64 .. :try_end_86} :catchall_c4

    if-ne v5, v0, :cond_be

    .line 1005
    .end local v5    # "bytesRead":I
    .end local v6    # "msg":Ljava/lang/String;
    :try_start_88
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 1006
    .end local v4    # "is":Ljava/io/InputStream;
    invoke-static {v3}, Landroid/ota/nano/OtaPackageMetadata$ApexMetadata;->parseFrom([B)Landroid/ota/nano/OtaPackageMetadata$ApexMetadata;

    move-result-object v0

    .line 1007
    .local v0, "metadata":Landroid/ota/nano/OtaPackageMetadata$ApexMetadata;
    new-instance v4, Landroid/apex/CompressedApexInfoList;

    invoke-direct {v4}, Landroid/apex/CompressedApexInfoList;-><init>()V

    .line 1008
    .local v4, "apexInfoList":Landroid/apex/CompressedApexInfoList;
    iget-object v5, v0, Landroid/ota/nano/OtaPackageMetadata$ApexMetadata;->apexInfo:[Landroid/ota/nano/OtaPackageMetadata$ApexInfo;

    .line 1009
    invoke-static {v5}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/server/recoverysystem/RecoverySystemService$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/android/server/recoverysystem/RecoverySystemService$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/server/recoverysystem/RecoverySystemService$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lcom/android/server/recoverysystem/RecoverySystemService$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/server/recoverysystem/RecoverySystemService$$ExternalSyntheticLambda2;

    invoke-direct {v6}, Lcom/android/server/recoverysystem/RecoverySystemService$$ExternalSyntheticLambda2;-><init>()V

    .line 1015
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/apex/CompressedApexInfo;

    iput-object v5, v4, Landroid/apex/CompressedApexInfoList;->apexInfos:[Landroid/apex/CompressedApexInfo;
    :try_end_b9
    .catchall {:try_start_88 .. :try_end_b9} :catchall_39

    .line 1016
    nop

    .line 1017
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 1016
    return-object v4

    .line 1003
    .end local v0    # "metadata":Landroid/ota/nano/OtaPackageMetadata$ApexMetadata;
    .local v4, "is":Ljava/io/InputStream;
    .restart local v5    # "bytesRead":I
    .restart local v6    # "msg":Ljava/lang/String;
    :cond_be
    :try_start_be
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v1    # "zipFile":Ljava/util/zip/ZipFile;
    .end local v2    # "entry":Ljava/util/zip/ZipEntry;
    .end local v3    # "data":[B
    .end local v4    # "is":Ljava/io/InputStream;
    .end local p0    # "packageFile":Ljava/lang/String;
    throw v0
    :try_end_c4
    .catchall {:try_start_be .. :try_end_c4} :catchall_c4

    .line 998
    .end local v5    # "bytesRead":I
    .end local v6    # "msg":Ljava/lang/String;
    .restart local v1    # "zipFile":Ljava/util/zip/ZipFile;
    .restart local v2    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v3    # "data":[B
    .restart local v4    # "is":Ljava/io/InputStream;
    .restart local p0    # "packageFile":Ljava/lang/String;
    :catchall_c4
    move-exception v0

    if-eqz v4, :cond_cf

    :try_start_c7
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_ca
    .catchall {:try_start_c7 .. :try_end_ca} :catchall_cb

    goto :goto_cf

    :catchall_cb
    move-exception v5

    :try_start_cc
    invoke-virtual {v0, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_cf
    :goto_cf
    nop

    .end local v1    # "zipFile":Ljava/util/zip/ZipFile;
    .end local p0    # "packageFile":Ljava/lang/String;
    throw v0

    .line 985
    .end local v3    # "data":[B
    .end local v4    # "is":Ljava/io/InputStream;
    .restart local v1    # "zipFile":Ljava/util/zip/ZipFile;
    .restart local p0    # "packageFile":Ljava/lang/String;
    :cond_d1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "apex_info.pb has size "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 986
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " which is larger than the permitted limit"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "zipFile":Ljava/util/zip/ZipFile;
    .end local p0    # "packageFile":Ljava/lang/String;
    throw v0
    :try_end_f4
    .catchall {:try_start_cc .. :try_end_f4} :catchall_39

    .line 979
    .end local v2    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v1    # "zipFile":Ljava/util/zip/ZipFile;
    .restart local p0    # "packageFile":Ljava/lang/String;
    :goto_f4
    :try_start_f4
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_f7
    .catchall {:try_start_f4 .. :try_end_f7} :catchall_f8

    goto :goto_fc

    :catchall_f8
    move-exception v2

    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_fc
    throw v0
.end method

.method private static getSecretKeeper()Landroid/hardware/security/secretkeeper/ISecretkeeper;
    .registers 4
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 574
    const/4 v0, 0x0

    .line 576
    .local v0, "result":Landroid/hardware/security/secretkeeper/ISecretkeeper;
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/hardware/security/secretkeeper/ISecretkeeper;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/default"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 577
    invoke-static {v1}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 576
    invoke-static {v1}, Landroid/hardware/security/secretkeeper/ISecretkeeper$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/security/secretkeeper/ISecretkeeper;

    move-result-object v1
    :try_end_1c
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1c} :catch_1e

    move-object v0, v1

    .line 580
    goto :goto_26

    .line 578
    :catch_1e
    move-exception v1

    .line 579
    .local v1, "e":Ljava/lang/SecurityException;
    const-string v2, "RecoverySystemService"

    const-string v3, "Does not have permissions to get AIDL secretkeeper service"

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    .end local v1    # "e":Ljava/lang/SecurityException;
    :goto_26
    return-object v0
.end method

.method private isAbDevice()Z
    .registers 3

    .line 792
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    const-string/jumbo v1, "ro.build.ab_update"

    invoke-virtual {v0, v1}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->systemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private isCallerShell()Z
    .registers 3

    .line 1245
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1246
    .local v0, "callingUid":I
    const/16 v1, 0x7d0

    if-eq v0, v1, :cond_a

    if-nez v0, :cond_b

    :cond_a
    goto :goto_d

    :cond_b
    const/4 v1, 0x0

    goto :goto_e

    :goto_d
    const/4 v1, 0x1

    :goto_e
    return v1
.end method

.method private static synthetic lambda$getCompressedApexInfoList$0(Landroid/ota/nano/OtaPackageMetadata$ApexInfo;)Z
    .registers 2
    .param p0, "apex"    # Landroid/ota/nano/OtaPackageMetadata$ApexInfo;

    .line 1009
    iget-boolean v0, p0, Landroid/ota/nano/OtaPackageMetadata$ApexInfo;->isCompressed:Z

    return v0
.end method

.method private static synthetic lambda$getCompressedApexInfoList$1(Landroid/ota/nano/OtaPackageMetadata$ApexInfo;)Landroid/apex/CompressedApexInfo;
    .registers 4
    .param p0, "apex"    # Landroid/ota/nano/OtaPackageMetadata$ApexInfo;

    .line 1010
    new-instance v0, Landroid/apex/CompressedApexInfo;

    invoke-direct {v0}, Landroid/apex/CompressedApexInfo;-><init>()V

    .line 1011
    .local v0, "info":Landroid/apex/CompressedApexInfo;
    iget-object v1, p0, Landroid/ota/nano/OtaPackageMetadata$ApexInfo;->packageName:Ljava/lang/String;

    iput-object v1, v0, Landroid/apex/CompressedApexInfo;->moduleName:Ljava/lang/String;

    .line 1012
    iget-wide v1, p0, Landroid/ota/nano/OtaPackageMetadata$ApexInfo;->decompressedSize:J

    iput-wide v1, v0, Landroid/apex/CompressedApexInfo;->decompressedSize:J

    .line 1013
    iget-wide v1, p0, Landroid/ota/nano/OtaPackageMetadata$ApexInfo;->version:J

    iput-wide v1, v0, Landroid/apex/CompressedApexInfo;->versionCode:J

    .line 1014
    return-object v0
.end method

.method private static synthetic lambda$getCompressedApexInfoList$2(I)[Landroid/apex/CompressedApexInfo;
    .registers 2
    .param p0, "x$0"    # I

    .line 1015
    new-array v0, p0, [Landroid/apex/CompressedApexInfo;

    return-object v0
.end method

.method private rebootWithLskfImpl(Ljava/lang/String;Ljava/lang/String;Z)I
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "reason"    # Ljava/lang/String;
    .param p3, "slotSwitch"    # Z

    .line 941
    invoke-direct {p0, p1, p3}, Lcom/android/server/recoverysystem/RecoverySystemService;->armRebootEscrow(Ljava/lang/String;Z)Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;

    move-result-object v0

    .line 942
    .local v0, "escrowError":Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;
    invoke-direct {p0, p1, p3, v0}, Lcom/android/server/recoverysystem/RecoverySystemService;->reportMetricsOnRebootWithLskf(Ljava/lang/String;ZLcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;)V

    .line 943
    invoke-direct {p0, v0}, Lcom/android/server/recoverysystem/RecoverySystemService;->clearRoRPreparationStateOnRebootFailure(Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;)V

    .line 945
    iget v1, v0, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;->mRebootErrorCode:I

    .line 946
    .local v1, "errorCode":I
    if-eqz v1, :cond_f

    .line 947
    return v1

    .line 951
    :cond_f
    iget-object v2, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v2}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getMetricsPrefs()Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;->deletePrefsFile()V

    .line 952
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v2

    const/16 v3, 0x4e20

    const-string/jumbo v4, "reboot can be slow"

    invoke-virtual {v2, v3, v4}, Lcom/android/server/Watchdog;->pauseWatchingCurrentThreadFor(ILjava/lang/String;)V

    .line 954
    iget-object v2, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v2}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getPowerManager()Landroid/os/PowerManager;

    move-result-object v2

    .line 955
    .local v2, "pm":Landroid/os/PowerManager;
    invoke-virtual {v2, p2}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    .line 956
    const/16 v3, 0x3e8

    return v3
.end method

.method private reportMetricsOnPreparedForReboot()V
    .registers 14

    .line 677
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v0}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getCurrentTimeMillis()J

    move-result-wide v0

    .line 680
    .local v0, "currentTimestamp":J
    monitor-enter p0

    .line 681
    :try_start_7
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 682
    .local v2, "preparedClients":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_7b

    .line 685
    iget-object v3, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v3}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getMetricsPrefs()Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;

    move-result-object v3

    .line 686
    .local v3, "prefs":Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;
    const-string/jumbo v4, "lskf_captured_timestamp"

    invoke-virtual {v3, v4, v0, v1}, Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;->putLong(Ljava/lang/String;J)V

    .line 687
    const-string/jumbo v4, "lskf_captured_count"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;->incrementIntKey(Ljava/lang/String;I)V

    .line 689
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_26
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 690
    .local v5, "packageName":Ljava/lang/String;
    iget-object v6, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v6, v5}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getUidFromPackageName(Ljava/lang/String;)I

    move-result v6

    .line 692
    .local v6, "uid":I
    const/4 v7, -0x1

    .line 693
    .local v7, "durationSeconds":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "_request_lskf_timestamp"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-wide/16 v9, -0x1

    invoke-virtual {v3, v8, v9, v10}, Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;->getLong(Ljava/lang/String;J)J

    move-result-wide v11

    .line 695
    .local v11, "requestLskfTimestamp":J
    cmp-long v8, v11, v9

    if-eqz v8, :cond_5d

    cmp-long v8, v0, v11

    if-lez v8, :cond_5d

    .line 696
    sub-long v8, v0, v11

    long-to-int v8, v8

    div-int/lit16 v7, v8, 0x3e8

    .line 698
    :cond_5d
    const-string v8, "RecoverySystemService"

    const-string v9, "Reporting lskf captured, lskf capture takes %d seconds for package %s"

    .line 699
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10, v5}, [Ljava/lang/Object;

    move-result-object v10

    .line 698
    invoke-static {v9, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 700
    iget-object v8, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v8, v6, v9, v7}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->reportRebootEscrowLskfCapturedMetrics(III)V

    .line 702
    .end local v5    # "packageName":Ljava/lang/String;
    .end local v6    # "uid":I
    .end local v7    # "durationSeconds":I
    .end local v11    # "requestLskfTimestamp":J
    goto :goto_26

    .line 703
    :cond_7a
    return-void

    .line 682
    .end local v2    # "preparedClients":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "prefs":Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;
    :catchall_7b
    move-exception v2

    :try_start_7c
    monitor-exit p0
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_7b

    throw v2
.end method

.method private reportMetricsOnRebootWithLskf(Ljava/lang/String;ZLcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;)V
    .registers 25
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "slotSwitch"    # Z
    .param p3, "escrowError"    # Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;

    .line 897
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v0, v2}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getUidFromPackageName(Ljava/lang/String;)I

    move-result v12

    .line 898
    .local v12, "uid":I
    invoke-direct/range {p0 .. p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->useServerBasedRoR()Z

    move-result v13

    .line 900
    .local v13, "serverBased":Z
    monitor-enter p0

    .line 901
    :try_start_f
    iget-object v0, v1, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v6

    .line 902
    .local v6, "preparedClientCount":I
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_8a

    .line 904
    iget-object v0, v1, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v0}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getCurrentTimeMillis()J

    move-result-wide v14

    .line 905
    .local v14, "currentTimestamp":J
    const/4 v0, -0x1

    .line 906
    .local v0, "durationSeconds":I
    iget-object v3, v1, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v3}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getMetricsPrefs()Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;

    move-result-object v11

    .line 907
    .local v11, "prefs":Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;
    const-string/jumbo v3, "lskf_captured_timestamp"

    const-wide/16 v4, -0x1

    invoke-virtual {v11, v3, v4, v5}, Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;->getLong(Ljava/lang/String;J)J

    move-result-wide v16

    .line 908
    .local v16, "lskfCapturedTimestamp":J
    cmp-long v3, v16, v4

    if-eqz v3, :cond_39

    cmp-long v3, v14, v16

    if-lez v3, :cond_39

    .line 909
    sub-long v3, v14, v16

    long-to-int v3, v3

    div-int/lit16 v0, v3, 0x3e8

    .line 912
    :cond_39
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_request_lskf_count"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, -0x1

    invoke-virtual {v11, v3, v4}, Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;->getInt(Ljava/lang/String;I)I

    move-result v18

    .line 913
    .local v18, "requestCount":I
    const-string/jumbo v3, "lskf_captured_count"

    invoke-virtual {v11, v3, v4}, Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;->getInt(Ljava/lang/String;I)I

    move-result v19

    .line 915
    .local v19, "lskfCapturedCount":I
    const-string v3, "RecoverySystemService"

    const-string v4, "Reporting reboot with lskf, package name %s, client count %d, request count %d, lskf captured count %d, duration since lskf captured %d seconds."

    .line 917
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 918
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v2, v5, v7, v8, v9}, [Ljava/lang/Object;

    move-result-object v5

    .line 915
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 919
    iget-object v3, v1, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual/range {p3 .. p3}, Lcom/android/server/recoverysystem/RecoverySystemService$RebootPreparationError;->getErrorCodeForMetrics()I

    move-result v4

    move v5, v12

    move/from16 v7, v18

    move/from16 v8, p2

    move v9, v13

    move v10, v0

    move-object/from16 v20, v11

    .end local v11    # "prefs":Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;
    .local v20, "prefs":Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;
    move/from16 v11, v19

    invoke-virtual/range {v3 .. v11}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->reportRebootEscrowRebootMetrics(IIIIZZII)V

    .line 922
    return-void

    .line 902
    .end local v0    # "durationSeconds":I
    .end local v6    # "preparedClientCount":I
    .end local v14    # "currentTimestamp":J
    .end local v16    # "lskfCapturedTimestamp":J
    .end local v18    # "requestCount":I
    .end local v19    # "lskfCapturedCount":I
    .end local v20    # "prefs":Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;
    :catchall_8a
    move-exception v0

    :try_start_8b
    monitor-exit p0
    :try_end_8c
    .catchall {:try_start_8b .. :try_end_8c} :catchall_8a

    throw v0
.end method

.method private reportMetricsOnRequestLskf(Ljava/lang/String;I)V
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "requestResult"    # I

    .line 596
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v0, p1}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getUidFromPackageName(Ljava/lang/String;)I

    move-result v0

    .line 598
    .local v0, "uid":I
    monitor-enter p0

    .line 599
    :try_start_7
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    .line 600
    .local v1, "pendingRequestCount":I
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_49

    .line 603
    iget-object v2, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v2}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getMetricsPrefs()Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;

    move-result-object v2

    .line 604
    .local v2, "prefs":Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_request_lskf_timestamp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    .line 605
    invoke-virtual {v4}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getCurrentTimeMillis()J

    move-result-wide v4

    .line 604
    invoke-virtual {v2, v3, v4, v5}, Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;->putLong(Ljava/lang/String;J)V

    .line 606
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_request_lskf_count"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;->incrementIntKey(Ljava/lang/String;I)V

    .line 608
    iget-object v3, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v3, v0, p2, v1}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->reportRebootEscrowPreparationMetrics(III)V

    .line 609
    return-void

    .line 600
    .end local v1    # "pendingRequestCount":I
    .end local v2    # "prefs":Lcom/android/server/recoverysystem/RecoverySystemService$PreferencesManager;
    :catchall_49
    move-exception v1

    :try_start_4a
    monitor-exit p0
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_49

    throw v1
.end method

.method private sendPreparedForRebootIntentIfNeeded(Landroid/content/IntentSender;)V
    .registers 8
    .param p1, "intentSender"    # Landroid/content/IntentSender;

    .line 732
    if-eqz p1, :cond_27

    .line 734
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p1

    :try_start_8
    invoke-virtual/range {v0 .. v5}, Landroid/content/IntentSender;->sendIntent(Landroid/content/Context;ILandroid/content/Intent;Landroid/content/IntentSender$OnFinished;Landroid/os/Handler;)V
    :try_end_b
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_8 .. :try_end_b} :catch_c

    .line 737
    goto :goto_27

    .line 735
    :catch_c
    move-exception v0

    .line 736
    .local v0, "e":Landroid/content/IntentSender$SendIntentException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not send intent for prepared reboot: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/content/IntentSender$SendIntentException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RecoverySystemService"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    .end local v0    # "e":Landroid/content/IntentSender$SendIntentException;
    :cond_27
    :goto_27
    return-void
.end method

.method private setupOrClearBcb(ZLjava/lang/String;)Z
    .registers 10
    .param p1, "isSetup"    # Z
    .param p2, "command"    # Ljava/lang/String;

    .line 1097
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECOVERY"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1099
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->checkAndWaitForUncryptService()Z

    move-result v0

    .line 1100
    .local v0, "available":Z
    const/4 v1, 0x0

    const-string v2, "RecoverySystemService"

    if-nez v0, :cond_18

    .line 1101
    const-string/jumbo v3, "uncrypt service is unavailable."

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1102
    return v1

    .line 1105
    :cond_18
    const-string v3, "ctl.start"

    if-eqz p1, :cond_25

    .line 1106
    iget-object v4, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    const-string/jumbo v5, "setup-bcb"

    invoke-virtual {v4, v3, v5}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->systemPropertiesSet(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2c

    .line 1108
    :cond_25
    iget-object v4, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    const-string v5, "clear-bcb"

    invoke-virtual {v4, v3, v5}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->systemPropertiesSet(Ljava/lang/String;Ljava/lang/String;)V

    .line 1112
    :goto_2c
    iget-object v3, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v3}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->connectService()Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;

    move-result-object v3

    .line 1113
    .local v3, "socket":Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;
    if-nez v3, :cond_3a

    .line 1114
    const-string v4, "Failed to connect to uncrypt socket"

    invoke-static {v2, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1115
    return v1

    .line 1120
    :cond_3a
    if-eqz p1, :cond_44

    .line 1121
    :try_start_3c
    invoke-virtual {v3, p2}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->sendCommand(Ljava/lang/String;)V

    goto :goto_44

    .line 1143
    :catchall_40
    move-exception v1

    goto :goto_9d

    .line 1139
    :catch_42
    move-exception v4

    goto :goto_92

    .line 1125
    :cond_44
    :goto_44
    invoke-virtual {v3}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->getPercentageUncrypted()I

    move-result v4

    .line 1129
    .local v4, "status":I
    invoke-virtual {v3}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->sendAck()V

    .line 1131
    const/16 v5, 0x64

    if-ne v4, v5, :cond_78

    .line 1132
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "uncrypt "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    nop

    if-eqz p1, :cond_61

    const-string/jumbo v6, "setup"

    goto :goto_63

    :cond_61
    const-string v6, "clear"

    :goto_63
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " bcb successfully finished."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_72
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_72} :catch_42
    .catchall {:try_start_3c .. :try_end_72} :catchall_40

    .line 1143
    .end local v4    # "status":I
    invoke-virtual {v3}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->close()V

    .line 1144
    nop

    .line 1146
    const/4 v1, 0x1

    return v1

    .line 1136
    .restart local v4    # "status":I
    :cond_78
    :try_start_78
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "uncrypt failed with status: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8d
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_8d} :catch_42
    .catchall {:try_start_78 .. :try_end_8d} :catchall_40

    .line 1137
    nop

    .line 1143
    invoke-virtual {v3}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->close()V

    .line 1137
    return v1

    .line 1139
    .end local v4    # "status":I
    :goto_92
    nop

    .line 1140
    .local v4, "e":Ljava/io/IOException;
    :try_start_93
    const-string v5, "IOException when communicating with uncrypt:"

    invoke-static {v2, v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_98
    .catchall {:try_start_93 .. :try_end_98} :catchall_40

    .line 1141
    nop

    .line 1143
    invoke-virtual {v3}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->close()V

    .line 1141
    return v1

    .line 1143
    .end local v4    # "e":Ljava/io/IOException;
    :goto_9d
    invoke-virtual {v3}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->close()V

    .line 1144
    throw v1
.end method

.method private declared-synchronized updateRoRPreparationStateOnClear(Ljava/lang/String;)I
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation build Lcom/android/server/recoverysystem/RecoverySystemService$ResumeOnRebootActionsOnClear;
    .end annotation

    monitor-enter p0

    .line 778
    :try_start_1
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 780
    const-string v0, "RecoverySystemService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " hasn\'t prepared for resume on reboot"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_2a

    .line 781
    monitor-exit p0

    return v1

    .line 777
    .end local p0    # "this":Lcom/android/server/recoverysystem/RecoverySystemService;
    .end local p1    # "packageName":Ljava/lang/String;
    :catchall_2a
    move-exception p1

    goto :goto_4f

    .line 783
    .restart local p1    # "packageName":Ljava/lang/String;
    :cond_2c
    :try_start_2c
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 784
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 787
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_48

    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0
    :try_end_45
    .catchall {:try_start_2c .. :try_end_45} :catchall_2a

    if-eqz v0, :cond_48

    move v1, v2

    :cond_48
    move v0, v1

    .line 788
    .local v0, "needClear":Z
    if-eqz v0, :cond_4c

    goto :goto_4d

    :cond_4c
    const/4 v2, 0x2

    :goto_4d
    monitor-exit p0

    return v2

    .line 777
    .end local v0    # "needClear":Z
    .end local p1    # "packageName":Ljava/lang/String;
    :goto_4f
    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized updateRoRPreparationStateOnNewRequest(Ljava/lang/String;Landroid/content/IntentSender;)I
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "intentSender"    # Landroid/content/IntentSender;
    .annotation build Lcom/android/server/recoverysystem/RecoverySystemService$ResumeOnRebootActionsOnRequest;
    .end annotation

    monitor-enter p0

    .line 657
    :try_start_1
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_32

    .line 658
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 659
    const-string v0, "RecoverySystemService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RoR already has prepared for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a

    .line 656
    .end local p0    # "this":Lcom/android/server/recoverysystem/RecoverySystemService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "intentSender":Landroid/content/IntentSender;
    :catchall_28
    move-exception p1

    goto :goto_62

    .line 663
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "intentSender":Landroid/content/IntentSender;
    :cond_2a
    :goto_2a
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_28

    .line 664
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 667
    :cond_32
    :try_start_32
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    .line 668
    .local v0, "needPreparation":Z
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_56

    .line 669
    const-string v1, "RecoverySystemService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Duplicate RoR preparation request for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    :cond_56
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5b
    .catchall {:try_start_32 .. :try_end_5b} :catchall_28

    .line 673
    if-eqz v0, :cond_5f

    const/4 v1, 0x0

    goto :goto_60

    :cond_5f
    const/4 v1, 0x2

    :goto_60
    monitor-exit p0

    return v1

    .line 656
    .end local v0    # "needPreparation":Z
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "intentSender":Landroid/content/IntentSender;
    :goto_62
    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized updateRoRPreparationStateOnPreparedForReboot()V
    .registers 4

    monitor-enter p0

    .line 715
    :try_start_1
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    .line 716
    const-string v0, "RecoverySystemService"

    const-string/jumbo v1, "onPreparedForReboot called when some clients have prepared."

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_14

    .line 714
    .end local p0    # "this":Lcom/android/server/recoverysystem/RecoverySystemService;
    :catchall_12
    move-exception v0

    goto :goto_50

    .line 719
    :cond_14
    :goto_14
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 720
    const-string v0, "RecoverySystemService"

    const-string/jumbo v1, "onPreparedForReboot called but no client has requested."

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 724
    :cond_24
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_25
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 725
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/IntentSender;

    invoke-direct {p0, v1}, Lcom/android/server/recoverysystem/RecoverySystemService;->sendPreparedForRebootIntentIfNeeded(Landroid/content/IntentSender;)V

    .line 726
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    iget-object v2, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 724
    add-int/lit8 v0, v0, 0x1

    goto :goto_25

    :cond_48
    nop

    .line 728
    .end local v0    # "i":I
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPendingRequest:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V
    :try_end_4e
    .catchall {:try_start_1 .. :try_end_4e} :catchall_12

    .line 729
    monitor-exit p0

    return-void

    .line 714
    :goto_50
    monitor-exit p0

    throw v0
.end method

.method private useServerBasedRoR()Z
    .registers 6

    .line 886
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 888
    .local v0, "origId":J
    :try_start_4
    const-string/jumbo v2, "ota"

    const-string/jumbo v3, "server_based_ror_enabled"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_13

    .line 891
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 888
    return v2

    .line 891
    :catchall_13
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 892
    throw v2
.end method

.method private verifySlotForNextBoot(Z)Z
    .registers 10
    .param p1, "slotSwitch"    # Z

    .line 796
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->isAbDevice()Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "RecoverySystemService"

    if-nez v0, :cond_f

    .line 797
    const-string v0, "Device isn\'t a/b, skipping slot verification."

    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 798
    return v1

    .line 803
    :cond_f
    const/4 v0, 0x0

    :try_start_10
    iget-object v3, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v3}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getBootControl()Landroid/hardware/boot/IBootControl;

    move-result-object v3
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_76

    .line 807
    .local v3, "bootControl":Landroid/hardware/boot/IBootControl;
    nop

    .line 810
    if-nez v3, :cond_1f

    .line 811
    const-string v0, "Cannot get the boot control HAL, skipping slot verification."

    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 812
    return v1

    .line 818
    :cond_1f
    :try_start_1f
    invoke-interface {v3}, Landroid/hardware/boot/IBootControl;->getCurrentSlot()I

    move-result v4

    .line 819
    .local v4, "current_slot":I
    if-eqz v4, :cond_27

    if-ne v4, v1, :cond_28

    :cond_27
    goto :goto_41

    .line 820
    :cond_28
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Current boot slot should be 0 or 1, got "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v3    # "bootControl":Landroid/hardware/boot/IBootControl;
    .end local p0    # "this":Lcom/android/server/recoverysystem/RecoverySystemService;
    .end local p1    # "slotSwitch":Z
    throw v1

    .line 824
    .end local v4    # "current_slot":I
    .restart local v3    # "bootControl":Landroid/hardware/boot/IBootControl;
    .restart local p0    # "this":Lcom/android/server/recoverysystem/RecoverySystemService;
    .restart local p1    # "slotSwitch":Z
    :catch_3f
    move-exception v1

    goto :goto_6f

    .line 823
    .restart local v4    # "current_slot":I
    :goto_41
    invoke-interface {v3}, Landroid/hardware/boot/IBootControl;->getActiveBootSlot()I

    move-result v5
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_45} :catch_3f

    .line 827
    .local v5, "next_active_slot":I
    nop

    .line 829
    move v6, v4

    .line 830
    .local v6, "expected_active_slot":I
    if-eqz p1, :cond_4f

    .line 831
    if-nez v4, :cond_4d

    move v7, v1

    goto :goto_4e

    :cond_4d
    move v7, v0

    :goto_4e
    move v6, v7

    .line 833
    :cond_4f
    if-eq v5, v6, :cond_6e

    .line 834
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "The next active boot slot doesn\'t match the expected value, expected "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", got "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    return v0

    .line 838
    :cond_6e
    return v1

    .line 824
    .end local v4    # "current_slot":I
    .end local v5    # "next_active_slot":I
    .end local v6    # "expected_active_slot":I
    :goto_6f
    nop

    .line 825
    .local v1, "e":Landroid/os/RemoteException;
    const-string v4, "Failed to query the active slots"

    invoke-static {v2, v4, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 826
    return v0

    .line 804
    .end local v1    # "e":Landroid/os/RemoteException;
    .end local v3    # "bootControl":Landroid/hardware/boot/IBootControl;
    :catch_76
    move-exception v1

    .line 805
    .restart local v1    # "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to get the boot control HAL "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    return v0
.end method


# virtual methods
.method public allocateSpaceForUpdate(Ljava/lang/String;)Z
    .registers 8
    .param p1, "packageFile"    # Ljava/lang/String;
    .annotation build Landroid/annotation/EnforcePermission;
        value = "android.permission.RECOVERY"
    .end annotation

    .line 1023
    const-string v0, "RecoverySystemService"

    invoke-virtual {p0}, Landroid/os/IRecoverySystem$Stub;->allocateSpaceForUpdate_enforcePermission()V

    .line 1024
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1026
    .local v1, "token":J
    :try_start_9
    invoke-static {p1}, Lcom/android/server/recoverysystem/RecoverySystemService;->getCompressedApexInfoList(Ljava/lang/String;)Landroid/apex/CompressedApexInfoList;

    move-result-object v3

    .line 1027
    .local v3, "apexInfoList":Landroid/apex/CompressedApexInfoList;
    const/4 v4, 0x1

    if-nez v3, :cond_20

    .line 1028
    const-string v5, "apex_info.pb not present in OTA package. Assuming device doesn\'t support compressedAPEX, continueing without allocating space."

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_15} :catch_1e
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_15} :catch_1c
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_9 .. :try_end_15} :catch_1c
    .catchall {:try_start_9 .. :try_end_15} :catchall_1a

    .line 1031
    nop

    .line 1041
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1031
    return v4

    .line 1041
    .end local v3    # "apexInfoList":Landroid/apex/CompressedApexInfoList;
    :catchall_1a
    move-exception v0

    goto :goto_3f

    .line 1038
    :catch_1c
    move-exception v3

    goto :goto_2c

    .line 1036
    :catch_1e
    move-exception v0

    goto :goto_37

    .line 1033
    .restart local v3    # "apexInfoList":Landroid/apex/CompressedApexInfoList;
    :cond_20
    :try_start_20
    invoke-static {}, Lcom/android/server/pm/ApexManager;->getInstance()Lcom/android/server/pm/ApexManager;

    move-result-object v5

    .line 1034
    .local v5, "apexManager":Lcom/android/server/pm/ApexManager;
    invoke-virtual {v5, v3}, Lcom/android/server/pm/ApexManager;->reserveSpaceForCompressedApex(Landroid/apex/CompressedApexInfoList;)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_1e
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_27} :catch_1c
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_20 .. :try_end_27} :catch_1c
    .catchall {:try_start_20 .. :try_end_27} :catchall_1a

    .line 1035
    nop

    .line 1041
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1035
    return v4

    .line 1038
    .end local v3    # "apexInfoList":Landroid/apex/CompressedApexInfoList;
    .end local v5    # "apexManager":Lcom/android/server/pm/ApexManager;
    :goto_2c
    nop

    .line 1039
    .local v3, "e":Ljava/lang/Exception;
    :try_start_2d
    const-string v4, "Failed to reserve space for compressed apex: "

    invoke-static {v0, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_32
    .catchall {:try_start_2d .. :try_end_32} :catchall_1a

    .line 1041
    nop

    .end local v3    # "e":Ljava/lang/Exception;
    :goto_33
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1042
    goto :goto_3d

    .line 1036
    :goto_37
    nop

    .line 1037
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_38
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_1a

    .line 1041
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_33

    .line 1043
    :goto_3d
    const/4 v0, 0x0

    return v0

    .line 1041
    :goto_3f
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1042
    throw v0
.end method

.method public clearBcb()Z
    .registers 4

    .line 518
    sget-object v0, Lcom/android/server/recoverysystem/RecoverySystemService;->sRequestLock:Ljava/lang/Object;

    monitor-enter v0

    .line 519
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_5
    invoke-direct {p0, v1, v2}, Lcom/android/server/recoverysystem/RecoverySystemService;->setupOrClearBcb(ZLjava/lang/String;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 520
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public clearLskf(Ljava/lang/String;)Z
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;

    .line 743
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->enforcePermissionForResumeOnReboot()V

    .line 744
    const/4 v0, 0x0

    const-string v1, "RecoverySystemService"

    if-nez p1, :cond_e

    .line 745
    const-string v2, "Missing packageName when clearing lskf."

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 746
    return v0

    .line 750
    :cond_e
    invoke-direct {p0, p1}, Lcom/android/server/recoverysystem/RecoverySystemService;->updateRoRPreparationStateOnClear(Ljava/lang/String;)I

    move-result v2

    .line 751
    .local v2, "action":I
    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_68

    .line 772
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported action type on clear "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 756
    :pswitch_2d
    return v3

    .line 758
    :pswitch_2e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 760
    .local v3, "origId":J
    :try_start_32
    iget-object v5, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v5}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getLockSettingsService()Lcom/android/internal/widget/LockSettingsInternal;

    move-result-object v5

    .line 761
    .local v5, "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    if-nez v5, :cond_46

    .line 762
    const-string v6, "Failed to get lock settings service, skipping clearRebootEscrow"

    invoke-static {v1, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3f
    .catchall {:try_start_32 .. :try_end_3f} :catchall_44

    .line 764
    nop

    .line 769
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 764
    return v0

    .line 769
    .end local v5    # "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    :catchall_44
    move-exception v0

    goto :goto_4e

    .line 767
    .restart local v5    # "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    :cond_46
    :try_start_46
    invoke-virtual {v5}, Lcom/android/internal/widget/LockSettingsInternal;->clearRebootEscrow()Z

    move-result v0
    :try_end_4a
    .catchall {:try_start_46 .. :try_end_4a} :catchall_44

    .line 769
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 767
    return v0

    .line 769
    .end local v5    # "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    :goto_4e
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 770
    throw v0

    .line 753
    .end local v3    # "origId":J
    :pswitch_52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RoR clear called before preparation for caller "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 754
    return v3

    nop

    :pswitch_data_68
    .packed-switch 0x0
        :pswitch_52
        :pswitch_2e
        :pswitch_2d
    .end packed-switch
.end method

.method public isLskfCaptured(Ljava/lang/String;)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;

    .line 1048
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->enforcePermissionForResumeOnReboot()V

    .line 1050
    monitor-enter p0

    .line 1051
    :try_start_4
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mCallerPreparedForReboot:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 1052
    .local v0, "captured":Z
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_27

    .line 1054
    if-nez v0, :cond_25

    .line 1055
    const-string v1, "RecoverySystemService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Reboot requested before prepare completed for caller "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1057
    const/4 v1, 0x0

    return v1

    .line 1059
    :cond_25
    const/4 v1, 0x1

    return v1

    .line 1052
    .end local v0    # "captured":Z
    :catchall_27
    move-exception v0

    :try_start_28
    monitor-exit p0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    throw v0
.end method

.method public onPreparedForReboot(Z)V
    .registers 2
    .param p1, "ready"    # Z

    .line 707
    if-nez p1, :cond_3

    .line 708
    return-void

    .line 710
    :cond_3
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->updateRoRPreparationStateOnPreparedForReboot()V

    .line 711
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->reportMetricsOnPreparedForReboot()V

    .line 712
    return-void
.end method

.method public onShellCommand(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)V
    .registers 19
    .param p1, "in"    # Ljava/io/FileDescriptor;
    .param p2, "out"    # Ljava/io/FileDescriptor;
    .param p3, "err"    # Ljava/io/FileDescriptor;
    .param p4, "args"    # [Ljava/lang/String;
    .param p5, "callback"    # Landroid/os/ShellCallback;
    .param p6, "resultReceiver"    # Landroid/os/ResultReceiver;

    .line 1258
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->enforceShell()V

    .line 1259
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1261
    .local v1, "origId":J
    :try_start_7
    new-instance v3, Lcom/android/server/recoverysystem/RecoverySystemShellCommand;
    :try_end_9
    .catchall {:try_start_7 .. :try_end_9} :catchall_21

    move-object v11, p0

    :try_start_a
    invoke-direct {v3, p0}, Lcom/android/server/recoverysystem/RecoverySystemShellCommand;-><init>(Lcom/android/server/recoverysystem/RecoverySystemService;)V

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    invoke-virtual/range {v3 .. v10}, Landroid/os/ShellCommand;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)I
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_1f

    .line 1264
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1265
    nop

    .line 1266
    return-void

    .line 1264
    :catchall_1f
    move-exception v0

    goto :goto_23

    :catchall_21
    move-exception v0

    move-object v11, p0

    :goto_23
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1265
    throw v0
.end method

.method onSystemServicesReady()V
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 422
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v0}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getLockSettingsService()Lcom/android/internal/widget/LockSettingsInternal;

    move-result-object v0

    .line 423
    .local v0, "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    if-nez v0, :cond_10

    .line 424
    const-string v1, "RecoverySystemService"

    const-string v2, "Failed to get lock settings service, skipping set RebootEscrowListener"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    return-void

    .line 428
    :cond_10
    invoke-virtual {v0, p0}, Lcom/android/internal/widget/LockSettingsInternal;->setRebootEscrowListener(Lcom/android/internal/widget/RebootEscrowListener;)V

    .line 429
    return-void
.end method

.method public rebootRecoveryWithCommand(Ljava/lang/String;)V
    .registers 6
    .param p1, "command"    # Ljava/lang/String;

    .line 535
    const/4 v0, 0x1

    if-eqz p1, :cond_d

    const-string v1, "--wipe_data"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    move v1, v0

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    .line 536
    .local v1, "isForcedWipe":Z
    :goto_e
    sget-object v2, Lcom/android/server/recoverysystem/RecoverySystemService;->sRequestLock:Ljava/lang/Object;

    monitor-enter v2

    .line 537
    :try_start_11
    invoke-direct {p0, v0, p1}, Lcom/android/server/recoverysystem/RecoverySystemService;->setupOrClearBcb(ZLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 538
    const-string v0, "RecoverySystemService"

    const-string/jumbo v3, "rebootRecoveryWithCommand failed to setup BCB"

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    monitor-exit v2

    return-void

    .line 551
    :catchall_21
    move-exception v0

    goto :goto_36

    .line 542
    :cond_23
    if-eqz v1, :cond_28

    .line 543
    invoke-static {}, Lcom/android/server/recoverysystem/RecoverySystemService;->deleteSecrets()V

    .line 549
    :cond_28
    iget-object v0, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v0}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getPowerManager()Landroid/os/PowerManager;

    move-result-object v0

    .line 550
    .local v0, "pm":Landroid/os/PowerManager;
    const-string/jumbo v3, "recovery"

    invoke-virtual {v0, v3}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    .line 551
    .end local v0    # "pm":Landroid/os/PowerManager;
    monitor-exit v2

    .line 552
    return-void

    .line 551
    :goto_36
    monitor-exit v2
    :try_end_37
    .catchall {:try_start_11 .. :try_end_37} :catchall_21

    throw v0
.end method

.method public rebootWithLskf(Ljava/lang/String;Ljava/lang/String;Z)I
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "reason"    # Ljava/lang/String;
    .param p3, "slotSwitch"    # Z

    .line 970
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->enforcePermissionForResumeOnReboot()V

    .line 971
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/recoverysystem/RecoverySystemService;->rebootWithLskfImpl(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v0

    return v0
.end method

.method public rebootWithLskfAssumeSlotSwitch(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "reason"    # Ljava/lang/String;
    .annotation build Landroid/annotation/EnforcePermission;
        value = "android.permission.RECOVERY"
    .end annotation

    .line 963
    invoke-virtual {p0}, Landroid/os/IRecoverySystem$Stub;->rebootWithLskfAssumeSlotSwitch_enforcePermission()V

    .line 964
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/recoverysystem/RecoverySystemService;->rebootWithLskfImpl(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v0

    return v0
.end method

.method public requestLskf(Ljava/lang/String;Landroid/content/IntentSender;)Z
    .registers 10
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "intentSender"    # Landroid/content/IntentSender;

    .line 613
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->enforcePermissionForResumeOnReboot()V

    .line 615
    const-string v0, "RecoverySystemService"

    const/4 v1, 0x0

    if-nez p1, :cond_e

    .line 616
    const-string v2, "Missing packageName when requesting lskf."

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 617
    return v1

    .line 620
    :cond_e
    invoke-direct {p0, p1, p2}, Lcom/android/server/recoverysystem/RecoverySystemService;->updateRoRPreparationStateOnNewRequest(Ljava/lang/String;Landroid/content/IntentSender;)I

    move-result v2

    .line 622
    .local v2, "action":I
    invoke-direct {p0, p1, v2}, Lcom/android/server/recoverysystem/RecoverySystemService;->reportMetricsOnRequestLskf(Ljava/lang/String;I)V

    .line 624
    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_64

    .line 650
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported action type on new request "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 630
    :pswitch_30
    return v3

    .line 627
    :pswitch_31
    invoke-direct {p0, p2}, Lcom/android/server/recoverysystem/RecoverySystemService;->sendPreparedForRebootIntentIfNeeded(Landroid/content/IntentSender;)V

    .line 628
    return v3

    .line 632
    :pswitch_35
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    .line 634
    .local v4, "origId":J
    :try_start_39
    iget-object v6, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v6}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getLockSettingsService()Lcom/android/internal/widget/LockSettingsInternal;

    move-result-object v6

    .line 635
    .local v6, "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    if-nez v6, :cond_4d

    .line 636
    const-string v3, "Failed to get lock settings service, skipping prepareRebootEscrow"

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catchall {:try_start_39 .. :try_end_46} :catchall_4b

    .line 638
    nop

    .line 647
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 638
    return v1

    .line 647
    .end local v6    # "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    :catchall_4b
    move-exception v0

    goto :goto_60

    .line 641
    .restart local v6    # "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    :cond_4d
    :try_start_4d
    invoke-virtual {v6}, Lcom/android/internal/widget/LockSettingsInternal;->prepareRebootEscrow()Z

    move-result v0

    if-nez v0, :cond_5b

    .line 642
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->clearRoRPreparationState()V
    :try_end_56
    .catchall {:try_start_4d .. :try_end_56} :catchall_4b

    .line 643
    nop

    .line 647
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 643
    return v1

    .line 645
    :cond_5b
    nop

    .line 647
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 645
    return v3

    .line 647
    .end local v6    # "lockSettings":Lcom/android/internal/widget/LockSettingsInternal;
    :goto_60
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 648
    throw v0

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_35
        :pswitch_31
        :pswitch_30
    .end packed-switch
.end method

.method public setupBcb(Ljava/lang/String;)Z
    .registers 4
    .param p1, "command"    # Ljava/lang/String;

    .line 526
    sget-object v0, Lcom/android/server/recoverysystem/RecoverySystemService;->sRequestLock:Ljava/lang/Object;

    monitor-enter v0

    .line 527
    const/4 v1, 0x1

    :try_start_4
    invoke-direct {p0, v1, p1}, Lcom/android/server/recoverysystem/RecoverySystemService;->setupOrClearBcb(ZLjava/lang/String;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 528
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public uncrypt(Ljava/lang/String;Landroid/os/IRecoverySystemProgressListener;)Z
    .registers 12
    .param p1, "filename"    # Ljava/lang/String;
    .param p2, "listener"    # Landroid/os/IRecoverySystemProgressListener;

    .line 435
    sget-object v0, Lcom/android/server/recoverysystem/RecoverySystemService;->sRequestLock:Ljava/lang/Object;

    monitor-enter v0

    .line 436
    :try_start_3
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.RECOVERY"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    invoke-direct {p0}, Lcom/android/server/recoverysystem/RecoverySystemService;->checkAndWaitForUncryptService()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1f

    .line 439
    const-string v1, "RecoverySystemService"

    const-string/jumbo v3, "uncrypt service is unavailable."

    invoke-static {v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    monitor-exit v0

    return v2

    .line 512
    :catchall_1c
    move-exception v1

    goto/16 :goto_117

    .line 445
    :cond_1f
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v1}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->uncryptPackageFileDelete()Z
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_1c

    .line 447
    :try_start_24
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v1}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getUncryptPackageFileWriter()Ljava/io/FileWriter;

    move-result-object v1
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_2a} :catch_e4
    .catchall {:try_start_24 .. :try_end_2a} :catchall_1c

    .line 448
    .local v1, "uncryptFile":Ljava/io/FileWriter;
    :try_start_2a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_3e
    .catchall {:try_start_2a .. :try_end_3e} :catchall_e6

    .line 449
    :try_start_3e
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_41} :catch_e4
    .catchall {:try_start_3e .. :try_end_41} :catchall_1c

    .line 453
    .end local v1    # "uncryptFile":Ljava/io/FileWriter;
    nop

    .line 456
    :try_start_42
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    const-string v3, "ctl.start"

    const-string/jumbo v4, "uncrypt"

    invoke-virtual {v1, v3, v4}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->systemPropertiesSet(Ljava/lang/String;Ljava/lang/String;)V

    .line 459
    iget-object v1, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    invoke-virtual {v1}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->connectService()Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;

    move-result-object v1

    .line 460
    .local v1, "socket":Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;
    if-nez v1, :cond_5d

    .line 461
    const-string v3, "RecoverySystemService"

    const-string v4, "Failed to connect to uncrypt socket"

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_42 .. :try_end_5c} :catchall_1c

    return v2

    .line 467
    :cond_5d
    const/high16 v3, -0x80000000

    .line 469
    .local v3, "lastStatus":I
    :goto_5f
    :try_start_5f
    invoke-virtual {v1}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->getPercentageUncrypted()I

    move-result v4

    .line 471
    .local v4, "status":I
    if-ne v4, v3, :cond_6a

    const/high16 v5, -0x80000000

    if-eq v3, v5, :cond_6a

    .line 472
    goto :goto_5f

    .line 474
    :cond_6a
    move v3, v4

    .line 476
    if-ltz v4, :cond_b1

    const/16 v5, 0x64

    if-gt v4, v5, :cond_b1

    .line 478
    const-string v6, "RecoverySystemService"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "uncrypt read status: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_5f .. :try_end_88} :catch_90
    .catchall {:try_start_5f .. :try_end_88} :catchall_8e

    .line 479
    if-eqz p2, :cond_9a

    .line 481
    :try_start_8a
    invoke-interface {p2, v4}, Landroid/os/IRecoverySystemProgressListener;->onProgress(I)V
    :try_end_8d
    .catch Landroid/os/RemoteException; {:try_start_8a .. :try_end_8d} :catch_92
    .catch Ljava/io/IOException; {:try_start_8a .. :try_end_8d} :catch_90
    .catchall {:try_start_8a .. :try_end_8d} :catchall_8e

    .line 484
    goto :goto_9a

    .line 508
    .end local v3    # "lastStatus":I
    .end local v4    # "status":I
    :catchall_8e
    move-exception v2

    goto :goto_df

    .line 504
    :catch_90
    move-exception v3

    goto :goto_d1

    .line 482
    .restart local v3    # "lastStatus":I
    .restart local v4    # "status":I
    :catch_92
    move-exception v6

    .line 483
    .local v6, "ignored":Landroid/os/RemoteException;
    :try_start_93
    const-string v7, "RecoverySystemService"

    const-string v8, "RemoteException when posting progress"

    invoke-static {v7, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    .end local v6    # "ignored":Landroid/os/RemoteException;
    :cond_9a
    :goto_9a
    if-ne v4, v5, :cond_af

    .line 487
    const-string v5, "RecoverySystemService"

    const-string/jumbo v6, "uncrypt successfully finished."

    invoke-static {v5, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    invoke-virtual {v1}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->sendAck()V
    :try_end_a7
    .catch Ljava/io/IOException; {:try_start_93 .. :try_end_a7} :catch_90
    .catchall {:try_start_93 .. :try_end_a7} :catchall_8e

    .line 492
    nop

    .line 508
    .end local v3    # "lastStatus":I
    .end local v4    # "status":I
    :try_start_a8
    invoke-virtual {v1}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->close()V

    .line 509
    nop

    .line 511
    monitor-exit v0
    :try_end_ad
    .catchall {:try_start_a8 .. :try_end_ad} :catchall_1c

    const/4 v0, 0x1

    return v0

    .line 486
    .restart local v3    # "lastStatus":I
    .restart local v4    # "status":I
    :cond_af
    nop

    .line 503
    .end local v4    # "status":I
    goto :goto_5f

    .line 496
    .restart local v4    # "status":I
    :cond_b1
    :try_start_b1
    const-string v5, "RecoverySystemService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "uncrypt failed with status: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    invoke-virtual {v1}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->sendAck()V
    :try_end_cb
    .catch Ljava/io/IOException; {:try_start_b1 .. :try_end_cb} :catch_90
    .catchall {:try_start_b1 .. :try_end_cb} :catchall_8e

    .line 501
    nop

    .line 508
    :try_start_cc
    invoke-virtual {v1}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->close()V

    monitor-exit v0
    :try_end_d0
    .catchall {:try_start_cc .. :try_end_d0} :catchall_1c

    .line 501
    return v2

    .line 504
    .end local v3    # "lastStatus":I
    .end local v4    # "status":I
    :goto_d1
    nop

    .line 505
    .local v3, "e":Ljava/io/IOException;
    :try_start_d2
    const-string v4, "RecoverySystemService"

    const-string v5, "IOException when reading status: "

    invoke-static {v4, v5, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_d9
    .catchall {:try_start_d2 .. :try_end_d9} :catchall_8e

    .line 506
    nop

    .line 508
    :try_start_da
    invoke-virtual {v1}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->close()V

    monitor-exit v0

    .line 506
    return v2

    .line 508
    .end local v3    # "e":Ljava/io/IOException;
    :goto_df
    invoke-virtual {v1}, Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;->close()V

    .line 509
    nop

    .end local p0    # "this":Lcom/android/server/recoverysystem/RecoverySystemService;
    .end local p1    # "filename":Ljava/lang/String;
    .end local p2    # "listener":Landroid/os/IRecoverySystemProgressListener;
    throw v2
    :try_end_e4
    .catchall {:try_start_da .. :try_end_e4} :catchall_1c

    .line 449
    .end local v1    # "socket":Lcom/android/server/recoverysystem/RecoverySystemService$UncryptSocket;
    .restart local p0    # "this":Lcom/android/server/recoverysystem/RecoverySystemService;
    .restart local p1    # "filename":Ljava/lang/String;
    .restart local p2    # "listener":Landroid/os/IRecoverySystemProgressListener;
    :catch_e4
    move-exception v1

    goto :goto_f3

    .line 447
    .local v1, "uncryptFile":Ljava/io/FileWriter;
    :catchall_e6
    move-exception v3

    if-eqz v1, :cond_f1

    :try_start_e9
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_ec
    .catchall {:try_start_e9 .. :try_end_ec} :catchall_ed

    goto :goto_f1

    :catchall_ed
    move-exception v4

    :try_start_ee
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f1
    :goto_f1
    nop

    .end local p0    # "this":Lcom/android/server/recoverysystem/RecoverySystemService;
    .end local p1    # "filename":Ljava/lang/String;
    .end local p2    # "listener":Landroid/os/IRecoverySystemProgressListener;
    throw v3
    :try_end_f3
    .catch Ljava/io/IOException; {:try_start_ee .. :try_end_f3} :catch_e4
    .catchall {:try_start_ee .. :try_end_f3} :catchall_1c

    .line 449
    .end local v1    # "uncryptFile":Ljava/io/FileWriter;
    .restart local p0    # "this":Lcom/android/server/recoverysystem/RecoverySystemService;
    .restart local p1    # "filename":Ljava/lang/String;
    .restart local p2    # "listener":Landroid/os/IRecoverySystemProgressListener;
    :goto_f3
    nop

    .line 450
    .local v1, "e":Ljava/io/IOException;
    :try_start_f4
    const-string v3, "RecoverySystemService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "IOException when writing \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/recoverysystem/RecoverySystemService;->mInjector:Lcom/android/server/recoverysystem/RecoverySystemService$Injector;

    .line 451
    invoke-virtual {v5}, Lcom/android/server/recoverysystem/RecoverySystemService$Injector;->getUncryptPackageFileName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 450
    invoke-static {v3, v4, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 452
    monitor-exit v0

    return v2

    .line 512
    .end local v1    # "e":Ljava/io/IOException;
    :goto_117
    monitor-exit v0
    :try_end_118
    .catchall {:try_start_f4 .. :try_end_118} :catchall_1c

    throw v1
.end method
