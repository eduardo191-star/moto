.class public Lcom/android/server/pm/PackageManagerService;
.super Ljava/lang/Object;
.source "PackageManagerService.java"

# interfaces
.implements Lcom/android/server/pm/ITnPackageManagerInner;
.implements Lcom/android/server/pm/PackageSender;
.implements Landroid/content/pm/TestUtilityService;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/PackageManagerService$Snapshot;,
        Lcom/android/server/pm/PackageManagerService$DefaultSystemWrapper;,
        Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;,
        Lcom/android/server/pm/PackageManagerService$PackageManagerInternalImpl;,
        Lcom/android/server/pm/PackageManagerService$FindPreferredActivityBodyResult;,
        Lcom/android/server/pm/PackageManagerService$PackageStartability;,
        Lcom/android/server/pm/PackageManagerService$ScanFlags;
    }
.end annotation


# static fields
.field public static final APP_METADATA_FILE_NAME:Ljava/lang/String; = "app.metadata"

.field private static final BACKGROUND_HANDLER_CALLBACK:Landroid/os/Handler$Callback;

.field private static final BLUETOOTH_UID:I = 0x3ea

.field public static BOOST_THREAD_SUPPORTED_PROPERTY:Z = false

.field private static final BROADCAST_DELAY:J = 0x3e8L

.field private static final BROADCAST_DELAY_DURING_STARTUP:J = 0x2710L

.field static final CHECK_PENDING_INTEGRITY_VERIFICATION:I = 0x1a

.field static final CHECK_PENDING_VERIFICATION:I = 0x10

.field private static final COMPANION_PACKAGE_NAME:Ljava/lang/String; = "com.android.companiondevicemanager"

.field public static final COMPRESSED_EXTENSION:Ljava/lang/String; = ".gz"

.field public static DEBUG_ABI_SELECTION:Z = false

.field public static DEBUG_APP_DATA:Z = false

.field public static DEBUG_ART_STATSLOG:Z = false

.field public static DEBUG_BACKUP:Z = false

.field public static DEBUG_BROADCASTS:Z = false

.field public static final DEBUG_COMPRESSION:Z

.field public static DEBUG_DEXOPT:Z = false

.field public static DEBUG_DOMAIN_VERIFICATION:Z = false

.field public static DEBUG_INSTALL:Z = false

.field public static DEBUG_INSTANT:Z = false

.field public static DEBUG_INTENT_MATCHING:Z = false

.field public static DEBUG_PACKAGE_INFO:Z = false

.field public static DEBUG_PACKAGE_SCANNING:Z = false

.field public static DEBUG_PERMISSIONS:Z = false

.field private static final DEBUG_PER_UID_READ_TIMEOUTS:Z = false

.field public static DEBUG_PREFERRED:Z = false

.field public static DEBUG_REMOVE:Z = false

.field public static DEBUG_SETTINGS:Z = false

.field public static DEBUG_SHARED_LIBRARIES:Z = false

.field public static DEBUG_UPGRADE:Z = false

.field public static DEBUG_VERIFY:Z = false

.field static final DEFAULT_FILE_ACCESS_MODE:I = 0x1a4

.field static final DEFAULT_NATIVE_LIBRARY_FILE_ACCESS_MODE:I = 0x1ed

.field static final DEFAULT_UNUSED_STATIC_SHARED_LIB_MIN_CACHE_PERIOD:J

.field static final DEFAULT_VERIFICATION_RESPONSE:I = 0x1

.field static final DEFERRED_NO_KILL_INSTALL_OBSERVER:I = 0x18

.field private static final DEFERRED_NO_KILL_INSTALL_OBSERVER_DELAY_MS:I = 0x1f4

.field static final DEFERRED_NO_KILL_POST_DELETE:I = 0x17

.field private static final DEFERRED_NO_KILL_POST_DELETE_DELAY_MS:I = 0xbb8

.field private static final DEFERRED_NO_KILL_POST_DELETE_DELAY_MS_EXTENDED:J

.field static final DEFERRED_PENDING_KILL_INSTALL_OBSERVER:I = 0x1d

.field private static final DEFERRED_PENDING_KILL_INSTALL_OBSERVER_DELAY_MS:I = 0x3e8

.field static final DOMAIN_VERIFICATION:I = 0x1b

.field static final EMPTY_INT_ARRAY:[I

.field private static final EMPTY_PER_UID_READ_TIMEOUTS_ARRAY:[Landroid/os/incremental/PerUidReadTimeouts;

.field private static final ENABLE_BOOST:Z = false

.field static final ENABLE_ROLLBACK_STATUS:I = 0x15

.field static final ENABLE_ROLLBACK_TIMEOUT:I = 0x16

.field static final HIDE_EPHEMERAL_APIS:Z = false

.field static final INSTANT_APP_RESOLUTION_PHASE_TWO:I = 0x14

.field static final INTEGRITY_VERIFICATION_COMPLETE:I = 0x19

.field private static final LOG_UID:I = 0x3ef

.field public static final MIN_INSTALLABLE_TARGET_SDK:I

.field private static final NETWORKSTACK_UID:I = 0x431

.field private static final NFC_UID:I = 0x403

.field static final PACKAGE_MIME_TYPE:Ljava/lang/String; = "application/vnd.android.package-archive"

.field static final PACKAGE_SCHEME:Ljava/lang/String; = "package"

.field public static final PACKAGE_STARTABILITY_DIRECT_BOOT_UNSUPPORTED:I = 0x4

.field public static final PACKAGE_STARTABILITY_FROZEN:I = 0x3

.field public static final PACKAGE_STARTABILITY_NOT_FOUND:I = 0x1

.field public static final PACKAGE_STARTABILITY_NOT_SYSTEM:I = 0x2

.field public static final PACKAGE_STARTABILITY_OK:I = 0x0

.field static final PACKAGE_VERIFIED:I = 0xf

.field public static final PLATFORM_PACKAGE_NAME:Ljava/lang/String; = "android"

.field static final POST_INSTALL:I = 0x9

.field static final PRECOMPILE_LAYOUTS:Ljava/lang/String; = "pm.precompile_layouts"

.field private static final PROPERTY_DEFERRED_NO_KILL_POST_DELETE_DELAY_MS_EXTENDED:Ljava/lang/String; = "deferred_no_kill_post_delete_delay_ms_extended"

.field private static final PROPERTY_INCFS_DEFAULT_TIMEOUTS:Ljava/lang/String; = "incfs_default_timeouts"

.field private static final PROPERTY_IS_PRE_APPROVAL_REQUEST_AVAILABLE:Ljava/lang/String; = "is_preapproval_available"

.field private static final PROPERTY_IS_UPDATE_OWNERSHIP_ENFORCEMENT_AVAILABLE:Ljava/lang/String; = "is_update_ownership_enforcement_available"

.field private static final PROPERTY_KNOWN_DIGESTERS_LIST:Ljava/lang/String; = "known_digesters_list"

.field private static final PRUNE_UNUSED_SHARED_LIBRARIES_DELAY:J

.field static final PRUNE_UNUSED_STATIC_SHARED_LIBRARIES:I = 0x1c

.field private static final RADIO_UID:I = 0x3e9

.field static final RANDOM_CODEPATH_PREFIX:C = '-'

.field static final RANDOM_DIR_PREFIX:Ljava/lang/String; = "~~"

.field public static final REASON_AB_OTA:I = 0xa

.field public static final REASON_BACKGROUND_DEXOPT:I = 0x9

.field public static final REASON_BOOT_AFTER_MAINLINE_UPDATE:I = 0xd

.field public static final REASON_BOOT_AFTER_OTA:I = 0x1

.field public static final REASON_CMDLINE:I = 0xc

.field public static final REASON_FIRST_BOOT:I = 0x0

.field public static final REASON_INACTIVE_PACKAGE_DOWNGRADE:I = 0xb

.field public static final REASON_INSTALL:I = 0x3

.field public static final REASON_INSTALL_BULK:I = 0x5

.field public static final REASON_INSTALL_BULK_DOWNGRADED:I = 0x7

.field public static final REASON_INSTALL_BULK_SECONDARY:I = 0x6

.field public static final REASON_INSTALL_BULK_SECONDARY_DOWNGRADED:I = 0x8

.field public static final REASON_INSTALL_FAST:I = 0x4

.field public static final REASON_LAST:I = 0xe

.field public static final REASON_POST_BOOT:I = 0x2

.field public static final REASON_SHARED:I = 0xe

.field private static final REQUIRED_VERIFIERS_MAX_COUNT:I = 0x2

.field static final SCAN_AS_APEX:I = 0x4000000

.field public static final SCAN_AS_APK_IN_APEX:I = 0x800000

.field static final SCAN_AS_FACTORY:I = 0x2000000

.field static final SCAN_AS_FULL_APP:I = 0x4000

.field static final SCAN_AS_INSTANT_APP:I = 0x2000

.field static final SCAN_AS_ODM:I = 0x400000

.field static final SCAN_AS_OEM:I = 0x40000

.field public static final SCAN_AS_PRIVILEGED:I = 0x20000

.field public static final SCAN_AS_PRODUCT:I = 0x100000

.field static final SCAN_AS_STOPPED_SYSTEM_APP:I = 0x8000000

.field public static final SCAN_AS_SYSTEM:I = 0x10000

.field static final SCAN_AS_SYSTEM_EXT:I = 0x200000

.field public static final SCAN_AS_VENDOR:I = 0x80000

.field static final SCAN_AS_VIRTUAL_PRELOAD:I = 0x8000

.field static final SCAN_BOOTING:I = 0x10

.field static final SCAN_DONT_KILL_APP:I = 0x400

.field static final SCAN_DROP_CACHE:I = 0x1000000

.field static final SCAN_FIRST_BOOT_OR_UPGRADE:I = 0x1000

.field static final SCAN_FORCE_INSTALL:I = 0x40000000

.field static final SCAN_IGNORE_FROZEN:I = 0x800

.field static final SCAN_INITIAL:I = 0x200

.field static final SCAN_MOVE:I = 0x100

.field static final SCAN_NEW_INSTALL:I = 0x4

.field public static final SCAN_NO_DEX:I = 0x1

.field static final SCAN_REQUIRE_KNOWN:I = 0x80

.field static final SCAN_UPDATE_SIGNATURE:I = 0x2

.field static final SCAN_UPDATE_TIME:I = 0x8

.field static final SEND_PENDING_BROADCAST:I = 0x1

.field private static final SE_UID:I = 0x42c

.field static final SHELL_PACKAGE_NAME:Ljava/lang/String; = "com.android.shell"

.field private static final SHELL_UID:I = 0x7d0

.field private static final STATIC_SHARED_LIB_DELIMITER:Ljava/lang/String; = "_"

.field public static final STUB_SUFFIX:Ljava/lang/String; = "-Stub"

.field public static final SYSTEM_PARTITIONS:Ljava/util/List;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/server/pm/ScanPartition;",
            ">;"
        }
    .end annotation
.end field

.field static final TAG:Ljava/lang/String; = "PackageManager"

.field private static final THROW_EXCEPTION_ON_REQUIRE_INSTALL_PACKAGES_TO_ADD_INSTALLER_PACKAGE:J = 0x8fde625L

.field public static final TRACE_SNAPSHOTS:Z = false

.field private static final UWB_UID:I = 0x43b

.field static final WATCHDOG_TIMEOUT:J = 0xdbba0L

.field static final WRITE_DIRTY_PACKAGE_RESTRICTIONS:I = 0xe

.field static final WRITE_PACKAGE_LIST:I = 0x13

.field static final WRITE_SETTINGS:I = 0xd

.field static final WRITE_SETTINGS_DELAY:I = 0x2710

.field static final WRITE_USER_PACKAGE_RESTRICTIONS:I = 0x1e

.field public static sMtkSystemServerIns:Lcom/mediatek/server/MtkSystemServer;

.field public static sPmsExt:Lcom/mediatek/server/pm/PmsExt;

.field private static final sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/android/server/pm/Computer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSnapshotPendingVersion:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static sThreadPriorityBooster:Lcom/android/server/ThreadPriorityBooster;


# instance fields
.field facebookDisableMccmnc:Ljava/lang/String;

.field facebookDisablePackageForMccmnc:Ljava/lang/String;

.field fcDisabledForMccmnc:Z

.field final mAmbientContextDetectionPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mAndroidApplication:Landroid/content/pm/ApplicationInfo;
    .annotation runtime Lcom/android/server/utils/Watched;
        manual = true
    .end annotation
.end field

.field final mApexManager:Lcom/android/server/pm/ApexManager;

.field private final mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

.field private final mAppInstallDir:Ljava/io/File;

.field final mAppPredictionServicePackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

.field final mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;
    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation
.end field

.field final mArtManagerService:Lcom/android/server/pm/dex/ArtManagerService;

.field private final mAvailableFeatures:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/content/pm/FeatureInfo;",
            ">;"
        }
    .end annotation
.end field

.field final mBackgroundHandler:Landroid/os/Handler;

.field private final mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

.field private mCacheDir:Ljava/io/File;

.field final mChangedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field final mCompilerStats:Lcom/android/server/pm/CompilerStats;

.field final mComponentResolver:Lcom/android/server/pm/resolution/ComponentResolver;
    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation
.end field

.field final mConfiguratorPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final mContext:Landroid/content/Context;

.field mCustomResolverComponentName:Landroid/content/ComponentName;

.field public final mDefParseFlags:I

.field private final mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

.field final mDefaultTextClassifierPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field public final mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

.field private mDevicePolicyManager:Landroid/app/admin/IDevicePolicyManager;

.field private final mDexManager:Lcom/android/server/pm/dex/DexManager;

.field private final mDexOptHelper:Lcom/android/server/pm/DexOptHelper;

.field final mDirtyUsers:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mDistractingPackageHelper:Lcom/android/server/pm/DistractingPackageHelper;

.field private final mDomainVerificationConnection:Lcom/android/server/pm/DomainVerificationConnection;

.field final mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mDynamicCodeLogger:Lcom/android/server/pm/dex/DynamicCodeLogger;

.field private mExistingPackages:Landroid/util/ArraySet;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mExternalSourcesPolicy:Landroid/content/pm/PackageManagerInternal$ExternalSourcesPolicy;

.field final mFactoryTest:Z

.field private mFirstBoot:Z

.field private final mFreeStorageHelper:Lcom/android/server/pm/FreeStorageHelper;

.field final mFrozenPackages:Lcom/android/server/utils/WatchedArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mFrozenPackagesSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field public final mHandler:Landroid/os/Handler;

.field final mIncidentReportApproverPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final mIncrementalManager:Landroid/os/incremental/IncrementalManager;

.field private final mIncrementalVersion:Ljava/lang/String;

.field public final mInitAppsHelper:Lcom/android/server/pm/InitAppsHelper;

.field final mInitialNonStoppedSystemPackages:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

.field final mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

.field private final mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field final mInstaller:Lcom/android/server/pm/Installer;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mInstallLock"
        }
    .end annotation
.end field

.field final mInstallerService:Lcom/android/server/pm/PackageInstallerService;

.field mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;
    .annotation runtime Lcom/android/server/utils/Watched;
        manual = true
    .end annotation
.end field

.field private final mInstantAppInstallerInfo:Landroid/content/pm/ResolveInfo;
    .annotation runtime Lcom/android/server/utils/Watched;
        manual = true
    .end annotation
.end field

.field final mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;
    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation
.end field

.field final mInstantAppResolverConnection:Lcom/android/server/pm/InstantAppResolverConnection;

.field final mInstantAppResolverSettingsComponent:Landroid/content/ComponentName;

.field private final mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;
    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Landroid/content/ComponentName;",
            "Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;",
            ">;"
        }
    .end annotation
.end field

.field private final mInstrumentationSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Landroid/content/ComponentName;",
            "Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;",
            ">;>;"
        }
    .end annotation
.end field

.field final mIsEngBuild:Z

.field private final mIsPreNMR1Upgrade:Z

.field private final mIsPreQUpgrade:Z

.field private final mIsUpgrade:Z

.field private final mIsUserDebugBuild:Z

.field final mIsolatedOwners:Lcom/android/server/utils/WatchedSparseIntArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation
.end field

.field private final mIsolatedOwnersSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedSparseIntArray;",
            ">;"
        }
    .end annotation
.end field

.field private final mKeepUninstalledPackages:Landroid/util/ArraySet;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mKeepUninstalledPackages"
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

.field private final mLegacyPermissionManager:Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;

.field private mLiveComputer:Lcom/android/server/pm/ComputerLocked;

.field final mLock:Lcom/android/server/pm/PackageManagerTracedLock;

.field final mMetrics:Landroid/util/DisplayMetrics;

.field private final mModuleInfoProvider:Lcom/android/server/pm/ModuleInfoProvider;

.field private mMotoDevicePolicyManager:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

.field final mMoveCallbacks:Lcom/android/server/pm/MovePackageHelper$MoveCallbacks;

.field mNextInstallToken:I

.field private final mNextMoveId:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mNoKillInstallObservers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/InstallRequest;",
            ">;"
        }
    .end annotation
.end field

.field private final mOverlayConfig:Lcom/android/internal/content/om/OverlayConfig;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field final mOverlayConfigSignaturePackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mOverlayPathsLock:Lcom/android/server/pm/PackageManagerTracedLock;

.field final mPackageDexOptimizer:Lcom/android/server/pm/PackageDexOptimizer;

.field private final mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mPackageObserverHelper:Lcom/android/server/pm/PackageObserverHelper;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field final mPackageParserCallback:Lcom/android/internal/pm/parsing/PackageParser2$Callback;

.field private final mPackageProperty:Lcom/android/server/pm/PackageProperty;

.field private final mPackageStateMutator:Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

.field private final mPackageStateWriteLock:Lcom/android/server/pm/PackageManagerTracedLock;

.field private final mPackageUsage:Lcom/android/server/pm/PackageUsage;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field final mPackages:Lcom/android/server/utils/WatchedArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ">;"
        }
    .end annotation
.end field

.field private final mPackagesSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ">;>;"
        }
    .end annotation
.end field

.field final mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

.field final mPendingEnableRollback:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/pm/VerifyingSession;",
            ">;"
        }
    .end annotation
.end field

.field mPendingEnableRollbackToken:I

.field private final mPendingKillInstallObservers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/InstallRequest;",
            ">;"
        }
    .end annotation
.end field

.field final mPendingVerification:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/pm/PackageVerificationState;",
            ">;"
        }
    .end annotation
.end field

.field mPendingVerificationToken:I

.field mPerUidReadTimeoutsCache:[Landroid/os/incremental/PerUidReadTimeouts;

.field final mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

.field private mPlatformPackage:Lcom/android/server/pm/pkg/AndroidPackage;

.field private mPlatformPackageOverlayPaths:[Ljava/lang/String;

.field private mPlatformPackageOverlayResourceDirs:[Ljava/lang/String;

.field private final mPreferredActivityHelper:Lcom/android/server/pm/PreferredActivityHelper;

.field private mPrepareAppDataFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private final mPriorSdkVersion:I

.field final mProcessLoggingHandler:Lcom/android/server/pm/ProcessLoggingHandler;

.field mPromoteSystemApps:Z

.field final mProtectedBroadcasts:Landroid/util/ArraySet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProtectedBroadcasts"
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

.field final mProtectedPackages:Lcom/android/server/pm/ProtectedPackages;

.field final mRecentsPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field mReleaseOnSystemReady:Ljava/util/List;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private final mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

.field private mReplacedResolverPackageOverlayPaths:[Ljava/lang/String;

.field private mReplacedResolverPackageOverlayResourceDirs:[Ljava/lang/String;

.field final mRequiredInstallerPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field final mRequiredPermissionControllerPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mRequiredSdkSandboxPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field final mRequiredUninstallerPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field final mRequiredVerifierPackages:[Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mResolveActivity:Landroid/content/pm/ActivityInfo;
    .annotation runtime Lcom/android/server/utils/Watched;
        manual = true
    .end annotation
.end field

.field mResolveComponentName:Landroid/content/ComponentName;
    .annotation runtime Lcom/android/server/utils/Watched;
        manual = true
    .end annotation
.end field

.field private final mResolveInfo:Landroid/content/pm/ResolveInfo;

.field private final mResolveIntentHelper:Lcom/android/server/pm/ResolveIntentHelper;

.field private mResolverReplaced:Z

.field final mRetailDemoPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final mRunningInstalls:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/pm/InstallRequest;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mSafeMode:Z
    .annotation runtime Lcom/android/server/utils/Watched;
        manual = true
    .end annotation
.end field

.field private final mSdkVersion:I

.field private final mSeparateProcesses:[Ljava/lang/String;

.field private mServiceStartWithDelay:J

.field final mServicesExtensionPackageName:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final mSettings:Lcom/android/server/pm/Settings;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation
.end field

.field final mSetupWizardPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;
    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation
.end field

.field final mSharedSystemSharedLibraryPackageName:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final mShouldStopSystemPackagesByDefault:Z

.field private final mSnapshotLock:Ljava/lang/Object;

.field private final mSnapshotStatistics:Lcom/android/server/pm/SnapshotStatistics;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mStorageEventHelper:Lcom/android/server/pm/StorageEventHelper;

.field final mStorageManagerPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mSuspendPackageHelper:Lcom/android/server/pm/SuspendPackageHelper;

.field private volatile mSystemReady:Z
    .annotation runtime Lcom/android/server/utils/Watched;
        manual = true
    .end annotation
.end field

.field final mSystemTextClassifierPackageName:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mTestUtilityService:Landroid/content/pm/TestUtilityService;

.field final mTnPMSEx:Lcom/android/server/pm/ITnPackageManagerServiceEx;

.field final mTransferredPackages:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mUserManager:Lcom/android/server/pm/UserManagerService;

.field final mUserNeedsBadging:Lcom/android/server/pm/UserNeedsBadgingCache;

.field private final mWatcher:Lcom/android/server/utils/Watcher;

.field final mWearableSensingPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mWebInstantAppsDisabled:Lcom/android/server/utils/WatchedSparseBooleanArray;
    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation
.end field

.field public final sMccmncReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$-NPTrj2eCRYgGaNI4Bn3vIuMX74()Lcom/android/server/pm/UserManagerInternal;
    .registers 1

    .line 0
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->lambda$main$24()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$0nte7MdZ5qleYqJW9gySssCz210(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$42(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1roar6Zdcdy-y62z9b41Rn4mf7Q(ILandroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;Lcom/android/server/pm/pkg/mutate/PackageStateWrite;)V
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/server/pm/PackageManagerService;->lambda$updateComponentLabelIcon$49(ILandroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;Lcom/android/server/pm/pkg/mutate/PackageStateWrite;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2KsA-aPUNaYcsZR_Wk4UJWFlDSI(Ljava/lang/String;Lcom/android/server/pm/pkg/mutate/PackageStateWrite;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$41(Ljava/lang/String;Lcom/android/server/pm/pkg/mutate/PackageStateWrite;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2blUEd2sWtkL-WHi2kUO8fchdF4(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageMonitorCallbackHelper;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$40(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageMonitorCallbackHelper;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3F5NDzJ-DD6MHgMNuAvD-7gcIHQ(Lcom/android/server/pm/PackageManagerService;Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$systemReady$50(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6C2rEbzpgZaw3iOfOrLVy66KAXE(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/os/Handler;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$35(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6hJyctIQsgkJERRs-N5zNRIgQc0(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/ModuleInfoProvider;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$32(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/ModuleInfoProvider;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$71TnQYElU4uPbzpSzSmZmlTceu8(Lcom/android/server/pm/PackageManagerService;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$getDevicePolicyManagementRoleHolderPackageName$47(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7nlVgQvocAWlQNg6h6uwnepsKZc(IZZLcom/android/server/pm/pkg/mutate/PackageStateWrite;)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/pm/PackageManagerService;->lambda$setPackageStoppedState$54(IZZLcom/android/server/pm/pkg/mutate/PackageStateWrite;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7xoxiLmg7cv7Ji1r999W4_Y6gx4(Lcom/android/server/pm/PackageSetting;ILjava/util/ArrayList;Lcom/android/internal/pm/pkg/component/ParsedMainComponent;)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/pm/PackageManagerService;->lambda$resetComponentEnabledSettingsIfNeededLPw$48(Lcom/android/server/pm/PackageSetting;ILjava/util/ArrayList;Lcom/android/internal/pm/pkg/component/ParsedMainComponent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$89-iFQ1aETRFz07pCfDoZj2XkuE(ILjava/util/function/Consumer;Lcom/android/server/pm/pkg/PackageStateInternal;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->lambda$forEachInstalledPackage$59(ILjava/util/function/Consumer;Lcom/android/server/pm/pkg/PackageStateInternal;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9KDajhGhgp8HH4bmxqwzkxaP2aA(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/SystemConfig;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$16(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/SystemConfig;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9_OII37aelobQ18qU4gWsxBxR1I(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/DexManager;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$18(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/DexManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9crOab9zzpbn9i-Wp07jz3lR_Bw(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;Landroid/os/Bundle;[ILandroid/util/SparseArray;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/PackageManagerService;->lambda$setPackageStoppedState$56(Ljava/lang/String;Landroid/os/Bundle;[ILandroid/util/SparseArray;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9k6NvxjYVDKUSZvcKo62GOOriaU(Landroid/content/Context;)Landroid/app/role/RoleManager;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/pm/PackageManagerService;->lambda$main$23(Landroid/content/Context;)Landroid/app/role/RoleManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$AtsdeBa8co53jl7kYt8ysrzmEo8(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/internal/pm/parsing/PackageParser2;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$29(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/internal/pm/parsing/PackageParser2;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$C7HXqWh6U1TT7eOleOZ0lbEx08c(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/app/backup/IBackupManager;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$36(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/app/backup/IBackupManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$D1qhC0Vq1nlarFiwEmz8P--QwvA(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$deletePackageIfUnused$52(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DyxwdXZ2sKAQ7C3R9fNuovxQL_c(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/resolution/ComponentResolver;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$10(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/resolution/ComponentResolver;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$F8jOsg_2O5FqusOcsSfRHBrXXm0(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/internal/pm/parsing/PackageParser2;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$27(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/internal/pm/parsing/PackageParser2;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Fq-rR8LfBmgMYhmMuIC7N1OyWg8(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/compat/PlatformCompat;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$15(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/compat/PlatformCompat;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$IYMaUxz8jNdOc7hu9N07BPpAR94(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/ApexManager;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$21(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/ApexManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$J7wmR4b1rI7AsQWIk6CS0vwx7-o(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/SharedLibrariesImpl;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$37(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/SharedLibrariesImpl;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LoanWrFkSmqmYkKKDCgWwIc_YE4(Lcom/android/server/pm/PackageManagerService;)Landroid/content/pm/PackageManagerInternal;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->lambda$requestChecksumsInternal$7()Landroid/content/pm/PackageManagerInternal;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$NUyH-5EgnH_DZTUdQCD-424kYC0(Landroid/os/Handler;)Landroid/os/Handler;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/pm/PackageManagerService;->lambda$requestChecksumsInternal$6(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$O8HeDZUQ9GpJ6cwhiCpdrTCTBg0(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/DynamicCodeLogger;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$19(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/DynamicCodeLogger;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$P1CX2Y-_asRLqMESJX_nQixjc50(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageInstallerService;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$30(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageInstallerService;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PloODw6LNtooCjm9ftxYPskCmp4(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/PackageManagerService;->lambda$notifyFirstLaunch$46(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$S_AHraOMTYO36RWTkfOC95Fk7u4(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->lambda$setPackageStoppedState$55(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$TGVvdT5zFc2ZUJzhuNjRLjeV-to(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/os/incremental/IncrementalManager;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$22(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/os/incremental/IncrementalManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$TOSLjOo66toHIjxO7ZMbDEwTH7w(Landroid/content/Context;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/CrossProfileIntentFilterHelper;
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->lambda$main$38(Landroid/content/Context;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/CrossProfileIntentFilterHelper;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Upwm2dh1ex_a2aLHMU8o4TpkYjY(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$33(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WsQevY_EOQYv9cZUCclQpmpR9Ms()Ljava/lang/Long;
    .registers 1

    .line 0
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->lambda$scheduleDeferredNoKillPostDelete$0()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$ZJ2QfcIPJYKmRlcPNiWj4ulUI9k(Lcom/android/server/pm/PackageManagerService;)Landroid/content/pm/ResolveInfo;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->lambda$new$43()Landroid/content/pm/ResolveInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_f75g844lC7Ozf7JnxVV9h1RReY(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageDexOptimizer;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$17(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageDexOptimizer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_hcRdcNV4m7RbdFoUq9CsJn0z-Y(Lcom/android/server/pm/PackageManagerService;[ILcom/android/server/pm/pkg/PackageStateInternal;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->lambda$new$45([ILcom/android/server/pm/pkg/PackageStateInternal;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bH_mp4EoWvRPx2Z5EI0yB-RwVZ0(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/UpdateOwnershipHelper;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$39(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/UpdateOwnershipHelper;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$bQRZVuEdRVB-Uauidefe8dpnH3g(Ljava/lang/String;ZLcom/android/server/pm/pkg/mutate/PackageStateMutator;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->lambda$setSystemAppHiddenUntilInstalled$53(Ljava/lang/String;ZLcom/android/server/pm/pkg/mutate/PackageStateMutator;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dWX1CfMqFuW5gEejwGW9rs6ytsE(Landroid/content/Context;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/permission/PermissionManagerServiceInternal;
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->lambda$main$11(Landroid/content/Context;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$j5KzlvWk9TTfMFAUB01t-Gg_AqU(Lcom/android/server/pm/PackageManagerService;Landroid/os/Handler;Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/pm/PackageManagerService;->lambda$requestFileChecksums$4(Landroid/os/Handler;Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jVbvRXeNW9jJcTTo7uSTYI1cLhg(Lcom/android/server/pm/verify/domain/DomainVerificationService;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->lambda$main$34(Lcom/android/server/pm/verify/domain/DomainVerificationService;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kwiKRaOHVybW9xC9D2Qm67d3_Tk(Landroid/content/Context;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/DefaultAppProvider;
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->lambda$main$25(Landroid/content/Context;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/DefaultAppProvider;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lz_MfZZvaU7VW9pQrSkTKzx71qY(ILandroid/util/ArrayMap;Ljava/util/Set;ILandroid/util/ArrayMap;Lcom/android/server/pm/pkg/mutate/PackageStateMutator;)V
    .registers 6

    .line 0
    invoke-static/range {p0 .. p5}, Lcom/android/server/pm/PackageManagerService;->lambda$setEnabledOverlayPackages$58(ILandroid/util/ArrayMap;Ljava/util/Set;ILandroid/util/ArrayMap;Lcom/android/server/pm/pkg/mutate/PackageStateMutator;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mDlZ2OW6GULM5KqFJFgQZK8VeUY(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;Landroid/content/ComponentName;)Lcom/android/server/pm/InstantAppResolverConnection;
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->lambda$main$31(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;Landroid/content/ComponentName;)Lcom/android/server/pm/InstantAppResolverConnection;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mx5cCvSWi41BPe3mVl6DECtM_ho(Lcom/android/server/pm/PackageManagerService;Landroid/os/Handler;Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/pm/PackageManagerService;->lambda$requestChecksumsInternal$8(Landroid/os/Handler;Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oKuPIpKjnh2q0ulRxEHQu6XRsGI(Lcom/android/server/pm/PackageManagerService;)Landroid/content/pm/PackageManagerInternal;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->lambda$requestFileChecksums$3()Landroid/content/pm/PackageManagerInternal;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oviSJhc44C-YTWipt-DYXgcWaWw(Lcom/android/server/pm/PackageManagerService;)Landroid/content/Context;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->lambda$requestFileChecksums$1()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$p8Ky1neiIR1xqBFc9FaPrOjt7f8(Lcom/android/server/pm/PackageManagerService;)Landroid/content/Context;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->lambda$requestChecksumsInternal$5()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$p_fPVsKBbhj2m_wyJLByZWTJmJw(Landroid/os/Handler;)Landroid/os/Handler;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/pm/PackageManagerService;->lambda$requestFileChecksums$2(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qa569joU8jc549WneTmiu0qOdLk(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/util/DisplayMetrics;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$26(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/util/DisplayMetrics;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$r6R6hXY46S5fZZ0Z8nw75riokrg(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/internal/pm/parsing/PackageParser2;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$28(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/internal/pm/parsing/PackageParser2;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rfqDjfAoksdaW4THGNCU8zxBSOc(ILandroid/content/pm/UserPackage;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$cleanUpCrossUserSuspension$51(ILandroid/content/pm/UserPackage;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$snEcqfwPqT9tDl0jSmApVq9n3_Q(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/AppsFilterImpl;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$14(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/AppsFilterImpl;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$v0fEoWHrWaJddgiWgWIYERLL2gc(Lcom/android/server/pm/PackageManagerService;)Landroid/content/pm/ActivityInfo;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->lambda$new$44()Landroid/content/pm/ActivityInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vhN5MGiSn3M9Nu8F251kgOYHSM8(Landroid/content/Context;Lcom/android/server/pm/Installer;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/UserManagerService;
    .registers 6

    .line 0
    invoke-static/range {p0 .. p5}, Lcom/android/server/pm/PackageManagerService;->lambda$main$12(Landroid/content/Context;Lcom/android/server/pm/Installer;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/UserManagerService;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vyluZ8PwrS4PHpM8CK4l3f6QOX4(Lcom/android/server/pm/verify/domain/DomainVerificationService;Landroid/os/Handler;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/Settings;
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/server/pm/PackageManagerService;->lambda$main$13(Lcom/android/server/pm/verify/domain/DomainVerificationService;Landroid/os/Handler;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/Settings;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ycLid5CfrcIKxha4GPTBH7u22Kc(I)[Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/pm/PackageManagerService;->lambda$writePendingRestrictions$9(I)[Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zM3axxaR8s8jX0Mn-eT_J8CfM4k(ILandroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;Lcom/android/server/pm/pkg/mutate/PackageStateWrite;)V
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/server/pm/PackageManagerService;->lambda$updateLabelAndIconForUser$57(ILandroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;Lcom/android/server/pm/pkg/mutate/PackageStateWrite;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zaEhG9UGZs4fgKS1GI2hlsQFu8I(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/ArtManagerService;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerService;->lambda$main$20(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/ArtManagerService;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAndroidApplication(Lcom/android/server/pm/PackageManagerService;)Landroid/content/pm/ApplicationInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mAndroidApplication:Landroid/content/pm/ApplicationInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAppDataHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/AppDataHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAppSettingsInternal(Lcom/android/server/pm/PackageManagerService;)Lcom/motorola/server/pm/AppSettingsInternal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAvailableFeatures(Lcom/android/server/pm/PackageManagerService;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mAvailableFeatures:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBroadcastHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/BroadcastHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDefaultAppProvider(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/DefaultAppProvider;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDexManager(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/DexManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDexOptHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/DexOptHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mDexOptHelper:Lcom/android/server/pm/DexOptHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDistractingPackageHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/DistractingPackageHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mDistractingPackageHelper:Lcom/android/server/pm/DistractingPackageHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDomainVerificationConnection(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/DomainVerificationConnection;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationConnection:Lcom/android/server/pm/DomainVerificationConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDynamicCodeLogger(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/DynamicCodeLogger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mDynamicCodeLogger:Lcom/android/server/pm/dex/DynamicCodeLogger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrozenPackagesSnapshot(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/utils/SnapshotCache;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mFrozenPackagesSnapshot:Lcom/android/server/utils/SnapshotCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInstallPackageHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/InstallPackageHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInstantAppInstallerInfo(Lcom/android/server/pm/PackageManagerService;)Landroid/content/pm/ResolveInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerInfo:Landroid/content/pm/ResolveInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInstrumentation(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/utils/WatchedArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInstrumentationSnapshot(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/utils/SnapshotCache;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mInstrumentationSnapshot:Lcom/android/server/utils/SnapshotCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsolatedOwnersSnapshot(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/utils/SnapshotCache;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwnersSnapshot:Lcom/android/server/utils/SnapshotCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLiveComputer(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/ComputerLocked;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mLiveComputer:Lcom/android/server/pm/ComputerLocked;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmModuleInfoProvider(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/ModuleInfoProvider;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mModuleInfoProvider:Lcom/android/server/pm/ModuleInfoProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNextMoveId(Lcom/android/server/pm/PackageManagerService;)Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mNextMoveId:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageMonitorCallbackHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageMonitorCallbackHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageObserverHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageObserverHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageObserverHelper:Lcom/android/server/pm/PackageObserverHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageProperty(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageProperty;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageProperty:Lcom/android/server/pm/PackageProperty;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageStateWriteLock(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageManagerTracedLock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateWriteLock:Lcom/android/server/pm/PackageManagerTracedLock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackagesSnapshot(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/utils/SnapshotCache;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mPackagesSnapshot:Lcom/android/server/utils/SnapshotCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPlatformPackage(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/pkg/AndroidPackage;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackage:Lcom/android/server/pm/pkg/AndroidPackage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPreferredActivityHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PreferredActivityHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mPreferredActivityHelper:Lcom/android/server/pm/PreferredActivityHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPriorSdkVersion(Lcom/android/server/pm/PackageManagerService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/pm/PackageManagerService;->mPriorSdkVersion:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequiredSdkSandboxPackage(Lcom/android/server/pm/PackageManagerService;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mRequiredSdkSandboxPackage:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmResolveActivity(Lcom/android/server/pm/PackageManagerService;)Landroid/content/pm/ActivityInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmResolveIntentHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/ResolveIntentHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveIntentHelper:Lcom/android/server/pm/ResolveIntentHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSharedLibraries(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/SharedLibrariesImpl;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSnapshotStatistics(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/SnapshotStatistics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mSnapshotStatistics:Lcom/android/server/pm/SnapshotStatistics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorageEventHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/StorageEventHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mStorageEventHelper:Lcom/android/server/pm/StorageEventHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSuspendPackageHelper(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/SuspendPackageHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mSuspendPackageHelper:Lcom/android/server/pm/SuspendPackageHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSystemReady(Lcom/android/server/pm/PackageManagerService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/pm/PackageManagerService;->mSystemReady:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTestUtilityService(Lcom/android/server/pm/PackageManagerService;)Landroid/content/pm/TestUtilityService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mTestUtilityService:Landroid/content/pm/TestUtilityService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWebInstantAppsDisabled(Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/utils/WatchedSparseBooleanArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/PackageManagerService;->mWebInstantAppsDisabled:Lcom/android/server/utils/WatchedSparseBooleanArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmSafeMode(Lcom/android/server/pm/PackageManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/pm/PackageManagerService;->mSafeMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckMotoDPMSRestriction(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;IZ)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/PackageManagerService;->checkMotoDPMSRestriction(Ljava/lang/String;IZ)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mclearApplicationUserDataLIF(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/Computer;Ljava/lang/String;I)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/PackageManagerService;->clearApplicationUserDataLIF(Lcom/android/server/pm/Computer;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$menforceAdjustRuntimePermissionsPolicyOrUpgradeRuntimePermissions(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/PackageManagerService;->enforceAdjustRuntimePermissionsPolicyOrUpgradeRuntimePermissions(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceCanSetDistractingPackageRestrictionsAsUser(Lcom/android/server/pm/PackageManagerService;IILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/PackageManagerService;->enforceCanSetDistractingPackageRestrictionsAsUser(IILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceCanSetPackagesSuspendedAsUser(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/Computer;ZLandroid/content/pm/UserPackage;IILjava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/pm/PackageManagerService;->enforceCanSetPackagesSuspendedAsUser(Lcom/android/server/pm/Computer;ZLandroid/content/pm/UserPackage;IILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceOwnerRights(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/Computer;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/PackageManagerService;->enforceOwnerRights(Lcom/android/server/pm/Computer;Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mflushPackageRestrictionsAsUserInternalLocked(Lcom/android/server/pm/PackageManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/PackageManagerService;->flushPackageRestrictionsAsUserInternalLocked(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfreezePackage(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;ILjava/lang/String;ILcom/android/server/pm/InstallRequest;Z)Lcom/android/server/pm/PackageFreezer;
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/pm/PackageManagerService;->freezePackage(Ljava/lang/String;ILjava/lang/String;ILcom/android/server/pm/InstallRequest;Z)Lcom/android/server/pm/PackageFreezer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyPackageUseInternal(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->notifyPackageUseInternal(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresetComponentEnabledSettingsIfNeededLPw(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->resetComponentEnabledSettingsIfNeededLPw(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEnabledOverlayPackages(Lcom/android/server/pm/PackageManagerService;ILandroid/util/ArrayMap;Ljava/util/Set;Ljava/util/Set;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/PackageManagerService;->setEnabledOverlayPackages(ILandroid/util/ArrayMap;Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEnabledSettings(Lcom/android/server/pm/PackageManagerService;Ljava/util/List;ILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/PackageManagerService;->setEnabledSettings(Ljava/util/List;ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateLabelAndIcon(Lcom/android/server/pm/PackageManagerService;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/PackageManagerService;->updateLabelAndIcon(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 362
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_SETTINGS:Z

    .line 363
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_PREFERRED:Z

    .line 364
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_UPGRADE:Z

    .line 365
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_DOMAIN_VERIFICATION:Z

    .line 366
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_BACKUP:Z

    .line 367
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    .line 368
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    .line 369
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_BROADCASTS:Z

    .line 370
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_INFO:Z

    .line 371
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INTENT_MATCHING:Z

    .line 372
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_SCANNING:Z

    .line 373
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_VERIFY:Z

    .line 374
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    .line 375
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_SHARED_LIBRARIES:Z

    .line 376
    sget-boolean v1, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_COMPRESSION:Z

    .line 381
    const-string/jumbo v1, "persist.sys.pm.art.statslog"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_ART_STATSLOG:Z

    .line 384
    const-string/jumbo v1, "ro.pms.boost.thread.supported"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->BOOST_THREAD_SUPPORTED_PROPERTY:Z

    .line 390
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_DEXOPT:Z

    .line 392
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_ABI_SELECTION:Z

    .line 393
    sget-boolean v1, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    .line 394
    sput-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_APP_DATA:Z

    .line 520
    new-array v1, v0, [I

    sput-object v1, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    .line 608
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->minTargetSdk24()Z

    move-result v1

    if-eqz v1, :cond_4a

    const/16 v1, 0x18

    goto :goto_4c

    :cond_4a
    const/16 v1, 0x17

    :goto_4c
    sput v1, Lcom/android/server/pm/PackageManagerService;->MIN_INSTALLABLE_TARGET_SDK:I

    .line 787
    new-instance v1, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda22;

    invoke-direct {v1}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda22;-><init>()V

    .line 788
    invoke-static {v1}, Landroid/content/pm/PackagePartitions;->getOrderedPartitions(Ljava/util/function/Function;)Ljava/util/ArrayList;

    move-result-object v1

    .line 787
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/android/server/pm/PackageManagerService;->SYSTEM_PARTITIONS:Ljava/util/List;

    .line 795
    new-array v0, v0, [Landroid/os/incremental/PerUidReadTimeouts;

    sput-object v0, Lcom/android/server/pm/PackageManagerService;->EMPTY_PER_UID_READ_TIMEOUTS_ARRAY:[Landroid/os/incremental/PerUidReadTimeouts;

    .line 980
    sget-object v0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    .line 981
    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/pm/PackageManagerService;->DEFERRED_NO_KILL_POST_DELETE_DELAY_MS_EXTENDED:J

    .line 991
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    .line 992
    const-wide/16 v1, 0x3

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/pm/PackageManagerService;->PRUNE_UNUSED_SHARED_LIBRARIES_DELAY:J

    .line 997
    sget-object v0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    .line 998
    const-wide/16 v1, 0x7

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/pm/PackageManagerService;->DEFAULT_UNUSED_STATIC_SHARED_LIB_MIN_CACHE_PERIOD:J

    .line 1037
    invoke-static {}, Lcom/mediatek/server/MtkSystemServer;->getInstance()Lcom/mediatek/server/MtkSystemServer;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/PackageManagerService;->sMtkSystemServerIns:Lcom/mediatek/server/MtkSystemServer;

    .line 1038
    invoke-static {}, Lcom/mediatek/server/MtkSystemServiceFactory;->getInstance()Lcom/mediatek/server/MtkSystemServiceFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/server/MtkSystemServiceFactory;->makePmsExt()Lcom/mediatek/server/pm/PmsExt;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/PackageManagerService;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    .line 1062
    new-instance v0, Lcom/android/server/ThreadPriorityBooster;

    const/4 v1, -0x2

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/ThreadPriorityBooster;-><init>(II)V

    sput-object v0, Lcom/android/server/pm/PackageManagerService;->sThreadPriorityBooster:Lcom/android/server/ThreadPriorityBooster;

    .line 1182
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lcom/android/server/pm/PackageManagerService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    .line 1185
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/android/server/pm/PackageManagerService;->sSnapshotPendingVersion:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1727
    new-instance v0, Lcom/android/server/pm/PackageManagerService$2;

    invoke-direct {v0}, Lcom/android/server/pm/PackageManagerService$2;-><init>()V

    sput-object v0, Lcom/android/server/pm/PackageManagerService;->BACKGROUND_HANDLER_CALLBACK:Landroid/os/Handler$Callback;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerServiceTestParams;)V
    .registers 8
    .param p1, "injector"    # Lcom/android/server/pm/PackageManagerServiceInjector;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "testParams"    # Lcom/android/server/pm/PackageManagerServiceTestParams;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 1941
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 681
    new-instance v0, Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-direct {v0}, Lcom/android/server/pm/PackageManagerTracedLock;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mOverlayPathsLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 686
    new-instance v0, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    new-instance v1, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    invoke-direct {v0, v1, v2}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;-><init>(Ljava/util/function/Function;Ljava/util/function/Function;)V

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateMutator:Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    .line 691
    new-instance v0, Lcom/android/server/utils/WatchedArrayMap;

    invoke-direct {v0}, Lcom/android/server/utils/WatchedArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    .line 694
    new-instance v0, Lcom/android/server/utils/SnapshotCache$Auto;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    const-string v3, "PackageManagerService.mPackages"

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/utils/SnapshotCache$Auto;-><init>(Lcom/android/server/utils/Snappable;Lcom/android/server/utils/Watchable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackagesSnapshot:Lcom/android/server/utils/SnapshotCache;

    .line 699
    new-instance v0, Lcom/android/server/utils/WatchedSparseIntArray;

    invoke-direct {v0}, Lcom/android/server/utils/WatchedSparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwners:Lcom/android/server/utils/WatchedSparseIntArray;

    .line 702
    new-instance v0, Lcom/android/server/utils/SnapshotCache$Auto;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwners:Lcom/android/server/utils/WatchedSparseIntArray;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwners:Lcom/android/server/utils/WatchedSparseIntArray;

    const-string v3, "PackageManagerService.mIsolatedOwners"

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/utils/SnapshotCache$Auto;-><init>(Lcom/android/server/utils/Snappable;Lcom/android/server/utils/Watchable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwnersSnapshot:Lcom/android/server/utils/SnapshotCache;

    .line 710
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mExistingPackages:Landroid/util/ArraySet;

    .line 746
    new-instance v1, Lcom/android/server/utils/WatchedArrayMap;

    invoke-direct {v1}, Lcom/android/server/utils/WatchedArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mFrozenPackages:Lcom/android/server/utils/WatchedArrayMap;

    .line 748
    new-instance v1, Lcom/android/server/utils/SnapshotCache$Auto;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mFrozenPackages:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mFrozenPackages:Lcom/android/server/utils/WatchedArrayMap;

    const-string v4, "PackageManagerService.mFrozenPackages"

    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/utils/SnapshotCache$Auto;-><init>(Lcom/android/server/utils/Snappable;Lcom/android/server/utils/Watchable;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mFrozenPackagesSnapshot:Lcom/android/server/utils/SnapshotCache;

    .line 770
    new-instance v1, Lcom/android/server/pm/PackageObserverHelper;

    invoke-direct {v1}, Lcom/android/server/pm/PackageObserverHelper;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPackageObserverHelper:Lcom/android/server/pm/PackageObserverHelper;

    .line 827
    new-instance v1, Lcom/android/server/utils/WatchedArrayMap;

    invoke-direct {v1}, Lcom/android/server/utils/WatchedArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    .line 830
    new-instance v1, Lcom/android/server/utils/SnapshotCache$Auto;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    const-string v4, "PackageManagerService.mInstrumentation"

    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/utils/SnapshotCache$Auto;-><init>(Lcom/android/server/utils/Snappable;Lcom/android/server/utils/Watchable;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mInstrumentationSnapshot:Lcom/android/server/utils/SnapshotCache;

    .line 837
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mTransferredPackages:Landroid/util/ArraySet;

    .line 840
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mProtectedBroadcasts:Landroid/util/ArraySet;

    .line 847
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPendingVerification:Landroid/util/SparseArray;

    .line 853
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPendingEnableRollback:Landroid/util/SparseArray;

    .line 865
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mNextMoveId:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 872
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    .line 878
    iput v1, p0, Lcom/android/server/pm/PackageManagerService;->mPendingEnableRollbackToken:I

    .line 884
    new-instance v2, Lcom/android/server/utils/WatchedSparseBooleanArray;

    invoke-direct {v2}, Lcom/android/server/utils/WatchedSparseBooleanArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mWebInstantAppsDisabled:Lcom/android/server/utils/WatchedSparseBooleanArray;

    .line 890
    new-instance v2, Landroid/content/pm/ActivityInfo;

    invoke-direct {v2}, Landroid/content/pm/ActivityInfo;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    .line 892
    new-instance v2, Landroid/content/pm/ResolveInfo;

    invoke-direct {v2}, Landroid/content/pm/ResolveInfo;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    .line 899
    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackageOverlayPaths:[Ljava/lang/String;

    .line 900
    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackageOverlayResourceDirs:[Ljava/lang/String;

    .line 902
    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mReplacedResolverPackageOverlayPaths:[Ljava/lang/String;

    .line 903
    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mReplacedResolverPackageOverlayResourceDirs:[Ljava/lang/String;

    .line 905
    iput-boolean v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolverReplaced:Z

    .line 918
    new-instance v2, Landroid/content/pm/ResolveInfo;

    invoke-direct {v2}, Landroid/content/pm/ResolveInfo;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerInfo:Landroid/content/pm/ResolveInfo;

    .line 921
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 922
    invoke-static {v2}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mNoKillInstallObservers:Ljava/util/Map;

    .line 924
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 925
    invoke-static {v2}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPendingKillInstallObservers:Ljava/util/Map;

    .line 934
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mKeepUninstalledPackages:Landroid/util/ArraySet;

    .line 939
    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDevicePolicyManager:Landroid/app/admin/IDevicePolicyManager;

    .line 951
    new-instance v2, Lcom/android/server/pm/PackageProperty;

    invoke-direct {v2}, Lcom/android/server/pm/PackageProperty;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackageProperty:Lcom/android/server/pm/PackageProperty;

    .line 1005
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    .line 1007
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mRunningInstalls:Landroid/util/SparseArray;

    .line 1008
    const/4 v2, 0x1

    iput v2, p0, Lcom/android/server/pm/PackageManagerService;->mNextInstallToken:I

    .line 1032
    new-instance v2, Lcom/android/server/pm/PackageUsage;

    invoke-direct {v2}, Lcom/android/server/pm/PackageUsage;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackageUsage:Lcom/android/server/pm/PackageUsage;

    .line 1034
    new-instance v2, Lcom/android/server/pm/CompilerStats;

    invoke-direct {v2}, Lcom/android/server/pm/CompilerStats;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mCompilerStats:Lcom/android/server/pm/CompilerStats;

    .line 1095
    new-instance v2, Lcom/android/server/pm/PackageManagerService$1;

    invoke-direct {v2, p0}, Lcom/android/server/pm/PackageManagerService$1;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    .line 1193
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mSnapshotLock:Ljava/lang/Object;

    .line 4554
    new-instance v2, Lcom/android/server/pm/PackageManagerService$8;

    invoke-direct {v2, p0}, Lcom/android/server/pm/PackageManagerService$8;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->sMccmncReceiver:Landroid/content/BroadcastReceiver;

    .line 4574
    const-string v2, "com.facebook.services"

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->facebookDisablePackageForMccmnc:Ljava/lang/String;

    .line 4575
    const-string v2, "302610"

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->facebookDisableMccmnc:Ljava/lang/String;

    .line 4576
    iput-boolean v1, p0, Lcom/android/server/pm/PackageManagerService;->fcDisabledForMccmnc:Z

    .line 1942
    iput-object p1, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 1943
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v2, p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->bootstrap(Lcom/android/server/pm/PackageManagerService;)V

    .line 1944
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getAppsFilter()Lcom/android/server/pm/AppsFilterImpl;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    .line 1945
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getComponentResolver()Lcom/android/server/pm/resolution/ComponentResolver;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mComponentResolver:Lcom/android/server/pm/resolution/ComponentResolver;

    .line 1946
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 1947
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getInstaller()Lcom/android/server/pm/Installer;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstaller:Lcom/android/server/pm/Installer;

    .line 1948
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getInstallLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 1949
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 1950
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateWriteLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 1951
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPermissionManagerServiceInternal()Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    .line 1952
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSettings()Lcom/android/server/pm/Settings;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    .line 1953
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerService()Lcom/android/server/pm/UserManagerService;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    .line 1954
    new-instance v2, Lcom/android/server/pm/UserNeedsBadgingCache;

    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-direct {v2, v3}, Lcom/android/server/pm/UserNeedsBadgingCache;-><init>(Lcom/android/server/pm/UserManagerService;)V

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mUserNeedsBadging:Lcom/android/server/pm/UserNeedsBadgingCache;

    .line 1955
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDomainVerificationManagerInternal()Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    .line 1956
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getHandler()Landroid/os/Handler;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    .line 1957
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mBackgroundHandler:Landroid/os/Handler;

    .line 1958
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSharedLibrariesImpl()Lcom/android/server/pm/SharedLibrariesImpl;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    .line 1961
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-static {p0, v2}, Lcom/android/server/TnServiceExFactory;->getTnPackageManagerServiceEx(Lcom/android/server/pm/ITnPackageManagerInner;Landroid/content/Context;)Lcom/android/server/pm/ITnPackageManagerServiceEx;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mTnPMSEx:Lcom/android/server/pm/ITnPackageManagerServiceEx;

    .line 1964
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->apexManager:Lcom/android/server/pm/ApexManager;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mApexManager:Lcom/android/server/pm/ApexManager;

    .line 1965
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->artManagerService:Lcom/android/server/pm/dex/ArtManagerService;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mArtManagerService:Lcom/android/server/pm/dex/ArtManagerService;

    .line 1966
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->availableFeatures:Landroid/util/ArrayMap;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mAvailableFeatures:Landroid/util/ArrayMap;

    .line 1967
    iget v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->defParseFlags:I

    iput v2, p0, Lcom/android/server/pm/PackageManagerService;->mDefParseFlags:I

    .line 1968
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->defaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    .line 1969
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->legacyPermissionManagerInternal:Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mLegacyPermissionManager:Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;

    .line 1970
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->dexManager:Lcom/android/server/pm/dex/DexManager;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    .line 1971
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->dynamicCodeLogger:Lcom/android/server/pm/dex/DynamicCodeLogger;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDynamicCodeLogger:Lcom/android/server/pm/dex/DynamicCodeLogger;

    .line 1972
    iget-boolean v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->factoryTest:Z

    iput-boolean v2, p0, Lcom/android/server/pm/PackageManagerService;->mFactoryTest:Z

    .line 1973
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->incrementalManager:Landroid/os/incremental/IncrementalManager;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mIncrementalManager:Landroid/os/incremental/IncrementalManager;

    .line 1974
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->installerService:Lcom/android/server/pm/PackageInstallerService;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    .line 1975
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->instantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    .line 1976
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->changedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mChangedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;

    .line 1977
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->instantAppResolverConnection:Lcom/android/server/pm/InstantAppResolverConnection;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppResolverConnection:Lcom/android/server/pm/InstantAppResolverConnection;

    .line 1978
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->instantAppResolverSettingsComponent:Landroid/content/ComponentName;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppResolverSettingsComponent:Landroid/content/ComponentName;

    .line 1979
    iget-boolean v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->isPreNmr1Upgrade:Z

    iput-boolean v2, p0, Lcom/android/server/pm/PackageManagerService;->mIsPreNMR1Upgrade:Z

    .line 1980
    iget-boolean v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->isPreQupgrade:Z

    iput-boolean v2, p0, Lcom/android/server/pm/PackageManagerService;->mIsPreQUpgrade:Z

    .line 1981
    iget v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->priorSdkVersion:I

    iput v2, p0, Lcom/android/server/pm/PackageManagerService;->mPriorSdkVersion:I

    .line 1982
    iget-boolean v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->isUpgrade:Z

    iput-boolean v2, p0, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z

    .line 1983
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->Metrics:Landroid/util/DisplayMetrics;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mMetrics:Landroid/util/DisplayMetrics;

    .line 1984
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->moduleInfoProvider:Lcom/android/server/pm/ModuleInfoProvider;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mModuleInfoProvider:Lcom/android/server/pm/ModuleInfoProvider;

    .line 1985
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->moveCallbacks:Lcom/android/server/pm/MovePackageHelper$MoveCallbacks;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mMoveCallbacks:Lcom/android/server/pm/MovePackageHelper$MoveCallbacks;

    .line 1986
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->overlayConfig:Lcom/android/internal/content/om/OverlayConfig;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mOverlayConfig:Lcom/android/internal/content/om/OverlayConfig;

    .line 1987
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->packageDexOptimizer:Lcom/android/server/pm/PackageDexOptimizer;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackageDexOptimizer:Lcom/android/server/pm/PackageDexOptimizer;

    .line 1988
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->packageParserCallback:Lcom/android/internal/pm/parsing/PackageParser2$Callback;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackageParserCallback:Lcom/android/internal/pm/parsing/PackageParser2$Callback;

    .line 1989
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->pendingPackageBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    .line 1990
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->testUtilityService:Landroid/content/pm/TestUtilityService;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mTestUtilityService:Landroid/content/pm/TestUtilityService;

    .line 1991
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->processLoggingHandler:Lcom/android/server/pm/ProcessLoggingHandler;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mProcessLoggingHandler:Lcom/android/server/pm/ProcessLoggingHandler;

    .line 1992
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->protectedPackages:Lcom/android/server/pm/ProtectedPackages;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mProtectedPackages:Lcom/android/server/pm/ProtectedPackages;

    .line 1993
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->separateProcesses:[Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mSeparateProcesses:[Ljava/lang/String;

    .line 1994
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->requiredVerifierPackages:[Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mRequiredVerifierPackages:[Ljava/lang/String;

    .line 1995
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->requiredInstallerPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mRequiredInstallerPackage:Ljava/lang/String;

    .line 1996
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->requiredUninstallerPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mRequiredUninstallerPackage:Ljava/lang/String;

    .line 1997
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->requiredPermissionControllerPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mRequiredPermissionControllerPackage:Ljava/lang/String;

    .line 1998
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->setupWizardPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mSetupWizardPackage:Ljava/lang/String;

    .line 1999
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->storageManagerPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mStorageManagerPackage:Ljava/lang/String;

    .line 2000
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->defaultTextClassifierPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDefaultTextClassifierPackage:Ljava/lang/String;

    .line 2001
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->systemTextClassifierPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mSystemTextClassifierPackageName:Ljava/lang/String;

    .line 2002
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->retailDemoPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mRetailDemoPackage:Ljava/lang/String;

    .line 2003
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->recentsPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mRecentsPackage:Ljava/lang/String;

    .line 2004
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->ambientContextDetectionPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mAmbientContextDetectionPackage:Ljava/lang/String;

    .line 2005
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->wearableSensingPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mWearableSensingPackage:Ljava/lang/String;

    .line 2006
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->configuratorPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mConfiguratorPackage:Ljava/lang/String;

    .line 2007
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->appPredictionServicePackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mAppPredictionServicePackage:Ljava/lang/String;

    .line 2008
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->incidentReportApproverPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mIncidentReportApproverPackage:Ljava/lang/String;

    .line 2009
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->servicesExtensionPackageName:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mServicesExtensionPackageName:Ljava/lang/String;

    .line 2010
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->sharedSystemSharedLibraryPackageName:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mSharedSystemSharedLibraryPackageName:Ljava/lang/String;

    .line 2011
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->overlayConfigSignaturePackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mOverlayConfigSignaturePackage:Ljava/lang/String;

    .line 2012
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->resolveComponentName:Landroid/content/ComponentName;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mResolveComponentName:Landroid/content/ComponentName;

    .line 2013
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->requiredSdkSandboxPackage:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mRequiredSdkSandboxPackage:Ljava/lang/String;

    .line 2014
    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->initialNonStoppedSystemPackages:Ljava/util/Set;

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInitialNonStoppedSystemPackages:Ljava/util/Set;

    .line 2015
    iget-boolean v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->shouldStopSystemPackagesByDefault:Z

    iput-boolean v2, p0, Lcom/android/server/pm/PackageManagerService;->mShouldStopSystemPackagesByDefault:Z

    .line 2017
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->createLiveComputer()Lcom/android/server/pm/ComputerLocked;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mLiveComputer:Lcom/android/server/pm/ComputerLocked;

    .line 2018
    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSnapshotStatistics:Lcom/android/server/pm/SnapshotStatistics;

    .line 2020
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v2, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->packages:Landroid/util/ArrayMap;

    invoke-virtual {v0, v2}, Lcom/android/server/utils/WatchedArrayMap;->putAll(Ljava/util/Map;)V

    .line 2021
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->freeStorageHelper:Lcom/android/server/pm/FreeStorageHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mFreeStorageHelper:Lcom/android/server/pm/FreeStorageHelper;

    .line 2022
    iget v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->sdkVersion:I

    iput v0, p0, Lcom/android/server/pm/PackageManagerService;->mSdkVersion:I

    .line 2023
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->appInstallDir:Ljava/io/File;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAppInstallDir:Ljava/io/File;

    .line 2024
    iget-boolean v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->isEngBuild:Z

    iput-boolean v0, p0, Lcom/android/server/pm/PackageManagerService;->mIsEngBuild:Z

    .line 2025
    iget-boolean v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->isUserDebugBuild:Z

    iput-boolean v0, p0, Lcom/android/server/pm/PackageManagerService;->mIsUserDebugBuild:Z

    .line 2026
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->incrementalVersion:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mIncrementalVersion:Ljava/lang/String;

    .line 2027
    new-instance v0, Lcom/android/server/pm/DomainVerificationConnection;

    invoke-direct {v0, p0}, Lcom/android/server/pm/DomainVerificationConnection;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationConnection:Lcom/android/server/pm/DomainVerificationConnection;

    .line 2029
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->broadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    .line 2030
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->appDataHelper:Lcom/android/server/pm/AppDataHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    .line 2031
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->installPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    .line 2032
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->removePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    .line 2033
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->initAndSystemPackageHelper:Lcom/android/server/pm/InitAppsHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInitAppsHelper:Lcom/android/server/pm/InitAppsHelper;

    .line 2034
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->deletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    .line 2035
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->preferredActivityHelper:Lcom/android/server/pm/PreferredActivityHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPreferredActivityHelper:Lcom/android/server/pm/PreferredActivityHelper;

    .line 2036
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->resolveIntentHelper:Lcom/android/server/pm/ResolveIntentHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveIntentHelper:Lcom/android/server/pm/ResolveIntentHelper;

    .line 2037
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->dexOptHelper:Lcom/android/server/pm/DexOptHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDexOptHelper:Lcom/android/server/pm/DexOptHelper;

    .line 2038
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->suspendPackageHelper:Lcom/android/server/pm/SuspendPackageHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSuspendPackageHelper:Lcom/android/server/pm/SuspendPackageHelper;

    .line 2039
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->distractingPackageHelper:Lcom/android/server/pm/DistractingPackageHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDistractingPackageHelper:Lcom/android/server/pm/DistractingPackageHelper;

    .line 2041
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    invoke-virtual {v0, v2}, Lcom/android/server/pm/SharedLibrariesImpl;->setDeletePackageHelper(Lcom/android/server/pm/DeletePackageHelper;)V

    .line 2043
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->storageEventHelper:Lcom/android/server/pm/StorageEventHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mStorageEventHelper:Lcom/android/server/pm/StorageEventHelper;

    .line 2044
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->packageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    .line 2046
    iget-object v0, p2, Lcom/android/server/pm/PackageManagerServiceTestParams;->appSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    .line 2048
    invoke-direct {p0, v1}, Lcom/android/server/pm/PackageManagerService;->registerObservers(Z)V

    .line 2049
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->invalidatePackageInfoCache()V

    .line 2050
    return-void
.end method

.method public constructor <init>(Lcom/android/server/pm/PackageManagerServiceInjector;ZLjava/lang/String;ZZILjava/lang/String;)V
    .registers 51
    .param p1, "injector"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p2, "factoryTest"    # Z
    .param p3, "partitionsFingerprint"    # Ljava/lang/String;
    .param p4, "isEngBuild"    # Z
    .param p5, "isUserDebugBuild"    # Z
    .param p6, "sdkVersion"    # I
    .param p7, "incrementalVersion"    # Ljava/lang/String;

    .line 2054
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 681
    new-instance v0, Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-direct {v0}, Lcom/android/server/pm/PackageManagerTracedLock;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mOverlayPathsLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 686
    new-instance v0, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    new-instance v1, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v1, v7}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda7;

    invoke-direct {v2, v7}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    invoke-direct {v0, v1, v2}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;-><init>(Ljava/util/function/Function;Ljava/util/function/Function;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPackageStateMutator:Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    .line 691
    new-instance v0, Lcom/android/server/utils/WatchedArrayMap;

    invoke-direct {v0}, Lcom/android/server/utils/WatchedArrayMap;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    .line 694
    new-instance v0, Lcom/android/server/utils/SnapshotCache$Auto;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    const-string v3, "PackageManagerService.mPackages"

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/utils/SnapshotCache$Auto;-><init>(Lcom/android/server/utils/Snappable;Lcom/android/server/utils/Watchable;Ljava/lang/String;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPackagesSnapshot:Lcom/android/server/utils/SnapshotCache;

    .line 699
    new-instance v0, Lcom/android/server/utils/WatchedSparseIntArray;

    invoke-direct {v0}, Lcom/android/server/utils/WatchedSparseIntArray;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwners:Lcom/android/server/utils/WatchedSparseIntArray;

    .line 702
    new-instance v0, Lcom/android/server/utils/SnapshotCache$Auto;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwners:Lcom/android/server/utils/WatchedSparseIntArray;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwners:Lcom/android/server/utils/WatchedSparseIntArray;

    const-string v3, "PackageManagerService.mIsolatedOwners"

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/utils/SnapshotCache$Auto;-><init>(Lcom/android/server/utils/Snappable;Lcom/android/server/utils/Watchable;Ljava/lang/String;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwnersSnapshot:Lcom/android/server/utils/SnapshotCache;

    .line 710
    const/4 v9, 0x0

    iput-object v9, v7, Lcom/android/server/pm/PackageManagerService;->mExistingPackages:Landroid/util/ArraySet;

    .line 746
    new-instance v0, Lcom/android/server/utils/WatchedArrayMap;

    invoke-direct {v0}, Lcom/android/server/utils/WatchedArrayMap;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mFrozenPackages:Lcom/android/server/utils/WatchedArrayMap;

    .line 748
    new-instance v0, Lcom/android/server/utils/SnapshotCache$Auto;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mFrozenPackages:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mFrozenPackages:Lcom/android/server/utils/WatchedArrayMap;

    const-string v3, "PackageManagerService.mFrozenPackages"

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/utils/SnapshotCache$Auto;-><init>(Lcom/android/server/utils/Snappable;Lcom/android/server/utils/Watchable;Ljava/lang/String;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mFrozenPackagesSnapshot:Lcom/android/server/utils/SnapshotCache;

    .line 770
    new-instance v0, Lcom/android/server/pm/PackageObserverHelper;

    invoke-direct {v0}, Lcom/android/server/pm/PackageObserverHelper;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPackageObserverHelper:Lcom/android/server/pm/PackageObserverHelper;

    .line 827
    new-instance v0, Lcom/android/server/utils/WatchedArrayMap;

    invoke-direct {v0}, Lcom/android/server/utils/WatchedArrayMap;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    .line 830
    new-instance v0, Lcom/android/server/utils/SnapshotCache$Auto;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    const-string v3, "PackageManagerService.mInstrumentation"

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/utils/SnapshotCache$Auto;-><init>(Lcom/android/server/utils/Snappable;Lcom/android/server/utils/Watchable;Ljava/lang/String;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInstrumentationSnapshot:Lcom/android/server/utils/SnapshotCache;

    .line 837
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mTransferredPackages:Landroid/util/ArraySet;

    .line 840
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mProtectedBroadcasts:Landroid/util/ArraySet;

    .line 847
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPendingVerification:Landroid/util/SparseArray;

    .line 853
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPendingEnableRollback:Landroid/util/SparseArray;

    .line 865
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mNextMoveId:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 872
    const/4 v10, 0x0

    iput v10, v7, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    .line 878
    iput v10, v7, Lcom/android/server/pm/PackageManagerService;->mPendingEnableRollbackToken:I

    .line 884
    new-instance v0, Lcom/android/server/utils/WatchedSparseBooleanArray;

    invoke-direct {v0}, Lcom/android/server/utils/WatchedSparseBooleanArray;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mWebInstantAppsDisabled:Lcom/android/server/utils/WatchedSparseBooleanArray;

    .line 890
    new-instance v0, Landroid/content/pm/ActivityInfo;

    invoke-direct {v0}, Landroid/content/pm/ActivityInfo;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    .line 892
    new-instance v0, Landroid/content/pm/ResolveInfo;

    invoke-direct {v0}, Landroid/content/pm/ResolveInfo;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    .line 899
    iput-object v9, v7, Lcom/android/server/pm/PackageManagerService;->mPlatformPackageOverlayPaths:[Ljava/lang/String;

    .line 900
    iput-object v9, v7, Lcom/android/server/pm/PackageManagerService;->mPlatformPackageOverlayResourceDirs:[Ljava/lang/String;

    .line 902
    iput-object v9, v7, Lcom/android/server/pm/PackageManagerService;->mReplacedResolverPackageOverlayPaths:[Ljava/lang/String;

    .line 903
    iput-object v9, v7, Lcom/android/server/pm/PackageManagerService;->mReplacedResolverPackageOverlayResourceDirs:[Ljava/lang/String;

    .line 905
    iput-boolean v10, v7, Lcom/android/server/pm/PackageManagerService;->mResolverReplaced:Z

    .line 918
    new-instance v0, Landroid/content/pm/ResolveInfo;

    invoke-direct {v0}, Landroid/content/pm/ResolveInfo;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerInfo:Landroid/content/pm/ResolveInfo;

    .line 921
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 922
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mNoKillInstallObservers:Ljava/util/Map;

    .line 924
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 925
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPendingKillInstallObservers:Ljava/util/Map;

    .line 934
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mKeepUninstalledPackages:Landroid/util/ArraySet;

    .line 939
    iput-object v9, v7, Lcom/android/server/pm/PackageManagerService;->mDevicePolicyManager:Landroid/app/admin/IDevicePolicyManager;

    .line 951
    new-instance v0, Lcom/android/server/pm/PackageProperty;

    invoke-direct {v0}, Lcom/android/server/pm/PackageProperty;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPackageProperty:Lcom/android/server/pm/PackageProperty;

    .line 1005
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    .line 1007
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mRunningInstalls:Landroid/util/SparseArray;

    .line 1008
    const/4 v11, 0x1

    iput v11, v7, Lcom/android/server/pm/PackageManagerService;->mNextInstallToken:I

    .line 1032
    new-instance v0, Lcom/android/server/pm/PackageUsage;

    invoke-direct {v0}, Lcom/android/server/pm/PackageUsage;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPackageUsage:Lcom/android/server/pm/PackageUsage;

    .line 1034
    new-instance v0, Lcom/android/server/pm/CompilerStats;

    invoke-direct {v0}, Lcom/android/server/pm/CompilerStats;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mCompilerStats:Lcom/android/server/pm/CompilerStats;

    .line 1095
    new-instance v0, Lcom/android/server/pm/PackageManagerService$1;

    invoke-direct {v0, v7}, Lcom/android/server/pm/PackageManagerService$1;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    .line 1193
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSnapshotLock:Ljava/lang/Object;

    .line 4554
    new-instance v0, Lcom/android/server/pm/PackageManagerService$8;

    invoke-direct {v0, v7}, Lcom/android/server/pm/PackageManagerService$8;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->sMccmncReceiver:Landroid/content/BroadcastReceiver;

    .line 4574
    const-string v0, "com.facebook.services"

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->facebookDisablePackageForMccmnc:Ljava/lang/String;

    .line 4575
    const-string v0, "302610"

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->facebookDisableMccmnc:Ljava/lang/String;

    .line 4576
    iput-boolean v10, v7, Lcom/android/server/pm/PackageManagerService;->fcDisabledForMccmnc:Z

    .line 2055
    move/from16 v12, p4

    iput-boolean v12, v7, Lcom/android/server/pm/PackageManagerService;->mIsEngBuild:Z

    .line 2056
    move/from16 v13, p5

    iput-boolean v13, v7, Lcom/android/server/pm/PackageManagerService;->mIsUserDebugBuild:Z

    .line 2057
    move/from16 v14, p6

    iput v14, v7, Lcom/android/server/pm/PackageManagerService;->mSdkVersion:I

    .line 2058
    move-object/from16 v15, p7

    iput-object v15, v7, Lcom/android/server/pm/PackageManagerService;->mIncrementalVersion:Ljava/lang/String;

    .line 2059
    iput-object v8, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 2060
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemWrapper()Lcom/android/server/pm/PackageManagerServiceInjector$SystemWrapper;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerServiceInjector$SystemWrapper;->disablePackageCaches()V

    .line 2062
    new-instance v0, Lcom/android/server/utils/TimingsTraceAndSlog;

    const-string v1, "PackageManagerTiming"

    const-wide/32 v2, 0x40000

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>(Ljava/lang/String;J)V

    move-object v6, v0

    .line 2064
    .local v6, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    new-instance v0, Lcom/android/server/pm/PendingPackageBroadcasts;

    invoke-direct {v0}, Lcom/android/server/pm/PendingPackageBroadcasts;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    .line 2066
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0, v7}, Lcom/android/server/pm/PackageManagerServiceInjector;->bootstrap(Lcom/android/server/pm/PackageManagerService;)V

    .line 2067
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 2068
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPackageStateWriteLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 2069
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getInstallLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 2070
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    const/4 v5, 0x3

    invoke-static {v0, v5}, Lcom/android/server/LockGuard;->installLock(Ljava/lang/Object;I)Ljava/lang/Object;

    .line 2071
    nop

    .line 2072
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 2071
    const/16 v2, 0xbf4

    invoke-static {v2, v0, v1}, Landroid/util/EventLog;->writeEvent(IJ)I

    .line 2074
    sget-object v0, Lcom/android/server/pm/PackageManagerService;->sMtkSystemServerIns:Lcom/mediatek/server/MtkSystemServer;

    const-string v1, "Android:PackageManagerService_Start"

    invoke-virtual {v0, v1}, Lcom/mediatek/server/MtkSystemServer;->addBootEvent(Ljava/lang/String;)V

    .line 2076
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 2077
    move/from16 v4, p2

    iput-boolean v4, v7, Lcom/android/server/pm/PackageManagerService;->mFactoryTest:Z

    .line 2078
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mMetrics:Landroid/util/DisplayMetrics;

    .line 2079
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getInstaller()Lcom/android/server/pm/Installer;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInstaller:Lcom/android/server/pm/Installer;

    .line 2080
    new-instance v0, Lcom/android/server/pm/FreeStorageHelper;

    invoke-direct {v0, v7}, Lcom/android/server/pm/FreeStorageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mFreeStorageHelper:Lcom/android/server/pm/FreeStorageHelper;

    .line 2083
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-static {v7, v0}, Lcom/android/server/TnServiceExFactory;->getTnPackageManagerServiceEx(Lcom/android/server/pm/ITnPackageManagerInner;Landroid/content/Context;)Lcom/android/server/pm/ITnPackageManagerServiceEx;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mTnPMSEx:Lcom/android/server/pm/ITnPackageManagerServiceEx;

    .line 2087
    const-string v0, "createSubComponents"

    invoke-virtual {v6, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2090
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    new-instance v1, Lcom/android/server/pm/PackageManagerService$PackageManagerInternalImpl;

    invoke-direct {v1, v7}, Lcom/android/server/pm/PackageManagerService$PackageManagerInternalImpl;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    invoke-static {v0, v1}, Lcom/android/server/LocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 2091
    const-class v0, Lcom/android/server/pm/PackageManagerLocal;

    new-instance v1, Lcom/android/server/pm/local/PackageManagerLocalImpl;

    invoke-direct {v1, v7}, Lcom/android/server/pm/local/PackageManagerLocalImpl;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    invoke-static {v0, v1}, Lcom/android/server/LocalManagerRegistry;->addManager(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 2093
    const-class v0, Landroid/content/pm/TestUtilityService;

    invoke-static {v0, v7}, Lcom/android/server/LocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 2094
    const-class v0, Landroid/content/pm/TestUtilityService;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/TestUtilityService;

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mTestUtilityService:Landroid/content/pm/TestUtilityService;

    .line 2095
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerService()Lcom/android/server/pm/UserManagerService;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    .line 2096
    new-instance v0, Lcom/android/server/pm/UserNeedsBadgingCache;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-direct {v0, v1}, Lcom/android/server/pm/UserNeedsBadgingCache;-><init>(Lcom/android/server/pm/UserManagerService;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mUserNeedsBadging:Lcom/android/server/pm/UserNeedsBadgingCache;

    .line 2097
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getComponentResolver()Lcom/android/server/pm/resolution/ComponentResolver;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mComponentResolver:Lcom/android/server/pm/resolution/ComponentResolver;

    .line 2098
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPermissionManagerServiceInternal()Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    .line 2099
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSettings()Lcom/android/server/pm/Settings;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    .line 2100
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getIncrementalManager()Landroid/os/incremental/IncrementalManager;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mIncrementalManager:Landroid/os/incremental/IncrementalManager;

    .line 2101
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDefaultAppProvider()Lcom/android/server/pm/DefaultAppProvider;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    .line 2102
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLegacyPermissionManagerInternal()Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mLegacyPermissionManager:Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;

    .line 2103
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getCompatibility()Lcom/android/server/compat/PlatformCompat;

    move-result-object v3

    .line 2104
    .local v3, "platformCompat":Lcom/android/server/compat/PlatformCompat;
    new-instance v0, Lcom/android/server/pm/PackageManagerService$3;

    invoke-direct {v0, v7, v3}, Lcom/android/server/pm/PackageManagerService$3;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/compat/PlatformCompat;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPackageParserCallback:Lcom/android/internal/pm/parsing/PackageParser2$Callback;

    .line 2126
    new-instance v0, Lcom/motorola/server/pm/AppSettingsInternal;

    const-class v1, Landroid/app/ActivityManagerInternal;

    invoke-virtual {v8, v1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManagerInternal;

    invoke-direct {v0, v1}, Lcom/motorola/server/pm/AppSettingsInternal;-><init>(Landroid/app/ActivityManagerInternal;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    .line 2127
    const-class v0, Lcom/motorola/server/pm/AppSettingsInternal;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    invoke-static {v0, v1}, Lcom/android/server/LocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 2130
    invoke-virtual {v6}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2132
    const-string v0, "addSharedUsers"

    invoke-virtual {v6, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2133
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v1, "android.uid.system"

    const/16 v2, 0x3e8

    const/16 v5, 0x8

    invoke-virtual {v0, v1, v2, v11, v5}, Lcom/android/server/pm/Settings;->addSharedUserLPw(Ljava/lang/String;III)Lcom/android/server/pm/SharedUserSetting;

    .line 2135
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v1, "android.uid.phone"

    const/16 v2, 0x3e9

    invoke-virtual {v0, v1, v2, v11, v5}, Lcom/android/server/pm/Settings;->addSharedUserLPw(Ljava/lang/String;III)Lcom/android/server/pm/SharedUserSetting;

    .line 2137
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v1, "android.uid.log"

    const/16 v2, 0x3ef

    invoke-virtual {v0, v1, v2, v11, v5}, Lcom/android/server/pm/Settings;->addSharedUserLPw(Ljava/lang/String;III)Lcom/android/server/pm/SharedUserSetting;

    .line 2139
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v1, "android.uid.nfc"

    const/16 v2, 0x403

    invoke-virtual {v0, v1, v2, v11, v5}, Lcom/android/server/pm/Settings;->addSharedUserLPw(Ljava/lang/String;III)Lcom/android/server/pm/SharedUserSetting;

    .line 2141
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v1, "android.uid.bluetooth"

    const/16 v2, 0x3ea

    invoke-virtual {v0, v1, v2, v11, v5}, Lcom/android/server/pm/Settings;->addSharedUserLPw(Ljava/lang/String;III)Lcom/android/server/pm/SharedUserSetting;

    .line 2143
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v1, "android.uid.shell"

    const/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v11, v5}, Lcom/android/server/pm/Settings;->addSharedUserLPw(Ljava/lang/String;III)Lcom/android/server/pm/SharedUserSetting;

    .line 2145
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v1, "android.uid.se"

    const/16 v2, 0x42c

    invoke-virtual {v0, v1, v2, v11, v5}, Lcom/android/server/pm/Settings;->addSharedUserLPw(Ljava/lang/String;III)Lcom/android/server/pm/SharedUserSetting;

    .line 2147
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v1, "android.uid.networkstack"

    const/16 v2, 0x431

    invoke-virtual {v0, v1, v2, v11, v5}, Lcom/android/server/pm/Settings;->addSharedUserLPw(Ljava/lang/String;III)Lcom/android/server/pm/SharedUserSetting;

    .line 2149
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v1, "android.uid.uwb"

    const/16 v2, 0x43b

    invoke-virtual {v0, v1, v2, v11, v5}, Lcom/android/server/pm/Settings;->addSharedUserLPw(Ljava/lang/String;III)Lcom/android/server/pm/SharedUserSetting;

    .line 2151
    invoke-virtual {v6}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2153
    const-string v0, "debug.separate_processes"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2155
    .local v5, "separateProcesses":Ljava/lang/String;
    if-eqz v5, :cond_2cf

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2cf

    .line 2156
    const-string v0, "*"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2ae

    .line 2157
    const/4 v0, 0x2

    iput v0, v7, Lcom/android/server/pm/PackageManagerService;->mDefParseFlags:I

    .line 2158
    iput-object v9, v7, Lcom/android/server/pm/PackageManagerService;->mSeparateProcesses:[Ljava/lang/String;

    .line 2159
    const-string v0, "PackageManager"

    const-string v1, "Running with debug.separate_processes: * (ALL)"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2d3

    .line 2161
    :cond_2ae
    iput v10, v7, Lcom/android/server/pm/PackageManagerService;->mDefParseFlags:I

    .line 2162
    const-string v0, ","

    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSeparateProcesses:[Ljava/lang/String;

    .line 2163
    const-string v0, "PackageManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Running with debug.separate_processes: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2d3

    .line 2167
    :cond_2cf
    iput v10, v7, Lcom/android/server/pm/PackageManagerService;->mDefParseFlags:I

    .line 2168
    iput-object v9, v7, Lcom/android/server/pm/PackageManagerService;->mSeparateProcesses:[Ljava/lang/String;

    .line 2171
    :goto_2d3
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPackageDexOptimizer()Lcom/android/server/pm/PackageDexOptimizer;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPackageDexOptimizer:Lcom/android/server/pm/PackageDexOptimizer;

    .line 2172
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDexManager()Lcom/android/server/pm/dex/DexManager;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    .line 2173
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDynamicCodeLogger()Lcom/android/server/pm/dex/DynamicCodeLogger;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDynamicCodeLogger:Lcom/android/server/pm/dex/DynamicCodeLogger;

    .line 2174
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getArtManagerService()Lcom/android/server/pm/dex/ArtManagerService;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mArtManagerService:Lcom/android/server/pm/dex/ArtManagerService;

    .line 2175
    new-instance v0, Lcom/android/server/pm/MovePackageHelper$MoveCallbacks;

    invoke-static {}, Lcom/android/server/FgThread;->get()Lcom/android/server/FgThread;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/pm/MovePackageHelper$MoveCallbacks;-><init>(Landroid/os/Looper;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mMoveCallbacks:Lcom/android/server/pm/MovePackageHelper$MoveCallbacks;

    .line 2176
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSharedLibrariesImpl()Lcom/android/server/pm/SharedLibrariesImpl;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    .line 2177
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mBackgroundHandler:Landroid/os/Handler;

    .line 2179
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 2180
    invoke-virtual {v0, v10}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mMetrics:Landroid/util/DisplayMetrics;

    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 2182
    const-string v0, "get system config"

    invoke-virtual {v6, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2183
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemConfig()Lcom/android/server/SystemConfig;

    move-result-object v17

    .line 2184
    .local v17, "systemConfig":Lcom/android/server/SystemConfig;
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/SystemConfig;->getAvailableFeatures()Landroid/util/ArrayMap;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mAvailableFeatures:Landroid/util/ArrayMap;

    .line 2185
    invoke-virtual {v6}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2187
    new-instance v0, Lcom/android/server/pm/ProtectedPackages;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/server/pm/ProtectedPackages;-><init>(Landroid/content/Context;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mProtectedPackages:Lcom/android/server/pm/ProtectedPackages;

    .line 2189
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getApexManager()Lcom/android/server/pm/ApexManager;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mApexManager:Lcom/android/server/pm/ApexManager;

    .line 2190
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getAppsFilter()Lcom/android/server/pm/AppsFilterImpl;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    .line 2192
    new-instance v0, Lcom/android/server/pm/ChangedPackagesTracker;

    invoke-direct {v0}, Lcom/android/server/pm/ChangedPackagesTracker;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mChangedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;

    .line 2194
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "app"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mAppInstallDir:Ljava/io/File;

    .line 2196
    new-instance v0, Lcom/android/server/pm/DomainVerificationConnection;

    invoke-direct {v0, v7}, Lcom/android/server/pm/DomainVerificationConnection;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationConnection:Lcom/android/server/pm/DomainVerificationConnection;

    .line 2197
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDomainVerificationManagerInternal()Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    .line 2198
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationConnection:Lcom/android/server/pm/DomainVerificationConnection;

    invoke-interface {v0, v1}, Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;->setConnection(Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal$Connection;)V

    .line 2200
    new-instance v0, Lcom/android/server/pm/BroadcastHelper;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-direct {v0, v1}, Lcom/android/server/pm/BroadcastHelper;-><init>(Lcom/android/server/pm/PackageManagerServiceInjector;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    .line 2201
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPackageMonitorCallbackHelper()Lcom/android/server/pm/PackageMonitorCallbackHelper;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    .line 2202
    new-instance v0, Lcom/android/server/pm/AppDataHelper;

    invoke-direct {v0, v7}, Lcom/android/server/pm/AppDataHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    .line 2203
    new-instance v0, Lcom/android/server/pm/RemovePackageHelper;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    invoke-direct {v0, v7, v1, v2}, Lcom/android/server/pm/RemovePackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/AppDataHelper;Lcom/android/server/pm/BroadcastHelper;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    .line 2204
    new-instance v0, Lcom/android/server/pm/DeletePackageHelper;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    invoke-direct {v0, v7, v1, v2}, Lcom/android/server/pm/DeletePackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/RemovePackageHelper;Lcom/android/server/pm/BroadcastHelper;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    .line 2206
    new-instance v0, Lcom/android/server/pm/InstallPackageHelper;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    iget-object v9, v7, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    iget-object v10, v7, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    move-object/from16 v20, v1

    move-object v1, v0

    move-object/from16 v21, v2

    move-object/from16 v2, p0

    move-object/from16 v22, v3

    .end local v3    # "platformCompat":Lcom/android/server/compat/PlatformCompat;
    .local v22, "platformCompat":Lcom/android/server/compat/PlatformCompat;
    move-object/from16 v3, v21

    move-object/from16 v4, v20

    move-object/from16 v16, v5

    .end local v5    # "separateProcesses":Ljava/lang/String;
    .local v16, "separateProcesses":Ljava/lang/String;
    move-object v5, v9

    move-object v9, v6

    .end local v6    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .local v9, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    move-object v6, v10

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/InstallPackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/AppDataHelper;Lcom/android/server/pm/RemovePackageHelper;Lcom/android/server/pm/DeletePackageHelper;Lcom/android/server/pm/BroadcastHelper;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    .line 2209
    new-instance v0, Lcom/android/server/pm/InstantAppRegistry;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    iget-object v3, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 2210
    invoke-virtual {v3}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v3

    iget-object v4, v7, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/server/pm/InstantAppRegistry;-><init>(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Lcom/android/server/pm/UserManagerInternal;Lcom/android/server/pm/DeletePackageHelper;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    .line 2212
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/SharedLibrariesImpl;->setDeletePackageHelper(Lcom/android/server/pm/DeletePackageHelper;)V

    .line 2213
    new-instance v0, Lcom/android/server/pm/PreferredActivityHelper;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    invoke-direct {v0, v7, v1}, Lcom/android/server/pm/PreferredActivityHelper;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/BroadcastHelper;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPreferredActivityHelper:Lcom/android/server/pm/PreferredActivityHelper;

    .line 2214
    new-instance v0, Lcom/android/server/pm/ResolveIntentHelper;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mPreferredActivityHelper:Lcom/android/server/pm/PreferredActivityHelper;

    .line 2215
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getCompatibility()Lcom/android/server/compat/PlatformCompat;

    move-result-object v26

    iget-object v3, v7, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    iget-object v4, v7, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    iget-object v5, v7, Lcom/android/server/pm/PackageManagerService;->mUserNeedsBadging:Lcom/android/server/pm/UserNeedsBadgingCache;

    new-instance v6, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda8;

    invoke-direct {v6, v7}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    new-instance v10, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda9;

    invoke-direct {v10, v7}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    move-object/from16 v23, v0

    move-object/from16 v24, v1

    move-object/from16 v25, v2

    move-object/from16 v27, v3

    move-object/from16 v28, v4

    move-object/from16 v29, v5

    move-object/from16 v30, v6

    move-object/from16 v31, v10

    invoke-direct/range {v23 .. v31}, Lcom/android/server/pm/ResolveIntentHelper;-><init>(Landroid/content/Context;Lcom/android/server/pm/PreferredActivityHelper;Lcom/android/server/compat/PlatformCompat;Lcom/android/server/pm/UserManagerService;Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;Lcom/android/server/pm/UserNeedsBadgingCache;Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mResolveIntentHelper:Lcom/android/server/pm/ResolveIntentHelper;

    .line 2217
    new-instance v0, Lcom/android/server/pm/DexOptHelper;

    invoke-direct {v0, v7}, Lcom/android/server/pm/DexOptHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDexOptHelper:Lcom/android/server/pm/DexOptHelper;

    .line 2218
    new-instance v0, Lcom/android/server/pm/SuspendPackageHelper;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    iget-object v3, v7, Lcom/android/server/pm/PackageManagerService;->mProtectedPackages:Lcom/android/server/pm/ProtectedPackages;

    invoke-direct {v0, v7, v1, v2, v3}, Lcom/android/server/pm/SuspendPackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/BroadcastHelper;Lcom/android/server/pm/ProtectedPackages;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSuspendPackageHelper:Lcom/android/server/pm/SuspendPackageHelper;

    .line 2220
    new-instance v0, Lcom/android/server/pm/DistractingPackageHelper;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mSuspendPackageHelper:Lcom/android/server/pm/SuspendPackageHelper;

    invoke-direct {v0, v7, v1, v2}, Lcom/android/server/pm/DistractingPackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/BroadcastHelper;Lcom/android/server/pm/SuspendPackageHelper;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDistractingPackageHelper:Lcom/android/server/pm/DistractingPackageHelper;

    .line 2222
    new-instance v0, Lcom/android/server/pm/StorageEventHelper;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    invoke-direct {v0, v7, v1, v2}, Lcom/android/server/pm/StorageEventHelper;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/DeletePackageHelper;Lcom/android/server/pm/RemovePackageHelper;)V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mStorageEventHelper:Lcom/android/server/pm/StorageEventHelper;

    .line 2225
    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 2229
    :try_start_43b
    new-instance v0, Lcom/android/server/pm/SnapshotStatistics;

    invoke-direct {v0}, Lcom/android/server/pm/SnapshotStatistics;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSnapshotStatistics:Lcom/android/server/pm/SnapshotStatistics;

    .line 2230
    sget-object v0, Lcom/android/server/pm/PackageManagerService;->sSnapshotPendingVersion:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 2231
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->createLiveComputer()Lcom/android/server/pm/ComputerLocked;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mLiveComputer:Lcom/android/server/pm/ComputerLocked;

    .line 2232
    invoke-direct {v7, v11}, Lcom/android/server/pm/PackageManagerService;->registerObservers(Z)V

    .line 2233
    monitor-exit v1
    :try_end_451
    .catchall {:try_start_43b .. :try_end_451} :catchall_b3f

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2235
    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mLiveComputer:Lcom/android/server/pm/ComputerLocked;

    .line 2237
    .local v1, "computer":Lcom/android/server/pm/Computer;
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v2

    .line 2239
    .local v2, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_45c
    iget-object v3, v7, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v3
    :try_end_462
    .catchall {:try_start_45c .. :try_end_462} :catchall_b2d

    .line 2240
    :try_start_462
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    .line 2241
    new-instance v0, Lcom/android/server/pm/ProcessLoggingHandler;

    invoke-direct {v0}, Lcom/android/server/pm/ProcessLoggingHandler;-><init>()V

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mProcessLoggingHandler:Lcom/android/server/pm/ProcessLoggingHandler;

    .line 2242
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v0

    iget-object v4, v7, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const-wide/32 v5, 0xdbba0

    invoke-virtual {v0, v4, v5, v6}, Lcom/android/server/Watchdog;->addThread(Landroid/os/Handler;J)V

    .line 2244
    nop

    .line 2245
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/SystemConfig;->getSharedLibraries()Landroid/util/ArrayMap;

    move-result-object v0

    move-object v4, v0

    .line 2246
    .local v4, "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v0
    :try_end_485
    .catchall {:try_start_462 .. :try_end_485} :catchall_b1e

    move v5, v0

    .line 2247
    .local v5, "builtInLibCount":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_487
    if-ge v0, v5, :cond_49e

    .line 2248
    :try_start_489
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    invoke-virtual {v4, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/SystemConfig$SharedLibraryEntry;

    invoke-virtual {v6, v10}, Lcom/android/server/pm/SharedLibrariesImpl;->addBuiltInSharedLibraryLPw(Lcom/android/server/SystemConfig$SharedLibraryEntry;)V

    .line 2247
    add-int/lit8 v0, v0, 0x1

    goto :goto_487

    .line 2654
    .end local v0    # "i":I
    .end local v4    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .end local v5    # "builtInLibCount":I
    :catchall_497
    move-exception v0

    move-object/from16 v27, v1

    move-object/from16 v20, v9

    goto/16 :goto_b28

    .line 2247
    .restart local v0    # "i":I
    .restart local v4    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .restart local v5    # "builtInLibCount":I
    :cond_49e
    nop

    .line 2253
    .end local v0    # "i":I
    const-wide/16 v11, -0x1

    .line 2254
    .local v11, "undefinedVersion":J
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_4a2
    if-ge v0, v5, :cond_4eb

    .line 2255
    invoke-virtual {v4, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 2256
    .local v10, "name":Ljava/lang/String;
    invoke-virtual {v4, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lcom/android/server/SystemConfig$SharedLibraryEntry;

    move-object/from16 v21, v20

    .line 2257
    .local v21, "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    move-object/from16 v6, v21

    move-object/from16 v21, v4

    .end local v4    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .local v6, "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    .local v21, "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    iget-object v4, v6, Lcom/android/server/SystemConfig$SharedLibraryEntry;->dependencies:[Ljava/lang/String;

    array-length v4, v4

    .line 2258
    .local v4, "dependencyCount":I
    const/16 v23, 0x0

    move/from16 v24, v5

    move/from16 v5, v23

    .local v5, "j":I
    .local v24, "builtInLibCount":I
    :goto_4bf
    if-ge v5, v4, :cond_4e0

    .line 2259
    move/from16 v23, v4

    .end local v4    # "dependencyCount":I
    .local v23, "dependencyCount":I
    iget-object v4, v6, Lcom/android/server/SystemConfig$SharedLibraryEntry;->dependencies:[Ljava/lang/String;

    aget-object v4, v4, v5

    .line 2260
    invoke-interface {v1, v4, v11, v12}, Lcom/android/server/pm/Computer;->getSharedLibraryInfo(Ljava/lang/String;J)Landroid/content/pm/SharedLibraryInfo;

    move-result-object v4

    .line 2261
    .local v4, "dependency":Landroid/content/pm/SharedLibraryInfo;
    if-eqz v4, :cond_4d7

    .line 2262
    move-object/from16 v25, v6

    .end local v6    # "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    .local v25, "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    invoke-interface {v1, v10, v11, v12}, Lcom/android/server/pm/Computer;->getSharedLibraryInfo(Ljava/lang/String;J)Landroid/content/pm/SharedLibraryInfo;

    move-result-object v6

    .line 2263
    invoke-virtual {v6, v4}, Landroid/content/pm/SharedLibraryInfo;->addDependency(Landroid/content/pm/SharedLibraryInfo;)V
    :try_end_4d6
    .catchall {:try_start_489 .. :try_end_4d6} :catchall_497

    goto :goto_4d9

    .line 2261
    .end local v25    # "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    .restart local v6    # "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    :cond_4d7
    move-object/from16 v25, v6

    .line 2258
    .end local v4    # "dependency":Landroid/content/pm/SharedLibraryInfo;
    .end local v6    # "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    .restart local v25    # "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    :goto_4d9
    add-int/lit8 v5, v5, 0x1

    move/from16 v4, v23

    move-object/from16 v6, v25

    goto :goto_4bf

    .end local v23    # "dependencyCount":I
    .end local v25    # "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    .local v4, "dependencyCount":I
    .restart local v6    # "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    :cond_4e0
    move/from16 v23, v4

    move-object/from16 v25, v6

    .line 2254
    .end local v4    # "dependencyCount":I
    .end local v5    # "j":I
    .end local v6    # "entry":Lcom/android/server/SystemConfig$SharedLibraryEntry;
    .end local v10    # "name":Ljava/lang/String;
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v4, v21

    move/from16 v5, v24

    goto :goto_4a2

    .end local v21    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .end local v24    # "builtInLibCount":I
    .local v4, "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .local v5, "builtInLibCount":I
    :cond_4eb
    move-object/from16 v21, v4

    move/from16 v24, v5

    .line 2268
    .end local v0    # "i":I
    .end local v4    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .end local v5    # "builtInLibCount":I
    .restart local v21    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .restart local v24    # "builtInLibCount":I
    :try_start_4ef
    invoke-static {}, Lcom/android/server/pm/SELinuxMMAC;->readInstallPolicy()Z

    .line 2270
    const-string/jumbo v0, "loadFallbacks"

    invoke-virtual {v9, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2271
    invoke-static {}, Landroid/content/pm/FallbackCategoryProvider;->loadFallbacks()V

    .line 2272
    invoke-virtual {v9}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2274
    const-string/jumbo v0, "read user settings"

    invoke-virtual {v9, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2275
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v4, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 2276
    invoke-virtual {v4}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-virtual {v4, v6, v5, v5}, Lcom/android/server/pm/UserManagerInternal;->getUsers(ZZZ)Ljava/util/List;

    move-result-object v4

    .line 2275
    invoke-virtual {v0, v1, v4}, Lcom/android/server/pm/Settings;->readLPw(Lcom/android/server/pm/Computer;Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_51a

    const/4 v0, 0x1

    goto :goto_51b

    :cond_51a
    const/4 v0, 0x0

    :goto_51b
    iput-boolean v0, v7, Lcom/android/server/pm/PackageManagerService;->mFirstBoot:Z

    .line 2281
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    iget-object v4, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v4}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/motorola/server/pm/AppSettingsInternal;->loadAll([I)V

    .line 2283
    invoke-virtual {v9}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2285
    iget-boolean v0, v7, Lcom/android/server/pm/PackageManagerService;->mFirstBoot:Z
    :try_end_531
    .catchall {:try_start_4ef .. :try_end_531} :catchall_b1e

    if-eqz v0, :cond_54b

    .line 2286
    :try_start_533
    const-string/jumbo v0, "setFirstBoot: "

    invoke-virtual {v9, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V
    :try_end_539
    .catchall {:try_start_533 .. :try_end_539} :catchall_497

    .line 2288
    :try_start_539
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInstaller:Lcom/android/server/pm/Installer;

    invoke-virtual {v0}, Lcom/android/server/pm/Installer;->setFirstBoot()V
    :try_end_53e
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_539 .. :try_end_53e} :catch_53f
    .catchall {:try_start_539 .. :try_end_53e} :catchall_497

    .line 2291
    goto :goto_548

    .line 2289
    :catch_53f
    move-exception v0

    nop

    .line 2290
    .local v0, "e":Lcom/android/server/pm/Installer$InstallerException;
    :try_start_541
    const-string v4, "PackageManager"

    const-string v5, "Could not set First Boot: "

    invoke-static {v4, v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2292
    .end local v0    # "e":Lcom/android/server/pm/Installer$InstallerException;
    :goto_548
    invoke-virtual {v9}, Landroid/util/TimingsTraceLog;->traceEnd()V
    :try_end_54b
    .catchall {:try_start_541 .. :try_end_54b} :catchall_497

    .line 2295
    :cond_54b
    :try_start_54b
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    iget-object v4, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v4, v4, Lcom/android/server/pm/Settings;->mPermissions:Lcom/android/server/pm/permission/LegacyPermissionSettings;

    invoke-interface {v0, v4}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->readLegacyPermissionsTEMP(Lcom/android/server/pm/permission/LegacyPermissionSettings;)V

    .line 2296
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-interface {v0}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->readLegacyPermissionStateTEMP()V

    .line 2299
    sget-object v0, Lcom/android/server/pm/PackageManagerService;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    iget-object v4, v7, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0, v7, v4}, Lcom/mediatek/server/pm/PmsExt;->init(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/UserManagerService;)V

    .line 2300
    iget-boolean v0, v7, Lcom/android/server/pm/PackageManagerService;->mFirstBoot:Z
    :try_end_562
    .catchall {:try_start_54b .. :try_end_562} :catchall_b1e

    if-eqz v0, :cond_567

    .line 2301
    :try_start_564
    invoke-static {}, Lcom/android/server/pm/DexOptHelper;->requestCopyPreoptedFiles()V
    :try_end_567
    .catchall {:try_start_564 .. :try_end_567} :catchall_497

    .line 2304
    :cond_567
    :try_start_567
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x104020f

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 2306
    .local v0, "customResolverActivityName":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_576
    .catchall {:try_start_567 .. :try_end_576} :catchall_b1e

    if-nez v4, :cond_57e

    .line 2307
    :try_start_578
    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v4

    iput-object v4, v7, Lcom/android/server/pm/PackageManagerService;->mCustomResolverComponentName:Landroid/content/ComponentName;
    :try_end_57e
    .catchall {:try_start_578 .. :try_end_57e} :catchall_497

    .line 2311
    :cond_57e
    :try_start_57e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 2313
    .local v4, "startTime":J
    const/16 v10, 0xbfe

    invoke-static {v10, v4, v5}, Landroid/util/EventLog;->writeEvent(IJ)I

    .line 2316
    sget-object v10, Lcom/android/server/pm/PackageManagerService;->sMtkSystemServerIns:Lcom/mediatek/server/MtkSystemServer;

    const-string v6, "Android:PMS_scan_START"

    invoke-virtual {v10, v6}, Lcom/mediatek/server/MtkSystemServer;->addBootEvent(Ljava/lang/String;)V

    .line 2319
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mTnPMSEx:Lcom/android/server/pm/ITnPackageManagerServiceEx;

    invoke-interface {v6}, Lcom/android/server/pm/ITnPackageManagerServiceEx;->initPreload()V

    .line 2323
    sget-object v6, Lcom/android/server/pm/PackageManagerService;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    invoke-virtual {v6}, Lcom/mediatek/server/pm/PmsExt;->initBeforeScan()V

    .line 2325
    const-string v6, "BOOTCLASSPATH"

    invoke-static {v6}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v10, v6

    .line 2326
    .local v10, "bootClassPath":Ljava/lang/String;
    const-string v6, "SYSTEMSERVERCLASSPATH"

    invoke-static {v6}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_5a5
    .catchall {:try_start_57e .. :try_end_5a5} :catchall_b1e

    move-object/from16 v23, v6

    .line 2328
    .local v23, "systemServerClassPath":Ljava/lang/String;
    if-nez v10, :cond_5b3

    .line 2329
    :try_start_5a9
    const-string v6, "PackageManager"

    move-object/from16 v31, v0

    .end local v0    # "customResolverActivityName":Ljava/lang/String;
    .local v31, "customResolverActivityName":Ljava/lang/String;
    const-string v0, "No BOOTCLASSPATH found!"

    invoke-static {v6, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5b5

    .line 2328
    .end local v31    # "customResolverActivityName":Ljava/lang/String;
    .restart local v0    # "customResolverActivityName":Ljava/lang/String;
    :cond_5b3
    move-object/from16 v31, v0

    .line 2332
    .end local v0    # "customResolverActivityName":Ljava/lang/String;
    .restart local v31    # "customResolverActivityName":Ljava/lang/String;
    :goto_5b5
    if-nez v23, :cond_5be

    .line 2333
    const-string v0, "PackageManager"

    const-string v6, "No SYSTEMSERVERCLASSPATH found!"

    invoke-static {v0, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5be
    .catchall {:try_start_5a9 .. :try_end_5be} :catchall_497

    .line 2336
    :cond_5be
    :try_start_5be
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0}, Lcom/android/server/pm/Settings;->getInternalVersion()Lcom/android/server/pm/Settings$VersionInfo;

    move-result-object v0

    .line 2337
    .local v0, "ver":Lcom/android/server/pm/Settings$VersionInfo;
    iget-object v6, v0, Lcom/android/server/pm/Settings$VersionInfo;->fingerprint:Ljava/lang/String;

    .line 2338
    move-object/from16 v8, p3

    invoke-virtual {v8, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5d0

    const/4 v6, 0x1

    goto :goto_5d1

    :cond_5d0
    const/4 v6, 0x0

    :goto_5d1
    iput-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z

    .line 2339
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z
    :try_end_5d5
    .catchall {:try_start_5be .. :try_end_5d5} :catchall_b1e

    if-eqz v6, :cond_611

    .line 2340
    :try_start_5d7
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Upgrading from "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/android/server/pm/Settings$VersionInfo;->fingerprint:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/android/server/pm/Settings$VersionInfo;->buildFingerprint:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ") to "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x4

    invoke-static {v8, v6}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V
    :try_end_611
    .catchall {:try_start_5d7 .. :try_end_611} :catchall_497

    .line 2344
    :cond_611
    :try_start_611
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z
    :try_end_613
    .catchall {:try_start_611 .. :try_end_613} :catchall_b1e

    if-eqz v6, :cond_618

    :try_start_615
    iget v6, v0, Lcom/android/server/pm/Settings$VersionInfo;->sdkVersion:I
    :try_end_617
    .catchall {:try_start_615 .. :try_end_617} :catchall_497

    goto :goto_619

    :cond_618
    const/4 v6, -0x1

    :goto_619
    :try_start_619
    iput v6, v7, Lcom/android/server/pm/PackageManagerService;->mPriorSdkVersion:I

    .line 2345
    new-instance v6, Lcom/android/server/pm/InitAppsHelper;

    iget-object v8, v7, Lcom/android/server/pm/PackageManagerService;->mApexManager:Lcom/android/server/pm/ApexManager;

    move-object/from16 v33, v10

    .end local v10    # "bootClassPath":Ljava/lang/String;
    .local v33, "bootClassPath":Ljava/lang/String;
    iget-object v10, v7, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    move-wide/from16 v34, v11

    .end local v11    # "undefinedVersion":J
    .local v34, "undefinedVersion":J
    iget-object v11, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 2346
    invoke-virtual {v11}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemPartitions()Ljava/util/List;

    move-result-object v11

    invoke-direct {v6, v7, v8, v10, v11}, Lcom/android/server/pm/InitAppsHelper;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/ApexManager;Lcom/android/server/pm/InstallPackageHelper;Ljava/util/List;)V

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInitAppsHelper:Lcom/android/server/pm/InitAppsHelper;

    .line 2349
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z
    :try_end_632
    .catchall {:try_start_619 .. :try_end_632} :catchall_b1e

    if-eqz v6, :cond_63c

    :try_start_634
    iget v6, v0, Lcom/android/server/pm/Settings$VersionInfo;->sdkVersion:I
    :try_end_636
    .catchall {:try_start_634 .. :try_end_636} :catchall_497

    const/16 v8, 0x16

    if-gt v6, v8, :cond_63c

    const/4 v6, 0x1

    goto :goto_63d

    :cond_63c
    const/4 v6, 0x0

    :goto_63d
    :try_start_63d
    iput-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mPromoteSystemApps:Z

    .line 2352
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z
    :try_end_641
    .catchall {:try_start_63d .. :try_end_641} :catchall_b1e

    if-eqz v6, :cond_64b

    :try_start_643
    iget v6, v0, Lcom/android/server/pm/Settings$VersionInfo;->sdkVersion:I
    :try_end_645
    .catchall {:try_start_643 .. :try_end_645} :catchall_497

    const/16 v8, 0x19

    if-ge v6, v8, :cond_64b

    const/4 v6, 0x1

    goto :goto_64c

    :cond_64b
    const/4 v6, 0x0

    :goto_64c
    :try_start_64c
    iput-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsPreNMR1Upgrade:Z

    .line 2353
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z
    :try_end_650
    .catchall {:try_start_64c .. :try_end_650} :catchall_b1e

    if-eqz v6, :cond_65a

    :try_start_652
    iget v6, v0, Lcom/android/server/pm/Settings$VersionInfo;->sdkVersion:I
    :try_end_654
    .catchall {:try_start_652 .. :try_end_654} :catchall_497

    const/16 v8, 0x1d

    if-ge v6, v8, :cond_65a

    const/4 v6, 0x1

    goto :goto_65b

    :cond_65a
    const/4 v6, 0x0

    :goto_65b
    :try_start_65b
    iput-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsPreQUpgrade:Z

    .line 2355
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    .line 2356
    invoke-virtual {v6}, Lcom/android/server/pm/Settings;->getPackagesLocked()Lcom/android/server/utils/WatchedArrayMap;

    move-result-object v6

    move-object v8, v6

    .line 2358
    .local v8, "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->isDeviceUpgrading()Z

    move-result v6
    :try_end_668
    .catchall {:try_start_65b .. :try_end_668} :catchall_b1e

    if-eqz v6, :cond_6a0

    .line 2361
    :try_start_66a
    new-instance v6, Landroid/util/ArraySet;

    invoke-virtual {v8}, Lcom/android/server/utils/WatchedArrayMap;->size()I

    move-result v10

    invoke-direct {v6, v10}, Landroid/util/ArraySet;-><init>(I)V

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mExistingPackages:Landroid/util/ArraySet;

    .line 2362
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_676
    invoke-virtual {v8}, Lcom/android/server/utils/WatchedArrayMap;->size()I

    move-result v10

    if-ge v6, v10, :cond_68e

    .line 2363
    iget-object v10, v7, Lcom/android/server/pm/PackageManagerService;->mExistingPackages:Landroid/util/ArraySet;

    invoke-virtual {v8, v6}, Lcom/android/server/utils/WatchedArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v11}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 2362
    add-int/lit8 v6, v6, 0x1

    goto :goto_676

    :cond_68e
    nop

    .line 2369
    .end local v6    # "i":I
    const-string v6, "cross profile intent filter update"

    invoke-virtual {v9, v6}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2370
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageManagerServiceInjector;->getCrossProfileIntentFilterHelper()Lcom/android/server/pm/CrossProfileIntentFilterHelper;

    move-result-object v6

    .line 2371
    invoke-virtual {v6}, Lcom/android/server/pm/CrossProfileIntentFilterHelper;->updateDefaultCrossProfileIntentFilter()V

    .line 2372
    invoke-virtual {v9}, Landroid/util/TimingsTraceLog;->traceEnd()V
    :try_end_6a0
    .catchall {:try_start_66a .. :try_end_6a0} :catchall_497

    .line 2375
    :cond_6a0
    :try_start_6a0
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsEngBuild:Z

    iget-boolean v10, v7, Lcom/android/server/pm/PackageManagerService;->mIsUserDebugBuild:Z

    iget-object v11, v7, Lcom/android/server/pm/PackageManagerService;->mIncrementalVersion:Ljava/lang/String;

    invoke-static {v6, v10, v11}, Lcom/android/server/pm/PackageManagerServiceUtils;->preparePackageParserCache(ZZLjava/lang/String;)Ljava/io/File;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mCacheDir:Ljava/io/File;

    .line 2378
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemConfig()Lcom/android/server/SystemConfig;

    move-result-object v6

    .line 2379
    invoke-virtual {v6}, Lcom/android/server/SystemConfig;->getInitialNonStoppedSystemPackages()Ljava/util/Set;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInitialNonStoppedSystemPackages:Ljava/util/Set;

    .line 2380
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    .line 2381
    const v10, 0x111023b

    invoke-virtual {v6, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v6

    iput-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mShouldStopSystemPackagesByDefault:Z

    .line 2383
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v6}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v6

    move-object v10, v6

    .line 2384
    .local v10, "userIds":[I
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageManagerServiceInjector;->getScanningCachingPackageParser()Lcom/android/internal/pm/parsing/PackageParser2;

    move-result-object v6

    move-object v11, v6

    .line 2385
    .local v11, "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInitAppsHelper:Lcom/android/server/pm/InitAppsHelper;

    move-object/from16 v25, v6

    move-object/from16 v26, v11

    move-object/from16 v27, v8

    move-object/from16 v28, v10

    move-wide/from16 v29, v4

    invoke-virtual/range {v25 .. v30}, Lcom/android/server/pm/InitAppsHelper;->initSystemApps(Lcom/android/internal/pm/parsing/PackageParser2;Lcom/android/server/utils/WatchedArrayMap;[IJ)Lcom/android/internal/content/om/OverlayConfig;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mOverlayConfig:Lcom/android/internal/content/om/OverlayConfig;

    .line 2387
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInitAppsHelper:Lcom/android/server/pm/InitAppsHelper;

    invoke-virtual {v6, v11, v10, v4, v5}, Lcom/android/server/pm/InitAppsHelper;->initNonSystemApps(Lcom/android/internal/pm/parsing/PackageParser2;[IJ)V

    .line 2388
    invoke-virtual {v11}, Lcom/android/internal/pm/parsing/PackageParser2;->close()V

    .line 2390
    invoke-direct {v7, v1}, Lcom/android/server/pm/PackageManagerService;->getRequiredButNotReallyRequiredVerifiersLPr(Lcom/android/server/pm/Computer;)[Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mRequiredVerifierPackages:[Ljava/lang/String;

    .line 2391
    invoke-direct {v7, v1}, Lcom/android/server/pm/PackageManagerService;->getRequiredInstallerLPr(Lcom/android/server/pm/Computer;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mRequiredInstallerPackage:Ljava/lang/String;

    .line 2392
    invoke-direct {v7, v1}, Lcom/android/server/pm/PackageManagerService;->getRequiredUninstallerLPr(Lcom/android/server/pm/Computer;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mRequiredUninstallerPackage:Ljava/lang/String;

    .line 2396
    invoke-direct {v7, v1}, Lcom/android/server/pm/PackageManagerService;->getRequiredPermissionControllerLPr(Lcom/android/server/pm/Computer;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mRequiredPermissionControllerPackage:Ljava/lang/String;

    .line 2399
    invoke-direct {v7, v1}, Lcom/android/server/pm/PackageManagerService;->getStorageManagerPackageName(Lcom/android/server/pm/Computer;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mStorageManagerPackage:Ljava/lang/String;

    .line 2403
    invoke-direct {v7, v1}, Lcom/android/server/pm/PackageManagerService;->getSetupWizardPackageNameImpl(Lcom/android/server/pm/Computer;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mSetupWizardPackage:Ljava/lang/String;

    .line 2404
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mComponentResolver:Lcom/android/server/pm/resolution/ComponentResolver;

    iget-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mSetupWizardPackage:Ljava/lang/String;

    invoke-virtual {v6, v12}, Lcom/android/server/pm/resolution/ComponentResolver;->fixProtectedFilterPriorities(Ljava/lang/String;)V

    .line 2406
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 2407
    const v12, 0x10402ba

    invoke-virtual {v6, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 2406
    invoke-virtual {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mDefaultTextClassifierPackage:Ljava/lang/String;

    .line 2408
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 2409
    const v12, 0x1040245

    invoke-virtual {v6, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 2408
    invoke-virtual {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mSystemTextClassifierPackageName:Ljava/lang/String;

    .line 2410
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 2411
    const v12, 0x104024d

    invoke-virtual {v6, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 2410
    invoke-virtual {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mConfiguratorPackage:Ljava/lang/String;

    .line 2412
    nop

    .line 2413
    const v6, 0x1040218

    invoke-virtual {v7, v6}, Lcom/android/server/pm/PackageManagerService;->getPackageFromComponentString(I)Ljava/lang/String;

    move-result-object v6

    .line 2412
    invoke-virtual {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mAppPredictionServicePackage:Ljava/lang/String;

    .line 2414
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 2415
    const v12, 0x1040279

    invoke-virtual {v6, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 2414
    invoke-virtual {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mIncidentReportApproverPackage:Ljava/lang/String;

    .line 2416
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->getRetailDemoPackageName()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mRetailDemoPackage:Ljava/lang/String;

    .line 2417
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 2418
    invoke-virtual {v6}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemConfig()Lcom/android/server/SystemConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/SystemConfig;->getOverlayConfigSignaturePackage()Ljava/lang/String;

    move-result-object v6

    .line 2417
    invoke-virtual {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mOverlayConfigSignaturePackage:Ljava/lang/String;

    .line 2419
    nop

    .line 2420
    const v6, 0x10402a6

    invoke-virtual {v7, v6}, Lcom/android/server/pm/PackageManagerService;->getPackageFromComponentString(I)Ljava/lang/String;

    move-result-object v6

    .line 2419
    invoke-virtual {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mRecentsPackage:Ljava/lang/String;

    .line 2421
    nop

    .line 2422
    const v6, 0x1040217

    invoke-virtual {v7, v6}, Lcom/android/server/pm/PackageManagerService;->getPackageFromComponentString(I)Ljava/lang/String;

    move-result-object v6

    .line 2421
    invoke-virtual {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mAmbientContextDetectionPackage:Ljava/lang/String;

    .line 2424
    nop

    .line 2425
    const v6, 0x104024a

    invoke-virtual {v7, v6}, Lcom/android/server/pm/PackageManagerService;->getPackageFromComponentString(I)Ljava/lang/String;

    move-result-object v6

    .line 2424
    invoke-virtual {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mWearableSensingPackage:Ljava/lang/String;

    .line 2430
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    iget-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    .line 2431
    invoke-static {v12}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v12

    .line 2430
    move-object/from16 v25, v11

    const/4 v11, 0x0

    .end local v11    # "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    .local v25, "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    invoke-virtual {v6, v11, v11, v12}, Lcom/android/server/pm/SharedLibrariesImpl;->updateAllSharedLibrariesLPw(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Ljava/util/Map;)Ljava/util/ArrayList;

    .line 2433
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v6}, Lcom/android/server/pm/Settings;->getAllSharedUsersLPw()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7bc
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11
    :try_end_7c0
    .catchall {:try_start_6a0 .. :try_end_7c0} :catchall_b1e

    if-eqz v11, :cond_7e8

    :try_start_7c2
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/pm/SharedUserSetting;

    .line 2437
    .local v11, "setting":Lcom/android/server/pm/SharedUserSetting;
    iget-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 2440
    invoke-virtual {v12}, Lcom/android/server/pm/PackageManagerServiceInjector;->getAbiHelper()Lcom/android/server/pm/PackageAbiHelper;

    move-result-object v12

    .line 2441
    move-object/from16 v26, v6

    invoke-virtual {v11}, Lcom/android/server/pm/SharedUserSetting;->getPackageStates()Landroid/util/ArraySet;

    move-result-object v6

    .line 2440
    const/4 v13, 0x0

    invoke-interface {v12, v6, v13}, Lcom/android/server/pm/PackageAbiHelper;->getAdjustedAbiForSharedUser(Landroid/util/ArraySet;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v6

    .line 2438
    invoke-static {v11, v13, v6}, Lcom/android/server/pm/ScanPackageUtils;->applyAdjustedAbiToSharedUser(Lcom/android/server/pm/SharedUserSetting;Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    .line 2444
    .local v6, "changedAbiCodePath":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v11}, Lcom/android/server/pm/SharedUserSetting;->fixSeInfoLocked()V

    .line 2445
    invoke-virtual {v11}, Lcom/android/server/pm/SharedUserSetting;->updateProcesses()V
    :try_end_7e3
    .catchall {:try_start_7c2 .. :try_end_7e3} :catchall_497

    .line 2446
    .end local v6    # "changedAbiCodePath":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "setting":Lcom/android/server/pm/SharedUserSetting;
    move/from16 v13, p5

    move-object/from16 v6, v26

    goto :goto_7bc

    .line 2450
    :cond_7e8
    :try_start_7e8
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mPackageUsage:Lcom/android/server/pm/PackageUsage;

    invoke-virtual {v6, v8}, Lcom/android/server/pm/AbstractStatsBase;->read(Ljava/lang/Object;)V

    .line 2451
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mCompilerStats:Lcom/android/server/pm/CompilerStats;

    invoke-virtual {v6}, Lcom/android/server/pm/CompilerStats;->read()V

    .line 2453
    nop

    .line 2454
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 2453
    const/16 v6, 0xc12

    invoke-static {v6, v11, v12}, Landroid/util/EventLog;->writeEvent(IJ)I

    .line 2456
    sget-object v6, Lcom/android/server/pm/PackageManagerService;->sMtkSystemServerIns:Lcom/mediatek/server/MtkSystemServer;

    const-string v11, "Android:PMS_scan_END"

    invoke-virtual {v6, v11}, Lcom/mediatek/server/MtkSystemServer;->addBootEvent(Ljava/lang/String;)V

    .line 2457
    const-string v6, "PackageManager"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Time to scan packages: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2458
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v4

    long-to-float v12, v12

    const/high16 v13, 0x447a0000    # 1000.0f

    div-float/2addr v12, v13

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v12, " seconds"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2457
    invoke-static {v6, v11}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2467
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z
    :try_end_829
    .catchall {:try_start_7e8 .. :try_end_829} :catchall_b1e

    if-eqz v6, :cond_852

    .line 2468
    :try_start_82b
    const-string v6, "PackageManager"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Partitions fingerprint changed from "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/android/server/pm/Settings$VersionInfo;->fingerprint:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " to "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v12, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "; regranting permissions for internal storage"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v11}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_852
    .catchall {:try_start_82b .. :try_end_852} :catchall_497

    .line 2472
    :cond_852
    :try_start_852
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    sget-object v11, Landroid/os/storage/StorageManager;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    iget-boolean v12, v7, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z

    invoke-interface {v6, v11, v12}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->onStorageVolumeMounted(Ljava/lang/String;Z)V

    .line 2474
    iget v6, v7, Lcom/android/server/pm/PackageManagerService;->mSdkVersion:I

    iput v6, v0, Lcom/android/server/pm/Settings$VersionInfo;->sdkVersion:I

    .line 2478
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mPromoteSystemApps:Z
    :try_end_861
    .catchall {:try_start_852 .. :try_end_861} :catchall_b1e

    if-nez v6, :cond_867

    :try_start_863
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mFirstBoot:Z
    :try_end_865
    .catchall {:try_start_863 .. :try_end_865} :catchall_497

    if-eqz v6, :cond_88c

    .line 2479
    :cond_867
    :try_start_867
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v6

    const/4 v11, 0x1

    invoke-virtual {v6, v11}, Lcom/android/server/pm/UserManagerInternal;->getUsers(Z)Ljava/util/List;

    move-result-object v12

    move-object v11, v12

    .line 2480
    .local v11, "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_874
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13
    :try_end_878
    .catchall {:try_start_867 .. :try_end_878} :catchall_b1e

    if-ge v12, v13, :cond_88c

    .line 2481
    :try_start_87a
    iget-object v13, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v6, v20

    check-cast v6, Landroid/content/pm/UserInfo;

    iget v6, v6, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v13, v6}, Lcom/android/server/pm/Settings;->applyDefaultPreferredAppsLPw(I)V
    :try_end_889
    .catchall {:try_start_87a .. :try_end_889} :catchall_497

    .line 2480
    add-int/lit8 v12, v12, 0x1

    goto :goto_874

    .line 2490
    .end local v11    # "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    .end local v12    # "i":I
    :cond_88c
    :try_start_88c
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z
    :try_end_88e
    .catchall {:try_start_88c .. :try_end_88e} :catchall_b1e

    if-eqz v6, :cond_8d0

    .line 2491
    :try_start_890
    const-string v6, "PackageManager"

    const-string v11, "Build fingerprint changed; clearing code caches"

    invoke-static {v6, v11}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2492
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_898
    invoke-virtual {v8}, Lcom/android/server/utils/WatchedArrayMap;->size()I

    move-result v11

    if-ge v6, v11, :cond_8c7

    .line 2493
    invoke-virtual {v8, v6}, Lcom/android/server/utils/WatchedArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/pm/PackageSetting;

    .line 2494
    .local v11, "ps":Lcom/android/server/pm/PackageSetting;
    sget-object v12, Landroid/os/storage/StorageManager;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    invoke-virtual {v11}, Lcom/android/server/pm/PackageSetting;->getVolumeUuid()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8c0

    .line 2496
    iget-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    invoke-virtual {v11}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v13

    move-object/from16 v20, v11

    .end local v11    # "ps":Lcom/android/server/pm/PackageSetting;
    .local v20, "ps":Lcom/android/server/pm/PackageSetting;
    const v11, 0x20027

    const/4 v14, -0x1

    invoke-virtual {v12, v13, v14, v11}, Lcom/android/server/pm/AppDataHelper;->clearAppDataLIF(Lcom/android/server/pm/pkg/AndroidPackage;II)V

    goto :goto_8c2

    .line 2494
    .end local v20    # "ps":Lcom/android/server/pm/PackageSetting;
    .restart local v11    # "ps":Lcom/android/server/pm/PackageSetting;
    :cond_8c0
    move-object/from16 v20, v11

    .line 2492
    .end local v11    # "ps":Lcom/android/server/pm/PackageSetting;
    :goto_8c2
    add-int/lit8 v6, v6, 0x1

    move/from16 v14, p6

    goto :goto_898

    :cond_8c7
    nop

    .line 2502
    .end local v6    # "i":I
    sget-object v6, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    iput-object v6, v0, Lcom/android/server/pm/Settings$VersionInfo;->buildFingerprint:Ljava/lang/String;

    .line 2503
    sget-object v6, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    iput-object v6, v0, Lcom/android/server/pm/Settings$VersionInfo;->fingerprint:Ljava/lang/String;
    :try_end_8d0
    .catchall {:try_start_890 .. :try_end_8d0} :catchall_497

    .line 2507
    :cond_8d0
    :try_start_8d0
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    invoke-virtual {v6}, Lcom/android/server/pm/AppDataHelper;->fixAppsDataOnBoot()Ljava/util/concurrent/Future;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mPrepareAppDataFuture:Ljava/util/concurrent/Future;

    .line 2511
    iget-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mIsPreQUpgrade:Z
    :try_end_8da
    .catchall {:try_start_8d0 .. :try_end_8da} :catchall_b1e

    if-eqz v6, :cond_902

    .line 2512
    :try_start_8dc
    const-string v6, "PackageManager"

    const-string v11, "Allowlisting all existing apps to hide their icons"

    invoke-static {v6, v11}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2513
    invoke-virtual {v8}, Lcom/android/server/utils/WatchedArrayMap;->size()I

    move-result v6

    .line 2514
    .local v6, "size":I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_8e8
    if-ge v11, v6, :cond_902

    .line 2515
    invoke-virtual {v8, v11}, Lcom/android/server/utils/WatchedArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/pm/PackageSetting;

    .line 2516
    .local v12, "ps":Lcom/android/server/pm/PackageSetting;
    invoke-virtual {v12}, Lcom/android/server/pm/SettingBase;->getFlags()I

    move-result v13

    const/4 v14, 0x1

    and-int/2addr v13, v14

    if-eqz v13, :cond_8f9

    .line 2517
    goto :goto_8ff

    .line 2519
    :cond_8f9
    sget-object v13, Landroid/content/pm/PackageManager;->APP_DETAILS_ACTIVITY_CLASS_NAME:Ljava/lang/String;

    const/4 v14, 0x0

    invoke-virtual {v12, v13, v14}, Lcom/android/server/pm/PackageSetting;->disableComponentLPw(Ljava/lang/String;I)Z
    :try_end_8ff
    .catchall {:try_start_8dc .. :try_end_8ff} :catchall_497

    .line 2514
    .end local v12    # "ps":Lcom/android/server/pm/PackageSetting;
    :goto_8ff
    add-int/lit8 v11, v11, 0x1

    goto :goto_8e8

    .line 2525
    .end local v6    # "size":I
    .end local v11    # "i":I
    :cond_902
    const/4 v6, 0x0

    :try_start_903
    iput-boolean v6, v7, Lcom/android/server/pm/PackageManagerService;->mPromoteSystemApps:Z

    .line 2528
    const/4 v6, 0x3

    iput v6, v0, Lcom/android/server/pm/Settings$VersionInfo;->databaseVersion:I

    .line 2531
    const-string/jumbo v11, "write settings"

    invoke-virtual {v9, v11}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2532
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP()V

    .line 2533
    invoke-virtual {v9}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2534
    nop

    .line 2535
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 2534
    const/16 v13, 0xc1c

    invoke-static {v13, v11, v12}, Landroid/util/EventLog;->writeEvent(IJ)I

    .line 2537
    sget-object v11, Lcom/android/server/pm/PackageManagerService;->sMtkSystemServerIns:Lcom/mediatek/server/MtkSystemServer;

    const-string v12, "Android:PMS_READY"

    invoke-virtual {v11, v12}, Lcom/mediatek/server/MtkSystemServer;->addBootEvent(Ljava/lang/String;)V

    .line 2539
    nop

    .line 2540
    invoke-direct {v7, v1}, Lcom/android/server/pm/PackageManagerService;->getIntentFilterVerifierComponentNameLPr(Lcom/android/server/pm/Computer;)Landroid/content/ComponentName;

    move-result-object v36

    .line 2541
    .local v36, "intentFilterVerifierComponent":Landroid/content/ComponentName;
    nop

    .line 2542
    const/4 v11, 0x0

    invoke-direct {v7, v1, v11}, Lcom/android/server/pm/PackageManagerService;->getDomainVerificationAgentComponentNameLPr(Lcom/android/server/pm/Computer;I)Landroid/content/ComponentName;

    move-result-object v37

    .line 2544
    .local v37, "domainVerificationAgent":Landroid/content/ComponentName;
    iget-object v11, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    iget-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    iget-object v13, v7, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    .line 2546
    invoke-interface {v13}, Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;->getCollector()Lcom/android/server/pm/verify/domain/DomainVerificationCollector;

    move-result-object v40

    iget-object v13, v7, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationConnection:Lcom/android/server/pm/DomainVerificationConnection;

    .line 2544
    move-object/from16 v38, v11

    move-object/from16 v39, v12

    move-object/from16 v41, v13

    invoke-static/range {v36 .. v41}, Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;->makeProxy(Landroid/content/ComponentName;Landroid/content/ComponentName;Landroid/content/Context;Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;Lcom/android/server/pm/verify/domain/DomainVerificationCollector;Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxyV1$Connection;)Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;

    move-result-object v11

    .line 2549
    .local v11, "domainVerificationProxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    iget-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    invoke-interface {v12, v11}, Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;->setProxy(Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;)V

    .line 2551
    invoke-direct {v7, v1}, Lcom/android/server/pm/PackageManagerService;->getRequiredServicesExtensionPackageLPr(Lcom/android/server/pm/Computer;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mServicesExtensionPackageName:Ljava/lang/String;

    .line 2552
    const-string v12, "android.ext.shared"

    const/4 v13, -0x1

    invoke-direct {v7, v1, v12, v13}, Lcom/android/server/pm/PackageManagerService;->getRequiredSharedLibrary(Lcom/android/server/pm/Computer;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mSharedSystemSharedLibraryPackageName:Ljava/lang/String;

    .line 2556
    iget-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v13, v7, Lcom/android/server/pm/PackageManagerService;->mRequiredPermissionControllerPackage:Ljava/lang/String;
    :try_end_95e
    .catchall {:try_start_903 .. :try_end_95e} :catchall_b1e

    .line 2557
    const-wide/16 v6, 0x0

    const/4 v14, 0x0

    :try_start_961
    invoke-interface {v1, v13, v6, v7, v14}, Lcom/android/server/pm/Computer;->getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;

    move-result-object v13

    .line 2558
    invoke-virtual {v13}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v6

    .line 2556
    invoke-virtual {v12, v6, v7}, Lcom/android/server/pm/Settings;->setPermissionControllerVersion(J)V

    .line 2561
    invoke-static {v1}, Lcom/android/server/pm/PackageManagerService;->getRequiredSdkSandboxPackageName(Lcom/android/server/pm/Computer;)Ljava/lang/String;

    move-result-object v6
    :try_end_970
    .catchall {:try_start_961 .. :try_end_970} :catchall_b24

    const-wide/16 v12, 0x0

    move-object/from16 v7, p0

    :try_start_974
    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mRequiredSdkSandboxPackage:Ljava/lang/String;

    .line 2564
    new-instance v6, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda10;

    invoke-direct {v6, v7, v10}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/pm/PackageManagerService;[I)V

    invoke-virtual {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->forEachPackageState(Lcom/android/server/pm/Computer;Ljava/util/function/Consumer;)V

    .line 2578
    iget-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPackageInstallerService()Lcom/android/server/pm/PackageInstallerService;

    move-result-object v6

    iput-object v6, v7, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    .line 2579
    invoke-virtual {v7, v1}, Lcom/android/server/pm/PackageManagerService;->getInstantAppResolver(Lcom/android/server/pm/Computer;)Landroid/content/ComponentName;

    move-result-object v6
    :try_end_98a
    .catchall {:try_start_974 .. :try_end_98a} :catchall_b1e

    .line 2580
    .local v6, "instantAppResolverComponent":Landroid/content/ComponentName;
    if-eqz v6, :cond_9b7

    .line 2581
    :try_start_98c
    sget-boolean v19, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v19, :cond_9a6

    .line 2582
    const-string v14, "PackageManager"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Set ephemeral resolver: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v14, v12}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2584
    :cond_9a6
    iget-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 2585
    invoke-virtual {v12, v6}, Lcom/android/server/pm/PackageManagerServiceInjector;->getInstantAppResolverConnection(Landroid/content/ComponentName;)Lcom/android/server/pm/InstantAppResolverConnection;

    move-result-object v12

    iput-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mInstantAppResolverConnection:Lcom/android/server/pm/InstantAppResolverConnection;

    .line 2586
    nop

    .line 2587
    invoke-direct {v7, v1, v6}, Lcom/android/server/pm/PackageManagerService;->getInstantAppResolverSettingsLPr(Lcom/android/server/pm/Computer;Landroid/content/ComponentName;)Landroid/content/ComponentName;

    move-result-object v12

    iput-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mInstantAppResolverSettingsComponent:Landroid/content/ComponentName;
    :try_end_9b5
    .catchall {:try_start_98c .. :try_end_9b5} :catchall_497

    const/4 v12, 0x0

    goto :goto_9bc

    .line 2590
    :cond_9b7
    const/4 v12, 0x0

    :try_start_9b8
    iput-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mInstantAppResolverConnection:Lcom/android/server/pm/InstantAppResolverConnection;

    .line 2591
    iput-object v12, v7, Lcom/android/server/pm/PackageManagerService;->mInstantAppResolverSettingsComponent:Landroid/content/ComponentName;

    .line 2593
    :goto_9bc
    invoke-virtual {v7, v12}, Lcom/android/server/pm/PackageManagerService;->updateInstantAppInstallerLocked(Ljava/lang/String;)V

    .line 2603
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    .line 2604
    .local v12, "userPackages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/content/pm/PackageInfo;>;>;"
    array-length v13, v10
    :try_end_9c5
    .catchall {:try_start_9b8 .. :try_end_9c5} :catchall_b1e

    const/4 v14, 0x0

    :goto_9c6
    if-ge v14, v13, :cond_a01

    :try_start_9c8
    aget v18, v10, v14

    move/from16 v19, v18

    .line 2605
    .local v19, "userId":I
    move-object/from16 v18, v0

    .end local v0    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .local v18, "ver":Lcom/android/server/pm/Settings$VersionInfo;
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_9d2
    .catchall {:try_start_9c8 .. :try_end_9d2} :catchall_9fa

    move-object/from16 v28, v8

    move-object/from16 v20, v9

    const-wide/16 v8, 0x0

    move/from16 v42, v19

    move-object/from16 v19, v6

    move/from16 v6, v42

    .end local v8    # "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .local v6, "userId":I
    .local v19, "instantAppResolverComponent":Landroid/content/ComponentName;
    .local v20, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .local v28, "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    :try_start_9de
    invoke-interface {v1, v8, v9, v6}, Lcom/android/server/pm/Computer;->getInstalledPackages(JI)Landroid/content/pm/ParceledListSlice;

    move-result-object v26

    .line 2606
    invoke-virtual/range {v26 .. v26}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v8

    .line 2605
    invoke-interface {v12, v0, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9e9
    .catchall {:try_start_9de .. :try_end_9e9} :catchall_9f5

    .line 2604
    nop

    .end local v6    # "userId":I
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, v18

    move-object/from16 v6, v19

    move-object/from16 v9, v20

    move-object/from16 v8, v28

    goto :goto_9c6

    .line 2654
    .end local v4    # "startTime":J
    .end local v10    # "userIds":[I
    .end local v11    # "domainVerificationProxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    .end local v12    # "userPackages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/content/pm/PackageInfo;>;>;"
    .end local v18    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .end local v19    # "instantAppResolverComponent":Landroid/content/ComponentName;
    .end local v21    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .end local v23    # "systemServerClassPath":Ljava/lang/String;
    .end local v24    # "builtInLibCount":I
    .end local v25    # "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    .end local v28    # "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v31    # "customResolverActivityName":Ljava/lang/String;
    .end local v33    # "bootClassPath":Ljava/lang/String;
    .end local v34    # "undefinedVersion":J
    .end local v36    # "intentFilterVerifierComponent":Landroid/content/ComponentName;
    .end local v37    # "domainVerificationAgent":Landroid/content/ComponentName;
    :catchall_9f5
    move-exception v0

    move-object/from16 v27, v1

    goto/16 :goto_b28

    .end local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    :catchall_9fa
    move-exception v0

    move-object/from16 v20, v9

    move-object/from16 v27, v1

    .end local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    goto/16 :goto_b28

    .line 2608
    .end local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v0    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .restart local v4    # "startTime":J
    .local v6, "instantAppResolverComponent":Landroid/content/ComponentName;
    .restart local v8    # "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v10    # "userIds":[I
    .restart local v11    # "domainVerificationProxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    .restart local v12    # "userPackages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/content/pm/PackageInfo;>;>;"
    .restart local v21    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .restart local v23    # "systemServerClassPath":Ljava/lang/String;
    .restart local v24    # "builtInLibCount":I
    .restart local v25    # "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    .restart local v31    # "customResolverActivityName":Ljava/lang/String;
    .restart local v33    # "bootClassPath":Ljava/lang/String;
    .restart local v34    # "undefinedVersion":J
    .restart local v36    # "intentFilterVerifierComponent":Landroid/content/ComponentName;
    .restart local v37    # "domainVerificationAgent":Landroid/content/ComponentName;
    :cond_a01
    move-object/from16 v18, v0

    move-object/from16 v19, v6

    move-object/from16 v28, v8

    move-object/from16 v20, v9

    .end local v0    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .end local v6    # "instantAppResolverComponent":Landroid/content/ComponentName;
    .end local v8    # "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v18    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .restart local v19    # "instantAppResolverComponent":Landroid/content/ComponentName;
    .restart local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v28    # "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    :try_start_a09
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    invoke-virtual {v0, v12}, Lcom/android/server/pm/dex/DexManager;->load(Ljava/util/Map;)V

    .line 2609
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mDynamicCodeLogger:Lcom/android/server/pm/dex/DynamicCodeLogger;

    invoke-virtual {v0, v12}, Lcom/android/server/pm/dex/DynamicCodeLogger;->load(Ljava/util/Map;)V

    .line 2610
    iget-boolean v0, v7, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z
    :try_end_a15
    .catchall {:try_start_a09 .. :try_end_a15} :catchall_ac6

    if-eqz v0, :cond_a24

    .line 2611
    nop

    .line 2614
    :try_start_a18
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v4

    .line 2611
    const/16 v0, 0xef

    const/16 v6, 0xd

    invoke-static {v0, v6, v8, v9}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIJ)V
    :try_end_a24
    .catchall {:try_start_a18 .. :try_end_a24} :catchall_9f5

    .line 2619
    :cond_a24
    :try_start_a24
    iget-boolean v0, v7, Lcom/android/server/pm/PackageManagerService;->mFirstBoot:Z
    :try_end_a26
    .catchall {:try_start_a24 .. :try_end_a26} :catchall_ac6

    if-nez v0, :cond_a2e

    :try_start_a28
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->isDeviceUpgrading()Z

    move-result v0
    :try_end_a2c
    .catchall {:try_start_a28 .. :try_end_a2c} :catchall_9f5

    if-eqz v0, :cond_a2f

    :cond_a2e
    goto :goto_a35

    :cond_a2f
    move-object/from16 v27, v1

    move-wide/from16 v29, v4

    goto/16 :goto_ad0

    .line 2620
    :goto_a35
    :try_start_a35
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/SystemConfig;->getAppMetadataFilePaths()Landroid/util/ArrayMap;

    move-result-object v0

    .line 2621
    .local v0, "paths":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_a41
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_aca

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 2622
    .local v8, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 2623
    .local v9, "pkgName":Ljava/lang/String;
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 2624
    .local v13, "path":Ljava/lang/String;
    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2625
    .local v14, "file":Ljava/io/File;
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v26

    if-nez v26, :cond_a65

    .line 2626
    const/4 v13, 0x0

    .line 2628
    :cond_a65
    move-object/from16 v26, v0

    .end local v0    # "paths":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local v26, "paths":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v9}, Lcom/android/server/pm/Settings;->getDisabledSystemPkgLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0
    :try_end_a6d
    .catchall {:try_start_a35 .. :try_end_a6d} :catchall_ac6

    .line 2629
    .local v0, "disabledPkgSetting":Lcom/android/server/pm/PackageSetting;
    if-nez v0, :cond_aab

    .line 2630
    move-object/from16 v27, v1

    .end local v1    # "computer":Lcom/android/server/pm/Computer;
    .local v27, "computer":Lcom/android/server/pm/Computer;
    :try_start_a71
    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1, v9}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v1

    .line 2631
    .local v1, "pkgSetting":Lcom/android/server/pm/PackageSetting;
    if-eqz v1, :cond_a8f

    .line 2632
    invoke-virtual {v1, v13}, Lcom/android/server/pm/PackageSetting;->setAppMetadataFilePath(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    .line 2633
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->aslInApkAppMetadataSource()Z

    move-result v29

    if-eqz v29, :cond_a8c

    .line 2634
    move-wide/from16 v29, v4

    const/4 v4, 0x3

    .end local v4    # "startTime":J
    .local v29, "startTime":J
    invoke-virtual {v1, v4}, Lcom/android/server/pm/PackageSetting;->setAppMetadataSource(I)Lcom/android/server/pm/PackageSetting;

    goto :goto_aa9

    .line 2654
    .end local v0    # "disabledPkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v1    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v8    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v9    # "pkgName":Ljava/lang/String;
    .end local v10    # "userIds":[I
    .end local v11    # "domainVerificationProxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    .end local v12    # "userPackages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/content/pm/PackageInfo;>;>;"
    .end local v13    # "path":Ljava/lang/String;
    .end local v14    # "file":Ljava/io/File;
    .end local v18    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .end local v19    # "instantAppResolverComponent":Landroid/content/ComponentName;
    .end local v21    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .end local v23    # "systemServerClassPath":Ljava/lang/String;
    .end local v24    # "builtInLibCount":I
    .end local v25    # "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    .end local v26    # "paths":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v28    # "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v29    # "startTime":J
    .end local v31    # "customResolverActivityName":Ljava/lang/String;
    .end local v33    # "bootClassPath":Ljava/lang/String;
    .end local v34    # "undefinedVersion":J
    .end local v36    # "intentFilterVerifierComponent":Landroid/content/ComponentName;
    .end local v37    # "domainVerificationAgent":Landroid/content/ComponentName;
    :catchall_a89
    move-exception v0

    goto/16 :goto_b28

    .line 2633
    .restart local v0    # "disabledPkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v1    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v4    # "startTime":J
    .restart local v8    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v9    # "pkgName":Ljava/lang/String;
    .restart local v10    # "userIds":[I
    .restart local v11    # "domainVerificationProxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    .restart local v12    # "userPackages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/content/pm/PackageInfo;>;>;"
    .restart local v13    # "path":Ljava/lang/String;
    .restart local v14    # "file":Ljava/io/File;
    .restart local v18    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .restart local v19    # "instantAppResolverComponent":Landroid/content/ComponentName;
    .restart local v21    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .restart local v23    # "systemServerClassPath":Ljava/lang/String;
    .restart local v24    # "builtInLibCount":I
    .restart local v25    # "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    .restart local v26    # "paths":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v28    # "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v31    # "customResolverActivityName":Ljava/lang/String;
    .restart local v33    # "bootClassPath":Ljava/lang/String;
    .restart local v34    # "undefinedVersion":J
    .restart local v36    # "intentFilterVerifierComponent":Landroid/content/ComponentName;
    .restart local v37    # "domainVerificationAgent":Landroid/content/ComponentName;
    :cond_a8c
    move-wide/from16 v29, v4

    .end local v4    # "startTime":J
    .restart local v29    # "startTime":J
    goto :goto_aa9

    .line 2638
    .end local v29    # "startTime":J
    .restart local v4    # "startTime":J
    :cond_a8f
    move-wide/from16 v29, v4

    .end local v4    # "startTime":J
    .restart local v29    # "startTime":J
    const-string v4, "PackageManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v32, v1

    .end local v1    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .local v32, "pkgSetting":Lcom/android/server/pm/PackageSetting;
    const-string v1, "Cannot set app metadata file for nonexistent package "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2641
    .end local v32    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    :goto_aa9
    const/4 v1, 0x3

    goto :goto_abe

    .line 2642
    .end local v27    # "computer":Lcom/android/server/pm/Computer;
    .end local v29    # "startTime":J
    .local v1, "computer":Lcom/android/server/pm/Computer;
    .restart local v4    # "startTime":J
    :cond_aab
    move-object/from16 v27, v1

    move-wide/from16 v29, v4

    .end local v1    # "computer":Lcom/android/server/pm/Computer;
    .end local v4    # "startTime":J
    .restart local v27    # "computer":Lcom/android/server/pm/Computer;
    .restart local v29    # "startTime":J
    invoke-virtual {v0, v13}, Lcom/android/server/pm/PackageSetting;->setAppMetadataFilePath(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    .line 2643
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->aslInApkAppMetadataSource()Z

    move-result v1

    if-eqz v1, :cond_abd

    .line 2644
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/server/pm/PackageSetting;->setAppMetadataSource(I)Lcom/android/server/pm/PackageSetting;

    goto :goto_abe

    .line 2643
    :cond_abd
    const/4 v1, 0x3

    .line 2648
    .end local v0    # "disabledPkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v8    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v9    # "pkgName":Ljava/lang/String;
    .end local v13    # "path":Ljava/lang/String;
    .end local v14    # "file":Ljava/io/File;
    :goto_abe
    move-object/from16 v0, v26

    move-object/from16 v1, v27

    move-wide/from16 v4, v29

    goto/16 :goto_a41

    .line 2654
    .end local v10    # "userIds":[I
    .end local v11    # "domainVerificationProxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    .end local v12    # "userPackages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/content/pm/PackageInfo;>;>;"
    .end local v18    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .end local v19    # "instantAppResolverComponent":Landroid/content/ComponentName;
    .end local v21    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .end local v23    # "systemServerClassPath":Ljava/lang/String;
    .end local v24    # "builtInLibCount":I
    .end local v25    # "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    .end local v26    # "paths":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v27    # "computer":Lcom/android/server/pm/Computer;
    .end local v28    # "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v29    # "startTime":J
    .end local v31    # "customResolverActivityName":Ljava/lang/String;
    .end local v33    # "bootClassPath":Ljava/lang/String;
    .end local v34    # "undefinedVersion":J
    .end local v36    # "intentFilterVerifierComponent":Landroid/content/ComponentName;
    .end local v37    # "domainVerificationAgent":Landroid/content/ComponentName;
    .restart local v1    # "computer":Lcom/android/server/pm/Computer;
    :catchall_ac6
    move-exception v0

    move-object/from16 v27, v1

    .end local v1    # "computer":Lcom/android/server/pm/Computer;
    .restart local v27    # "computer":Lcom/android/server/pm/Computer;
    goto :goto_b28

    .line 2621
    .end local v27    # "computer":Lcom/android/server/pm/Computer;
    .local v0, "paths":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v1    # "computer":Lcom/android/server/pm/Computer;
    .restart local v4    # "startTime":J
    .restart local v10    # "userIds":[I
    .restart local v11    # "domainVerificationProxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    .restart local v12    # "userPackages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/content/pm/PackageInfo;>;>;"
    .restart local v18    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .restart local v19    # "instantAppResolverComponent":Landroid/content/ComponentName;
    .restart local v21    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .restart local v23    # "systemServerClassPath":Ljava/lang/String;
    .restart local v24    # "builtInLibCount":I
    .restart local v25    # "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    .restart local v28    # "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v31    # "customResolverActivityName":Ljava/lang/String;
    .restart local v33    # "bootClassPath":Ljava/lang/String;
    .restart local v34    # "undefinedVersion":J
    .restart local v36    # "intentFilterVerifierComponent":Landroid/content/ComponentName;
    .restart local v37    # "domainVerificationAgent":Landroid/content/ComponentName;
    :cond_aca
    move-object/from16 v26, v0

    move-object/from16 v27, v1

    move-wide/from16 v29, v4

    .line 2652
    .end local v0    # "paths":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v1    # "computer":Lcom/android/server/pm/Computer;
    .end local v4    # "startTime":J
    .restart local v27    # "computer":Lcom/android/server/pm/Computer;
    .restart local v29    # "startTime":J
    :goto_ad0
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->createLiveComputer()Lcom/android/server/pm/ComputerLocked;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mLiveComputer:Lcom/android/server/pm/ComputerLocked;

    .line 2654
    .end local v10    # "userIds":[I
    .end local v11    # "domainVerificationProxy":Lcom/android/server/pm/verify/domain/proxy/DomainVerificationProxy;
    .end local v12    # "userPackages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/content/pm/PackageInfo;>;>;"
    .end local v18    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .end local v19    # "instantAppResolverComponent":Landroid/content/ComponentName;
    .end local v21    # "libConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$SharedLibraryEntry;>;"
    .end local v23    # "systemServerClassPath":Ljava/lang/String;
    .end local v24    # "builtInLibCount":I
    .end local v25    # "packageParser":Lcom/android/internal/pm/parsing/PackageParser2;
    .end local v28    # "packageSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v29    # "startTime":J
    .end local v31    # "customResolverActivityName":Ljava/lang/String;
    .end local v33    # "bootClassPath":Ljava/lang/String;
    .end local v34    # "undefinedVersion":J
    .end local v36    # "intentFilterVerifierComponent":Landroid/content/ComponentName;
    .end local v37    # "domainVerificationAgent":Landroid/content/ComponentName;
    monitor-exit v3
    :try_end_ad7
    .catchall {:try_start_a71 .. :try_end_ad7} :catchall_a89

    :try_start_ad7
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V
    :try_end_ada
    .catchall {:try_start_ad7 .. :try_end_ada} :catchall_b1b

    .line 2655
    if-eqz v2, :cond_adf

    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V

    .line 2658
    .end local v2    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_adf
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getModuleInfoProvider()Lcom/android/server/pm/ModuleInfoProvider;

    move-result-object v0

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mModuleInfoProvider:Lcom/android/server/pm/ModuleInfoProvider;

    .line 2660
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemWrapper()Lcom/android/server/pm/PackageManagerServiceInjector$SystemWrapper;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerServiceInjector$SystemWrapper;->enablePackageCaches()V

    .line 2665
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mInstaller:Lcom/android/server/pm/Installer;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/Installer;->setWarnIfHeld(Ljava/lang/Object;)V

    .line 2667
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->readConfigUseRoundIcon(Landroid/content/res/Resources;)V

    .line 2669
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xea60

    add-long/2addr v0, v2

    iput-wide v0, v7, Lcom/android/server/pm/PackageManagerService;->mServiceStartWithDelay:J

    .line 2671
    const-string v0, "PackageManager"

    const-string v1, "Fix for b/169414761 is applied"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2673
    sget-object v0, Lcom/android/server/pm/PackageManagerService;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    iget-object v1, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v1, v1, Lcom/android/server/pm/Settings;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v0, v1}, Lcom/mediatek/server/pm/PmsExt;->initAfterScan(Lcom/android/server/utils/WatchedArrayMap;)V

    .line 2674
    return-void

    .line 2237
    .restart local v2    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catchall_b1b
    move-exception v0

    move-object v1, v0

    goto :goto_b33

    .line 2654
    .end local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local v27    # "computer":Lcom/android/server/pm/Computer;
    .restart local v1    # "computer":Lcom/android/server/pm/Computer;
    .local v9, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    :catchall_b1e
    move-exception v0

    :goto_b1f
    move-object/from16 v27, v1

    move-object/from16 v20, v9

    .end local v1    # "computer":Lcom/android/server/pm/Computer;
    .end local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v27    # "computer":Lcom/android/server/pm/Computer;
    goto :goto_b28

    .end local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local v27    # "computer":Lcom/android/server/pm/Computer;
    .restart local v1    # "computer":Lcom/android/server/pm/Computer;
    .restart local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    :catchall_b24
    move-exception v0

    move-object/from16 v7, p0

    goto :goto_b1f

    .end local v1    # "computer":Lcom/android/server/pm/Computer;
    .end local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v27    # "computer":Lcom/android/server/pm/Computer;
    :goto_b28
    :try_start_b28
    monitor-exit v3
    :try_end_b29
    .catchall {:try_start_b28 .. :try_end_b29} :catchall_a89

    :try_start_b29
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .end local v2    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local v16    # "separateProcesses":Ljava/lang/String;
    .end local v17    # "systemConfig":Lcom/android/server/SystemConfig;
    .end local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local v22    # "platformCompat":Lcom/android/server/compat/PlatformCompat;
    .end local v27    # "computer":Lcom/android/server/pm/Computer;
    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "injector":Lcom/android/server/pm/PackageManagerServiceInjector;
    .end local p2    # "factoryTest":Z
    .end local p3    # "partitionsFingerprint":Ljava/lang/String;
    .end local p4    # "isEngBuild":Z
    .end local p5    # "isUserDebugBuild":Z
    .end local p6    # "sdkVersion":I
    .end local p7    # "incrementalVersion":Ljava/lang/String;
    throw v0
    :try_end_b2d
    .catchall {:try_start_b29 .. :try_end_b2d} :catchall_b1b

    .line 2237
    .restart local v1    # "computer":Lcom/android/server/pm/Computer;
    .restart local v2    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v16    # "separateProcesses":Ljava/lang/String;
    .restart local v17    # "systemConfig":Lcom/android/server/SystemConfig;
    .restart local v22    # "platformCompat":Lcom/android/server/compat/PlatformCompat;
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "injector":Lcom/android/server/pm/PackageManagerServiceInjector;
    .restart local p2    # "factoryTest":Z
    .restart local p3    # "partitionsFingerprint":Ljava/lang/String;
    .restart local p4    # "isEngBuild":Z
    .restart local p5    # "isUserDebugBuild":Z
    .restart local p6    # "sdkVersion":I
    .restart local p7    # "incrementalVersion":Ljava/lang/String;
    :catchall_b2d
    move-exception v0

    move-object/from16 v27, v1

    move-object/from16 v20, v9

    move-object v1, v0

    .end local v1    # "computer":Lcom/android/server/pm/Computer;
    .end local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v27    # "computer":Lcom/android/server/pm/Computer;
    :goto_b33
    if-eqz v2, :cond_b3e

    :try_start_b35
    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_b38
    .catchall {:try_start_b35 .. :try_end_b38} :catchall_b39

    goto :goto_b3e

    :catchall_b39
    move-exception v0

    move-object v3, v0

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b3e
    :goto_b3e
    throw v1

    .line 2233
    .end local v2    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local v27    # "computer":Lcom/android/server/pm/Computer;
    .restart local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    :catchall_b3f
    move-exception v0

    move-object/from16 v20, v9

    .end local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v20    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    :goto_b42
    :try_start_b42
    monitor-exit v1
    :try_end_b43
    .catchall {:try_start_b42 .. :try_end_b43} :catchall_b47

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    :catchall_b47
    move-exception v0

    goto :goto_b42
.end method

.method private applyUpdatedSystemOverlayPaths()V
    .registers 3

    .line 7804
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAndroidApplication:Landroid/content/pm/ApplicationInfo;

    if-nez v0, :cond_c

    .line 7805
    const-string v0, "PackageManager"

    const-string v1, "Skipped the AndroidApplication overlay paths update - no app yet"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_18

    .line 7807
    :cond_c
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAndroidApplication:Landroid/content/pm/ApplicationInfo;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackageOverlayPaths:[Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->overlayPaths:[Ljava/lang/String;

    .line 7808
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAndroidApplication:Landroid/content/pm/ApplicationInfo;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackageOverlayResourceDirs:[Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->resourceDirs:[Ljava/lang/String;

    .line 7810
    :goto_18
    iget-boolean v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolverReplaced:Z

    if-eqz v0, :cond_2c

    .line 7811
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mReplacedResolverPackageOverlayPaths:[Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->overlayPaths:[Ljava/lang/String;

    .line 7812
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mReplacedResolverPackageOverlayResourceDirs:[Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->resourceDirs:[Ljava/lang/String;

    .line 7815
    :cond_2c
    return-void
.end method

.method public static boostPriorityForPackageManagerTracedLockedSection()V
    .registers 0

    .line 1073
    return-void
.end method

.method private canSetOverlayPaths(Landroid/content/pm/overlay/OverlayPaths;Landroid/content/pm/overlay/OverlayPaths;)Z
    .registers 5
    .param p1, "origPaths"    # Landroid/content/pm/overlay/OverlayPaths;
    .param p2, "newPaths"    # Landroid/content/pm/overlay/OverlayPaths;

    .line 7763
    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 7764
    return v1

    .line 7766
    :cond_8
    if-nez p1, :cond_10

    invoke-virtual {p2}, Landroid/content/pm/overlay/OverlayPaths;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    :cond_10
    if-nez p2, :cond_1a

    .line 7767
    invoke-virtual {p1}, Landroid/content/pm/overlay/OverlayPaths;->isEmpty()Z

    move-result v0

    nop

    if-eqz v0, :cond_1a

    .line 7768
    :cond_19
    return v1

    .line 7770
    :cond_1a
    const/4 v0, 0x1

    return v0
.end method

.method private checkMotoDPMSRestriction(Ljava/lang/String;IZ)Z
    .registers 8
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "cache"    # Z

    .line 5034
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 5036
    .local v0, "token":J
    :try_start_4
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->getMotoDevicePolicyManager()Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    move-result-object v2

    .line 5037
    .local v2, "motoDevicePolicyManager":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    if-eqz v2, :cond_1e

    .line 5038
    if-eqz p3, :cond_16

    .line 5039
    invoke-virtual {v2, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->isUserDisallowedToClearCache(Ljava/lang/String;I)Z

    move-result v3
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_14

    .line 5047
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 5039
    return v3

    .line 5047
    .end local v2    # "motoDevicePolicyManager":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    :catchall_14
    move-exception v2

    goto :goto_24

    .line 5041
    .restart local v2    # "motoDevicePolicyManager":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    :cond_16
    :try_start_16
    invoke-virtual {v2, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->isUserDisallowedToClearData(Ljava/lang/String;I)Z

    move-result v3
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_14

    .line 5047
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 5041
    return v3

    .line 5044
    :cond_1e
    nop

    .line 5047
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 5044
    const/4 v3, 0x0

    return v3

    .line 5047
    .end local v2    # "motoDevicePolicyManager":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    :goto_24
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 5048
    throw v2
.end method

.method private cleanUpCrossUserSuspension(I)V
    .registers 10
    .param p1, "removedUser"    # I

    .line 4704
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    .line 4705
    .local v0, "computer":Lcom/android/server/pm/Computer;
    invoke-interface {v0}, Lcom/android/server/pm/Computer;->getAllAvailablePackageNames()[Ljava/lang/String;

    move-result-object v1

    .line 4706
    .local v1, "allPackages":[Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v2}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_10
    if-ge v4, v3, :cond_24

    aget v5, v2, v4

    .line 4707
    .local v5, "targetUserId":I
    if-ne v5, p1, :cond_17

    goto :goto_21

    .line 4708
    :cond_17
    iget-object v6, p0, Lcom/android/server/pm/PackageManagerService;->mSuspendPackageHelper:Lcom/android/server/pm/SuspendPackageHelper;

    new-instance v7, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda4;

    invoke-direct {v7, p1}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda4;-><init>(I)V

    invoke-virtual {v6, v0, v1, v7, v5}, Lcom/android/server/pm/SuspendPackageHelper;->removeSuspensionsBySuspendingPackage(Lcom/android/server/pm/Computer;[Ljava/lang/String;Ljava/util/function/Predicate;I)V

    .line 4706
    .end local v5    # "targetUserId":I
    :goto_21
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 4711
    :cond_24
    return-void
.end method

.method private clearApplicationUserDataLIF(Lcom/android/server/pm/Computer;Ljava/lang/String;I)Z
    .registers 11
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "userId"    # I

    .line 3598
    const/4 v0, 0x0

    const-string v1, "PackageManager"

    if-nez p2, :cond_b

    .line 3599
    const-string v2, "Attempt to delete null packageName."

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3600
    return v0

    .line 3604
    :cond_b
    invoke-interface {p1, p2}, Lcom/android/server/pm/Computer;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v2

    .line 3605
    .local v2, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v2, :cond_2b

    .line 3606
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Package named \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\' doesn\'t exist."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3607
    return v0

    .line 3609
    :cond_2b
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-interface {v0, v2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->resetRuntimePermissions(Lcom/android/server/pm/pkg/AndroidPackage;I)V

    .line 3611
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    const/4 v1, 0x7

    invoke-virtual {v0, v2, p3, v1}, Lcom/android/server/pm/AppDataHelper;->clearAppDataLIF(Lcom/android/server/pm/pkg/AndroidPackage;II)V

    .line 3614
    invoke-interface {v2}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    .line 3615
    .local v0, "appId":I
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    invoke-virtual {v1, p3, v0}, Lcom/android/server/pm/AppDataHelper;->clearKeystoreData(II)V

    .line 3617
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v1

    .line 3618
    .local v1, "umInternal":Lcom/android/server/pm/UserManagerInternal;
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v4, Landroid/os/storage/StorageManagerInternal;

    invoke-virtual {v3, v4}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/storage/StorageManagerInternal;

    .line 3620
    .local v3, "smInternal":Landroid/os/storage/StorageManagerInternal;
    invoke-static {p3}, Landroid/os/storage/StorageManager;->isCeStorageUnlocked(I)Z

    move-result v4

    if-eqz v4, :cond_61

    invoke-virtual {v3, p3}, Landroid/os/storage/StorageManagerInternal;->isCeStoragePrepared(I)Z

    move-result v4

    if-eqz v4, :cond_61

    .line 3621
    const/4 v4, 0x3

    .local v4, "flags":I
    goto :goto_6a

    .line 3622
    .end local v4    # "flags":I
    :cond_61
    invoke-virtual {v1, p3}, Lcom/android/server/pm/UserManagerInternal;->isUserRunning(I)Z

    move-result v4

    if-eqz v4, :cond_69

    .line 3623
    const/4 v4, 0x1

    .restart local v4    # "flags":I
    goto :goto_6a

    .line 3625
    .end local v4    # "flags":I
    :cond_69
    const/4 v4, 0x0

    .line 3627
    .restart local v4    # "flags":I
    :goto_6a
    iget-object v5, p0, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    invoke-interface {p1, p2}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v6

    invoke-virtual {v5, v2, v6, p3, v4}, Lcom/android/server/pm/AppDataHelper;->prepareAppDataContentsLIF(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;II)V

    .line 3630
    const/4 v5, 0x1

    return v5
.end method

.method private createLiveComputer()Lcom/android/server/pm/ComputerLocked;
    .registers 4

    .line 1298
    new-instance v0, Lcom/android/server/pm/ComputerLocked;

    new-instance v1, Lcom/android/server/pm/PackageManagerService$Snapshot;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/android/server/pm/PackageManagerService$Snapshot;-><init>(Lcom/android/server/pm/PackageManagerService;I)V

    invoke-direct {v0, v1}, Lcom/android/server/pm/ComputerLocked;-><init>(Lcom/android/server/pm/PackageManagerService$Snapshot;)V

    return-object v0
.end method

.method private static decodeCertificates(Ljava/util/List;)[Ljava/security/cert/Certificate;
    .registers 7
    .param p0, "certs"    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1478
    :try_start_0
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 1479
    .local v0, "cf":Ljava/security/cert/CertificateFactory;
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/security/cert/Certificate;

    .line 1480
    .local v1, "result":[Ljava/security/cert/Certificate;
    const/4 v2, 0x0

    .local v2, "i":I
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    .local v3, "size":I
    :goto_11
    if-ge v2, v3, :cond_2b

    .line 1481
    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-direct {v4, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1482
    .local v4, "is":Ljava/io/InputStream;
    invoke-virtual {v0, v4}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v5

    check-cast v5, Ljava/security/cert/X509Certificate;

    .line 1483
    .local v5, "cert":Ljava/security/cert/X509Certificate;
    aput-object v5, v1, v2
    :try_end_26
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_26} :catch_29

    .line 1480
    .end local v4    # "is":Ljava/io/InputStream;
    .end local v5    # "cert":Ljava/security/cert/X509Certificate;
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 1486
    .end local v0    # "cf":Ljava/security/cert/CertificateFactory;
    .end local v1    # "result":[Ljava/security/cert/Certificate;
    .end local v2    # "i":I
    .end local v3    # "size":I
    :catch_29
    move-exception v0

    goto :goto_2d

    .line 1480
    .restart local v0    # "cf":Ljava/security/cert/CertificateFactory;
    .restart local v1    # "result":[Ljava/security/cert/Certificate;
    .restart local v2    # "i":I
    .restart local v3    # "size":I
    :cond_2b
    nop

    .line 1485
    .end local v2    # "i":I
    .end local v3    # "size":I
    return-object v1

    .line 1486
    .end local v0    # "cf":Ljava/security/cert/CertificateFactory;
    .end local v1    # "result":[Ljava/security/cert/Certificate;
    :goto_2d
    nop

    .line 1487
    .local v0, "e":Ljava/security/cert/CertificateException;
    invoke-static {v0}, Landroid/util/ExceptionUtils;->propagate(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private deletePackageIfUnused(Lcom/android/server/pm/Computer;Ljava/lang/String;)V
    .registers 7
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;

    .line 4777
    invoke-interface {p1, p2}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 4778
    .local v0, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v0, :cond_7

    .line 4779
    return-void

    .line 4781
    :cond_7
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStates()Landroid/util/SparseArray;

    move-result-object v1

    .line 4782
    .local v1, "userStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Lcom/android/server/pm/pkg/PackageUserStateInternal;>;"
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_c
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_22

    .line 4783
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/pkg/PackageUserStateInternal;

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 4784
    return-void

    .line 4782
    :cond_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_22
    nop

    .line 4790
    .end local v2    # "index":I
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda28;

    invoke-direct {v3, p0, p2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda28;-><init>(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 4793
    return-void
.end method

.method public static deriveCodePathName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "codePath"    # Ljava/lang/String;

    .line 3045
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 3046
    return-object v0

    .line 3048
    :cond_4
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3049
    .local v1, "codeFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 3050
    .local v2, "name":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_14

    .line 3051
    return-object v2

    .line 3052
    :cond_14
    const-string v3, ".apk"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_24

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_25

    :cond_24
    goto :goto_41

    .line 3056
    :cond_25
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Odd, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " doesn\'t look like an APK"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PackageManager"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3057
    return-object v0

    .line 3053
    :goto_41
    const/16 v0, 0x2e

    invoke-virtual {v2, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 3054
    .local v0, "lastDot":I
    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private disableSkuSpecificApps()V
    .registers 12

    .line 4640
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x107004c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 4642
    .local v0, "apkList":[Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x107004b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 4644
    .local v1, "skuArray":[Ljava/lang/String;
    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 4645
    return-void

    .line 4647
    :cond_21
    const-string/jumbo v2, "ro.boot.hardware.sku"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 4648
    .local v2, "sku":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_35

    invoke-static {v1, v2}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_35

    .line 4649
    return-void

    .line 4651
    :cond_35
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v3

    .line 4652
    .local v3, "snapshot":Lcom/android/server/pm/Computer;
    array-length v4, v0

    const/4 v5, 0x0

    move v6, v5

    :goto_3c
    if-ge v6, v4, :cond_67

    aget-object v7, v0, v6

    .line 4653
    .local v7, "packageName":Ljava/lang/String;
    const/4 v8, 0x1

    invoke-virtual {p0, v3, v7, v8}, Lcom/android/server/pm/PackageManagerService;->setSystemAppHiddenUntilInstalled(Lcom/android/server/pm/Computer;Ljava/lang/String;Z)V

    .line 4654
    iget-object v8, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v8}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v8

    invoke-virtual {v8, v5}, Lcom/android/server/pm/UserManagerInternal;->getUsers(Z)Ljava/util/List;

    move-result-object v8

    .line 4655
    .local v8, "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_4f
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_63

    .line 4656
    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/pm/UserInfo;

    iget v10, v10, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p0, v3, v7, v5, v10}, Lcom/android/server/pm/PackageManagerService;->setSystemAppInstallState(Lcom/android/server/pm/Computer;Ljava/lang/String;ZI)Z

    .line 4655
    add-int/lit8 v9, v9, 0x1

    goto :goto_4f

    :cond_63
    nop

    .line 4652
    .end local v7    # "packageName":Ljava/lang/String;
    .end local v8    # "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    .end local v9    # "i":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_3c

    .line 4659
    :cond_67
    return-void
.end method

.method private enforceAdjustRuntimePermissionsPolicyOrUpgradeRuntimePermissions(Ljava/lang/String;)V
    .registers 7
    .param p1, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 7819
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    nop

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 7822
    const-string v2, "android.permission.UPGRADE_RUNTIME_PERMISSIONS"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_16

    goto :goto_38

    .line 7825
    :cond_16
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " requires "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " or "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 7829
    :cond_38
    :goto_38
    return-void
.end method

.method private enforceCanSetDistractingPackageRestrictionsAsUser(IILjava/lang/String;)V
    .registers 7
    .param p1, "callingUid"    # I
    .param p2, "userId"    # I
    .param p3, "callingMethod"    # Ljava/lang/String;

    .line 3399
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.SUSPEND_APPS"

    invoke-virtual {v0, v1, p3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 3402
    invoke-static {p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->isSystemOrRoot(I)Z

    move-result v0

    if-nez v0, :cond_33

    .line 3403
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    if-ne v0, p2, :cond_14

    goto :goto_33

    .line 3404
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Calling uid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " cannot call for user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3407
    :cond_33
    :goto_33
    return-void
.end method

.method private enforceCanSetPackagesSuspendedAsUser(Lcom/android/server/pm/Computer;ZLandroid/content/pm/UserPackage;IILjava/lang/String;)V
    .registers 14
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "quarantined"    # Z
    .param p3, "suspender"    # Landroid/content/pm/UserPackage;
    .param p4, "callingUid"    # I
    .param p5, "targetUserId"    # I
    .param p6, "callingMethod"    # Ljava/lang/String;

    .line 3319
    if-eqz p4, :cond_aa

    .line 3321
    invoke-static {p4}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_c

    goto/16 :goto_aa

    .line 3325
    :cond_c
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mProtectedPackages:Lcom/android/server/pm/ProtectedPackages;

    .line 3326
    invoke-virtual {v0, p5}, Lcom/android/server/pm/ProtectedPackages;->getDeviceOwnerOrProfileOwnerPackage(I)Ljava/lang/String;

    move-result-object v0

    .line 3327
    .local v0, "ownerPackage":Ljava/lang/String;
    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1d

    .line 3328
    invoke-interface {p1, v0, v1, v2, p5}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v3

    .line 3329
    .local v3, "ownerUid":I
    if-ne v3, p4, :cond_1d

    .line 3330
    return-void

    .line 3334
    .end local v3    # "ownerUid":I
    :cond_1d
    if-eqz p2, :cond_27

    .line 3335
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v4, "android.permission.QUARANTINE_APPS"

    invoke-virtual {v3, v4, p6}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2e

    .line 3338
    :cond_27
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v4, "android.permission.SUSPEND_APPS"

    invoke-virtual {v3, v4, p6}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 3342
    :goto_2e
    invoke-static {}, Landroid/app/admin/flags/Flags;->crossUserSuspensionEnabledRo()Z

    move-result v3

    if-eqz v3, :cond_60

    .line 3343
    iget-object v3, p3, Landroid/content/pm/UserPackage;->packageName:Ljava/lang/String;

    iget v4, p3, Landroid/content/pm/UserPackage;->userId:I

    .line 3344
    invoke-interface {p1, v3, v1, v2, v4}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v1

    .line 3345
    .local v1, "suspendingPackageUid":I
    if-ne v1, p4, :cond_4a

    .line 3349
    iget v2, p3, Landroid/content/pm/UserPackage;->userId:I

    if-eq p5, v2, :cond_49

    .line 3350
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v2, v3, p6}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 3353
    .end local v1    # "suspendingPackageUid":I
    :cond_49
    goto :goto_a9

    .line 3346
    .restart local v1    # "suspendingPackageUid":I
    :cond_4a
    new-instance v2, Ljava/lang/SecurityException;

    iget-object v3, p3, Landroid/content/pm/UserPackage;->packageName:Ljava/lang/String;

    .line 3347
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Suspender package %s doesn\'t match calling uid %d"

    invoke-virtual {v4, v3}, Ljava/lang/String;->formatted([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3355
    .end local v1    # "suspendingPackageUid":I
    :cond_60
    iget-object v3, p3, Landroid/content/pm/UserPackage;->packageName:Ljava/lang/String;

    .line 3356
    invoke-interface {p1, v3, v1, v2, p5}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v1

    .line 3357
    .local v1, "packageUid":I
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, p4, :cond_6c

    move v4, v3

    goto :goto_6d

    :cond_6c
    move v4, v2

    .line 3358
    .local v4, "allowedPackageUid":Z
    :goto_6d
    const/16 v5, 0x7d0

    if-ne p4, v5, :cond_79

    .line 3359
    invoke-static {v1, p4}, Landroid/os/UserHandle;->isSameApp(II)Z

    move-result v5

    if-eqz v5, :cond_79

    move v2, v3

    goto :goto_7a

    :cond_79
    nop

    :goto_7a
    nop

    .line 3361
    .local v2, "allowedShell":Z
    if-nez v2, :cond_7f

    if-eqz v4, :cond_80

    :cond_7f
    goto :goto_a9

    .line 3362
    :cond_80
    new-instance v3, Ljava/lang/SecurityException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Suspending package "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p3, Landroid/content/pm/UserPackage;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " in user "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " does not belong to calling uid "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 3367
    .end local v1    # "packageUid":I
    .end local v2    # "allowedShell":Z
    .end local v4    # "allowedPackageUid":Z
    :goto_a9
    return-void

    .line 3322
    .end local v0    # "ownerPackage":Ljava/lang/String;
    :cond_aa
    :goto_aa
    return-void
.end method

.method private enforceOwnerRights(Lcom/android/server/pm/Computer;Ljava/lang/String;I)V
    .registers 10
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "callingUid"    # I

    .line 3762
    invoke-static {p3}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_9

    .line 3763
    return-void

    .line 3765
    :cond_9
    invoke-interface {p1, p3}, Lcom/android/server/pm/Computer;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    .line 3766
    .local v0, "callerPackageNames":[Ljava/lang/String;
    invoke-static {v0, p2}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    .line 3770
    invoke-static {p3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 3771
    .local v1, "callingUserId":I
    const-wide/16 v2, 0x0

    invoke-interface {p1, p2, v2, v3, v1}, Lcom/android/server/pm/Computer;->getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 3772
    .local v2, "pi":Landroid/content/pm/PackageInfo;
    if-eqz v2, :cond_20

    .line 3776
    return-void

    .line 3773
    :cond_20
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown package "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " on user "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 3767
    .end local v1    # "callingUserId":I
    .end local v2    # "pi":Landroid/content/pm/PackageInfo;
    :cond_3f
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Calling uid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not own package "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static extrasForInstallResult(Lcom/android/server/pm/InstallRequest;)Landroid/os/Bundle;
    .registers 4
    .param p0, "request"    # Lcom/android/server/pm/InstallRequest;

    .line 1492
    const/4 v0, 0x0

    .line 1493
    .local v0, "extras":Landroid/os/Bundle;
    invoke-virtual {p0}, Lcom/android/server/pm/InstallRequest;->getReturnCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_56

    goto :goto_42

    .line 1503
    :sswitch_9
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    move-object v0, v1

    .line 1504
    nop

    .line 1505
    invoke-virtual {p0}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v1

    if-eqz v1, :cond_20

    .line 1506
    invoke-virtual {p0}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    if-eqz v1, :cond_20

    const/4 v1, 0x1

    goto :goto_21

    :cond_20
    const/4 v1, 0x0

    .line 1504
    :goto_21
    const-string v2, "android.intent.extra.REPLACING"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_42

    .line 1495
    :sswitch_27
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    move-object v0, v1

    .line 1496
    nop

    .line 1497
    invoke-virtual {p0}, Lcom/android/server/pm/InstallRequest;->getOrigPermission()Ljava/lang/String;

    move-result-object v1

    .line 1496
    const-string v2, "android.content.pm.extra.FAILURE_EXISTING_PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1498
    nop

    .line 1499
    invoke-virtual {p0}, Lcom/android/server/pm/InstallRequest;->getOrigPackage()Ljava/lang/String;

    move-result-object v1

    .line 1498
    const-string v2, "android.content.pm.extra.FAILURE_EXISTING_PACKAGE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1500
    nop

    .line 1510
    :goto_42
    invoke-virtual {p0}, Lcom/android/server/pm/InstallRequest;->getWarnings()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_55

    .line 1511
    const-string v1, "android.content.pm.extra.WARNINGS"

    invoke-virtual {p0}, Lcom/android/server/pm/InstallRequest;->getWarnings()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 1513
    :cond_55
    return-object v0

    :sswitch_data_56
    .sparse-switch
        -0x70 -> :sswitch_27
        0x1 -> :sswitch_9
    .end sparse-switch
.end method

.method private flushPackageRestrictionsAsUserInternalLocked(I)V
    .registers 5
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 4332
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/Settings;->writePackageRestrictionsLPr(I)V

    .line 4333
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    monitor-enter v0

    .line 4334
    :try_start_8
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 4335
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 4336
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mBackgroundHandler:Landroid/os/Handler;

    const/16 v2, 0xe

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_23

    .line 4338
    :catchall_21
    move-exception v1

    goto :goto_25

    :cond_23
    :goto_23
    monitor-exit v0

    .line 4339
    return-void

    .line 4338
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_21

    throw v1
.end method

.method private forEachPackageState(Landroid/util/ArrayMap;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1    # Landroid/util/ArrayMap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "+",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            ">;)V"
        }
    .end annotation

    .line 7889
    .local p1, "packageStates":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .local p2, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 7890
    .local v0, "size":I
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_5
    if-ge v1, v0, :cond_13

    .line 7891
    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 7892
    .local v2, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-interface {p2, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 7890
    .end local v2    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_13
    nop

    .line 7894
    .end local v1    # "index":I
    return-void
.end method

.method private freezePackage(Ljava/lang/String;ILjava/lang/String;ILcom/android/server/pm/InstallRequest;Z)Lcom/android/server/pm/PackageFreezer;
    .registers 16
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "killReason"    # Ljava/lang/String;
    .param p4, "exitInfoReason"    # I
    .param p5, "request"    # Lcom/android/server/pm/InstallRequest;
    .param p6, "waitAppKilled"    # Z

    .line 4669
    new-instance v8, Lcom/android/server/pm/PackageFreezer;

    move-object v0, v8

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p0

    move v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/android/server/pm/PackageFreezer;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/android/server/pm/PackageManagerService;ILcom/android/server/pm/InstallRequest;Z)V

    return-object v8
.end method

.method static getDefaultTimeouts()Ljava/lang/String;
    .registers 5

    .line 8031
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 8033
    .local v0, "token":J
    :try_start_4
    const-string/jumbo v2, "package_manager_service"

    const-string/jumbo v3, "incfs_default_timeouts"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_14

    .line 8036
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 8033
    return-object v2

    .line 8036
    :catchall_14
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 8037
    throw v2
.end method

.method private getDevicePolicyManager()Landroid/app/admin/IDevicePolicyManager;
    .registers 2

    .line 3588
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDevicePolicyManager:Landroid/app/admin/IDevicePolicyManager;

    if-nez v0, :cond_11

    .line 3590
    nop

    .line 3591
    const-string v0, "device_policy"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 3590
    invoke-static {v0}, Landroid/app/admin/IDevicePolicyManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/admin/IDevicePolicyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDevicePolicyManager:Landroid/app/admin/IDevicePolicyManager;

    .line 3593
    :cond_11
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDevicePolicyManager:Landroid/app/admin/IDevicePolicyManager;

    return-object v0
.end method

.method private getDomainVerificationAgentComponentNameLPr(Lcom/android/server/pm/Computer;I)Landroid/content/ComponentName;
    .registers 13
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2855
    new-instance v2, Landroid/content/Intent;

    const-string v0, "android.intent.action.DOMAINS_NEED_VERIFICATION"

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2856
    .local v2, "intent":Landroid/content/Intent;
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveIntentHelper:Lcom/android/server/pm/ResolveIntentHelper;

    .line 2859
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v7

    .line 2857
    const/4 v3, 0x0

    const-wide/32 v4, 0x1c0000

    move-object v1, p1

    move v6, p2

    invoke-virtual/range {v0 .. v7}, Lcom/android/server/pm/ResolveIntentHelper;->queryIntentReceiversInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JII)Ljava/util/List;

    move-result-object v0

    .line 2860
    .local v0, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    const/4 v1, 0x0

    .line 2861
    .local v1, "best":Landroid/content/pm/ResolveInfo;
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .line 2862
    .local v3, "N":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1d
    const-string v5, "PackageManager"

    if-ge v4, v3, :cond_6a

    .line 2863
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    .line 2864
    .local v6, "cur":Landroid/content/pm/ResolveInfo;
    invoke-virtual {v6}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v7

    iget-object v7, v7, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    .line 2865
    .local v7, "packageName":Ljava/lang/String;
    const-string v8, "android.permission.DOMAIN_VERIFICATION_AGENT"

    invoke-virtual {p0, v8, v7, p2}, Lcom/android/server/pm/PackageManagerService;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v8

    if-eqz v8, :cond_4a

    .line 2868
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Domain verification agent found but does not hold permission: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2870
    goto :goto_67

    .line 2873
    :cond_4a
    if-eqz v1, :cond_52

    iget v8, v6, Landroid/content/pm/ResolveInfo;->priority:I

    iget v9, v1, Landroid/content/pm/ResolveInfo;->priority:I

    if-le v8, v9, :cond_67

    .line 2874
    :cond_52
    invoke-virtual {v6}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v8

    .line 2875
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v9

    .line 2874
    invoke-interface {p1, v8, v9}, Lcom/android/server/pm/Computer;->isComponentEffectivelyEnabled(Landroid/content/pm/ComponentInfo;Landroid/os/UserHandle;)Z

    move-result v8

    if-eqz v8, :cond_62

    .line 2876
    move-object v1, v6

    goto :goto_67

    .line 2878
    :cond_62
    const-string v8, "Domain verification agent found but not enabled"

    invoke-static {v5, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2862
    .end local v6    # "cur":Landroid/content/pm/ResolveInfo;
    .end local v7    # "packageName":Ljava/lang/String;
    :cond_67
    :goto_67
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    :cond_6a
    nop

    .line 2883
    .end local v4    # "i":I
    if-eqz v1, :cond_76

    .line 2884
    invoke-virtual {v1}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/ComponentInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    return-object v4

    .line 2886
    :cond_76
    const-string v4, "Domain verification agent not found"

    invoke-static {v5, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2887
    const/4 v4, 0x0

    return-object v4
.end method

.method private getInstantAppInstallerLPr()Landroid/content/pm/ActivityInfo;
    .registers 18
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 2948
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/android/server/pm/PackageManagerService;->mIsEngBuild:Z

    const-string v2, "android.intent.action.INSTALL_INSTANT_APP_PACKAGE"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_14

    .line 2949
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v5, "android.intent.action.INSTALL_INSTANT_APP_PACKAGE_TEST"

    aput-object v5, v1, v4

    aput-object v2, v1, v3

    goto :goto_18

    .line 2952
    :cond_14
    new-array v1, v3, [Ljava/lang/String;

    aput-object v2, v1, v4

    :goto_18
    nop

    .line 2955
    .local v1, "orderedActions":[Ljava/lang/String;
    nop

    .line 2959
    iget-boolean v2, v0, Lcom/android/server/pm/PackageManagerService;->mIsEngBuild:Z

    if-eqz v2, :cond_20

    move v2, v4

    goto :goto_22

    :cond_20
    const/high16 v2, 0x100000

    :goto_22
    const/high16 v5, -0x7ff40000

    or-int/2addr v2, v5

    .line 2960
    .local v2, "resolveFlags":I
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v11

    .line 2961
    .local v11, "computer":Lcom/android/server/pm/Computer;
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    move-object v12, v5

    .line 2962
    .local v12, "intent":Landroid/content/Intent;
    const-string v5, "android.intent.category.DEFAULT"

    invoke-virtual {v12, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2963
    new-instance v5, Ljava/io/File;

    const-string v6, "foo.apk"

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v5

    const-string v6, "application/vnd.android.package-archive"

    invoke-virtual {v12, v5, v6}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 2964
    const/4 v5, 0x0

    .line 2965
    .local v5, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    array-length v13, v1

    move v15, v4

    move-object v14, v5

    .end local v5    # "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .local v14, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :goto_48
    nop

    if-ge v15, v13, :cond_82

    aget-object v10, v1, v15

    .line 2966
    .local v10, "action":Ljava/lang/String;
    invoke-virtual {v12, v10}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 2967
    int-to-long v8, v2

    const/16 v16, 0x0

    const-string v7, "application/vnd.android.package-archive"

    move-object v5, v11

    move-object v6, v12

    move-object v3, v10

    .end local v10    # "action":Ljava/lang/String;
    .local v3, "action":Ljava/lang/String;
    move/from16 v10, v16

    invoke-interface/range {v5 .. v10}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;

    move-result-object v14

    .line 2969
    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_82

    .line 2970
    sget-boolean v5, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v5, :cond_7e

    .line 2971
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Instant App installer not found with "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "PackageManager"

    invoke-static {v6, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2965
    .end local v3    # "action":Ljava/lang/String;
    :cond_7e
    add-int/lit8 v15, v15, 0x1

    const/4 v3, 0x1

    goto :goto_48

    .line 2977
    :cond_82
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 2978
    .local v3, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/content/pm/ResolveInfo;>;"
    :cond_86
    :goto_86
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a8

    .line 2979
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 2980
    .local v5, "rInfo":Landroid/content/pm/ResolveInfo;
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v7, "android.permission.INSTALL_PACKAGES"

    invoke-virtual {v0, v7, v6, v4}, Lcom/android/server/pm/PackageManagerService;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v6

    nop

    if-eqz v6, :cond_86

    iget-boolean v6, v0, Lcom/android/server/pm/PackageManagerService;->mIsEngBuild:Z

    if-eqz v6, :cond_a4

    .line 2983
    goto :goto_86

    .line 2985
    :cond_a4
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    .line 2986
    .end local v5    # "rInfo":Landroid/content/pm/ResolveInfo;
    goto :goto_86

    .line 2987
    :cond_a8
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_b0

    .line 2988
    const/4 v4, 0x0

    return-object v4

    .line 2989
    :cond_b0
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_c4

    .line 2990
    invoke-interface {v14, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v4}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ActivityInfo;

    return-object v4

    .line 2992
    :cond_c4
    new-instance v4, Ljava/lang/RuntimeException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "There must be at most one ephemeral installer; found "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method private getInstantAppResolverSettingsLPr(Lcom/android/server/pm/Computer;Landroid/content/ComponentName;)Landroid/content/ComponentName;
    .registers 11
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "resolver"    # Landroid/content/ComponentName;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2999
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.INSTANT_APP_RESOLVER_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3000
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 3001
    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 3002
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0xc0000

    .line 3003
    .local v1, "resolveFlags":I
    const-wide/32 v5, 0xc0000

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    move-object v3, v0

    invoke-interface/range {v2 .. v7}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;

    move-result-object v2

    .line 3005
    .local v2, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 3006
    const/4 v3, 0x0

    return-object v3

    .line 3008
    :cond_2a
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v3}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/ComponentInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    return-object v3
.end method

.method private getIntentFilterVerifierComponentNameLPr(Lcom/android/server/pm/Computer;)Landroid/content/ComponentName;
    .registers 11
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2822
    new-instance v2, Landroid/content/Intent;

    const-string v0, "android.intent.action.INTENT_FILTER_NEEDS_VERIFICATION"

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2824
    .local v2, "intent":Landroid/content/Intent;
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveIntentHelper:Lcom/android/server/pm/ResolveIntentHelper;

    .line 2828
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v7

    .line 2825
    const-string v3, "application/vnd.android.package-archive"

    const-wide/32 v4, 0x1c0000

    const/4 v6, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/android/server/pm/ResolveIntentHelper;->queryIntentReceiversInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JII)Ljava/util/List;

    move-result-object v0

    .line 2829
    .local v0, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    const/4 v1, 0x0

    .line 2830
    .local v1, "best":Landroid/content/pm/ResolveInfo;
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .line 2831
    .local v3, "N":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1e
    if-ge v4, v3, :cond_42

    .line 2832
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 2833
    .local v5, "cur":Landroid/content/pm/ResolveInfo;
    invoke-virtual {v5}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    .line 2834
    .local v6, "packageName":Ljava/lang/String;
    const-string v7, "android.permission.INTENT_FILTER_VERIFICATION_AGENT"

    const/4 v8, 0x0

    invoke-virtual {p0, v7, v6, v8}, Lcom/android/server/pm/PackageManagerService;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v7

    if-eqz v7, :cond_36

    .line 2837
    goto :goto_3f

    .line 2840
    :cond_36
    if-eqz v1, :cond_3e

    iget v7, v5, Landroid/content/pm/ResolveInfo;->priority:I

    iget v8, v1, Landroid/content/pm/ResolveInfo;->priority:I

    if-le v7, v8, :cond_3f

    .line 2841
    :cond_3e
    move-object v1, v5

    .line 2831
    .end local v5    # "cur":Landroid/content/pm/ResolveInfo;
    .end local v6    # "packageName":Ljava/lang/String;
    :cond_3f
    :goto_3f
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    :cond_42
    nop

    .line 2845
    .end local v4    # "i":I
    if-eqz v1, :cond_4e

    .line 2846
    invoke-virtual {v1}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/ComponentInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    return-object v4

    .line 2848
    :cond_4e
    const-string v4, "PackageManager"

    const-string v5, "Intent filter verifier not found"

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2849
    const/4 v4, 0x0

    return-object v4
.end method

.method static getKnownDigestersList()Ljava/lang/String;
    .registers 5

    .line 8041
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 8043
    .local v0, "token":J
    :try_start_4
    const-string/jumbo v2, "package_manager_service"

    const-string/jumbo v3, "known_digesters_list"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_14

    .line 8046
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 8043
    return-object v2

    .line 8046
    :catchall_14
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 8047
    throw v2
.end method

.method private getMotoDevicePolicyManager()Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    .registers 3

    .line 5025
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mMotoDevicePolicyManager:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    if-nez v0, :cond_10

    .line 5026
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-class v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 5027
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mMotoDevicePolicyManager:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 5029
    :cond_10
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mMotoDevicePolicyManager:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    return-object v0
.end method

.method private static getPruneUnusedSharedLibrariesDelay()J
    .registers 3

    .line 1383
    const-string v0, "debug.pm.prune_unused_shared_libraries_delay"

    sget-wide v1, Lcom/android/server/pm/PackageManagerService;->PRUNE_UNUSED_SHARED_LIBRARIES_DELAY:J

    invoke-static {v0, v1, v2}, Landroid/os/SystemProperties;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method private getRequiredButNotReallyRequiredVerifiersLPr(Lcom/android/server/pm/Computer;)[Ljava/lang/String;
    .registers 10
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2702
    new-instance v2, Landroid/content/Intent;

    const-string v0, "android.intent.action.PACKAGE_NEEDS_VERIFICATION"

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2704
    .local v2, "intent":Landroid/content/Intent;
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveIntentHelper:Lcom/android/server/pm/ResolveIntentHelper;

    .line 2708
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v7

    .line 2705
    const-string v3, "application/vnd.android.package-archive"

    const-wide/32 v4, 0x1c0000

    const/4 v6, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/android/server/pm/ResolveIntentHelper;->queryIntentReceiversInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JII)Ljava/util/List;

    move-result-object v0

    .line 2709
    .local v0, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 2710
    .local v1, "size":I
    if-nez v1, :cond_28

    .line 2711
    const-string v3, "PackageManager"

    const-string v4, "There should probably be a verifier, but, none were found"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2712
    sget-object v3, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    return-object v3

    .line 2713
    :cond_28
    const/4 v3, 0x2

    if-gt v1, v3, :cond_62

    .line 2714
    new-array v3, v1, [Ljava/lang/String;

    .line 2715
    .local v3, "verifiers":[Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2e
    if-ge v4, v1, :cond_60

    .line 2716
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v5}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v5

    iget-object v5, v5, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    aput-object v5, v3, v4

    .line 2717
    aget-object v5, v3, v4

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_49

    .line 2715
    add-int/lit8 v4, v4, 0x1

    goto :goto_2e

    .line 2718
    :cond_49
    new-instance v5, Ljava/lang/RuntimeException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid verifier: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 2715
    :cond_60
    nop

    .line 2721
    .end local v4    # "i":I
    return-object v3

    .line 2723
    .end local v3    # "verifiers":[Ljava/lang/String;
    :cond_62
    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "There must be no more than 2 verifiers; found "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private getRequiredInstallerLPr(Lcom/android/server/pm/Computer;)Ljava/lang/String;
    .registers 10
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2765
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.INSTALL_PACKAGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2766
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2767
    const-string v1, "content://com.example/foo.apk"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 2769
    const-wide/32 v5, 0x1c0000

    const/4 v7, 0x0

    const-string v4, "application/vnd.android.package-archive"

    move-object v2, p1

    move-object v3, v0

    invoke-interface/range {v2 .. v7}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;

    move-result-object v1

    .line 2773
    .local v1, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_50

    .line 2774
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 2775
    .local v3, "resolveInfo":Landroid/content/pm/ResolveInfo;
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v4}, Landroid/content/pm/ApplicationInfo;->isPrivilegedApp()Z

    move-result v4

    if-eqz v4, :cond_48

    .line 2778
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v2}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    return-object v2

    .line 2776
    :cond_48
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v4, "The installer must be a privileged app"

    invoke-direct {v2, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2780
    .end local v3    # "resolveInfo":Landroid/content/pm/ResolveInfo;
    :cond_50
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "There must be exactly one installer; found "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private getRequiredPermissionControllerLPr(Lcom/android/server/pm/Computer;)Ljava/lang/String;
    .registers 10
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2802
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MANAGE_PERMISSIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2803
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2805
    const-wide/32 v5, 0x1c0000

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    move-object v3, v0

    invoke-interface/range {v2 .. v7}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;

    move-result-object v1

    .line 2808
    .local v1, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_44

    .line 2809
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 2810
    .local v3, "resolveInfo":Landroid/content/pm/ResolveInfo;
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v4}, Landroid/content/pm/ApplicationInfo;->isPrivilegedApp()Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 2813
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v2}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    return-object v2

    .line 2811
    :cond_3c
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v4, "The permissions manager must be a privileged app"

    invoke-direct {v2, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2815
    .end local v3    # "resolveInfo":Landroid/content/pm/ResolveInfo;
    :cond_44
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "There must be exactly one permissions manager; found "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static getRequiredSdkSandboxPackageName(Lcom/android/server/pm/Computer;)Ljava/lang/String;
    .registers 11
    .param p0, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 3818
    new-instance v1, Landroid/content/Intent;

    const-string v0, "com.android.sdksandbox.SdkSandboxService"

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3820
    .local v1, "intent":Landroid/content/Intent;
    nop

    .line 3825
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v6

    .line 3820
    const/4 v2, 0x0

    const-wide/32 v3, 0x1c0000

    const/4 v5, 0x0

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    invoke-interface/range {v0 .. v9}, Lcom/android/server/pm/Computer;->queryIntentServicesInternal(Landroid/content/Intent;Ljava/lang/String;JIIIZZ)Ljava/util/List;

    move-result-object v0

    .line 3829
    .local v0, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2e

    .line 3830
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v2}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    return-object v2

    .line 3832
    :cond_2e
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "There should exactly one sdk sandbox package; found "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3833
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ": matches="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private getRequiredServicesExtensionPackageLPr(Lcom/android/server/pm/Computer;)Ljava/lang/String;
    .registers 7
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2744
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const v1, 0x10402ba

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 2746
    .local v0, "configServicesExtensionPackage":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 2751
    invoke-virtual {p0, p1, v0}, Lcom/android/server/pm/PackageManagerService;->ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2753
    .local v1, "servicesExtensionPackage":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1a

    .line 2761
    return-object v1

    .line 2754
    :cond_1a
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Required services extension package is missing, config_servicesExtensionPackage had defined with "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", but can not find the package info on the system image, check if the package has a problem."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2747
    .end local v1    # "servicesExtensionPackage":Ljava/lang/String;
    :cond_36
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Required services extension package failed due to config_servicesExtensionPackage is empty."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private getRequiredSharedLibrary(Lcom/android/server/pm/Computer;Ljava/lang/String;I)Ljava/lang/String;
    .registers 9
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "version"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2731
    int-to-long v0, p3

    invoke-interface {p1, p2, v0, v1}, Lcom/android/server/pm/Computer;->getSharedLibraryInfo(Ljava/lang/String;J)Landroid/content/pm/SharedLibraryInfo;

    move-result-object v0

    .line 2732
    .local v0, "libraryInfo":Landroid/content/pm/SharedLibraryInfo;
    if-eqz v0, :cond_25

    .line 2735
    invoke-virtual {v0}, Landroid/content/pm/SharedLibraryInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 2736
    .local v1, "packageName":Ljava/lang/String;
    if-eqz v1, :cond_e

    .line 2739
    return-object v1

    .line 2737
    :cond_e
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Expected a package for shared library "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2733
    .end local v1    # "packageName":Ljava/lang/String;
    :cond_25
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Missing required shared library:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private getRequiredUninstallerLPr(Lcom/android/server/pm/Computer;)Ljava/lang/String;
    .registers 16
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2785
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.UNINSTALL_PACKAGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2786
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2787
    const-string v1, "foo.bar"

    const/4 v2, 0x0

    const-string/jumbo v3, "package"

    invoke-static {v3, v1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 2789
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mResolveIntentHelper:Lcom/android/server/pm/ResolveIntentHelper;

    .line 2792
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v12

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v13

    .line 2789
    const/4 v5, 0x0

    const-wide/32 v6, 0x1c0000

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v3, p1

    move-object v4, v0

    invoke-virtual/range {v2 .. v13}, Lcom/android/server/pm/ResolveIntentHelper;->resolveIntentInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JJIZII)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    .line 2793
    .local v1, "resolveInfo":Landroid/content/pm/ResolveInfo;
    nop

    nop

    if-eqz v1, :cond_4c

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 2794
    invoke-virtual {v1}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ComponentInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4c

    .line 2798
    invoke-virtual {v1}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    return-object v2

    .line 2795
    :cond_4c
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "There must be exactly one uninstaller; found "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private getRetailDemoPackageName()Ljava/lang/String;
    .registers 13
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 3839
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const v1, 0x10402a7

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 3840
    .local v0, "predefinedPkgName":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const v2, 0x10402a8

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 3843
    .local v1, "predefinedSignature":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1f

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_20

    :cond_1f
    goto :goto_6c

    .line 3847
    :cond_20
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v2, v0}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/pkg/AndroidPackage;

    .line 3848
    .local v2, "androidPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v2, :cond_6b

    .line 3849
    invoke-interface {v2}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v4

    .line 3850
    .local v4, "signingDetail":Landroid/content/pm/SigningDetails;
    if-eqz v4, :cond_6b

    invoke-virtual {v4}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v5

    if-eqz v5, :cond_6b

    .line 3852
    :try_start_36
    const-string v5, "SHA-256"

    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v5

    .line 3853
    .local v5, "msgDigest":Ljava/security/MessageDigest;
    invoke-virtual {v4}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x0

    move v9, v8

    :goto_43
    if-ge v9, v7, :cond_61

    aget-object v10, v6, v9

    .line 3854
    .local v10, "signature":Landroid/content/pm/Signature;
    nop

    .line 3856
    invoke-virtual {v10}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v11

    .line 3855
    invoke-virtual {v5, v11}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v11

    invoke-static {v11, v8}, Llibcore/util/HexEncoding;->encodeToString([BZ)Ljava/lang/String;

    move-result-object v11

    .line 3854
    invoke-static {v1, v11}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11
    :try_end_58
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_36 .. :try_end_58} :catch_5f

    if-eqz v11, :cond_5b

    .line 3857
    return-object v0

    .line 3854
    :cond_5b
    nop

    .line 3853
    .end local v10    # "signature":Landroid/content/pm/Signature;
    add-int/lit8 v9, v9, 0x1

    goto :goto_43

    .line 3860
    .end local v5    # "msgDigest":Ljava/security/MessageDigest;
    :catch_5f
    move-exception v5

    goto :goto_63

    .line 3853
    .restart local v5    # "msgDigest":Ljava/security/MessageDigest;
    :cond_61
    nop

    .line 3865
    .end local v5    # "msgDigest":Ljava/security/MessageDigest;
    goto :goto_6b

    .line 3860
    :goto_63
    nop

    .line 3861
    .local v5, "e":Ljava/security/NoSuchAlgorithmException;
    const-string v6, "PackageManager"

    const-string v7, "Unable to verify signatures as getting the retail demo package name"

    invoke-static {v6, v7, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3869
    .end local v4    # "signingDetail":Landroid/content/pm/SigningDetails;
    .end local v5    # "e":Ljava/security/NoSuchAlgorithmException;
    :cond_6b
    :goto_6b
    return-object v3

    .line 3844
    .end local v2    # "androidPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_6c
    return-object v3
.end method

.method private getSetupWizardPackageNameImpl(Lcom/android/server/pm/Computer;)Ljava/lang/String;
    .registers 10
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 3784
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3785
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.category.SETUP_WIZARD"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 3787
    nop

    .line 3790
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v7

    .line 3787
    const/4 v4, 0x0

    const-wide/32 v5, 0x1c0200

    move-object v2, p1

    move-object v3, v0

    invoke-interface/range {v2 .. v7}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;

    move-result-object v1

    .line 3791
    .local v1, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_30

    .line 3792
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v2}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    return-object v2

    .line 3794
    :cond_30
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "There should probably be exactly one setup wizard; found "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": matches="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PackageManager"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3796
    const/4 v2, 0x0

    return-object v2
.end method

.method private getStorageManagerPackageName(Lcom/android/server/pm/Computer;)Ljava/lang/String;
    .registers 8
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 3801
    new-instance v1, Landroid/content/Intent;

    const-string v0, "android.os.storage.action.MANAGE_STORAGE"

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3803
    .local v1, "intent":Landroid/content/Intent;
    nop

    .line 3806
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v5

    .line 3803
    const/4 v2, 0x0

    const-wide/32 v3, 0x1c0200

    move-object v0, p1

    invoke-interface/range {v0 .. v5}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;

    move-result-object v0

    .line 3807
    .local v0, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2a

    .line 3808
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v2}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    return-object v2

    .line 3810
    :cond_2a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "There should probably be exactly one storage manager; found "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3811
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": matches="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3810
    const-string v3, "PackageManager"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3812
    const/4 v2, 0x0

    return-object v2
.end method

.method private installAllowlistedSystemPackages()V
    .registers 5

    .line 1884
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->isFirstBoot()Z

    move-result v1

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->isDeviceUpgrading()Z

    move-result v2

    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mExistingPackages:Landroid/util/ArraySet;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/pm/UserManagerService;->installWhitelistedSystemPackages(ZZLandroid/util/ArraySet;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1886
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/android/server/pm/PackageManagerService;->scheduleWritePackageRestrictions(I)V

    .line 1887
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->scheduleWriteSettings()V

    .line 1889
    :cond_19
    return-void
.end method

.method public static invalidatePackageInfoCache()V
    .registers 0

    .line 1091
    invoke-static {}, Landroid/content/pm/PackageManager;->invalidatePackageInfoCache()V

    .line 1092
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->onChanged()V

    .line 1093
    return-void
.end method

.method private isDeviceManagementRoleHolder(Ljava/lang/String;I)Z
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 3569
    invoke-virtual {p0, p2}, Lcom/android/server/pm/PackageManagerService;->getDevicePolicyManagementRoleHolderPackageName(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static isPreapprovalRequestAvailable()Z
    .registers 5

    .line 8051
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 8053
    .local v0, "token":J
    :try_start_4
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x11101b8

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_26

    if-nez v2, :cond_17

    .line 8055
    nop

    .line 8060
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 8055
    const/4 v2, 0x0

    return v2

    .line 8057
    :cond_17
    :try_start_17
    const-string/jumbo v2, "package_manager_service"

    const-string/jumbo v3, "is_preapproval_available"

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2
    :try_end_22
    .catchall {:try_start_17 .. :try_end_22} :catchall_26

    .line 8060
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 8057
    return v2

    .line 8060
    :catchall_26
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 8061
    throw v2
.end method

.method static isUpdateOwnershipEnforcementAvailable()Z
    .registers 5

    .line 8065
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 8067
    .local v0, "token":J
    :try_start_4
    const-string/jumbo v2, "package_manager_service"

    const-string/jumbo v3, "is_update_ownership_enforcement_available"

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_13

    .line 8070
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 8067
    return v2

    .line 8070
    :catchall_13
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 8071
    throw v2
.end method

.method private static synthetic lambda$cleanUpCrossUserSuspension$51(ILandroid/content/pm/UserPackage;)Z
    .registers 3
    .param p0, "removedUser"    # I
    .param p1, "userPackage"    # Landroid/content/pm/UserPackage;

    .line 4709
    iget v0, p1, Landroid/content/pm/UserPackage;->userId:I

    if-ne v0, p0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private synthetic lambda$deletePackageIfUnused$52(Ljava/lang/String;)V
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;

    .line 4790
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    const/4 v5, 0x2

    const/4 v6, 0x1

    const-wide/16 v2, -0x1

    const/4 v4, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageX(Ljava/lang/String;JIIZ)I

    return-void
.end method

.method private static synthetic lambda$forEachInstalledPackage$59(ILjava/util/function/Consumer;Lcom/android/server/pm/pkg/PackageStateInternal;)V
    .registers 4
    .param p0, "userId"    # I
    .param p1, "action"    # Ljava/util/function/Consumer;
    .param p2, "packageState"    # Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 7899
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 7900
    invoke-interface {p2, p0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 7901
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 7903
    :cond_17
    return-void
.end method

.method private synthetic lambda$getDevicePolicyManagementRoleHolderPackageName$47(I)Ljava/lang/String;
    .registers 5
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3575
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/role/RoleManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/role/RoleManager;

    .line 3576
    .local v0, "roleManager":Landroid/app/role/RoleManager;
    nop

    .line 3578
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 3577
    const-string v2, "android.app.role.DEVICE_POLICY_MANAGEMENT"

    invoke-virtual {v0, v2, v1}, Landroid/app/role/RoleManager;->getRoleHoldersAsUser(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v1

    .line 3579
    .local v1, "roleHolders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 3580
    const/4 v2, 0x0

    return-object v2

    .line 3582
    :cond_1d
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    return-object v2
.end method

.method private static synthetic lambda$main$10(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/resolution/ComponentResolver;
    .registers 5
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1768
    new-instance v0, Lcom/android/server/pm/resolution/ComponentResolver;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerService()Lcom/android/server/pm/UserManagerService;

    move-result-object v1

    iget-object v2, p1, Lcom/android/server/pm/PackageManagerService;->mUserNeedsBadging:Lcom/android/server/pm/UserNeedsBadgingCache;

    invoke-direct {v0, v1, v2}, Lcom/android/server/pm/resolution/ComponentResolver;-><init>(Lcom/android/server/pm/UserManagerService;Lcom/android/server/pm/UserNeedsBadgingCache;)V

    return-object v0
.end method

.method private static synthetic lambda$main$11(Landroid/content/Context;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/permission/PermissionManagerServiceInternal;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p2, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1769
    nop

    .line 1770
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemConfig()Lcom/android/server/SystemConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/SystemConfig;->getAvailableFeatures()Landroid/util/ArrayMap;

    move-result-object v0

    .line 1769
    invoke-static {p0, v0}, Lcom/android/server/pm/permission/PermissionManagerService;->create(Landroid/content/Context;Landroid/util/ArrayMap;)Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$main$12(Landroid/content/Context;Lcom/android/server/pm/Installer;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/UserManagerService;
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "installer"    # Lcom/android/server/pm/Installer;
    .param p2, "installLock"    # Lcom/android/server/pm/PackageManagerTracedLock;
    .param p3, "lock"    # Lcom/android/server/pm/PackageManagerTracedLock;
    .param p4, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p5, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1771
    new-instance v0, Lcom/android/server/pm/UserManagerService;

    new-instance v1, Lcom/android/server/pm/UserDataPreparer;

    invoke-direct {v1, p1, p2, p0}, Lcom/android/server/pm/UserDataPreparer;-><init>(Lcom/android/server/pm/Installer;Lcom/android/server/pm/PackageManagerTracedLock;Landroid/content/Context;)V

    invoke-direct {v0, p0, p5, v1, p3}, Lcom/android/server/pm/UserManagerService;-><init>(Landroid/content/Context;Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/UserDataPreparer;Ljava/lang/Object;)V

    return-object v0
.end method

.method private static synthetic lambda$main$13(Lcom/android/server/pm/verify/domain/DomainVerificationService;Landroid/os/Handler;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/Settings;
    .registers 13
    .param p0, "domainVerificationService"    # Lcom/android/server/pm/verify/domain/DomainVerificationService;
    .param p1, "backgroundHandler"    # Landroid/os/Handler;
    .param p2, "lock"    # Lcom/android/server/pm/PackageManagerTracedLock;
    .param p3, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p4, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1773
    new-instance v7, Lcom/android/server/pm/Settings;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    .line 1774
    invoke-static {}, Lcom/android/permission/persistence/RuntimePermissionsPersistence;->createInstance()Lcom/android/permission/persistence/RuntimePermissionsPersistence;

    move-result-object v2

    .line 1775
    invoke-virtual {p3}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPermissionManagerServiceInternal()Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    move-result-object v3

    move-object v0, v7

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/Settings;-><init>(Ljava/io/File;Lcom/android/permission/persistence/RuntimePermissionsPersistence;Lcom/android/server/pm/permission/LegacyPermissionDataProvider;Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;Landroid/os/Handler;Lcom/android/server/pm/PackageManagerTracedLock;)V

    .line 1773
    return-object v7
.end method

.method private static synthetic lambda$main$14(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/AppsFilterImpl;
    .registers 3
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1778
    nop

    .line 1779
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {p0, v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    .line 1778
    invoke-static {p0, v0}, Lcom/android/server/pm/AppsFilterImpl;->create(Lcom/android/server/pm/PackageManagerServiceInjector;Landroid/content/pm/PackageManagerInternal;)Lcom/android/server/pm/AppsFilterImpl;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$main$15(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/compat/PlatformCompat;
    .registers 3
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1780
    const-string/jumbo v0, "platform_compat"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    check-cast v0, Lcom/android/server/compat/PlatformCompat;

    return-object v0
.end method

.method private static synthetic lambda$main$16(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/SystemConfig;
    .registers 3
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1781
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$main$17(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageDexOptimizer;
    .registers 7
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1782
    new-instance v0, Lcom/android/server/pm/PackageDexOptimizer;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getInstaller()Lcom/android/server/pm/Installer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getInstallLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v2

    .line 1783
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "*dexopt*"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/server/pm/PackageDexOptimizer;-><init>(Lcom/android/server/pm/Installer;Lcom/android/server/pm/PackageManagerTracedLock;Landroid/content/Context;Ljava/lang/String;)V

    .line 1782
    return-object v0
.end method

.method private static synthetic lambda$main$18(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/DexManager;
    .registers 6
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1784
    new-instance v0, Lcom/android/server/pm/dex/DexManager;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPackageDexOptimizer()Lcom/android/server/pm/PackageDexOptimizer;

    move-result-object v2

    .line 1785
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDynamicCodeLogger()Lcom/android/server/pm/dex/DynamicCodeLogger;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/pm/dex/DexManager;-><init>(Landroid/content/Context;Lcom/android/server/pm/PackageDexOptimizer;Lcom/android/server/pm/dex/DynamicCodeLogger;)V

    .line 1784
    return-object v0
.end method

.method private static synthetic lambda$main$19(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/DynamicCodeLogger;
    .registers 4
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1786
    new-instance v0, Lcom/android/server/pm/dex/DynamicCodeLogger;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getInstaller()Lcom/android/server/pm/Installer;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/pm/dex/DynamicCodeLogger;-><init>(Lcom/android/server/pm/Installer;)V

    return-object v0
.end method

.method private static synthetic lambda$main$20(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/dex/ArtManagerService;
    .registers 6
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1787
    new-instance v0, Lcom/android/server/pm/dex/ArtManagerService;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getInstaller()Lcom/android/server/pm/Installer;

    move-result-object v2

    .line 1788
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getInstallLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/pm/dex/ArtManagerService;-><init>(Landroid/content/Context;Lcom/android/server/pm/Installer;Ljava/lang/Object;)V

    .line 1787
    return-object v0
.end method

.method private static synthetic lambda$main$21(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/ApexManager;
    .registers 3
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1789
    invoke-static {}, Lcom/android/server/pm/ApexManager;->getInstance()Lcom/android/server/pm/ApexManager;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$main$22(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/os/incremental/IncrementalManager;
    .registers 4
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1790
    nop

    .line 1791
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "incremental"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/incremental/IncrementalManager;

    .line 1790
    return-object v0
.end method

.method private static synthetic lambda$main$23(Landroid/content/Context;)Landroid/app/role/RoleManager;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 1792
    const-class v0, Landroid/app/role/RoleManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/role/RoleManager;

    return-object v0
.end method

.method private static synthetic lambda$main$24()Lcom/android/server/pm/UserManagerInternal;
    .registers 1

    .line 1793
    const-class v0, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserManagerInternal;

    return-object v0
.end method

.method private static synthetic lambda$main$25(Landroid/content/Context;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/DefaultAppProvider;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p2, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1792
    new-instance v0, Lcom/android/server/pm/DefaultAppProvider;

    new-instance v1, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda62;

    invoke-direct {v1, p0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda62;-><init>(Landroid/content/Context;)V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda63;

    invoke-direct {v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda63;-><init>()V

    invoke-direct {v0, v1, v2}, Lcom/android/server/pm/DefaultAppProvider;-><init>(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V

    return-object v0
.end method

.method private static synthetic lambda$main$26(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/util/DisplayMetrics;
    .registers 3
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1794
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    return-object v0
.end method

.method private static synthetic lambda$main$27(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/internal/pm/parsing/PackageParser2;
    .registers 8
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1795
    new-instance v0, Lcom/android/internal/pm/parsing/PackageParser2;

    iget-object v1, p1, Lcom/android/server/pm/PackageManagerService;->mSeparateProcesses:[Ljava/lang/String;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    new-instance v3, Lcom/android/server/pm/parsing/PackageCacher;

    iget-object v4, p1, Lcom/android/server/pm/PackageManagerService;->mCacheDir:Ljava/io/File;

    iget-object v5, p1, Lcom/android/server/pm/PackageManagerService;->mPackageParserCallback:Lcom/android/internal/pm/parsing/PackageParser2$Callback;

    invoke-direct {v3, v4, v5}, Lcom/android/server/pm/parsing/PackageCacher;-><init>(Ljava/io/File;Lcom/android/internal/pm/parsing/PackageParser2$Callback;)V

    iget-object v4, p1, Lcom/android/server/pm/PackageManagerService;->mPackageParserCallback:Lcom/android/internal/pm/parsing/PackageParser2$Callback;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/internal/pm/parsing/PackageParser2;-><init>([Ljava/lang/String;Landroid/util/DisplayMetrics;Lcom/android/internal/pm/parsing/IPackageCacher;Lcom/android/internal/pm/parsing/PackageParser2$Callback;)V

    return-object v0
.end method

.method private static synthetic lambda$main$28(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/internal/pm/parsing/PackageParser2;
    .registers 7
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1798
    new-instance v0, Lcom/android/internal/pm/parsing/PackageParser2;

    iget-object v1, p1, Lcom/android/server/pm/PackageManagerService;->mSeparateProcesses:[Ljava/lang/String;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p1, Lcom/android/server/pm/PackageManagerService;->mPackageParserCallback:Lcom/android/internal/pm/parsing/PackageParser2$Callback;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/internal/pm/parsing/PackageParser2;-><init>([Ljava/lang/String;Landroid/util/DisplayMetrics;Lcom/android/internal/pm/parsing/IPackageCacher;Lcom/android/internal/pm/parsing/PackageParser2$Callback;)V

    return-object v0
.end method

.method private static synthetic lambda$main$29(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/internal/pm/parsing/PackageParser2;
    .registers 7
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1800
    new-instance v0, Lcom/android/internal/pm/parsing/PackageParser2;

    iget-object v1, p1, Lcom/android/server/pm/PackageManagerService;->mSeparateProcesses:[Ljava/lang/String;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p1, Lcom/android/server/pm/PackageManagerService;->mPackageParserCallback:Lcom/android/internal/pm/parsing/PackageParser2$Callback;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/internal/pm/parsing/PackageParser2;-><init>([Ljava/lang/String;Landroid/util/DisplayMetrics;Lcom/android/internal/pm/parsing/IPackageCacher;Lcom/android/internal/pm/parsing/PackageParser2$Callback;)V

    return-object v0
.end method

.method private static synthetic lambda$main$30(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageInstallerService;
    .registers 5
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1804
    new-instance v0, Lcom/android/server/pm/PackageInstallerService;

    .line 1805
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/pm/PackageManagerServiceInjector;)V

    invoke-direct {v0, v1, p1, v2}, Lcom/android/server/pm/PackageInstallerService;-><init>(Landroid/content/Context;Lcom/android/server/pm/PackageManagerService;Ljava/util/function/Supplier;)V

    .line 1804
    return-object v0
.end method

.method private static synthetic lambda$main$31(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;Landroid/content/ComponentName;)Lcom/android/server/pm/InstantAppResolverConnection;
    .registers 6
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;
    .param p2, "cn"    # Landroid/content/ComponentName;

    .line 1806
    new-instance v0, Lcom/android/server/pm/InstantAppResolverConnection;

    .line 1807
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.intent.action.RESOLVE_INSTANT_APP_PACKAGE"

    invoke-direct {v0, v1, p2, v2}, Lcom/android/server/pm/InstantAppResolverConnection;-><init>(Landroid/content/Context;Landroid/content/ComponentName;Ljava/lang/String;)V

    .line 1806
    return-object v0
.end method

.method private static synthetic lambda$main$32(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/ModuleInfoProvider;
    .registers 4
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1808
    new-instance v0, Lcom/android/server/pm/ModuleInfoProvider;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/pm/ModuleInfoProvider;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static synthetic lambda$main$33(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;
    .registers 3
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1809
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/pm/permission/LegacyPermissionManagerService;->create(Landroid/content/Context;)Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$main$34(Lcom/android/server/pm/verify/domain/DomainVerificationService;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;
    .registers 3
    .param p0, "domainVerificationService"    # Lcom/android/server/pm/verify/domain/DomainVerificationService;
    .param p1, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p2, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1810
    return-object p0
.end method

.method private static synthetic lambda$main$35(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/os/Handler;
    .registers 6
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1812
    new-instance v0, Lcom/android/server/ServiceThread;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "PackageManager"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    .line 1814
    .local v0, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 1815
    new-instance v1, Lcom/android/server/pm/PackageHandler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lcom/android/server/pm/PackageHandler;-><init>(Landroid/os/Looper;Lcom/android/server/pm/PackageManagerService;)V

    return-object v1
.end method

.method private static synthetic lambda$main$36(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Landroid/app/backup/IBackupManager;
    .registers 3
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1820
    const-string v0, "backup"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/backup/IBackupManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/backup/IBackupManager;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$main$37(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/SharedLibrariesImpl;
    .registers 3
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1822
    new-instance v0, Lcom/android/server/pm/SharedLibrariesImpl;

    invoke-direct {v0, p1, p0}, Lcom/android/server/pm/SharedLibrariesImpl;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/PackageManagerServiceInjector;)V

    return-object v0
.end method

.method private static synthetic lambda$main$38(Landroid/content/Context;Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/CrossProfileIntentFilterHelper;
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p2, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1823
    new-instance v6, Lcom/android/server/pm/CrossProfileIntentFilterHelper;

    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSettings()Lcom/android/server/pm/Settings;

    move-result-object v1

    .line 1824
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerService()Lcom/android/server/pm/UserManagerService;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v3

    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v4

    move-object v0, v6

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/CrossProfileIntentFilterHelper;-><init>(Lcom/android/server/pm/Settings;Lcom/android/server/pm/UserManagerService;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/UserManagerInternal;Landroid/content/Context;)V

    .line 1823
    return-object v6
.end method

.method private static synthetic lambda$main$39(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/UpdateOwnershipHelper;
    .registers 3
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1826
    new-instance v0, Lcom/android/server/pm/UpdateOwnershipHelper;

    invoke-direct {v0}, Lcom/android/server/pm/UpdateOwnershipHelper;-><init>()V

    return-object v0
.end method

.method private static synthetic lambda$main$40(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/PackageMonitorCallbackHelper;
    .registers 3
    .param p0, "i"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;

    .line 1827
    new-instance v0, Lcom/android/server/pm/PackageMonitorCallbackHelper;

    invoke-direct {v0}, Lcom/android/server/pm/PackageMonitorCallbackHelper;-><init>()V

    return-object v0
.end method

.method private static synthetic lambda$main$41(Ljava/lang/String;Lcom/android/server/pm/pkg/mutate/PackageStateWrite;)V
    .registers 2
    .param p0, "newSeInfo"    # Ljava/lang/String;
    .param p1, "state"    # Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    .line 1863
    invoke-interface {p1, p0}, Lcom/android/server/pm/pkg/mutate/PackageStateWrite;->setOverrideSeInfo(Ljava/lang/String;)Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    return-void
.end method

.method private static synthetic lambda$main$42(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;)V
    .registers 12
    .param p0, "m"    # Lcom/android/server/pm/PackageManagerService;
    .param p1, "packageName"    # Ljava/lang/String;

    .line 1839
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 1840
    :try_start_6
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    .line 1841
    .local v1, "snapshot":Lcom/android/server/pm/Computer;
    nop

    .line 1842
    invoke-interface {v1, p1}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v2

    .line 1843
    .local v2, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v2, :cond_2e

    .line 1844
    const-string v3, "PackageManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to find package setting "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1845
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_6 .. :try_end_28} :catchall_2c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1866
    .end local v1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local v2    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    :catchall_2c
    move-exception v1

    goto :goto_a5

    .line 1847
    .restart local v1    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v2    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    :cond_2e
    :try_start_2e
    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v3

    .line 1848
    .local v3, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    nop

    .line 1849
    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageState;->getSharedUserAppId()I

    move-result v4

    .line 1848
    invoke-interface {v1, v4}, Lcom/android/server/pm/Computer;->getSharedUser(I)Lcom/android/server/pm/pkg/SharedUserApi;

    move-result-object v4

    .line 1850
    .local v4, "sharedUser":Lcom/android/server/pm/pkg/SharedUserApi;
    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageState;->getSeInfo()Ljava/lang/String;

    move-result-object v5

    .line 1852
    .local v5, "oldSeInfo":Ljava/lang/String;
    if-nez v3, :cond_5c

    .line 1853
    const-string v6, "PackageManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Failed to find package "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1854
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_2e .. :try_end_58} :catchall_2c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1856
    :cond_5c
    :try_start_5c
    iget-object v6, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 1857
    invoke-virtual {v6}, Lcom/android/server/pm/PackageManagerServiceInjector;->getCompatibility()Lcom/android/server/compat/PlatformCompat;

    move-result-object v6

    .line 1856
    invoke-static {v2, v3, v4, v6}, Lcom/android/server/pm/SELinuxMMAC;->getSeInfo(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/SharedUserApi;Lcom/android/server/compat/PlatformCompat;)Ljava/lang/String;

    move-result-object v6

    .line 1859
    .local v6, "newSeInfo":Ljava/lang/String;
    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a0

    .line 1860
    const-string v7, "PackageManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Updating seInfo for package "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " from: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " to: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1862
    new-instance v7, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda18;

    invoke-direct {v7, v6}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda18;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x0

    invoke-virtual {p0, v8, p1, v7}, Lcom/android/server/pm/PackageManagerService;->commitPackageStateMutation(Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;Ljava/lang/String;Ljava/util/function/Consumer;)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    .line 1864
    iget-object v7, p0, Lcom/android/server/pm/PackageManagerService;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    invoke-virtual {v7, v3}, Lcom/android/server/pm/AppDataHelper;->prepareAppDataAfterInstallLIF(Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 1866
    .end local v1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local v2    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v3    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v4    # "sharedUser":Lcom/android/server/pm/pkg/SharedUserApi;
    .end local v5    # "oldSeInfo":Ljava/lang/String;
    .end local v6    # "newSeInfo":Ljava/lang/String;
    :cond_a0
    monitor-exit v0
    :try_end_a1
    .catchall {:try_start_5c .. :try_end_a1} :catchall_2c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1867
    return-void

    .line 1866
    :goto_a5
    :try_start_a5
    monitor-exit v0
    :try_end_a6
    .catchall {:try_start_a5 .. :try_end_a6} :catchall_2c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private synthetic lambda$new$43()Landroid/content/pm/ResolveInfo;
    .registers 2

    .line 2216
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    return-object v0
.end method

.method private synthetic lambda$new$44()Landroid/content/pm/ActivityInfo;
    .registers 2

    .line 2216
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    return-object v0
.end method

.method private synthetic lambda$new$45([ILcom/android/server/pm/pkg/PackageStateInternal;)V
    .registers 9
    .param p1, "userIds"    # [I
    .param p2, "packageState"    # Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 2565
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    .line 2566
    .local v0, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v0, :cond_c

    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    goto :goto_35

    .line 2569
    :cond_d
    array-length v1, p1

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_34

    aget v3, p1, v2

    .line 2570
    .local v3, "userId":I
    invoke-interface {p2, v3}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/server/pm/pkg/PackageUserState;->isInstantApp()Z

    move-result v4

    if-eqz v4, :cond_31

    .line 2571
    invoke-interface {p2, v3}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v4

    if-nez v4, :cond_28

    .line 2572
    goto :goto_31

    .line 2574
    :cond_28
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v5

    invoke-virtual {v4, v3, v5}, Lcom/android/server/pm/InstantAppRegistry;->addInstantApp(II)V

    .line 2569
    .end local v3    # "userId":I
    :cond_31
    :goto_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 2576
    :cond_34
    return-void

    .line 2567
    :goto_35
    return-void
.end method

.method private synthetic lambda$notifyFirstLaunch$46(Ljava/lang/String;ILjava/lang/String;)V
    .registers 10
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "installerPackage"    # Ljava/lang/String;

    .line 3434
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mRunningInstalls:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    const-string v2, "Package "

    const-string v3, "PackageManager"

    const/4 v4, 0x1

    if-ge v0, v1, :cond_5d

    .line 3435
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mRunningInstalls:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/InstallRequest;

    .line 3436
    .local v1, "installRequest":Lcom/android/server/pm/InstallRequest;
    invoke-virtual {v1}, Lcom/android/server/pm/InstallRequest;->getReturnCode()I

    move-result v5

    if-eq v5, v4, :cond_1d

    .line 3437
    goto :goto_5a

    .line 3439
    :cond_1d
    invoke-virtual {v1}, Lcom/android/server/pm/InstallRequest;->getPkg()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5a

    .line 3441
    const/4 v4, 0x0

    .local v4, "uIndex":I
    :goto_2c
    invoke-virtual {v1}, Lcom/android/server/pm/InstallRequest;->getNewUsers()[I

    move-result-object v5

    array-length v5, v5

    if-ge v4, v5, :cond_5a

    .line 3442
    invoke-virtual {v1}, Lcom/android/server/pm/InstallRequest;->getNewUsers()[I

    move-result-object v5

    aget v5, v5, v4

    if-ne p2, v5, :cond_57

    .line 3443
    sget-boolean v5, Lcom/android/server/pm/PackageManagerService;->DEBUG_BACKUP:Z

    if-eqz v5, :cond_56

    .line 3444
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " being restored so deferring FIRST_LAUNCH"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3447
    :cond_56
    return-void

    .line 3441
    :cond_57
    add-int/lit8 v4, v4, 0x1

    goto :goto_2c

    .line 3434
    .end local v1    # "installRequest":Lcom/android/server/pm/InstallRequest;
    .end local v4    # "uIndex":I
    :cond_5a
    :goto_5a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5d
    nop

    .line 3453
    .end local v0    # "i":I
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_BACKUP:Z

    if-eqz v0, :cond_79

    .line 3454
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " sending normal FIRST_LAUNCH"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3456
    :cond_79
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-interface {v0, p1, p2, v1}, Lcom/android/server/pm/Computer;->isInstantAppInternal(Ljava/lang/String;II)Z

    move-result v0

    .line 3458
    .local v0, "isInstantApp":Z
    const/4 v1, 0x0

    if-eqz v0, :cond_89

    sget-object v2, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    goto :goto_8d

    :cond_89
    new-array v2, v4, [I

    aput p2, v2, v1

    .line 3459
    .local v2, "userIds":[I
    :goto_8d
    if-eqz v0, :cond_94

    new-array v3, v4, [I

    aput p2, v3, v1

    goto :goto_96

    :cond_94
    sget-object v3, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    :goto_96
    move-object v1, v3

    .line 3460
    .local v1, "instantUserIds":[I
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    invoke-virtual {v3, p1, p3, v2, v1}, Lcom/android/server/pm/BroadcastHelper;->sendFirstLaunchBroadcast(Ljava/lang/String;Ljava/lang/String;[I[I)V

    .line 3462
    return-void
.end method

.method private synthetic lambda$requestChecksumsInternal$5()Landroid/content/Context;
    .registers 2

    .line 1467
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method private static synthetic lambda$requestChecksumsInternal$6(Landroid/os/Handler;)Landroid/os/Handler;
    .registers 1
    .param p0, "handler"    # Landroid/os/Handler;

    .line 1468
    return-object p0
.end method

.method private synthetic lambda$requestChecksumsInternal$7()Landroid/content/pm/PackageManagerInternal;
    .registers 3

    .line 1470
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v1, Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    return-object v0
.end method

.method private synthetic lambda$requestChecksumsInternal$8(Landroid/os/Handler;Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;)V
    .registers 15
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "filesToChecksum"    # Ljava/util/List;
    .param p3, "optional"    # I
    .param p4, "required"    # I
    .param p5, "installerPackageName"    # Ljava/lang/String;
    .param p6, "trustedCerts"    # [Ljava/security/cert/Certificate;
    .param p7, "onChecksumsReadyListener"    # Landroid/content/pm/IOnChecksumsReadyListener;

    .line 1466
    new-instance v6, Lcom/android/server/pm/ApkChecksums$Injector;

    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    new-instance v1, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda14;

    invoke-direct {v1, p1}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda14;-><init>(Landroid/os/Handler;)V

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 1469
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda15;

    invoke-direct {v3, v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/pm/PackageManagerServiceInjector;)V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    invoke-direct {v6, v0, v1, v3, v2}, Lcom/android/server/pm/ApkChecksums$Injector;-><init>(Lcom/android/server/pm/ApkChecksums$Injector$Producer;Lcom/android/server/pm/ApkChecksums$Injector$Producer;Lcom/android/server/pm/ApkChecksums$Injector$Producer;Lcom/android/server/pm/ApkChecksums$Injector$Producer;)V

    .line 1471
    .local v6, "injector":Lcom/android/server/pm/ApkChecksums$Injector;
    move-object v0, p2

    move v1, p3

    move v2, p4

    move-object v3, p5

    move-object v4, p6

    move-object v5, p7

    invoke-static/range {v0 .. v6}, Lcom/android/server/pm/ApkChecksums;->getChecksums(Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;Lcom/android/server/pm/ApkChecksums$Injector;)V

    .line 1473
    return-void
.end method

.method private synthetic lambda$requestFileChecksums$1()Landroid/content/Context;
    .registers 2

    .line 1410
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method private static synthetic lambda$requestFileChecksums$2(Landroid/os/Handler;)Landroid/os/Handler;
    .registers 1
    .param p0, "handler"    # Landroid/os/Handler;

    .line 1411
    return-object p0
.end method

.method private synthetic lambda$requestFileChecksums$3()Landroid/content/pm/PackageManagerInternal;
    .registers 3

    .line 1413
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v1, Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    return-object v0
.end method

.method private synthetic lambda$requestFileChecksums$4(Landroid/os/Handler;Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;)V
    .registers 15
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "filesToChecksum"    # Ljava/util/List;
    .param p3, "optional"    # I
    .param p4, "required"    # I
    .param p5, "installerPackageName"    # Ljava/lang/String;
    .param p6, "trustedCerts"    # [Ljava/security/cert/Certificate;
    .param p7, "onChecksumsReadyListener"    # Landroid/content/pm/IOnChecksumsReadyListener;

    .line 1409
    new-instance v6, Lcom/android/server/pm/ApkChecksums$Injector;

    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    new-instance v1, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda26;

    invoke-direct {v1, p1}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda26;-><init>(Landroid/os/Handler;)V

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 1412
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda15;

    invoke-direct {v3, v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/pm/PackageManagerServiceInjector;)V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda27;

    invoke-direct {v2, p0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda27;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    invoke-direct {v6, v0, v1, v3, v2}, Lcom/android/server/pm/ApkChecksums$Injector;-><init>(Lcom/android/server/pm/ApkChecksums$Injector$Producer;Lcom/android/server/pm/ApkChecksums$Injector$Producer;Lcom/android/server/pm/ApkChecksums$Injector$Producer;Lcom/android/server/pm/ApkChecksums$Injector$Producer;)V

    .line 1414
    .local v6, "injector":Lcom/android/server/pm/ApkChecksums$Injector;
    move-object v0, p2

    move v1, p3

    move v2, p4

    move-object v3, p5

    move-object v4, p6

    move-object v5, p7

    invoke-static/range {v0 .. v6}, Lcom/android/server/pm/ApkChecksums;->getChecksums(Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;Lcom/android/server/pm/ApkChecksums$Injector;)V

    .line 1416
    return-void
.end method

.method private static synthetic lambda$resetComponentEnabledSettingsIfNeededLPw$48(Lcom/android/server/pm/PackageSetting;ILjava/util/ArrayList;Lcom/android/internal/pm/pkg/component/ParsedMainComponent;)V
    .registers 5
    .param p0, "pkgSetting"    # Lcom/android/server/pm/PackageSetting;
    .param p1, "userId"    # I
    .param p2, "updatedComponents"    # Ljava/util/ArrayList;
    .param p3, "component"    # Lcom/android/internal/pm/pkg/component/ParsedMainComponent;

    .line 3649
    invoke-interface {p3}, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/android/server/pm/PackageSetting;->restoreComponentLPw(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 3650
    invoke-interface {p3}, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3652
    :cond_11
    return-void
.end method

.method private static synthetic lambda$scheduleDeferredNoKillPostDelete$0()Ljava/lang/Long;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1358
    const-string v0, "deferred_no_kill_post_delete_delay_ms_extended"

    sget-wide v1, Lcom/android/server/pm/PackageManagerService;->DEFERRED_NO_KILL_POST_DELETE_DELAY_MS_EXTENDED:J

    const-string/jumbo v3, "package_manager_service"

    invoke-static {v3, v0, v1, v2}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$setEnabledOverlayPackages$58(ILandroid/util/ArrayMap;Ljava/util/Set;ILandroid/util/ArrayMap;Lcom/android/server/pm/pkg/mutate/PackageStateMutator;)V
    .registers 15
    .param p0, "numberOfPendingChanges"    # I
    .param p1, "pendingChanges"    # Landroid/util/ArrayMap;
    .param p2, "outUpdatedPackageNames"    # Ljava/util/Set;
    .param p3, "userId"    # I
    .param p4, "targetPkgToLibNameToModifiedDependents"    # Landroid/util/ArrayMap;
    .param p5, "mutator"    # Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    .line 7715
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    if-ge v0, p0, :cond_61

    .line 7716
    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 7717
    .local v1, "targetPackageName":Ljava/lang/String;
    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/overlay/OverlayPaths;

    .line 7719
    .local v2, "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    invoke-interface {p2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16

    .line 7720
    goto :goto_5e

    .line 7723
    :cond_16
    invoke-virtual {p5, v1}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;->forPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    move-result-object v3

    .line 7724
    invoke-interface {v3, p3}, Lcom/android/server/pm/pkg/mutate/PackageStateWrite;->userState(I)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    move-result-object v3

    .line 7725
    invoke-interface {v3, v2}, Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;->setOverlayPaths(Landroid/content/pm/overlay/OverlayPaths;)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    .line 7727
    nop

    .line 7728
    invoke-virtual {p4, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/ArrayMap;

    .line 7730
    .local v3, "libNameToModifiedDependents":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    if-nez v3, :cond_2b

    .line 7731
    goto :goto_5e

    .line 7734
    :cond_2b
    const/4 v4, 0x0

    .local v4, "mapIndex":I
    :goto_2c
    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v5

    if-ge v4, v5, :cond_5e

    .line 7736
    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 7737
    .local v5, "libName":Ljava/lang/String;
    nop

    .line 7738
    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/ArraySet;

    .line 7739
    .local v6, "modifiedDependents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v7, 0x0

    .local v7, "setIndex":I
    :goto_40
    invoke-virtual {v6}, Landroid/util/ArraySet;->size()I

    move-result v8

    if-ge v7, v8, :cond_5a

    .line 7740
    invoke-virtual {v6, v7}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {p5, v8}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;->forPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    move-result-object v8

    .line 7741
    invoke-interface {v8, p3}, Lcom/android/server/pm/pkg/mutate/PackageStateWrite;->userState(I)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    move-result-object v8

    .line 7742
    invoke-interface {v8, v5, v2}, Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;->setOverlayPathsForLibrary(Ljava/lang/String;Landroid/content/pm/overlay/OverlayPaths;)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    .line 7739
    add-int/lit8 v7, v7, 0x1

    goto :goto_40

    :cond_5a
    nop

    .line 7735
    .end local v5    # "libName":Ljava/lang/String;
    .end local v6    # "modifiedDependents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v7    # "setIndex":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_2c

    .line 7715
    .end local v1    # "targetPackageName":Ljava/lang/String;
    .end local v2    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .end local v3    # "libNameToModifiedDependents":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v4    # "mapIndex":I
    :cond_5e
    :goto_5e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_61
    nop

    .line 7746
    .end local v0    # "i":I
    return-void
.end method

.method private static synthetic lambda$setPackageStoppedState$54(IZZLcom/android/server/pm/pkg/mutate/PackageStateWrite;)V
    .registers 6
    .param p0, "userId"    # I
    .param p1, "stopped"    # Z
    .param p2, "wasNotLaunched"    # Z
    .param p3, "state"    # Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    .line 4945
    invoke-interface {p3, p0}, Lcom/android/server/pm/pkg/mutate/PackageStateWrite;->userState(I)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    move-result-object v0

    .line 4946
    .local v0, "userState":Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;
    invoke-interface {v0, p1}, Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;->setStopped(Z)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    .line 4947
    if-eqz p2, :cond_d

    .line 4948
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;->setNotLaunched(Z)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    .line 4950
    :cond_d
    return-void
.end method

.method private synthetic lambda$setPackageStoppedState$55(Ljava/lang/String;I)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 4968
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 4969
    const-class v1, Lcom/android/server/apphibernation/AppHibernationManagerInternal;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/apphibernation/AppHibernationManagerInternal;

    .line 4970
    .local v0, "ah":Lcom/android/server/apphibernation/AppHibernationManagerInternal;
    if-eqz v0, :cond_19

    invoke-virtual {v0, p1, p2}, Lcom/android/server/apphibernation/AppHibernationManagerInternal;->isHibernatingForUser(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 4971
    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lcom/android/server/apphibernation/AppHibernationManagerInternal;->setHibernatingForUser(Ljava/lang/String;IZ)V

    .line 4972
    invoke-virtual {v0, p1, v1}, Lcom/android/server/apphibernation/AppHibernationManagerInternal;->setHibernatingGlobally(Ljava/lang/String;Z)V

    .line 4974
    :cond_19
    return-void
.end method

.method private synthetic lambda$setPackageStoppedState$56(Ljava/lang/String;Landroid/os/Bundle;[ILandroid/util/SparseArray;)V
    .registers 18
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "extras"    # Landroid/os/Bundle;
    .param p3, "userIds"    # [I
    .param p4, "broadcastAllowList"    # Landroid/util/SparseArray;

    .line 4988
    move-object v0, p0

    iget-object v1, v0, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v2, "android.intent.action.PACKAGE_UNSTOPPED"

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v3, p1

    move-object v4, p2

    move-object/from16 v8, p3

    move-object/from16 v10, p4

    invoke-virtual/range {v1 .. v12}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    .line 4993
    return-void
.end method

.method private static synthetic lambda$setSystemAppHiddenUntilInstalled$53(Ljava/lang/String;ZLcom/android/server/pm/pkg/mutate/PackageStateMutator;)V
    .registers 4
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "hidden"    # Z
    .param p2, "mutator"    # Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    .line 4822
    invoke-virtual {p2, p0}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;->forPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    move-result-object v0

    .line 4823
    invoke-interface {v0, p1}, Lcom/android/server/pm/pkg/mutate/PackageStateWrite;->setHiddenUntilInstalled(Z)Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    .line 4824
    invoke-virtual {p2, p0}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;->forDisabledSystemPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    move-result-object v0

    .line 4825
    invoke-interface {v0, p1}, Lcom/android/server/pm/pkg/mutate/PackageStateWrite;->setHiddenUntilInstalled(Z)Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    .line 4826
    return-void
.end method

.method private synthetic lambda$systemReady$50(Landroid/provider/DeviceConfig$Properties;)V
    .registers 4
    .param p1, "properties"    # Landroid/provider/DeviceConfig$Properties;

    .line 4526
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getKeyset()Ljava/util/Set;

    move-result-object v0

    .line 4527
    .local v0, "keyset":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string/jumbo v1, "incfs_default_timeouts"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    const-string/jumbo v1, "known_digesters_list"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 4529
    :cond_16
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPerUidReadTimeoutsCache:[Landroid/os/incremental/PerUidReadTimeouts;

    .line 4531
    :cond_19
    return-void
.end method

.method private static synthetic lambda$updateComponentLabelIcon$49(ILandroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;Lcom/android/server/pm/pkg/mutate/PackageStateWrite;)V
    .registers 6
    .param p0, "userId"    # I
    .param p1, "componentName"    # Landroid/content/ComponentName;
    .param p2, "nonLocalizedLabel"    # Ljava/lang/String;
    .param p3, "icon"    # Ljava/lang/Integer;
    .param p4, "state"    # Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    .line 3967
    invoke-interface {p4, p0}, Lcom/android/server/pm/pkg/mutate/PackageStateWrite;->userState(I)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    move-result-object v0

    .line 3968
    invoke-interface {v0, p1, p2, p3}, Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;->setComponentLabelIcon(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    .line 3967
    return-void
.end method

.method private static synthetic lambda$updateLabelAndIconForUser$57(ILandroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;Lcom/android/server/pm/pkg/mutate/PackageStateWrite;)V
    .registers 6
    .param p0, "userId"    # I
    .param p1, "componentName"    # Landroid/content/ComponentName;
    .param p2, "nonLocalizedLabel"    # Ljava/lang/String;
    .param p3, "icon"    # Ljava/lang/Integer;
    .param p4, "state"    # Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    .line 5104
    invoke-interface {p4, p0}, Lcom/android/server/pm/pkg/mutate/PackageStateWrite;->userState(I)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    move-result-object v0

    .line 5105
    invoke-interface {v0, p1, p2, p3}, Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;->setComponentLabelIcon(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/server/pm/pkg/mutate/PackageUserStateWrite;

    .line 5104
    return-void
.end method

.method private static synthetic lambda$writePendingRestrictions$9(I)[Ljava/lang/Integer;
    .registers 2
    .param p0, "x$0"    # I

    .line 1702
    new-array v0, p0, [Ljava/lang/Integer;

    return-object v0
.end method

.method public static main(Landroid/content/Context;Lcom/android/server/pm/Installer;Lcom/android/server/pm/verify/domain/DomainVerificationService;Z)Lcom/android/server/pm/PackageManagerService;
    .registers 54
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "installer"    # Lcom/android/server/pm/Installer;
    .param p2, "domainVerificationService"    # Lcom/android/server/pm/verify/domain/DomainVerificationService;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "factoryTest"    # Z

    .line 1751
    move-object/from16 v15, p0

    move-object/from16 v14, p2

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceCompilerMapping;->checkProperties()V

    .line 1752
    new-instance v0, Lcom/android/server/utils/TimingsTraceAndSlog;

    const-string v2, "PackageManagerTiming"

    const-wide/32 v4, 0x40000

    invoke-direct {v0, v2, v4, v5}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>(Ljava/lang/String;J)V

    move-object v13, v0

    .line 1754
    .local v13, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    const-string v0, "create package manager"

    invoke-virtual {v13, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1755
    new-instance v0, Lcom/android/server/pm/PackageManagerTracedLock;

    const-string/jumbo v2, "mLock"

    invoke-direct {v0, v2}, Lcom/android/server/pm/PackageManagerTracedLock;-><init>(Ljava/lang/String;)V

    move-object v12, v0

    .local v12, "lock":Lcom/android/server/pm/PackageManagerTracedLock;
    move-object v2, v12

    .line 1756
    new-instance v0, Lcom/android/server/pm/PackageManagerTracedLock;

    const-string/jumbo v4, "mInstallLock"

    invoke-direct {v0, v4}, Lcom/android/server/pm/PackageManagerTracedLock;-><init>(Ljava/lang/String;)V

    move-object v11, v0

    .local v11, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    move-object v4, v11

    .line 1758
    new-instance v0, Lcom/android/server/ServiceThread;

    const/16 v5, 0xa

    const/4 v6, 0x1

    const-string v7, "PackageManagerBg"

    invoke-direct {v0, v7, v5, v6}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    move-object/from16 v40, v0

    .line 1760
    .local v40, "backgroundThread":Landroid/os/HandlerThread;
    invoke-virtual/range {v40 .. v40}, Landroid/os/HandlerThread;->start()V

    .line 1761
    new-instance v0, Landroid/os/Handler;

    invoke-virtual/range {v40 .. v40}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v5

    sget-object v6, Lcom/android/server/pm/PackageManagerService;->BACKGROUND_HANDLER_CALLBACK:Landroid/os/Handler$Callback;

    invoke-direct {v0, v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    move-object v10, v0

    .local v10, "backgroundHandler":Landroid/os/Handler;
    move-object v6, v10

    .line 1764
    new-instance v41, Lcom/android/server/pm/PackageManagerServiceInjector;

    move-object/from16 v0, v41

    new-instance v7, Lcom/android/server/pm/PackageAbiHelperImpl;

    move-object v5, v7

    invoke-direct {v7}, Lcom/android/server/pm/PackageAbiHelperImpl;-><init>()V

    sget-object v7, Lcom/android/server/pm/PackageManagerService;->SYSTEM_PARTITIONS:Ljava/util/List;

    new-instance v9, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda29;

    move-object v8, v9

    invoke-direct {v9}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda29;-><init>()V

    new-instance v9, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda40;

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    move-object/from16 v10, v16

    .end local v10    # "backgroundHandler":Landroid/os/Handler;
    .local v17, "backgroundHandler":Landroid/os/Handler;
    invoke-direct {v10, v15}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda40;-><init>(Landroid/content/Context;)V

    new-instance v10, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda51;

    move-object/from16 v42, v0

    move-object/from16 v16, v10

    move-object/from16 v0, v17

    .end local v17    # "backgroundHandler":Landroid/os/Handler;
    .local v0, "backgroundHandler":Landroid/os/Handler;
    move-object/from16 v43, v1

    move-object/from16 v1, p1

    move-object/from16 v49, v16

    move-object/from16 v16, v13

    move-object/from16 v13, v49

    .end local v13    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .local v16, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    invoke-direct {v13, v15, v1, v11, v12}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda51;-><init>(Landroid/content/Context;Lcom/android/server/pm/Installer;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageManagerTracedLock;)V

    new-instance v13, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda54;

    move-object/from16 v44, v11

    .end local v11    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .local v44, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    move-object v11, v13

    invoke-direct {v13, v14, v0, v12}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda54;-><init>(Lcom/android/server/pm/verify/domain/DomainVerificationService;Landroid/os/Handler;Lcom/android/server/pm/PackageManagerTracedLock;)V

    new-instance v13, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda55;

    move-object/from16 v45, v12

    .end local v12    # "lock":Lcom/android/server/pm/PackageManagerTracedLock;
    .local v45, "lock":Lcom/android/server/pm/PackageManagerTracedLock;
    move-object v12, v13

    invoke-direct {v13}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda55;-><init>()V

    new-instance v17, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda56;

    move-object/from16 v46, v16

    .end local v16    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .local v46, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    move-object/from16 v13, v17

    invoke-direct/range {v17 .. v17}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda56;-><init>()V

    new-instance v16, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda57;

    move-object/from16 v47, v0

    move-object v0, v14

    .end local v0    # "backgroundHandler":Landroid/os/Handler;
    .local v47, "backgroundHandler":Landroid/os/Handler;
    move-object/from16 v14, v16

    invoke-direct/range {v16 .. v16}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda57;-><init>()V

    new-instance v16, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda58;

    move-object v1, v15

    move-object/from16 v15, v16

    invoke-direct/range {v16 .. v16}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda58;-><init>()V

    new-instance v17, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda59;

    move-object/from16 v16, v17

    invoke-direct/range {v17 .. v17}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda59;-><init>()V

    new-instance v18, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda60;

    move-object/from16 v17, v18

    invoke-direct/range {v18 .. v18}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda60;-><init>()V

    new-instance v19, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda30;

    move-object/from16 v18, v19

    invoke-direct/range {v19 .. v19}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda30;-><init>()V

    new-instance v20, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda31;

    move-object/from16 v19, v20

    invoke-direct/range {v20 .. v20}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda31;-><init>()V

    new-instance v21, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda32;

    move-object/from16 v20, v21

    invoke-direct/range {v21 .. v21}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda32;-><init>()V

    move-object/from16 v48, v2

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda33;

    move-object/from16 v21, v2

    invoke-direct {v2, v1}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda33;-><init>(Landroid/content/Context;)V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda34;

    move-object/from16 v22, v2

    invoke-direct {v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda34;-><init>()V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda35;

    move-object/from16 v23, v2

    invoke-direct {v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda35;-><init>()V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda36;

    move-object/from16 v24, v2

    invoke-direct {v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda36;-><init>()V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda37;

    move-object/from16 v25, v2

    invoke-direct {v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda37;-><init>()V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda38;

    move-object/from16 v26, v2

    invoke-direct {v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda38;-><init>()V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda39;

    move-object/from16 v27, v2

    invoke-direct {v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda39;-><init>()V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda41;

    move-object/from16 v28, v2

    invoke-direct {v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda41;-><init>()V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda42;

    move-object/from16 v29, v2

    invoke-direct {v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda42;-><init>()V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda43;

    move-object/from16 v30, v2

    invoke-direct {v2, v0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda43;-><init>(Lcom/android/server/pm/verify/domain/DomainVerificationService;)V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda44;

    move-object/from16 v31, v2

    invoke-direct {v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda44;-><init>()V

    new-instance v2, Lcom/android/server/pm/PackageManagerService$DefaultSystemWrapper;

    move-object/from16 v32, v2

    const/4 v0, 0x0

    invoke-direct {v2, v0}, Lcom/android/server/pm/PackageManagerService$DefaultSystemWrapper;-><init>(Lcom/android/server/pm/PackageManagerService$DefaultSystemWrapper-IA;)V

    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda45;

    move-object/from16 v33, v0

    invoke-direct {v0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda45;-><init>()V

    .line 1819
    invoke-static/range {p0 .. p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda46;

    move-object/from16 v34, v0

    invoke-direct {v0, v1}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda46;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda47;

    move-object/from16 v35, v0

    invoke-direct {v0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda47;-><init>()V

    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda48;

    move-object/from16 v36, v0

    invoke-direct {v0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda48;-><init>()V

    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda49;

    move-object/from16 v37, v0

    invoke-direct {v0, v1}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda49;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda50;

    move-object/from16 v38, v0

    invoke-direct {v0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda50;-><init>()V

    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda52;

    move-object/from16 v39, v0

    invoke-direct {v0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda52;-><init>()V

    move-object/from16 v0, v42

    move-object/from16 v1, v43

    move-object/from16 v42, v47

    move-object/from16 v2, v48

    .end local v47    # "backgroundHandler":Landroid/os/Handler;
    .local v42, "backgroundHandler":Landroid/os/Handler;
    invoke-direct/range {v0 .. v39}, Lcom/android/server/pm/PackageManagerServiceInjector;-><init>(Landroid/content/Context;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/Installer;Lcom/android/server/pm/PackageManagerTracedLock;Lcom/android/server/pm/PackageAbiHelper;Landroid/os/Handler;Ljava/util/List;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$ProducerWithArgument;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$SystemWrapper;Lcom/android/server/pm/PackageManagerServiceInjector$ServiceProducer;Lcom/android/server/pm/PackageManagerServiceInjector$ServiceProducer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;Lcom/android/server/pm/PackageManagerServiceInjector$Producer;)V

    move-object/from16 v15, v41

    .line 1829
    .local v15, "injector":Lcom/android/server/pm/PackageManagerServiceInjector;
    nop

    .line 1833
    new-instance v0, Lcom/android/server/pm/PackageManagerService;

    sget-object v17, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    sget-boolean v18, Landroid/os/Build;->IS_ENG:Z

    sget-boolean v19, Landroid/os/Build;->IS_USERDEBUG:Z

    sget v20, Landroid/os/Build$VERSION;->SDK_INT:I

    sget-object v21, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    move-object v14, v0

    move/from16 v16, p3

    invoke-direct/range {v14 .. v21}, Lcom/android/server/pm/PackageManagerService;-><init>(Lcom/android/server/pm/PackageManagerServiceInjector;ZLjava/lang/String;ZZILjava/lang/String;)V

    .line 1836
    .local v0, "m":Lcom/android/server/pm/PackageManagerService;
    invoke-virtual/range {v46 .. v46}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 1838
    new-instance v1, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda53;

    invoke-direct {v1, v0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda53;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    .line 1869
    .local v1, "selinuxChangeListener":Lcom/android/server/compat/CompatChange$ChangeListener;
    invoke-virtual {v15}, Lcom/android/server/pm/PackageManagerServiceInjector;->getCompatibility()Lcom/android/server/compat/PlatformCompat;

    move-result-object v2

    const-wide/32 v3, 0x88e3d87

    invoke-virtual {v2, v3, v4, v1}, Lcom/android/server/compat/PlatformCompat;->registerListener(JLcom/android/server/compat/CompatChange$ChangeListener;)Z

    .line 1871
    invoke-virtual {v15}, Lcom/android/server/pm/PackageManagerServiceInjector;->getCompatibility()Lcom/android/server/compat/PlatformCompat;

    move-result-object v2

    const-wide/32 v3, 0xa0f6c63

    invoke-virtual {v2, v3, v4, v1}, Lcom/android/server/compat/PlatformCompat;->registerListener(JLcom/android/server/compat/CompatChange$ChangeListener;)Z

    .line 1874
    invoke-direct {v0}, Lcom/android/server/pm/PackageManagerService;->installAllowlistedSystemPackages()V

    .line 1875
    new-instance v2, Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v2, v0}, Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    .line 1876
    .local v2, "iPackageManager":Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;
    const-string/jumbo v3, "package"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1877
    new-instance v3, Lcom/android/server/pm/PackageManagerNative;

    invoke-direct {v3, v0}, Lcom/android/server/pm/PackageManagerNative;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    .line 1878
    .local v3, "pmn":Lcom/android/server/pm/PackageManagerNative;
    const-string/jumbo v4, "package_native"

    invoke-static {v4, v3}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1879
    return-object v0
.end method

.method private maybeUpdateSystemOverlays(Ljava/lang/String;Landroid/content/pm/overlay/OverlayPaths;)V
    .registers 6
    .param p1, "targetPackageName"    # Ljava/lang/String;
    .param p2, "newOverlayPaths"    # Landroid/content/pm/overlay/OverlayPaths;

    .line 7774
    iget-boolean v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolverReplaced:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_35

    .line 7775
    const-string v0, "android"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 7776
    if-nez p2, :cond_15

    .line 7777
    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackageOverlayPaths:[Ljava/lang/String;

    .line 7778
    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackageOverlayResourceDirs:[Ljava/lang/String;

    goto :goto_31

    .line 7780
    :cond_15
    invoke-virtual {p2}, Landroid/content/pm/overlay/OverlayPaths;->getOverlayPaths()Ljava/util/List;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackageOverlayPaths:[Ljava/lang/String;

    .line 7782
    invoke-virtual {p2}, Landroid/content/pm/overlay/OverlayPaths;->getResourceDirs()Ljava/util/List;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackageOverlayResourceDirs:[Ljava/lang/String;

    .line 7785
    :goto_31
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->applyUpdatedSystemOverlayPaths()V

    goto :goto_69

    .line 7788
    :cond_35
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 7789
    if-nez p2, :cond_48

    .line 7790
    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mReplacedResolverPackageOverlayPaths:[Ljava/lang/String;

    .line 7791
    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mReplacedResolverPackageOverlayResourceDirs:[Ljava/lang/String;

    goto :goto_66

    .line 7793
    :cond_48
    nop

    .line 7794
    invoke-virtual {p2}, Landroid/content/pm/overlay/OverlayPaths;->getOverlayPaths()Ljava/util/List;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mReplacedResolverPackageOverlayPaths:[Ljava/lang/String;

    .line 7795
    nop

    .line 7796
    invoke-virtual {p2}, Landroid/content/pm/overlay/OverlayPaths;->getResourceDirs()Ljava/util/List;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mReplacedResolverPackageOverlayResourceDirs:[Ljava/lang/String;

    .line 7798
    :goto_66
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->applyUpdatedSystemOverlayPaths()V

    .line 7801
    :cond_69
    :goto_69
    return-void
.end method

.method private notifyPackageUseInternal(Ljava/lang/String;I)V
    .registers 8
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "reason"    # I

    .line 3162
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 3163
    .local v0, "time":J
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 3164
    :try_start_a
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v3, p1}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v3

    .line 3165
    .local v3, "pkgSetting":Lcom/android/server/pm/PackageSetting;
    if-nez v3, :cond_19

    .line 3166
    monitor-exit v2
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_17

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 3169
    .end local v3    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    :catchall_17
    move-exception v3

    goto :goto_26

    .line 3168
    .restart local v3    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    :cond_19
    :try_start_19
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkgState()Lcom/android/server/pm/pkg/PackageStateUnserialized;

    move-result-object v4

    invoke-virtual {v4, p2, v0, v1}, Lcom/android/server/pm/pkg/PackageStateUnserialized;->setLastPackageUsageTimeInMills(IJ)Lcom/android/server/pm/pkg/PackageStateUnserialized;

    .line 3169
    nop

    .end local v3    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    monitor-exit v2
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_17

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 3170
    return-void

    .line 3169
    :goto_26
    :try_start_26
    monitor-exit v2
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_17

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3
.end method

.method public static onChange(Lcom/android/server/utils/Watchable;)V
    .registers 2
    .param p0, "what"    # Lcom/android/server/utils/Watchable;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1311
    sget-object v0, Lcom/android/server/pm/PackageManagerService;->sSnapshotPendingVersion:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 1312
    return-void
.end method

.method static onChanged()V
    .registers 1

    .line 1319
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/server/pm/PackageManagerService;->onChange(Lcom/android/server/utils/Watchable;)V

    .line 1320
    return-void
.end method

.method private parsePerUidReadTimeouts(Lcom/android/server/pm/Computer;)[Landroid/os/incremental/PerUidReadTimeouts;
    .registers 21
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 8088
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->getDefaultTimeouts()Ljava/lang/String;

    move-result-object v0

    .line 8089
    .local v0, "defaultTimeouts":Ljava/lang/String;
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->getKnownDigestersList()Ljava/lang/String;

    move-result-object v1

    .line 8090
    .local v1, "knownDigestersList":Ljava/lang/String;
    nop

    .line 8091
    invoke-static {v0, v1}, Lcom/android/server/pm/PerPackageReadTimeouts;->parseDigestersList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 8093
    .local v2, "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_16

    .line 8094
    sget-object v3, Lcom/android/server/pm/PackageManagerService;->EMPTY_PER_UID_READ_TIMEOUTS_ARRAY:[Landroid/os/incremental/PerUidReadTimeouts;

    return-object v3

    .line 8097
    :cond_16
    move-object/from16 v3, p0

    iget-object v4, v3, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v4}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerService()Lcom/android/server/pm/UserManagerService;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v4

    .line 8098
    .local v4, "allUsers":[I
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 8099
    .local v5, "result":Ljava/util/List;, "Ljava/util/List<Landroid/os/incremental/PerUidReadTimeouts;>;"
    const/4 v6, 0x0

    .local v6, "i":I
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    .local v7, "size":I
    :goto_30
    if-ge v6, v7, :cond_fa

    .line 8100
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/pm/PerPackageReadTimeouts;

    .line 8101
    .local v8, "perPackage":Lcom/android/server/pm/PerPackageReadTimeouts;
    iget-object v9, v8, Lcom/android/server/pm/PerPackageReadTimeouts;->packageName:Ljava/lang/String;

    .line 8102
    move-object/from16 v10, p1

    invoke-interface {v10, v9}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v9

    .line 8103
    .local v9, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v9, :cond_4a

    .line 8108
    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    goto/16 :goto_f0

    .line 8110
    :cond_4a
    invoke-interface {v9}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v11

    const/16 v12, 0x2710

    if-ge v11, v12, :cond_5a

    .line 8115
    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    goto/16 :goto_f0

    .line 8118
    :cond_5a
    invoke-interface {v9}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v11

    .line 8119
    .local v11, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-interface {v11}, Lcom/android/server/pm/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v12

    iget-object v14, v8, Lcom/android/server/pm/PerPackageReadTimeouts;->versionCodes:Lcom/android/server/pm/PerPackageReadTimeouts$VersionCodes;

    iget-wide v14, v14, Lcom/android/server/pm/PerPackageReadTimeouts$VersionCodes;->minVersionCode:J

    cmp-long v12, v12, v14

    if-ltz v12, :cond_ea

    .line 8120
    invoke-interface {v11}, Lcom/android/server/pm/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v12

    iget-object v14, v8, Lcom/android/server/pm/PerPackageReadTimeouts;->versionCodes:Lcom/android/server/pm/PerPackageReadTimeouts$VersionCodes;

    iget-wide v14, v14, Lcom/android/server/pm/PerPackageReadTimeouts$VersionCodes;->maxVersionCode:J

    cmp-long v12, v12, v14

    if-lez v12, :cond_7e

    .line 8125
    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    goto/16 :goto_f0

    .line 8127
    :cond_7e
    iget-object v12, v8, Lcom/android/server/pm/PerPackageReadTimeouts;->sha256certificate:[B

    if-eqz v12, :cond_95

    .line 8128
    invoke-interface {v11}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v12

    iget-object v13, v8, Lcom/android/server/pm/PerPackageReadTimeouts;->sha256certificate:[B

    invoke-virtual {v12, v13}, Landroid/content/pm/SigningDetails;->hasSha256Certificate([B)Z

    move-result v12

    if-nez v12, :cond_95

    .line 8134
    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    goto :goto_f0

    .line 8136
    :cond_95
    array-length v12, v4

    const/4 v13, 0x0

    :goto_97
    if-ge v13, v12, :cond_e3

    aget v14, v4, v13

    .line 8137
    .local v14, "userId":I
    invoke-interface {v9, v14}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v15

    invoke-interface {v15}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v15

    if-nez v15, :cond_ac

    .line 8138
    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    goto :goto_da

    .line 8140
    :cond_ac
    invoke-interface {v9}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v15

    invoke-static {v14, v15}, Landroid/os/UserHandle;->getUid(II)I

    move-result v15

    .line 8141
    .local v15, "uid":I
    new-instance v16, Landroid/os/incremental/PerUidReadTimeouts;

    invoke-direct/range {v16 .. v16}, Landroid/os/incremental/PerUidReadTimeouts;-><init>()V

    move-object/from16 v17, v16

    .line 8142
    .local v17, "perUid":Landroid/os/incremental/PerUidReadTimeouts;
    move-object/from16 v16, v0

    move-object/from16 v0, v17

    .end local v17    # "perUid":Landroid/os/incremental/PerUidReadTimeouts;
    .local v0, "perUid":Landroid/os/incremental/PerUidReadTimeouts;
    .local v16, "defaultTimeouts":Ljava/lang/String;
    iput v15, v0, Landroid/os/incremental/PerUidReadTimeouts;->uid:I

    .line 8143
    move-object/from16 v17, v1

    .end local v1    # "knownDigestersList":Ljava/lang/String;
    .local v17, "knownDigestersList":Ljava/lang/String;
    iget-object v1, v8, Lcom/android/server/pm/PerPackageReadTimeouts;->timeouts:Lcom/android/server/pm/PerPackageReadTimeouts$Timeouts;

    move-object/from16 v18, v2

    .end local v2    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    .local v18, "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    iget-wide v1, v1, Lcom/android/server/pm/PerPackageReadTimeouts$Timeouts;->minTimeUs:J

    iput-wide v1, v0, Landroid/os/incremental/PerUidReadTimeouts;->minTimeUs:J

    .line 8144
    iget-object v1, v8, Lcom/android/server/pm/PerPackageReadTimeouts;->timeouts:Lcom/android/server/pm/PerPackageReadTimeouts$Timeouts;

    iget-wide v1, v1, Lcom/android/server/pm/PerPackageReadTimeouts$Timeouts;->minPendingTimeUs:J

    iput-wide v1, v0, Landroid/os/incremental/PerUidReadTimeouts;->minPendingTimeUs:J

    .line 8145
    iget-object v1, v8, Lcom/android/server/pm/PerPackageReadTimeouts;->timeouts:Lcom/android/server/pm/PerPackageReadTimeouts$Timeouts;

    iget-wide v1, v1, Lcom/android/server/pm/PerPackageReadTimeouts$Timeouts;->maxPendingTimeUs:J

    iput-wide v1, v0, Landroid/os/incremental/PerUidReadTimeouts;->maxPendingTimeUs:J

    .line 8146
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8136
    .end local v0    # "perUid":Landroid/os/incremental/PerUidReadTimeouts;
    .end local v14    # "userId":I
    .end local v15    # "uid":I
    :goto_da
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v2, v18

    goto :goto_97

    .end local v16    # "defaultTimeouts":Ljava/lang/String;
    .end local v17    # "knownDigestersList":Ljava/lang/String;
    .end local v18    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    .local v0, "defaultTimeouts":Ljava/lang/String;
    .restart local v1    # "knownDigestersList":Ljava/lang/String;
    .restart local v2    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    :cond_e3
    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    .end local v0    # "defaultTimeouts":Ljava/lang/String;
    .end local v1    # "knownDigestersList":Ljava/lang/String;
    .end local v2    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    .restart local v16    # "defaultTimeouts":Ljava/lang/String;
    .restart local v17    # "knownDigestersList":Ljava/lang/String;
    .restart local v18    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    goto :goto_f0

    .line 8119
    .end local v16    # "defaultTimeouts":Ljava/lang/String;
    .end local v17    # "knownDigestersList":Ljava/lang/String;
    .end local v18    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    .restart local v0    # "defaultTimeouts":Ljava/lang/String;
    .restart local v1    # "knownDigestersList":Ljava/lang/String;
    .restart local v2    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    :cond_ea
    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    .line 8099
    .end local v0    # "defaultTimeouts":Ljava/lang/String;
    .end local v1    # "knownDigestersList":Ljava/lang/String;
    .end local v2    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    .end local v8    # "perPackage":Lcom/android/server/pm/PerPackageReadTimeouts;
    .end local v9    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v11    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v16    # "defaultTimeouts":Ljava/lang/String;
    .restart local v17    # "knownDigestersList":Ljava/lang/String;
    .restart local v18    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    :goto_f0
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v2, v18

    goto/16 :goto_30

    .end local v16    # "defaultTimeouts":Ljava/lang/String;
    .end local v17    # "knownDigestersList":Ljava/lang/String;
    .end local v18    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    .restart local v0    # "defaultTimeouts":Ljava/lang/String;
    .restart local v1    # "knownDigestersList":Ljava/lang/String;
    .restart local v2    # "perPackageReadTimeouts":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PerPackageReadTimeouts;>;"
    :cond_fa
    move-object/from16 v16, v0

    .line 8149
    .end local v0    # "defaultTimeouts":Ljava/lang/String;
    .end local v6    # "i":I
    .end local v7    # "size":I
    .restart local v16    # "defaultTimeouts":Ljava/lang/String;
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Landroid/os/incremental/PerUidReadTimeouts;

    invoke-interface {v5, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/os/incremental/PerUidReadTimeouts;

    return-object v0
.end method

.method private readPermissionStateForUser(I)Z
    .registers 5
    .param p1, "userId"    # I

    .line 4749
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 4750
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-interface {v1}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->writeLegacyPermissionStateTEMP()V

    .line 4751
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/Settings;->readPermissionStateForUserSyncLPr(I)V

    .line 4752
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-interface {v1}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->readLegacyPermissionStateTEMP()V

    .line 4753
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    .line 4754
    invoke-interface {v1, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->getDefaultPermissionGrantFingerprint(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 4753
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    const/4 v1, 0x1

    goto :goto_26

    :cond_25
    const/4 v1, 0x0

    .line 4756
    .local v1, "isPermissionUpgradeNeeded":Z
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_6 .. :try_end_27} :catchall_2b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v1

    .line 4757
    .end local v1    # "isPermissionUpgradeNeeded":Z
    :catchall_2b
    move-exception v1

    :try_start_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private rebuildSnapshot(Lcom/android/server/pm/Computer;I)Lcom/android/server/pm/Computer;
    .registers 16
    .param p1, "oldSnapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "newVersion"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1282
    invoke-static {}, Landroid/os/SystemClock;->currentTimeMicro()J

    move-result-wide v7

    .line 1283
    .local v7, "now":J
    if-nez p1, :cond_9

    const/4 v0, -0x1

    :goto_7
    move v5, v0

    goto :goto_e

    :cond_9
    invoke-interface {p1}, Lcom/android/server/pm/Computer;->getUsed()I

    move-result v0

    goto :goto_7

    .line 1284
    .local v5, "hits":I
    :goto_e
    new-instance v0, Lcom/android/server/pm/PackageManagerService$Snapshot;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/android/server/pm/PackageManagerService$Snapshot;-><init>(Lcom/android/server/pm/PackageManagerService;I)V

    move-object v9, v0

    .line 1285
    .local v9, "args":Lcom/android/server/pm/PackageManagerService$Snapshot;
    new-instance v0, Lcom/android/server/pm/ComputerEngine;

    invoke-direct {v0, v9, p2}, Lcom/android/server/pm/ComputerEngine;-><init>(Lcom/android/server/pm/PackageManagerService$Snapshot;I)V

    move-object v10, v0

    .line 1286
    .local v10, "newSnapshot":Lcom/android/server/pm/ComputerEngine;
    invoke-static {}, Landroid/os/SystemClock;->currentTimeMicro()J

    move-result-wide v11

    .line 1288
    .local v11, "done":J
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSnapshotStatistics:Lcom/android/server/pm/SnapshotStatistics;

    if-eqz v0, :cond_32

    .line 1289
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSnapshotStatistics:Lcom/android/server/pm/SnapshotStatistics;

    invoke-virtual {v10}, Lcom/android/server/pm/ComputerEngine;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v6

    move-wide v1, v7

    move-wide v3, v11

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/pm/SnapshotStatistics;->rebuild(JJII)V

    .line 1291
    :cond_32
    return-object v10
.end method

.method private registerObservers(Z)V
    .registers 4
    .param p1, "verify"    # Z

    .line 1895
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    if-eqz v0, :cond_b

    .line 1896
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    invoke-virtual {v0, v1}, Lcom/android/server/utils/WatchedArrayMap;->registerObserver(Lcom/android/server/utils/Watcher;)V

    .line 1898
    :cond_b
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    if-eqz v0, :cond_16

    .line 1899
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/SharedLibrariesImpl;->registerObserver(Lcom/android/server/utils/Watcher;)V

    .line 1901
    :cond_16
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    if-eqz v0, :cond_21

    .line 1902
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    invoke-virtual {v0, v1}, Lcom/android/server/utils/WatchedArrayMap;->registerObserver(Lcom/android/server/utils/Watcher;)V

    .line 1904
    :cond_21
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mWebInstantAppsDisabled:Lcom/android/server/utils/WatchedSparseBooleanArray;

    if-eqz v0, :cond_2c

    .line 1905
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mWebInstantAppsDisabled:Lcom/android/server/utils/WatchedSparseBooleanArray;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    invoke-virtual {v0, v1}, Lcom/android/server/utils/WatchableImpl;->registerObserver(Lcom/android/server/utils/Watcher;)V

    .line 1907
    :cond_2c
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    if-eqz v0, :cond_37

    .line 1908
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/AppsFilterImpl;->registerObserver(Lcom/android/server/utils/Watcher;)V

    .line 1910
    :cond_37
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    if-eqz v0, :cond_42

    .line 1911
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/InstantAppRegistry;->registerObserver(Lcom/android/server/utils/Watcher;)V

    .line 1913
    :cond_42
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    if-eqz v0, :cond_4d

    .line 1914
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/Settings;->registerObserver(Lcom/android/server/utils/Watcher;)V

    .line 1916
    :cond_4d
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwners:Lcom/android/server/utils/WatchedSparseIntArray;

    if-eqz v0, :cond_58

    .line 1917
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mIsolatedOwners:Lcom/android/server/utils/WatchedSparseIntArray;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    invoke-virtual {v0, v1}, Lcom/android/server/utils/WatchableImpl;->registerObserver(Lcom/android/server/utils/Watcher;)V

    .line 1919
    :cond_58
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mComponentResolver:Lcom/android/server/pm/resolution/ComponentResolver;

    if-eqz v0, :cond_63

    .line 1920
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mComponentResolver:Lcom/android/server/pm/resolution/ComponentResolver;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    invoke-virtual {v0, v1}, Lcom/android/server/utils/WatchableImpl;->registerObserver(Lcom/android/server/utils/Watcher;)V

    .line 1922
    :cond_63
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mFrozenPackages:Lcom/android/server/utils/WatchedArrayMap;

    if-eqz v0, :cond_6e

    .line 1923
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mFrozenPackages:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    invoke-virtual {v0, v1}, Lcom/android/server/utils/WatchedArrayMap;->registerObserver(Lcom/android/server/utils/Watcher;)V

    .line 1925
    :cond_6e
    if-eqz p1, :cond_80

    .line 1928
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mWatcher:Lcom/android/server/utils/Watcher;

    iget-boolean v1, p0, Lcom/android/server/pm/PackageManagerService;->mIsEngBuild:Z

    if-nez v1, :cond_7c

    iget-boolean v1, p0, Lcom/android/server/pm/PackageManagerService;->mIsUserDebugBuild:Z

    if-nez v1, :cond_7c

    const/4 v1, 0x1

    goto :goto_7d

    :cond_7c
    const/4 v1, 0x0

    :goto_7d
    invoke-static {p0, v0, v1}, Lcom/android/server/utils/Watchable;->verifyWatchedAttributes(Ljava/lang/Object;Lcom/android/server/utils/Watcher;Z)V

    .line 1930
    :cond_80
    return-void
.end method

.method static renameStaticSharedLibraryPackage(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;)V
    .registers 4
    .param p0, "parsedPackage"    # Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 3144
    nop

    .line 3145
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getStaticSharedLibraryVersion()J

    move-result-wide v1

    .line 3144
    invoke-static {v0, v1, v2}, Lcom/android/server/pm/PackageManagerService;->toStaticSharedLibraryPackageName(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setPackageName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 3146
    return-void
.end method

.method public static reportSettingsProblem(ILjava/lang/String;)V
    .registers 2
    .param p0, "priority"    # I
    .param p1, "msg"    # Ljava/lang/String;

    .line 3138
    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    .line 3139
    return-void
.end method

.method private resetComponentEnabledSettingsIfNeededLPw(Ljava/lang/String;I)V
    .registers 11
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 3639
    if-eqz p1, :cond_b

    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v0, p1}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/pkg/AndroidPackage;

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 3640
    .local v0, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_c
    if-eqz v0, :cond_14

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->isResetEnabledSettingsOnAppDataCleared()Z

    move-result v1

    if-nez v1, :cond_16

    :cond_14
    goto/16 :goto_bb

    .line 3643
    :cond_16
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v1

    .line 3644
    .local v1, "pkgSetting":Lcom/android/server/pm/PackageSetting;
    if-nez v1, :cond_1f

    .line 3645
    return-void

    .line 3647
    :cond_1f
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3648
    .local v2, "updatedComponents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v3, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda64;

    invoke-direct {v3, v1, p2, v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda64;-><init>(Lcom/android/server/pm/PackageSetting;ILjava/util/ArrayList;)V

    .line 3653
    .local v3, "resetSettings":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<-Lcom/android/internal/pm/pkg/component/ParsedMainComponent;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2a
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getActivities()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_42

    .line 3654
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getActivities()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 3653
    add-int/lit8 v4, v4, 0x1

    goto :goto_2a

    :cond_42
    nop

    .line 3656
    .end local v4    # "i":I
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_44
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getReceivers()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_5c

    .line 3657
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getReceivers()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 3656
    add-int/lit8 v4, v4, 0x1

    goto :goto_44

    :cond_5c
    nop

    .line 3659
    .end local v4    # "i":I
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_5e
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getServices()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_76

    .line 3660
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getServices()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 3659
    add-int/lit8 v4, v4, 0x1

    goto :goto_5e

    :cond_76
    nop

    .line 3662
    .end local v4    # "i":I
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_78
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getProviders()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_90

    .line 3663
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getProviders()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 3662
    add-int/lit8 v4, v4, 0x1

    goto :goto_78

    :cond_90
    nop

    .line 3665
    .end local v4    # "i":I
    invoke-static {v2}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v4

    if-eqz v4, :cond_98

    .line 3667
    return-void

    .line 3670
    :cond_98
    filled-new-array {p2}, [I

    move-result-object v4

    invoke-virtual {p0, v1, v4}, Lcom/android/server/pm/PackageManagerService;->updateSequenceNumberLP(Lcom/android/server/pm/PackageSetting;[I)V

    .line 3671
    invoke-virtual {p0, p1}, Lcom/android/server/pm/PackageManagerService;->updateInstantAppInstallerLocked(Ljava/lang/String;)V

    .line 3672
    invoke-virtual {p0, p2}, Lcom/android/server/pm/PackageManagerService;->scheduleWritePackageRestrictions(I)V

    .line 3674
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    invoke-virtual {v4, p2, p1, v2}, Lcom/android/server/pm/PendingPackageBroadcasts;->addComponents(ILjava/lang/String;Ljava/util/List;)V

    .line 3675
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v4

    if-nez v4, :cond_ba

    .line 3676
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const-wide/16 v6, 0x3e8

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 3678
    :cond_ba
    return-void

    .line 3641
    .end local v1    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v2    # "updatedComponents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v3    # "resetSettings":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<-Lcom/android/internal/pm/pkg/component/ParsedMainComponent;>;"
    :goto_bb
    return-void
.end method

.method public static resetPriorityAfterPackageManagerTracedLockedSection()V
    .registers 0

    .line 1084
    return-void
.end method

.method private setEnabledOverlayPackages(ILandroid/util/ArrayMap;Ljava/util/Set;Ljava/util/Set;)V
    .registers 30
    .param p1, "userId"    # I
    .param p2    # Landroid/util/ArrayMap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/util/Set;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/util/Set;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/content/pm/overlay/OverlayPaths;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 7636
    .local p2, "pendingChanges":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/content/pm/overlay/OverlayPaths;>;"
    .local p3, "outUpdatedPackageNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local p4, "outInvalidPackageNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v11, v0

    .line 7637
    .local v11, "targetPkgToLibNameToModifiedDependents":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;>;"
    invoke-virtual/range {p2 .. p2}, Landroid/util/ArrayMap;->size()I

    move-result v12

    .line 7639
    .local v12, "numberOfPendingChanges":I
    iget-object v13, v1, Lcom/android/server/pm/PackageManagerService;->mOverlayPathsLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v13

    .line 7640
    :try_start_18
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_20f

    .line 7641
    .local v0, "computer":Lcom/android/server/pm/Computer;
    const/4 v2, 0x0

    move v14, v2

    .local v14, "i":I
    :goto_1e
    const/4 v15, 0x0

    if-ge v14, v12, :cond_1c4

    .line 7642
    :try_start_21
    invoke-virtual {v9, v14}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object v7, v2

    .line 7643
    .local v7, "targetPackageName":Ljava/lang/String;
    invoke-virtual {v9, v14}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/overlay/OverlayPaths;

    move-object v6, v2

    .line 7644
    .local v6, "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    invoke-interface {v0, v7}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v2

    move-object v4, v2

    .line 7647
    .local v4, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v4, :cond_37

    :goto_36
    goto :goto_3c

    :cond_37
    invoke-interface {v4}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v15
    :try_end_3b
    .catchall {:try_start_21 .. :try_end_3b} :catchall_1bc

    goto :goto_36

    .line 7648
    .local v15, "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_3c
    if-eqz v7, :cond_184

    if-nez v15, :cond_4b

    move-object/from16 v21, v0

    move-object v2, v6

    move/from16 v20, v12

    move-object/from16 v23, v15

    move-object v15, v4

    move-object v12, v7

    goto/16 :goto_18d

    .line 7654
    :cond_4b
    :try_start_4b
    invoke-interface {v4, v8}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageUserState;->getOverlayPaths()Landroid/content/pm/overlay/OverlayPaths;

    move-result-object v2

    invoke-static {v2, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_61

    .line 7656
    move-object/from16 v9, p4

    move-object/from16 v21, v0

    move/from16 v20, v12

    goto/16 :goto_1a9

    .line 7659
    :cond_61
    invoke-interface {v15}, Lcom/android/server/pm/pkg/AndroidPackage;->getLibraryNames()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_164

    .line 7661
    invoke-interface {v15}, Lcom/android/server/pm/pkg/AndroidPackage;->getLibraryNames()Ljava/util/List;

    move-result-object v2

    move-object v5, v2

    .line 7662
    .local v5, "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v2, 0x0

    move v3, v2

    .local v3, "j":I
    :goto_6e
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_156

    .line 7663
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 7664
    .local v2, "libName":Ljava/lang/String;
    const/16 v16, 0x0

    .line 7666
    .local v16, "modifiedDependents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    move/from16 v18, v3

    move-object/from16 v17, v4

    .end local v3    # "j":I
    .end local v4    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v17, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v18, "j":I
    const-wide/16 v3, -0x1

    invoke-interface {v0, v2, v3, v4}, Lcom/android/server/pm/Computer;->getSharedLibraryInfo(Ljava/lang/String;J)Landroid/content/pm/SharedLibraryInfo;

    move-result-object v3
    :try_end_86
    .catchall {:try_start_4b .. :try_end_86} :catchall_14b

    move-object/from16 v19, v3

    .line 7668
    .local v19, "info":Landroid/content/pm/SharedLibraryInfo;
    if-nez v19, :cond_98

    .line 7669
    move-object/from16 v21, v0

    move-object v2, v6

    move/from16 v20, v12

    move-object/from16 v23, v15

    move-object/from16 v15, v17

    move-object/from16 v17, v5

    move-object v12, v7

    goto/16 :goto_13a

    .line 7671
    :cond_98
    const-wide/16 v20, 0x0

    const/16 v22, 0x3e8

    move-object v4, v2

    .end local v2    # "libName":Ljava/lang/String;
    .local v4, "libName":Ljava/lang/String;
    move-object v2, v0

    move-object/from16 v3, v19

    move-object v9, v4

    move-object/from16 v23, v15

    move-object/from16 v15, v17

    move-object/from16 v17, v5

    .end local v4    # "libName":Ljava/lang/String;
    .end local v5    # "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v9, "libName":Ljava/lang/String;
    .local v15, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v17, "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v23, "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    move-wide/from16 v4, v20

    move-object/from16 v24, v6

    .end local v6    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .local v24, "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    move/from16 v6, v22

    move/from16 v20, v12

    move-object v12, v7

    .end local v7    # "targetPackageName":Ljava/lang/String;
    .local v12, "targetPackageName":Ljava/lang/String;
    .local v20, "numberOfPendingChanges":I
    move/from16 v7, p1

    :try_start_b2
    invoke-interface/range {v2 .. v7}, Lcom/android/server/pm/Computer;->getPackagesUsingSharedLibrary(Landroid/content/pm/SharedLibraryInfo;JII)Landroid/util/Pair;

    move-result-object v2

    .line 7673
    .local v2, "usingSharedLibraryPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    .line 7674
    .local v3, "dependents":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/VersionedPackage;>;"
    if-nez v3, :cond_c2

    .line 7675
    move-object/from16 v21, v0

    move-object/from16 v2, v24

    goto/16 :goto_13a

    .line 7677
    :cond_c2
    const/4 v4, 0x0

    move-object/from16 v5, v16

    .end local v16    # "modifiedDependents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v4, "k":I
    .local v5, "modifiedDependents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_c5
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_11d

    .line 7678
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/VersionedPackage;

    .line 7679
    .local v6, "dependent":Landroid/content/pm/VersionedPackage;
    nop

    .line 7680
    invoke-virtual {v6}, Landroid/content/pm/VersionedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v7

    .line 7681
    .local v7, "dependentState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v7, :cond_e3

    .line 7682
    move-object/from16 v21, v0

    move-object/from16 v16, v2

    move-object/from16 v2, v24

    goto :goto_114

    .line 7684
    :cond_e3
    invoke-interface {v7, v8}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v16

    .line 7685
    move-object/from16 v21, v0

    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .local v21, "computer":Lcom/android/server/pm/Computer;
    invoke-interface/range {v16 .. v16}, Lcom/android/server/pm/pkg/PackageUserState;->getSharedLibraryOverlayPaths()Ljava/util/Map;

    move-result-object v0

    .line 7686
    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/overlay/OverlayPaths;

    .line 7684
    move-object/from16 v16, v2

    move-object/from16 v2, v24

    .end local v24    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .local v2, "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .local v16, "usingSharedLibraryPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    invoke-direct {v1, v0, v2}, Lcom/android/server/pm/PackageManagerService;->canSetOverlayPaths(Landroid/content/pm/overlay/OverlayPaths;Landroid/content/pm/overlay/OverlayPaths;)Z

    move-result v0

    if-eqz v0, :cond_114

    .line 7687
    invoke-virtual {v6}, Landroid/content/pm/VersionedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 7688
    .local v0, "dependentPackageName":Ljava/lang/String;
    invoke-static {v5, v0}, Lcom/android/internal/util/ArrayUtils;->add(Landroid/util/ArraySet;Ljava/lang/Object;)Landroid/util/ArraySet;

    move-result-object v22

    move-object/from16 v5, v22

    .line 7690
    invoke-interface {v10, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_114

    .line 7747
    .end local v0    # "dependentPackageName":Ljava/lang/String;
    .end local v2    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .end local v3    # "dependents":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/VersionedPackage;>;"
    .end local v4    # "k":I
    .end local v5    # "modifiedDependents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v6    # "dependent":Landroid/content/pm/VersionedPackage;
    .end local v7    # "dependentState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v9    # "libName":Ljava/lang/String;
    .end local v12    # "targetPackageName":Ljava/lang/String;
    .end local v14    # "i":I
    .end local v15    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v16    # "usingSharedLibraryPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .end local v17    # "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v18    # "j":I
    .end local v19    # "info":Landroid/content/pm/SharedLibraryInfo;
    .end local v21    # "computer":Lcom/android/server/pm/Computer;
    .end local v23    # "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :catchall_10b
    move-exception v0

    move-object/from16 v3, p2

    move-object/from16 v9, p4

    :goto_110
    move/from16 v2, v20

    goto/16 :goto_214

    .line 7677
    .restart local v2    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .restart local v3    # "dependents":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/VersionedPackage;>;"
    .restart local v4    # "k":I
    .restart local v5    # "modifiedDependents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v9    # "libName":Ljava/lang/String;
    .restart local v12    # "targetPackageName":Ljava/lang/String;
    .restart local v14    # "i":I
    .restart local v15    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v16    # "usingSharedLibraryPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .restart local v17    # "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v18    # "j":I
    .restart local v19    # "info":Landroid/content/pm/SharedLibraryInfo;
    .restart local v21    # "computer":Lcom/android/server/pm/Computer;
    .restart local v23    # "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_114
    :goto_114
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v24, v2

    move-object/from16 v2, v16

    move-object/from16 v0, v21

    goto :goto_c5

    .end local v16    # "usingSharedLibraryPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .end local v21    # "computer":Lcom/android/server/pm/Computer;
    .local v0, "computer":Lcom/android/server/pm/Computer;
    .local v2, "usingSharedLibraryPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .restart local v24    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    :cond_11d
    move-object/from16 v21, v0

    move-object/from16 v16, v2

    move-object/from16 v2, v24

    .line 7694
    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .end local v4    # "k":I
    .end local v24    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .local v2, "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .restart local v16    # "usingSharedLibraryPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .restart local v21    # "computer":Lcom/android/server/pm/Computer;
    if-eqz v5, :cond_13a

    .line 7695
    nop

    .line 7696
    invoke-virtual {v11, v12}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    .line 7698
    .local v0, "libNameToModifiedDependents":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    if-nez v0, :cond_137

    .line 7699
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    move-object v0, v4

    .line 7700
    invoke-virtual {v11, v12, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7703
    :cond_137
    invoke-virtual {v0, v9, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7662
    .end local v0    # "libNameToModifiedDependents":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v3    # "dependents":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/VersionedPackage;>;"
    .end local v5    # "modifiedDependents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v9    # "libName":Ljava/lang/String;
    .end local v16    # "usingSharedLibraryPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .end local v19    # "info":Landroid/content/pm/SharedLibraryInfo;
    :cond_13a
    :goto_13a
    add-int/lit8 v3, v18, 0x1

    move-object/from16 v9, p2

    move-object v6, v2

    move-object v7, v12

    move-object v4, v15

    move-object/from16 v5, v17

    move/from16 v12, v20

    move-object/from16 v0, v21

    move-object/from16 v15, v23

    .end local v18    # "j":I
    .local v3, "j":I
    goto/16 :goto_6e

    .line 7747
    .end local v2    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .end local v3    # "j":I
    .end local v14    # "i":I
    .end local v15    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v17    # "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v20    # "numberOfPendingChanges":I
    .end local v21    # "computer":Lcom/android/server/pm/Computer;
    .end local v23    # "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .local v12, "numberOfPendingChanges":I
    :catchall_14b
    move-exception v0

    move/from16 v20, v12

    move-object/from16 v3, p2

    move-object/from16 v9, p4

    :goto_152
    move/from16 v2, v20

    .end local v12    # "numberOfPendingChanges":I
    .restart local v20    # "numberOfPendingChanges":I
    goto/16 :goto_214

    .line 7662
    .end local v20    # "numberOfPendingChanges":I
    .local v0, "computer":Lcom/android/server/pm/Computer;
    .restart local v3    # "j":I
    .local v4, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v5, "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v6, "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .local v7, "targetPackageName":Ljava/lang/String;
    .restart local v12    # "numberOfPendingChanges":I
    .restart local v14    # "i":I
    .local v15, "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_156
    move-object/from16 v21, v0

    move/from16 v18, v3

    move-object/from16 v17, v5

    move-object v2, v6

    move/from16 v20, v12

    move-object/from16 v23, v15

    move-object v15, v4

    move-object v12, v7

    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .end local v3    # "j":I
    .end local v4    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v5    # "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v6    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .end local v7    # "targetPackageName":Ljava/lang/String;
    .restart local v2    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .local v12, "targetPackageName":Ljava/lang/String;
    .local v15, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v17    # "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v18    # "j":I
    .restart local v20    # "numberOfPendingChanges":I
    .restart local v21    # "computer":Lcom/android/server/pm/Computer;
    .restart local v23    # "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    goto :goto_16d

    .line 7659
    .end local v2    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .end local v17    # "libraryNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v18    # "j":I
    .end local v20    # "numberOfPendingChanges":I
    .end local v21    # "computer":Lcom/android/server/pm/Computer;
    .end local v23    # "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v0    # "computer":Lcom/android/server/pm/Computer;
    .restart local v4    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v6    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .restart local v7    # "targetPackageName":Ljava/lang/String;
    .local v12, "numberOfPendingChanges":I
    .local v15, "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_164
    move-object/from16 v21, v0

    move-object v2, v6

    move/from16 v20, v12

    move-object/from16 v23, v15

    move-object v15, v4

    move-object v12, v7

    .line 7708
    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .end local v4    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v6    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .end local v7    # "targetPackageName":Ljava/lang/String;
    .restart local v2    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .local v12, "targetPackageName":Ljava/lang/String;
    .local v15, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v20    # "numberOfPendingChanges":I
    .restart local v21    # "computer":Lcom/android/server/pm/Computer;
    .restart local v23    # "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_16d
    invoke-interface {v15, v8}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageUserState;->getOverlayPaths()Landroid/content/pm/overlay/OverlayPaths;

    move-result-object v0

    invoke-direct {v1, v0, v2}, Lcom/android/server/pm/PackageManagerService;->canSetOverlayPaths(Landroid/content/pm/overlay/OverlayPaths;Landroid/content/pm/overlay/OverlayPaths;)Z

    move-result v0

    if-eqz v0, :cond_181

    .line 7710
    invoke-interface {v10, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_17e
    .catchall {:try_start_b2 .. :try_end_17e} :catchall_10b

    move-object/from16 v9, p4

    goto :goto_1a9

    .line 7708
    :cond_181
    move-object/from16 v9, p4

    goto :goto_1a9

    .line 7648
    .end local v2    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .end local v20    # "numberOfPendingChanges":I
    .end local v21    # "computer":Lcom/android/server/pm/Computer;
    .end local v23    # "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v0    # "computer":Lcom/android/server/pm/Computer;
    .restart local v4    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v6    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .restart local v7    # "targetPackageName":Ljava/lang/String;
    .local v12, "numberOfPendingChanges":I
    .local v15, "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_184
    move-object/from16 v21, v0

    move-object v2, v6

    move/from16 v20, v12

    move-object/from16 v23, v15

    move-object v15, v4

    move-object v12, v7

    .line 7649
    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .end local v4    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v6    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .end local v7    # "targetPackageName":Ljava/lang/String;
    .restart local v2    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .local v12, "targetPackageName":Ljava/lang/String;
    .local v15, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v20    # "numberOfPendingChanges":I
    .restart local v21    # "computer":Lcom/android/server/pm/Computer;
    .restart local v23    # "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_18d
    :try_start_18d
    const-string v0, "PackageManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "failed to find package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a3
    .catchall {:try_start_18d .. :try_end_1a3} :catchall_1b8

    .line 7650
    move-object/from16 v9, p4

    :try_start_1a5
    invoke-interface {v9, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1a8
    .catchall {:try_start_1a5 .. :try_end_1a8} :catchall_1b3

    .line 7651
    nop

    .line 7641
    .end local v2    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    .end local v12    # "targetPackageName":Ljava/lang/String;
    .end local v15    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v23    # "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_1a9
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v9, p2

    move/from16 v12, v20

    move-object/from16 v0, v21

    goto/16 :goto_1e

    .line 7747
    .end local v14    # "i":I
    .end local v21    # "computer":Lcom/android/server/pm/Computer;
    :catchall_1b3
    move-exception v0

    :goto_1b4
    move-object/from16 v3, p2

    goto/16 :goto_110

    :catchall_1b8
    move-exception v0

    move-object/from16 v9, p4

    goto :goto_1b4

    .end local v20    # "numberOfPendingChanges":I
    .local v12, "numberOfPendingChanges":I
    :catchall_1bc
    move-exception v0

    move-object/from16 v9, p4

    move/from16 v20, v12

    move-object/from16 v3, p2

    goto :goto_152

    .line 7641
    .restart local v0    # "computer":Lcom/android/server/pm/Computer;
    .restart local v14    # "i":I
    :cond_1c4
    move-object/from16 v9, p4

    move-object/from16 v21, v0

    move/from16 v20, v12

    .line 7714
    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .end local v12    # "numberOfPendingChanges":I
    .end local v14    # "i":I
    .restart local v20    # "numberOfPendingChanges":I
    .restart local v21    # "computer":Lcom/android/server/pm/Computer;
    :try_start_1ca
    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda0;

    move-object v2, v0

    move/from16 v3, v20

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p1

    move-object v7, v11

    invoke-direct/range {v2 .. v7}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda0;-><init>(ILandroid/util/ArrayMap;Ljava/util/Set;ILandroid/util/ArrayMap;)V

    invoke-virtual {v1, v15, v0}, Lcom/android/server/pm/PackageManagerService;->commitPackageStateMutation(Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;Ljava/util/function/Consumer;)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    .line 7747
    nop

    .end local v21    # "computer":Lcom/android/server/pm/Computer;
    monitor-exit v13
    :try_end_1de
    .catchall {:try_start_1ca .. :try_end_1de} :catchall_209

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 7749
    if-nez v8, :cond_201

    .line 7752
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1e4
    move/from16 v2, v20

    .end local v20    # "numberOfPendingChanges":I
    .local v2, "numberOfPendingChanges":I
    if-ge v0, v2, :cond_1fe

    .line 7753
    move-object/from16 v3, p2

    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 7754
    .local v4, "targetPackageName":Ljava/lang/String;
    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/overlay/OverlayPaths;

    .line 7755
    .local v5, "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    invoke-direct {v1, v4, v5}, Lcom/android/server/pm/PackageManagerService;->maybeUpdateSystemOverlays(Ljava/lang/String;Landroid/content/pm/overlay/OverlayPaths;)V

    .line 7752
    .end local v4    # "targetPackageName":Ljava/lang/String;
    .end local v5    # "newOverlayPaths":Landroid/content/pm/overlay/OverlayPaths;
    add-int/lit8 v0, v0, 0x1

    move/from16 v20, v2

    goto :goto_1e4

    :cond_1fe
    move-object/from16 v3, p2

    goto :goto_205

    .line 7749
    .end local v0    # "i":I
    .end local v2    # "numberOfPendingChanges":I
    .restart local v20    # "numberOfPendingChanges":I
    :cond_201
    move-object/from16 v3, p2

    move/from16 v2, v20

    .line 7759
    .end local v20    # "numberOfPendingChanges":I
    .restart local v2    # "numberOfPendingChanges":I
    :goto_205
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->invalidatePackageInfoCache()V

    .line 7760
    return-void

    .line 7747
    .end local v2    # "numberOfPendingChanges":I
    .restart local v20    # "numberOfPendingChanges":I
    :catchall_209
    move-exception v0

    move-object/from16 v3, p2

    move/from16 v2, v20

    .end local v20    # "numberOfPendingChanges":I
    .restart local v2    # "numberOfPendingChanges":I
    goto :goto_214

    .end local v2    # "numberOfPendingChanges":I
    .restart local v12    # "numberOfPendingChanges":I
    :catchall_20f
    move-exception v0

    move-object v3, v9

    move v2, v12

    move-object/from16 v9, p4

    .end local v12    # "numberOfPendingChanges":I
    .restart local v2    # "numberOfPendingChanges":I
    :goto_214
    :try_start_214
    monitor-exit v13
    :try_end_215
    .catchall {:try_start_214 .. :try_end_215} :catchall_219

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    :catchall_219
    move-exception v0

    goto :goto_214
.end method

.method private setEnabledSettingInternalLocked(Lcom/android/server/pm/Computer;Lcom/android/server/pm/PackageSetting;Landroid/content/pm/PackageManager$ComponentEnabledSetting;ILjava/lang/String;)Z
    .registers 13
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkgSetting"    # Lcom/android/server/pm/PackageSetting;
    .param p3, "setting"    # Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .param p4, "userId"    # I
    .param p5, "callingPackage"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 4276
    invoke-virtual {p3}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getEnabledState()I

    move-result v0

    .line 4277
    .local v0, "newState":I
    invoke-virtual {p3}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 4278
    .local v1, "packageName":Ljava/lang/String;
    const/4 v2, 0x0

    .line 4279
    .local v2, "success":Z
    invoke-virtual {p3}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->isComponent()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_29

    .line 4281
    invoke-virtual {p2, v0, p4, p5}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    .line 4282
    const/4 v3, 0x3

    if-eq v0, v3, :cond_19

    const/4 v3, 0x2

    if-ne v0, v3, :cond_27

    .line 4284
    :cond_19
    const-string v3, "android.permission.SUSPEND_APPS"

    invoke-virtual {p0, v3, v1, p4}, Lcom/android/server/pm/PackageManagerService;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    if-nez v3, :cond_27

    .line 4289
    invoke-virtual {p0, p1, v1, p4, v4}, Lcom/android/server/pm/PackageManagerService;->unsuspendForSuspendingPackage(Lcom/android/server/pm/Computer;Ljava/lang/String;IZ)V

    .line 4290
    invoke-virtual {p0, p1, p4}, Lcom/android/server/pm/PackageManagerService;->removeAllDistractingPackageRestrictions(Lcom/android/server/pm/Computer;I)V

    .line 4292
    :cond_27
    const/4 v2, 0x1

    goto :goto_66

    .line 4295
    :cond_29
    invoke-virtual {p3}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getClassName()Ljava/lang/String;

    move-result-object v3

    .line 4296
    .local v3, "className":Ljava/lang/String;
    packed-switch v0, :pswitch_data_82

    .line 4307
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed setComponentEnabledSetting: component "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " requested an invalid new component state: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "PackageManager"

    invoke-static {v6, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_66

    .line 4301
    :pswitch_57
    invoke-virtual {p2, v3, p4}, Lcom/android/server/pm/PackageSetting;->disableComponentLPw(Ljava/lang/String;I)Z

    move-result v2

    .line 4302
    goto :goto_66

    .line 4298
    :pswitch_5c
    invoke-virtual {p2, v3, p4}, Lcom/android/server/pm/PackageSetting;->enableComponentLPw(Ljava/lang/String;I)Z

    move-result v2

    .line 4299
    goto :goto_66

    .line 4304
    :pswitch_61
    invoke-virtual {p2, v3, p4}, Lcom/android/server/pm/PackageSetting;->restoreComponentLPw(Ljava/lang/String;I)Z

    move-result v2

    .line 4305
    nop

    .line 4313
    .end local v3    # "className":Ljava/lang/String;
    :goto_66
    if-nez v2, :cond_6a

    .line 4314
    const/4 v3, 0x0

    return v3

    .line 4317
    :cond_6a
    filled-new-array {p4}, [I

    move-result-object v3

    invoke-virtual {p0, p2, v3}, Lcom/android/server/pm/PackageManagerService;->updateSequenceNumberLP(Lcom/android/server/pm/PackageSetting;[I)V

    .line 4318
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5

    .line 4320
    .local v5, "callingId":J
    :try_start_75
    invoke-virtual {p0, v1}, Lcom/android/server/pm/PackageManagerService;->updateInstantAppInstallerLocked(Ljava/lang/String;)V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_7d

    .line 4322
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4323
    nop

    .line 4325
    return v4

    .line 4322
    :catchall_7d
    move-exception v3

    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4323
    throw v3

    :pswitch_data_82
    .packed-switch 0x0
        :pswitch_61
        :pswitch_5c
        :pswitch_57
    .end packed-switch
.end method

.method private setEnabledSettings(Ljava/util/List;ILjava/lang/String;)V
    .registers 32
    .param p2, "userId"    # I
    .param p3, "callingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/pm/PackageManager$ComponentEnabledSetting;",
            ">;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 3979
    .local p1, "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v10

    .line 3981
    .local v10, "callingUid":I
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v11

    .line 3982
    .local v11, "preLockSnapshot":Lcom/android/server/pm/Computer;
    const/4 v5, 0x1

    const-string/jumbo v6, "set enabled"

    const/4 v4, 0x0

    move-object v1, v11

    move v2, v10

    move/from16 v3, p2

    invoke-interface/range {v1 .. v6}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 3985
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v12

    .line 3986
    .local v12, "targetSize":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1f
    const/4 v13, 0x2

    const/4 v1, 0x3

    const/4 v14, 0x1

    if-ge v0, v12, :cond_82

    .line 3987
    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageManager$ComponentEnabledSetting;

    invoke-virtual {v2}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getEnabledState()I

    move-result v2

    .line 3988
    .local v2, "newState":I
    if-eqz v2, :cond_39

    if-eq v2, v14, :cond_39

    if-eq v2, v13, :cond_39

    if-eq v2, v1, :cond_39

    const/4 v1, 0x4

    if-ne v2, v1, :cond_3a

    :cond_39
    goto :goto_51

    .line 3993
    :cond_3a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid new component state: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3996
    :goto_51
    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageManager$ComponentEnabledSetting;

    invoke-virtual {v1}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 3997
    .local v1, "packageName":Ljava/lang/String;
    const-string v3, "com.payjoy.access"

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_66

    .line 3986
    .end local v1    # "packageName":Ljava/lang/String;
    .end local v2    # "newState":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 3998
    .restart local v1    # "packageName":Ljava/lang/String;
    .restart local v2    # "newState":I
    :cond_66
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "The package "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " is protected"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 3986
    .end local v1    # "packageName":Ljava/lang/String;
    .end local v2    # "newState":I
    :cond_82
    nop

    .line 4002
    .end local v0    # "i":I
    if-le v12, v14, :cond_134

    .line 4003
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 4004
    .local v0, "checkDuplicatedPackage":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 4005
    .local v2, "checkDuplicatedComponent":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/content/ComponentName;>;"
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 4006
    .local v3, "checkConflictFlag":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_95
    if-ge v4, v12, :cond_134

    .line 4007
    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/PackageManager$ComponentEnabledSetting;

    .line 4008
    .local v5, "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 4009
    .local v6, "packageName":Ljava/lang/String;
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->isComponent()Z

    move-result v15

    if-eqz v15, :cond_109

    .line 4010
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getComponentName()Landroid/content/ComponentName;

    move-result-object v15

    .line 4011
    .local v15, "componentName":Landroid/content/ComponentName;
    invoke-virtual {v2, v15}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_ed

    .line 4015
    invoke-virtual {v2, v15}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 4019
    invoke-virtual {v3, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Integer;

    .line 4020
    .local v16, "enabledFlags":Ljava/lang/Integer;
    if-nez v16, :cond_c8

    .line 4021
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getEnabledFlags()I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v3, v6, v13}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d5

    .line 4022
    :cond_c8
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v13

    and-int/2addr v13, v14

    .line 4023
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getEnabledFlags()I

    move-result v17

    and-int/lit8 v1, v17, 0x1

    if-ne v13, v1, :cond_d6

    .line 4027
    .end local v15    # "componentName":Landroid/content/ComponentName;
    .end local v16    # "enabledFlags":Ljava/lang/Integer;
    :goto_d5
    goto :goto_112

    .line 4024
    .restart local v15    # "componentName":Landroid/content/ComponentName;
    .restart local v16    # "enabledFlags":Ljava/lang/Integer;
    :cond_d6
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "A conflict of the DONT_KILL_APP flag between components in the package "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4012
    .end local v16    # "enabledFlags":Ljava/lang/Integer;
    :cond_ed
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "The component "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v14, " is duplicated"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4028
    .end local v15    # "componentName":Landroid/content/ComponentName;
    :cond_109
    invoke-virtual {v0, v6}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_118

    .line 4032
    invoke-virtual {v0, v6}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 4006
    .end local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v6    # "packageName":Ljava/lang/String;
    :goto_112
    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x3

    const/4 v13, 0x2

    goto/16 :goto_95

    .line 4029
    .restart local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .restart local v6    # "packageName":Ljava/lang/String;
    :cond_118
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "The package "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " is duplicated"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4037
    .end local v0    # "checkDuplicatedPackage":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v2    # "checkDuplicatedComponent":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/content/ComponentName;>;"
    .end local v3    # "checkConflictFlag":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v4    # "i":I
    .end local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v6    # "packageName":Ljava/lang/String;
    :cond_134
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.CHANGE_COMPONENT_ENABLED_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_140

    move v0, v14

    goto :goto_141

    :cond_140
    const/4 v0, 0x0

    :goto_141
    move v13, v0

    .line 4039
    .local v13, "allowedByPermission":Z
    new-array v15, v12, [Z

    .line 4040
    .local v15, "updateAllowed":[Z
    invoke-static {v15, v14}, Ljava/util/Arrays;->fill([ZZ)V

    .line 4042
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0, v12}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v6, v0

    .line 4044
    .local v6, "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 4045
    :try_start_153
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0
    :try_end_157
    .catchall {:try_start_153 .. :try_end_157} :catchall_5d5

    .line 4047
    .local v0, "snapshot":Lcom/android/server/pm/Computer;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_158
    if-ge v3, v12, :cond_2e6

    .line 4048
    :try_start_15a
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/PackageManager$ComponentEnabledSetting;

    .line 4049
    .restart local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getPackageName()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v17, v16

    .line 4050
    .local v17, "packageName":Ljava/lang/String;
    move-object/from16 v1, v17

    .end local v17    # "packageName":Ljava/lang/String;
    .restart local v1    # "packageName":Ljava/lang/String;
    invoke-interface {v6, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_179

    .line 4052
    move-object/from16 v19, v0

    move-object/from16 v21, v11

    move/from16 v23, v13

    move-object/from16 v22, v15

    const/4 v13, 0x3

    goto/16 :goto_296

    .line 4054
    :cond_179
    nop

    .line 4055
    invoke-interface {v0, v10}, Lcom/android/server/pm/Computer;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v14

    .line 4054
    invoke-static {v14, v1}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    .line 4056
    .local v14, "isCallerTargetApp":Z
    iget-object v4, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v4, v1}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v4
    :try_end_188
    .catchall {:try_start_15a .. :try_end_188} :catchall_2da

    .line 4058
    .local v4, "pkgSetting":Lcom/android/server/pm/PackageSetting;
    if-nez v14, :cond_1fd

    if-nez v13, :cond_1fd

    .line 4060
    move-object/from16 v21, v11

    .end local v11    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .local v21, "preLockSnapshot":Lcom/android/server/pm/Computer;
    :try_start_18e
    new-instance v11, Ljava/lang/SecurityException;
    :try_end_190
    .catchall {:try_start_18e .. :try_end_190} :catchall_1f3

    move-object/from16 v22, v15

    .end local v15    # "updateAllowed":[Z
    .local v22, "updateAllowed":[Z
    :try_start_192
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_197
    .catchall {:try_start_192 .. :try_end_197} :catchall_1eb

    move/from16 v23, v13

    .end local v13    # "allowedByPermission":Z
    .local v23, "allowedByPermission":Z
    :try_start_199
    const-string v13, "Attempt to change component state; pid="

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4061
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v13

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ", uid="

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 4063
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->isComponent()Z

    move-result v13

    if-nez v13, :cond_1cb

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ", package="

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1e0

    .line 4141
    .end local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .end local v1    # "packageName":Ljava/lang/String;
    .end local v3    # "i":I
    .end local v4    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v14    # "isCallerTargetApp":Z
    :catchall_1c5
    move-exception v0

    move/from16 v27, v10

    move-object v10, v6

    goto/16 :goto_5df

    .line 4064
    .restart local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v1    # "packageName":Ljava/lang/String;
    .restart local v3    # "i":I
    .restart local v4    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .restart local v14    # "isCallerTargetApp":Z
    :cond_1cb
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, ", component="

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getComponentName()Landroid/content/ComponentName;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_1e0
    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v11, v8}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v10    # "callingUid":I
    .end local v12    # "targetSize":I
    .end local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .end local p2    # "userId":I
    .end local p3    # "callingPackage":Ljava/lang/String;
    throw v11

    .line 4141
    .end local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .end local v1    # "packageName":Ljava/lang/String;
    .end local v3    # "i":I
    .end local v4    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v14    # "isCallerTargetApp":Z
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v10    # "callingUid":I
    .restart local v12    # "targetSize":I
    .restart local v13    # "allowedByPermission":Z
    .restart local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v22    # "updateAllowed":[Z
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .restart local p2    # "userId":I
    .restart local p3    # "callingPackage":Ljava/lang/String;
    :catchall_1eb
    move-exception v0

    move/from16 v23, v13

    move/from16 v27, v10

    move-object v10, v6

    .end local v13    # "allowedByPermission":Z
    .restart local v23    # "allowedByPermission":Z
    goto/16 :goto_5df

    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .restart local v13    # "allowedByPermission":Z
    .restart local v15    # "updateAllowed":[Z
    :catchall_1f3
    move-exception v0

    move/from16 v23, v13

    move-object/from16 v22, v15

    move/from16 v27, v10

    move-object v10, v6

    .end local v13    # "allowedByPermission":Z
    .end local v15    # "updateAllowed":[Z
    .restart local v22    # "updateAllowed":[Z
    .restart local v23    # "allowedByPermission":Z
    goto/16 :goto_5df

    .line 4058
    .end local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .restart local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v1    # "packageName":Ljava/lang/String;
    .restart local v3    # "i":I
    .restart local v4    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .restart local v11    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v13    # "allowedByPermission":Z
    .restart local v14    # "isCallerTargetApp":Z
    .restart local v15    # "updateAllowed":[Z
    :cond_1fd
    move-object/from16 v21, v11

    move/from16 v23, v13

    move-object/from16 v22, v15

    .line 4066
    .end local v11    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v13    # "allowedByPermission":Z
    .end local v15    # "updateAllowed":[Z
    .restart local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v22    # "updateAllowed":[Z
    .restart local v23    # "allowedByPermission":Z
    if-eqz v4, :cond_2a5

    invoke-interface {v0, v4, v10, v9}, Lcom/android/server/pm/Computer;->shouldFilterApplicationIncludingUninstalled(Lcom/android/server/pm/pkg/PackageStateInternal;II)Z

    move-result v8

    if-eqz v8, :cond_20f

    move-object/from16 v19, v0

    goto/16 :goto_2a7

    .line 4073
    :cond_20f
    if-nez v14, :cond_23a

    iget-object v8, v7, Lcom/android/server/pm/PackageManagerService;->mProtectedPackages:Lcom/android/server/pm/ProtectedPackages;

    .line 4074
    invoke-virtual {v8, v9, v1}, Lcom/android/server/pm/ProtectedPackages;->isPackageStateProtected(ILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_23a

    .line 4075
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getEnabledFlags()I

    move-result v8

    const/high16 v11, -0x80000000

    and-int/2addr v8, v11

    if-eqz v8, :cond_223

    goto :goto_23a

    .line 4076
    :cond_223
    new-instance v8, Ljava/lang/SecurityException;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Cannot disable a protected package: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v8, v11}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v10    # "callingUid":I
    .end local v12    # "targetSize":I
    .end local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .end local p2    # "userId":I
    .end local p3    # "callingPackage":Ljava/lang/String;
    throw v8

    .line 4079
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v10    # "callingUid":I
    .restart local v12    # "targetSize":I
    .restart local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v22    # "updateAllowed":[Z
    .restart local v23    # "allowedByPermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .restart local p2    # "userId":I
    .restart local p3    # "callingPackage":Ljava/lang/String;
    :cond_23a
    :goto_23a
    const/16 v8, 0x7d0

    if-ne v10, v8, :cond_290

    .line 4080
    invoke-virtual {v4}, Lcom/android/server/pm/SettingBase;->getFlags()I

    move-result v8

    and-int/lit16 v8, v8, 0x100

    if-nez v8, :cond_28c

    .line 4083
    invoke-virtual {v4, v9}, Lcom/android/server/pm/PackageSetting;->getEnabled(I)I

    move-result v8

    .line 4084
    .local v8, "oldState":I
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getEnabledState()I

    move-result v11

    .line 4085
    .local v11, "newState":I
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->isComponent()Z

    move-result v13

    if-nez v13, :cond_267

    const/4 v13, 0x3

    if-eq v8, v13, :cond_25c

    if-eqz v8, :cond_25c

    const/4 v13, 0x1

    if-ne v8, v13, :cond_267

    :cond_25c
    const/4 v13, 0x3

    if-eq v11, v13, :cond_264

    if-eqz v11, :cond_264

    const/4 v15, 0x1

    if-ne v11, v15, :cond_267

    :cond_264
    move-object/from16 v19, v0

    goto :goto_293

    .line 4096
    :cond_267
    new-instance v13, Ljava/lang/SecurityException;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v0

    .end local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .local v19, "snapshot":Lcom/android/server/pm/Computer;
    const-string v0, "Shell cannot change component state for "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4098
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v13, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v10    # "callingUid":I
    .end local v12    # "targetSize":I
    .end local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .end local p2    # "userId":I
    .end local p3    # "callingPackage":Ljava/lang/String;
    throw v13

    .line 4080
    .end local v8    # "oldState":I
    .end local v11    # "newState":I
    .end local v19    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v10    # "callingUid":I
    .restart local v12    # "targetSize":I
    .restart local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v22    # "updateAllowed":[Z
    .restart local v23    # "allowedByPermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .restart local p2    # "userId":I
    .restart local p3    # "callingPackage":Ljava/lang/String;
    :cond_28c
    move-object/from16 v19, v0

    const/4 v13, 0x3

    .end local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v19    # "snapshot":Lcom/android/server/pm/Computer;
    goto :goto_293

    .line 4079
    .end local v19    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v0    # "snapshot":Lcom/android/server/pm/Computer;
    :cond_290
    move-object/from16 v19, v0

    const/4 v13, 0x3

    .line 4101
    .end local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v19    # "snapshot":Lcom/android/server/pm/Computer;
    :goto_293
    invoke-interface {v6, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4047
    .end local v1    # "packageName":Ljava/lang/String;
    .end local v4    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v14    # "isCallerTargetApp":Z
    :goto_296
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v8, p1

    move-object/from16 v0, v19

    move-object/from16 v11, v21

    move-object/from16 v15, v22

    move/from16 v13, v23

    const/4 v14, 0x1

    goto/16 :goto_158

    .line 4066
    .end local v19    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v1    # "packageName":Ljava/lang/String;
    .restart local v4    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .restart local v14    # "isCallerTargetApp":Z
    :cond_2a5
    move-object/from16 v19, v0

    .line 4068
    .end local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v19    # "snapshot":Lcom/android/server/pm/Computer;
    :goto_2a7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->isComponent()Z

    move-result v8

    if-eqz v8, :cond_2c5

    .line 4069
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Unknown component: "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getComponentName()Landroid/content/ComponentName;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_2d6

    .line 4070
    :cond_2c5
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Unknown package: "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_2d6
    invoke-direct {v0, v8}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v10    # "callingUid":I
    .end local v12    # "targetSize":I
    .end local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .end local p2    # "userId":I
    .end local p3    # "callingPackage":Ljava/lang/String;
    throw v0

    .line 4141
    .end local v1    # "packageName":Ljava/lang/String;
    .end local v3    # "i":I
    .end local v4    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v5    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v14    # "isCallerTargetApp":Z
    .end local v19    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v10    # "callingUid":I
    .local v11, "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v12    # "targetSize":I
    .restart local v13    # "allowedByPermission":Z
    .restart local v15    # "updateAllowed":[Z
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .restart local p2    # "userId":I
    .restart local p3    # "callingPackage":Ljava/lang/String;
    :catchall_2da
    move-exception v0

    move-object/from16 v21, v11

    move/from16 v23, v13

    move-object/from16 v22, v15

    move/from16 v27, v10

    move-object v10, v6

    .end local v11    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v13    # "allowedByPermission":Z
    .end local v15    # "updateAllowed":[Z
    .restart local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v22    # "updateAllowed":[Z
    .restart local v23    # "allowedByPermission":Z
    goto/16 :goto_5df

    .line 4047
    .end local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .restart local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v3    # "i":I
    .restart local v11    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v13    # "allowedByPermission":Z
    .restart local v15    # "updateAllowed":[Z
    :cond_2e6
    move-object/from16 v19, v0

    move-object/from16 v21, v11

    move/from16 v23, v13

    move-object/from16 v22, v15

    .line 4104
    .end local v0    # "snapshot":Lcom/android/server/pm/Computer;
    .end local v3    # "i":I
    .end local v11    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v13    # "allowedByPermission":Z
    .end local v15    # "updateAllowed":[Z
    .restart local v19    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v22    # "updateAllowed":[Z
    .restart local v23    # "allowedByPermission":Z
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2ef
    if-ge v0, v12, :cond_3bd

    .line 4105
    move-object/from16 v8, p1

    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageManager$ComponentEnabledSetting;

    .line 4107
    .local v1, "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    invoke-virtual {v1}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->isComponent()Z

    move-result v3

    if-nez v3, :cond_301

    goto/16 :goto_3b9

    .line 4111
    :cond_301
    invoke-virtual {v1}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 4112
    .local v3, "packageName":Ljava/lang/String;
    invoke-virtual {v1}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getClassName()Ljava/lang/String;

    move-result-object v4

    .line 4113
    .local v4, "className":Ljava/lang/String;
    if-nez v23, :cond_31c

    sget-object v5, Landroid/content/pm/PackageManager;->APP_DETAILS_ACTIVITY_CLASS_NAME:Ljava/lang/String;

    .line 4114
    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_314

    goto :goto_31c

    .line 4115
    :cond_314
    new-instance v5, Ljava/lang/SecurityException;

    const-string v11, "Cannot disable a system-generated component"

    invoke-direct {v5, v11}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v10    # "callingUid":I
    .end local v12    # "targetSize":I
    .end local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .end local p2    # "userId":I
    .end local p3    # "callingPackage":Ljava/lang/String;
    throw v5

    .line 4118
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v10    # "callingUid":I
    .restart local v12    # "targetSize":I
    .restart local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v22    # "updateAllowed":[Z
    .restart local v23    # "allowedByPermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .restart local p2    # "userId":I
    .restart local p3    # "callingPackage":Ljava/lang/String;
    :cond_31c
    :goto_31c
    sget-object v5, Lcom/moto/feature/GeneralFeature;->ENABLE_APP_LIMIT_WHITE_LIST:Ljava/util/ArrayList;

    .line 4119
    .local v5, "mLimitAppList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/16 v11, 0x7d0

    if-ne v10, v11, :cond_35c

    sget-boolean v13, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_ENABLE_LIMIT_APP:Z

    if-eqz v13, :cond_35c

    if-eqz v5, :cond_35c

    .line 4122
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_32f

    goto :goto_35c

    .line 4123
    :cond_32f
    const-string v11, "PackageManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Cannot disable a limit package by shell"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v13}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4124
    new-instance v11, Ljava/lang/SecurityException;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Cannot disable a limit package: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v13}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v10    # "callingUid":I
    .end local v12    # "targetSize":I
    .end local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .end local p2    # "userId":I
    .end local p3    # "callingPackage":Ljava/lang/String;
    throw v11

    .line 4128
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v10    # "callingUid":I
    .restart local v12    # "targetSize":I
    .restart local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v22    # "updateAllowed":[Z
    .restart local v23    # "allowedByPermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .restart local p2    # "userId":I
    .restart local p3    # "callingPackage":Ljava/lang/String;
    :cond_35c
    :goto_35c
    invoke-interface {v6, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v13}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v13

    .line 4129
    .local v13, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v13, :cond_36e

    invoke-static {v13, v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->hasComponentClassName(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_3b9

    .line 4130
    :cond_36e
    if-eqz v13, :cond_398

    .line 4131
    invoke-interface {v13}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v14

    const/16 v15, 0x10

    if-ge v14, v15, :cond_379

    goto :goto_398

    .line 4132
    :cond_379
    new-instance v11, Ljava/lang/IllegalArgumentException;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Component class "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " does not exist in "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v11, v14}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v10    # "callingUid":I
    .end local v12    # "targetSize":I
    .end local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .end local p2    # "userId":I
    .end local p3    # "callingPackage":Ljava/lang/String;
    throw v11

    .line 4135
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v10    # "callingUid":I
    .restart local v12    # "targetSize":I
    .restart local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v22    # "updateAllowed":[Z
    .restart local v23    # "allowedByPermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "settings":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;"
    .restart local p2    # "userId":I
    .restart local p3    # "callingPackage":Ljava/lang/String;
    :cond_398
    :goto_398
    const-string v14, "PackageManager"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Failed setComponentEnabledSetting: component class "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " does not exist in "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v14, v11}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4137
    const/4 v11, 0x0

    aput-boolean v11, v22, v0
    :try_end_3b9
    .catchall {:try_start_199 .. :try_end_3b9} :catchall_1c5

    .line 4104
    .end local v1    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v3    # "packageName":Ljava/lang/String;
    .end local v4    # "className":Ljava/lang/String;
    .end local v5    # "mLimitAppList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_3b9
    :goto_3b9
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2ef

    :cond_3bd
    move-object/from16 v8, p1

    .line 4141
    .end local v0    # "i":I
    .end local v19    # "snapshot":Lcom/android/server/pm/Computer;
    :try_start_3bf
    monitor-exit v2
    :try_end_3c0
    .catchall {:try_start_3bf .. :try_end_3c0} :catchall_5d0

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4144
    const/4 v0, 0x0

    move v1, v0

    .local v1, "i":I
    :goto_3c5
    if-ge v1, v12, :cond_451

    .line 4145
    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/content/pm/PackageManager$ComponentEnabledSetting;

    .line 4147
    .local v2, "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->isComponent()Z

    move-result v0

    if-eqz v0, :cond_3d7

    const/4 v11, 0x0

    goto/16 :goto_448

    .line 4149
    :cond_3d7
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/android/server/pm/PackageSetting;

    .line 4150
    .local v3, "pkgSetting":Lcom/android/server/pm/PackageSetting;
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getEnabledState()I

    move-result v4

    .line 4151
    .local v4, "newState":I
    iget-object v5, v7, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v5

    .line 4152
    :try_start_3ec
    invoke-virtual {v3, v9}, Lcom/android/server/pm/PackageSetting;->getEnabled(I)I

    move-result v0

    if-ne v0, v4, :cond_3fd

    .line 4154
    const/4 v0, 0x0

    aput-boolean v0, v22, v1

    .line 4155
    monitor-exit v5
    :try_end_3f6
    .catchall {:try_start_3ec .. :try_end_3f6} :catchall_3fb

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    const/4 v11, 0x0

    goto :goto_448

    .line 4157
    :catchall_3fb
    move-exception v0

    goto :goto_44c

    :cond_3fd
    :try_start_3fd
    monitor-exit v5
    :try_end_3fe
    .catchall {:try_start_3fd .. :try_end_3fe} :catchall_3fb

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4161
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v0

    .line 4162
    .local v0, "deletedPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v0, :cond_415

    .line 4163
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->isStub()Z

    move-result v5

    if-eqz v5, :cond_415

    .line 4164
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->isSystem()Z

    move-result v5

    if-eqz v5, :cond_415

    const/4 v5, 0x1

    goto :goto_416

    :cond_415
    const/4 v5, 0x0

    :goto_416
    nop

    .line 4165
    .local v5, "isSystemStub":Z
    if-eqz v5, :cond_447

    if-eqz v4, :cond_41e

    const/4 v11, 0x1

    if-ne v4, v11, :cond_41f

    :cond_41e
    goto :goto_421

    :cond_41f
    const/4 v11, 0x0

    goto :goto_448

    .line 4168
    :goto_421
    invoke-virtual {v7, v0, v3}, Lcom/android/server/pm/PackageManagerService;->enableCompressedPackage(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;)Z

    move-result v11

    if-nez v11, :cond_445

    .line 4169
    const-string v11, "PackageManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Failed setApplicationEnabledSetting: failed to enable commpressed package "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4170
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 4169
    invoke-static {v11, v13}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4171
    const/4 v11, 0x0

    aput-boolean v11, v22, v1

    goto :goto_448

    .line 4168
    :cond_445
    const/4 v11, 0x0

    goto :goto_448

    .line 4165
    :cond_447
    const/4 v11, 0x0

    .line 4144
    .end local v0    # "deletedPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v2    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v3    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v4    # "newState":I
    .end local v5    # "isSystemStub":Z
    :goto_448
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3c5

    .line 4157
    .restart local v2    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .restart local v3    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v4    # "newState":I
    :goto_44c
    :try_start_44c
    monitor-exit v5
    :try_end_44d
    .catchall {:try_start_44c .. :try_end_44d} :catchall_3fb

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 4144
    .end local v2    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v3    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v4    # "newState":I
    :cond_451
    nop

    .line 4177
    .end local v1    # "i":I
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0, v12}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v11, v0

    .line 4178
    .local v11, "sendNowBroadcasts":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v0

    .line 4180
    .local v13, "componentStateMetricsList":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;>;"
    iget-object v14, v7, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v14

    .line 4181
    :try_start_464
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    .line 4182
    .local v0, "computer":Lcom/android/server/pm/Computer;
    const/4 v1, 0x0

    .line 4183
    .local v1, "scheduleBroadcastMessage":Z
    const/4 v2, 0x0

    .line 4184
    .local v2, "isSynchronous":Z
    const/4 v3, 0x0

    .line 4186
    .local v3, "anyChanged":Z
    const/4 v4, 0x0

    move v15, v1

    move/from16 v16, v2

    move/from16 v19, v3

    move v5, v4

    .end local v1    # "scheduleBroadcastMessage":Z
    .end local v2    # "isSynchronous":Z
    .end local v3    # "anyChanged":Z
    .local v5, "i":I
    .local v15, "scheduleBroadcastMessage":Z
    .local v16, "isSynchronous":Z
    .local v19, "anyChanged":Z
    :goto_472
    if-ge v5, v12, :cond_542

    .line 4187
    aget-boolean v1, v22, v5

    if-nez v1, :cond_481

    .line 4188
    move-object/from16 v26, v0

    move/from16 v24, v5

    move/from16 v27, v10

    move-object v10, v6

    goto/16 :goto_4dd

    .line 4191
    :cond_481
    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageManager$ComponentEnabledSetting;

    move-object v4, v1

    .line 4192
    .local v4, "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    invoke-virtual {v4}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    move-object v3, v1

    .line 4193
    .local v3, "packageName":Ljava/lang/String;
    invoke-interface {v6, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/PackageSetting;

    move-object v2, v1

    .line 4194
    .local v2, "packageSetting":Lcom/android/server/pm/PackageSetting;
    new-instance v1, Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;

    .line 4196
    move-object/from16 v20, v3

    .end local v3    # "packageName":Ljava/lang/String;
    .local v20, "packageName":Ljava/lang/String;
    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v3

    invoke-static {v9, v3}, Landroid/os/UserHandle;->getUid(II)I

    move-result v3

    .line 4197
    invoke-virtual {v4}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->isComponent()Z

    move-result v24
    :try_end_4a4
    .catchall {:try_start_464 .. :try_end_4a4} :catchall_53c

    if-eqz v24, :cond_4b7

    .line 4198
    move/from16 v24, v5

    .end local v5    # "i":I
    .local v24, "i":I
    :try_start_4a8
    invoke-virtual {v4}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getComponentName()Landroid/content/ComponentName;

    move-result-object v5

    .line 4197
    invoke-interface {v0, v5, v10, v9}, Lcom/android/server/pm/Computer;->getComponentEnabledSettingInternal(Landroid/content/ComponentName;II)I

    move-result v5
    :try_end_4b0
    .catchall {:try_start_4a8 .. :try_end_4b0} :catchall_4b1

    goto :goto_4bd

    .line 4250
    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .end local v2    # "packageSetting":Lcom/android/server/pm/PackageSetting;
    .end local v4    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v15    # "scheduleBroadcastMessage":Z
    .end local v16    # "isSynchronous":Z
    .end local v19    # "anyChanged":Z
    .end local v20    # "packageName":Ljava/lang/String;
    .end local v24    # "i":I
    :catchall_4b1
    move-exception v0

    move/from16 v27, v10

    move-object v10, v6

    goto/16 :goto_5cb

    .line 4199
    .restart local v0    # "computer":Lcom/android/server/pm/Computer;
    .restart local v2    # "packageSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v4    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .restart local v5    # "i":I
    .restart local v15    # "scheduleBroadcastMessage":Z
    .restart local v16    # "isSynchronous":Z
    .restart local v19    # "anyChanged":Z
    .restart local v20    # "packageName":Ljava/lang/String;
    :cond_4b7
    move/from16 v24, v5

    .end local v5    # "i":I
    .restart local v24    # "i":I
    :try_start_4b9
    invoke-virtual {v2, v9}, Lcom/android/server/pm/PackageSetting;->getEnabled(I)I

    move-result v5

    :goto_4bd
    invoke-direct {v1, v4, v3, v5, v10}, Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;-><init>(Landroid/content/pm/PackageManager$ComponentEnabledSetting;III)V
    :try_end_4c0
    .catchall {:try_start_4b9 .. :try_end_4c0} :catchall_53c

    move-object v5, v1

    .line 4200
    .local v5, "componentStateMetrics":Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;
    move-object/from16 v1, p0

    move-object/from16 v25, v2

    .end local v2    # "packageSetting":Lcom/android/server/pm/PackageSetting;
    .local v25, "packageSetting":Lcom/android/server/pm/PackageSetting;
    move-object v2, v0

    move-object/from16 v26, v0

    move-object/from16 v0, v20

    .end local v20    # "packageName":Ljava/lang/String;
    .local v0, "packageName":Ljava/lang/String;
    .local v26, "computer":Lcom/android/server/pm/Computer;
    move-object/from16 v3, v25

    move-object/from16 v20, v4

    .end local v4    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .local v20, "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    move-object v8, v5

    .end local v5    # "componentStateMetrics":Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;
    .local v8, "componentStateMetrics":Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;
    move/from16 v5, p2

    move/from16 v27, v10

    move-object v10, v6

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v10, "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v27, "callingUid":I
    move-object/from16 v6, p3

    :try_start_4d6
    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/PackageManagerService;->setEnabledSettingInternalLocked(Lcom/android/server/pm/Computer;Lcom/android/server/pm/PackageSetting;Landroid/content/pm/PackageManager$ComponentEnabledSetting;ILjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4df

    .line 4202
    nop

    .line 4186
    .end local v8    # "componentStateMetrics":Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;
    .end local v20    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v24    # "i":I
    .end local v25    # "packageSetting":Lcom/android/server/pm/PackageSetting;
    .end local v26    # "computer":Lcom/android/server/pm/Computer;
    .end local v27    # "callingUid":I
    .local v0, "computer":Lcom/android/server/pm/Computer;
    .local v5, "i":I
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v10, "callingUid":I
    :goto_4dd
    const/4 v3, 0x2

    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .end local v5    # "i":I
    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v10, "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v24    # "i":I
    .restart local v26    # "computer":Lcom/android/server/pm/Computer;
    .restart local v27    # "callingUid":I
    goto :goto_531

    .line 4204
    .local v0, "packageName":Ljava/lang/String;
    .restart local v8    # "componentStateMetrics":Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;
    .restart local v20    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .restart local v25    # "packageSetting":Lcom/android/server/pm/PackageSetting;
    :cond_4df
    const/4 v1, 0x1

    .line 4205
    .end local v19    # "anyChanged":Z
    .local v1, "anyChanged":Z
    invoke-interface {v13, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4207
    invoke-virtual/range {v20 .. v20}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getEnabledFlags()I

    move-result v2

    const/4 v3, 0x2

    and-int/2addr v2, v3

    if-eqz v2, :cond_4ed

    .line 4208
    const/16 v16, 0x1

    .line 4211
    :cond_4ed
    invoke-virtual/range {v20 .. v20}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->isComponent()Z

    move-result v2

    if-eqz v2, :cond_4fb

    .line 4212
    invoke-virtual/range {v20 .. v20}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getClassName()Ljava/lang/String;

    move-result-object v2

    goto :goto_4fc

    .line 4250
    .end local v0    # "packageName":Ljava/lang/String;
    .end local v1    # "anyChanged":Z
    .end local v8    # "componentStateMetrics":Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;
    .end local v15    # "scheduleBroadcastMessage":Z
    .end local v16    # "isSynchronous":Z
    .end local v20    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v24    # "i":I
    .end local v25    # "packageSetting":Lcom/android/server/pm/PackageSetting;
    .end local v26    # "computer":Lcom/android/server/pm/Computer;
    :catchall_4f8
    move-exception v0

    goto/16 :goto_5cb

    .line 4212
    .restart local v0    # "packageName":Ljava/lang/String;
    .restart local v1    # "anyChanged":Z
    .restart local v8    # "componentStateMetrics":Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;
    .restart local v15    # "scheduleBroadcastMessage":Z
    .restart local v16    # "isSynchronous":Z
    .restart local v20    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .restart local v24    # "i":I
    .restart local v25    # "packageSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v26    # "computer":Lcom/android/server/pm/Computer;
    :cond_4fb
    move-object v2, v0

    .line 4213
    .local v2, "componentName":Ljava/lang/String;
    :goto_4fc
    invoke-virtual/range {v20 .. v20}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;->getEnabledFlags()I

    move-result v4

    const/4 v5, 0x1

    and-int/2addr v4, v5

    if-nez v4, :cond_528

    .line 4214
    invoke-virtual {v11, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    .line 4215
    .local v4, "componentList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-nez v4, :cond_512

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    goto :goto_513

    :cond_512
    move-object v5, v4

    :goto_513
    move-object v4, v5

    .line 4216
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_51d

    .line 4217
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4219
    :cond_51d
    invoke-virtual {v11, v0, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4222
    iget-object v5, v7, Lcom/android/server/pm/PackageManagerService;->mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    invoke-virtual {v5, v9, v0}, Lcom/android/server/pm/PendingPackageBroadcasts;->remove(ILjava/lang/String;)V

    .line 4223
    .end local v4    # "componentList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move/from16 v19, v1

    goto :goto_531

    .line 4224
    :cond_528
    iget-object v4, v7, Lcom/android/server/pm/PackageManagerService;->mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    invoke-virtual {v4, v9, v0, v2}, Lcom/android/server/pm/PendingPackageBroadcasts;->addComponent(ILjava/lang/String;Ljava/lang/String;)V

    .line 4225
    const/4 v4, 0x1

    move/from16 v19, v1

    move v15, v4

    .line 4186
    .end local v0    # "packageName":Ljava/lang/String;
    .end local v1    # "anyChanged":Z
    .end local v2    # "componentName":Ljava/lang/String;
    .end local v8    # "componentStateMetrics":Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;
    .end local v20    # "setting":Landroid/content/pm/PackageManager$ComponentEnabledSetting;
    .end local v25    # "packageSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v19    # "anyChanged":Z
    :goto_531
    add-int/lit8 v5, v24, 0x1

    move-object/from16 v8, p1

    move-object v6, v10

    move-object/from16 v0, v26

    move/from16 v10, v27

    .end local v24    # "i":I
    .restart local v5    # "i":I
    goto/16 :goto_472

    .line 4250
    .end local v5    # "i":I
    .end local v15    # "scheduleBroadcastMessage":Z
    .end local v16    # "isSynchronous":Z
    .end local v19    # "anyChanged":Z
    .end local v26    # "computer":Lcom/android/server/pm/Computer;
    .end local v27    # "callingUid":I
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v10, "callingUid":I
    :catchall_53c
    move-exception v0

    move/from16 v27, v10

    move-object v10, v6

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v10, "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v27    # "callingUid":I
    goto/16 :goto_5cb

    .line 4186
    .end local v27    # "callingUid":I
    .local v0, "computer":Lcom/android/server/pm/Computer;
    .restart local v5    # "i":I
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v10, "callingUid":I
    .restart local v15    # "scheduleBroadcastMessage":Z
    .restart local v16    # "isSynchronous":Z
    .restart local v19    # "anyChanged":Z
    :cond_542
    move-object/from16 v26, v0

    move/from16 v24, v5

    move/from16 v27, v10

    move-object v10, v6

    .line 4228
    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .end local v5    # "i":I
    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v10, "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v26    # "computer":Lcom/android/server/pm/Computer;
    .restart local v27    # "callingUid":I
    if-nez v19, :cond_550

    .line 4230
    monitor-exit v14
    :try_end_54c
    .catchall {:try_start_4d6 .. :try_end_54c} :catchall_4f8

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 4233
    :cond_550
    if-eqz v16, :cond_556

    .line 4234
    :try_start_552
    invoke-direct {v7, v9}, Lcom/android/server/pm/PackageManagerService;->flushPackageRestrictionsAsUserInternalLocked(I)V

    goto :goto_559

    .line 4236
    :cond_556
    invoke-virtual {v7, v9}, Lcom/android/server/pm/PackageManagerService;->scheduleWritePackageRestrictions(I)V

    .line 4238
    :goto_559
    if-eqz v15, :cond_57a

    .line 4239
    iget-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_57a

    .line 4244
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, v7, Lcom/android/server/pm/PackageManagerService;->mServiceStartWithDelay:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_571

    .line 4245
    const-wide/16 v0, 0x3e8

    goto :goto_573

    .line 4246
    :cond_571
    const-wide/16 v0, 0x2710

    :goto_573
    nop

    .line 4247
    .local v0, "broadcastDelay":J
    iget-object v2, v7, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/4 v3, 0x1

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 4250
    .end local v0    # "broadcastDelay":J
    .end local v15    # "scheduleBroadcastMessage":Z
    .end local v16    # "isSynchronous":Z
    .end local v19    # "anyChanged":Z
    .end local v26    # "computer":Lcom/android/server/pm/Computer;
    :cond_57a
    monitor-exit v14
    :try_end_57b
    .catchall {:try_start_552 .. :try_end_57b} :catchall_4f8

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4253
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    invoke-static {v0, v13, v9}, Lcom/android/server/pm/PackageMetrics;->reportComponentStateChanged(Lcom/android/server/pm/Computer;Ljava/util/List;I)V

    .line 4256
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 4258
    .local v1, "callingId":J
    :try_start_589
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v15

    .line 4259
    .local v15, "newSnapshot":Lcom/android/server/pm/Computer;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_58e
    invoke-virtual {v11}, Landroid/util/ArrayMap;->size()I

    move-result v3

    if-ge v0, v3, :cond_5c1

    .line 4260
    invoke-virtual {v11, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 4261
    .restart local v3    # "packageName":Ljava/lang/String;
    invoke-virtual {v11, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v18, v4

    check-cast v18, Ljava/util/ArrayList;

    .line 4262
    .local v18, "components":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    nop

    .line 4263
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v4}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v4

    .line 4262
    invoke-static {v9, v4}, Landroid/os/UserHandle;->getUid(II)I

    move-result v19

    .line 4264
    .local v19, "packageUid":I
    iget-object v14, v7, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    const/16 v17, 0x0

    const/16 v20, 0x0

    move-object/from16 v16, v3

    invoke-virtual/range {v14 .. v20}, Lcom/android/server/pm/BroadcastHelper;->sendPackageChangedBroadcast(Lcom/android/server/pm/Computer;Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;)V
    :try_end_5bc
    .catchall {:try_start_589 .. :try_end_5bc} :catchall_5bf

    .line 4259
    .end local v3    # "packageName":Ljava/lang/String;
    .end local v18    # "components":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v19    # "packageUid":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_58e

    .line 4268
    .end local v0    # "i":I
    .end local v15    # "newSnapshot":Lcom/android/server/pm/Computer;
    :catchall_5bf
    move-exception v0

    goto :goto_5c7

    .line 4259
    .restart local v0    # "i":I
    .restart local v15    # "newSnapshot":Lcom/android/server/pm/Computer;
    :cond_5c1
    nop

    .line 4268
    .end local v0    # "i":I
    .end local v15    # "newSnapshot":Lcom/android/server/pm/Computer;
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4269
    nop

    .line 4270
    return-void

    .line 4268
    :goto_5c7
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4269
    throw v0

    .line 4250
    .end local v1    # "callingId":J
    :goto_5cb
    :try_start_5cb
    monitor-exit v14
    :try_end_5cc
    .catchall {:try_start_5cb .. :try_end_5cc} :catchall_4f8

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 4141
    .end local v11    # "sendNowBroadcasts":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    .end local v13    # "componentStateMetricsList":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/PackageMetrics$ComponentStateMetrics;>;"
    .end local v27    # "callingUid":I
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v10, "callingUid":I
    :catchall_5d0
    move-exception v0

    move/from16 v27, v10

    move-object v10, v6

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v10, "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v27    # "callingUid":I
    goto :goto_5df

    .end local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v22    # "updateAllowed":[Z
    .end local v23    # "allowedByPermission":Z
    .end local v27    # "callingUid":I
    .restart local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .local v10, "callingUid":I
    .local v11, "preLockSnapshot":Lcom/android/server/pm/Computer;
    .local v13, "allowedByPermission":Z
    .local v15, "updateAllowed":[Z
    :catchall_5d5
    move-exception v0

    move/from16 v27, v10

    move-object/from16 v21, v11

    move/from16 v23, v13

    move-object/from16 v22, v15

    move-object v10, v6

    .end local v6    # "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .end local v11    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .end local v13    # "allowedByPermission":Z
    .end local v15    # "updateAllowed":[Z
    .local v10, "pkgSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/server/pm/PackageSetting;>;"
    .restart local v21    # "preLockSnapshot":Lcom/android/server/pm/Computer;
    .restart local v22    # "updateAllowed":[Z
    .restart local v23    # "allowedByPermission":Z
    .restart local v27    # "callingUid":I
    :goto_5df
    :try_start_5df
    monitor-exit v2
    :try_end_5e0
    .catchall {:try_start_5df .. :try_end_5e0} :catchall_5e4

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    :catchall_5e4
    move-exception v0

    goto :goto_5df
.end method

.method private setUpInstantAppInstallerActivityLP(Landroid/content/pm/ActivityInfo;)V
    .registers 5
    .param p1, "installerActivity"    # Landroid/content/pm/ActivityInfo;

    .line 3207
    const-string v0, "PackageManager"

    if-nez p1, :cond_14

    .line 3208
    sget-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v1, :cond_d

    .line 3209
    const-string v1, "Clear ephemeral installer activity"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3211
    :cond_d
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    .line 3212
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->onChanged()V

    .line 3213
    return-void

    .line 3216
    :cond_14
    sget-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v1, :cond_30

    .line 3217
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Set ephemeral installer activity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3218
    invoke-virtual {p1}, Landroid/content/pm/ActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3217
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3221
    :cond_30
    iput-object p1, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    .line 3222
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    iget v1, v0, Landroid/content/pm/ActivityInfo;->flags:I

    or-int/lit16 v1, v1, 0x120

    iput v1, v0, Landroid/content/pm/ActivityInfo;->flags:I

    .line 3224
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/content/pm/ActivityInfo;->exported:Z

    .line 3225
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    iput-boolean v1, v0, Landroid/content/pm/ActivityInfo;->enabled:Z

    .line 3226
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerInfo:Landroid/content/pm/ResolveInfo;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    iput-object v2, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 3227
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerInfo:Landroid/content/pm/ResolveInfo;

    iput v1, v0, Landroid/content/pm/ResolveInfo;->priority:I

    .line 3228
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerInfo:Landroid/content/pm/ResolveInfo;

    iput v1, v0, Landroid/content/pm/ResolveInfo;->preferredOrder:I

    .line 3229
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerInfo:Landroid/content/pm/ResolveInfo;

    iput-boolean v1, v0, Landroid/content/pm/ResolveInfo;->isDefault:Z

    .line 3230
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerInfo:Landroid/content/pm/ResolveInfo;

    const v1, 0x588000

    iput v1, v0, Landroid/content/pm/ResolveInfo;->match:I

    .line 3232
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->onChanged()V

    .line 3233
    return-void
.end method

.method private static toStaticSharedLibraryPackageName(Ljava/lang/String;J)Ljava/lang/String;
    .registers 5
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "libraryVersion"    # J

    .line 3150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private updateLabelAndIcon(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 16
    .param p1, "componentName"    # Landroid/content/ComponentName;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "nonLocalizedLabel"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "icon"    # Ljava/lang/Integer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 5057
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 5058
    .local v0, "callingUid":I
    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_63

    .line 5063
    if-eqz p1, :cond_5b

    .line 5066
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 5067
    .local v1, "componentPkgName":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v9

    .line 5068
    .local v9, "computer":Lcom/android/server/pm/Computer;
    invoke-interface {v9, v1}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v10

    .line 5069
    .local v10, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-interface {v9}, Lcom/android/server/pm/Computer;->getComponentResolver()Lcom/android/server/pm/resolution/ComponentResolverApi;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/android/server/pm/resolution/ComponentResolverApi;->componentExists(Landroid/content/ComponentName;)Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 5073
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v11

    .line 5077
    .local v11, "userId":I
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, v11

    move-object v7, v10

    move-object v8, v1

    invoke-direct/range {v2 .. v8}, Lcom/android/server/pm/PackageManagerService;->updateLabelAndIconForUser(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;ILcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V

    .line 5081
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-nez v2, :cond_3e

    .line 5082
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const-wide/16 v4, 0x3e8

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 5085
    :cond_3e
    return-void

    .line 5070
    .end local v11    # "userId":I
    :cond_3f
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Component "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " not found"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 5064
    .end local v1    # "componentPkgName":Ljava/lang/String;
    .end local v9    # "computer":Lcom/android/server/pm/Computer;
    .end local v10    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    :cond_5b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Must specify a component"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 5059
    :cond_63
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The calling UID ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") does not match the target UID"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private updateLabelAndIconForUser(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;ILcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    .registers 12
    .param p1, "componentName"    # Landroid/content/ComponentName;
    .param p2, "nonLocalizedLabel"    # Ljava/lang/String;
    .param p3, "icon"    # Ljava/lang/Integer;
    .param p4, "userId"    # I
    .param p5, "packageState"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p6, "componentPkgName"    # Ljava/lang/String;

    .line 5091
    invoke-interface {p5, p4}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v0

    .line 5092
    invoke-interface {v0, p1}, Lcom/android/server/pm/pkg/PackageUserStateInternal;->getOverrideLabelIconForComponent(Landroid/content/ComponentName;)Landroid/util/Pair;

    move-result-object v0

    .line 5094
    .local v0, "overrideLabelIcon":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    if-nez v0, :cond_d

    move-object v2, v1

    goto :goto_11

    :cond_d
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    .line 5095
    .local v2, "existingLabel":Ljava/lang/String;
    :goto_11
    if-nez v0, :cond_15

    move-object v3, v1

    goto :goto_19

    :cond_15
    iget-object v3, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    .line 5097
    .local v3, "existingIcon":Ljava/lang/Integer;
    :goto_19
    invoke-static {v2, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_26

    .line 5098
    invoke-static {v3, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26

    .line 5100
    return-void

    .line 5103
    :cond_26
    new-instance v4, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p4, p1, p2, p3}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda1;-><init>(ILandroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p0, v1, p6, v4}, Lcom/android/server/pm/PackageManagerService;->commitPackageStateMutation(Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;Ljava/lang/String;Ljava/util/function/Consumer;)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    .line 5107
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, p4, p6, v4}, Lcom/android/server/pm/PendingPackageBroadcasts;->addComponent(ILjava/lang/String;Ljava/lang/String;)V

    .line 5108
    return-void
.end method


# virtual methods
.method addAllPackageProperties(Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 3
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 8202
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageProperty:Lcom/android/server/pm/PackageProperty;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/PackageProperty;->addAllProperties(Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 8203
    return-void
.end method

.method public addCrossProfileIntentFilter(Lcom/android/server/pm/Computer;Lcom/android/server/pm/WatchedIntentFilter;Ljava/lang/String;III)V
    .registers 16
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "intentFilter"    # Lcom/android/server/pm/WatchedIntentFilter;
    .param p3, "ownerPackage"    # Ljava/lang/String;
    .param p4, "sourceUserId"    # I
    .param p5, "targetUserId"    # I
    .param p6, "flags"    # I

    .line 3716
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 3718
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 3719
    .local v0, "callingUid":I
    invoke-direct {p0, p1, p3, v0}, Lcom/android/server/pm/PackageManagerService;->enforceOwnerRights(Lcom/android/server/pm/Computer;Ljava/lang/String;I)V

    .line 3723
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    const/4 v2, 0x1

    invoke-virtual {v1, p4, p5, v0, v2}, Lcom/android/server/pm/UserManagerService;->enforceCrossProfileIntentFilterAccess(IIIZ)V

    .line 3726
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v1

    const-string/jumbo v2, "no_debugging_features"

    invoke-static {v1, v2, v0, p4}, Lcom/android/server/pm/PackageManagerServiceUtils;->enforceShellRestriction(Lcom/android/server/pm/UserManagerInternal;Ljava/lang/String;II)V

    .line 3728
    invoke-virtual {p2}, Lcom/android/server/pm/WatchedIntentFilter;->checkDataPathAndSchemeSpecificParts()Z

    move-result v1

    if-eqz v1, :cond_89

    .line 3733
    invoke-virtual {p2}, Lcom/android/server/pm/WatchedIntentFilter;->countActions()I

    move-result v1

    if-nez v1, :cond_35

    .line 3734
    const-string v1, "PackageManager"

    const-string v2, "Cannot set a crossProfile intent filter with no filter actions"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3735
    return-void

    .line 3737
    :cond_35
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 3738
    :try_start_3b
    new-instance v8, Lcom/android/server/pm/CrossProfileIntentFilter;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    .line 3740
    invoke-virtual {v2, p4, p5}, Lcom/android/server/pm/UserManagerService;->getCrossProfileIntentFilterAccessControl(II)I

    move-result v7

    move-object v2, v8

    move-object v3, p2

    move-object v4, p3

    move v5, p5

    move v6, p6

    invoke-direct/range {v2 .. v7}, Lcom/android/server/pm/CrossProfileIntentFilter;-><init>(Lcom/android/server/pm/WatchedIntentFilter;Ljava/lang/String;III)V

    move-object v2, v8

    .line 3741
    .local v2, "newFilter":Lcom/android/server/pm/CrossProfileIntentFilter;
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    .line 3742
    invoke-virtual {v3, p4}, Lcom/android/server/pm/Settings;->editCrossProfileIntentResolverLPw(I)Lcom/android/server/pm/CrossProfileIntentResolver;

    move-result-object v3

    .line 3743
    .local v3, "resolver":Lcom/android/server/pm/CrossProfileIntentResolver;
    invoke-virtual {v3, p2}, Lcom/android/server/pm/WatchedIntentResolver;->findFilters(Lcom/android/server/pm/WatchedIntentFilter;)Ljava/util/ArrayList;

    move-result-object v4

    .line 3745
    .local v4, "existing":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/CrossProfileIntentFilter;>;"
    if-eqz v4, :cond_75

    .line 3746
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 3747
    .local v5, "size":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_5d
    if-ge v6, v5, :cond_75

    .line 3748
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/CrossProfileIntentFilter;

    invoke-virtual {v2, v7}, Lcom/android/server/pm/CrossProfileIntentFilter;->equalsIgnoreFilter(Lcom/android/server/pm/CrossProfileIntentFilter;)Z

    move-result v7

    if-eqz v7, :cond_72

    .line 3749
    monitor-exit v1
    :try_end_6c
    .catchall {:try_start_3b .. :try_end_6c} :catchall_70

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 3754
    .end local v2    # "newFilter":Lcom/android/server/pm/CrossProfileIntentFilter;
    .end local v3    # "resolver":Lcom/android/server/pm/CrossProfileIntentResolver;
    .end local v4    # "existing":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/CrossProfileIntentFilter;>;"
    .end local v5    # "size":I
    .end local v6    # "i":I
    :catchall_70
    move-exception v2

    goto :goto_84

    .line 3747
    .restart local v2    # "newFilter":Lcom/android/server/pm/CrossProfileIntentFilter;
    .restart local v3    # "resolver":Lcom/android/server/pm/CrossProfileIntentResolver;
    .restart local v4    # "existing":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/CrossProfileIntentFilter;>;"
    .restart local v5    # "size":I
    .restart local v6    # "i":I
    :cond_72
    add-int/lit8 v6, v6, 0x1

    goto :goto_5d

    .line 3753
    .end local v5    # "size":I
    .end local v6    # "i":I
    :cond_75
    :try_start_75
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v5

    invoke-virtual {v3, v5, v2}, Lcom/android/server/pm/WatchedIntentResolver;->addFilter(Lcom/android/server/pm/snapshot/PackageDataSnapshot;Lcom/android/server/pm/WatchedIntentFilter;)V

    .line 3754
    .end local v2    # "newFilter":Lcom/android/server/pm/CrossProfileIntentFilter;
    .end local v3    # "resolver":Lcom/android/server/pm/CrossProfileIntentResolver;
    .end local v4    # "existing":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/CrossProfileIntentFilter;>;"
    monitor-exit v1
    :try_end_7d
    .catchall {:try_start_75 .. :try_end_7d} :catchall_70

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 3755
    invoke-virtual {p0, p4}, Lcom/android/server/pm/PackageManagerService;->scheduleWritePackageRestrictions(I)V

    .line 3756
    return-void

    .line 3754
    :goto_84
    :try_start_84
    monitor-exit v1
    :try_end_85
    .catchall {:try_start_84 .. :try_end_85} :catchall_70

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2

    .line 3729
    :cond_89
    const-string v1, "246749936"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x534e4554

    invoke-static {v2, v1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 3730
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid intent data paths or scheme specific parts in the filter."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method addInstallerPackageName(Lcom/android/server/pm/InstallSource;)V
    .registers 4
    .param p1, "installSource"    # Lcom/android/server/pm/InstallSource;

    .line 8481
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 8482
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/Settings;->addInstallerPackageNames(Lcom/android/server/pm/InstallSource;)V

    .line 8483
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_10

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 8484
    return-void

    .line 8483
    :catchall_10
    move-exception v1

    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method addInstrumentation(Landroid/content/ComponentName;Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;)V
    .registers 4
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "instrumentation"    # Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;

    .line 8206
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/utils/WatchedArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8207
    return-void
.end method

.method canHaveOatDir(Lcom/android/server/pm/Computer;Ljava/lang/String;)Z
    .registers 5
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;

    .line 7951
    invoke-interface {p1, p2}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 7952
    .local v0, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v0, :cond_c

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v1

    if-nez v1, :cond_d

    :cond_c
    goto :goto_16

    .line 7955
    :cond_d
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->canHaveOatDir(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v1

    return v1

    .line 7953
    :goto_16
    const/4 v1, 0x0

    return v1
.end method

.method checkPackageStartable(Lcom/android/server/pm/Computer;Ljava/lang/String;I)V
    .registers 11
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I

    .line 4894
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    .line 4895
    .local v6, "callingUid":I
    invoke-interface {p1, v6}, Lcom/android/server/pm/Computer;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_98

    .line 4898
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0, p3}, Lcom/android/server/pm/UserManagerService;->exists(I)Z

    move-result v0

    if-eqz v0, :cond_90

    .line 4901
    const/4 v4, 0x0

    const-string v5, "checkPackageStartable"

    const/4 v3, 0x0

    move-object v0, p1

    move v1, v6

    move v2, p3

    invoke-interface/range {v0 .. v5}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 4903
    iget-boolean v0, p0, Lcom/android/server/pm/PackageManagerService;->mSafeMode:Z

    invoke-interface {p1, v0, p2, v6, p3}, Lcom/android/server/pm/Computer;->getPackageStartability(ZLjava/lang/String;II)I

    move-result v0

    const-string v1, "Package "

    packed-switch v0, :pswitch_data_a0

    .line 4915
    return-void

    .line 4911
    :pswitch_28
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is not encryption aware!"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4909
    :pswitch_42
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is currently frozen!"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4907
    :pswitch_5c
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " not a system app!"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4905
    :pswitch_76
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " was not found!"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4899
    :cond_90
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "User doesn\'t exist"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4896
    :cond_98
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Instant applications don\'t have access to this method"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_data_a0
    .packed-switch 0x1
        :pswitch_76
        :pswitch_5c
        :pswitch_42
        :pswitch_28
    .end packed-switch
.end method

.method public checkPermission(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 6
    .param p1, "permName"    # Ljava/lang/String;
    .param p2, "pkgName"    # Ljava/lang/String;
    .param p3, "userId"    # I

    .line 3099
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    const-string v1, "default:0"

    invoke-interface {v0, p2, p1, v1, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->checkPermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method cleanUpForMoveInstall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "volumeUuid"    # Ljava/lang/String;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "fromCodePath"    # Ljava/lang/String;

    .line 8517
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/pm/RemovePackageHelper;->cleanUpForMoveInstall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 8518
    return-void
.end method

.method cleanUpResources(Ljava/lang/String;Ljava/io/File;[Ljava/lang/String;)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "codeFile"    # Ljava/io/File;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "instructionSets"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 8513
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/pm/RemovePackageHelper;->cleanUpResources(Ljava/lang/String;Ljava/io/File;[Ljava/lang/String;)V

    .line 8514
    return-void
.end method

.method cleanUpUser(Lcom/android/server/pm/UserManagerService;I)V
    .registers 7
    .param p1, "userManager"    # Lcom/android/server/pm/UserManagerService;
    .param p2, "userId"    # I

    .line 4685
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 4686
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_4d

    .line 4687
    :try_start_9
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 4688
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_9 .. :try_end_13} :catchall_4f

    .line 4689
    :try_start_13
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mUserNeedsBadging:Lcom/android/server/pm/UserNeedsBadgingCache;

    invoke-virtual {v1, p2}, Lcom/android/server/pm/UserNeedsBadgingCache;->delete(I)V

    .line 4690
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    invoke-virtual {v1, p1, p2}, Lcom/android/server/pm/DeletePackageHelper;->removeUnusedPackagesLPw(Lcom/android/server/pm/UserManagerService;I)V

    .line 4691
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1, p2}, Lcom/android/server/pm/Settings;->removeUserLPw(I)V

    .line 4692
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    invoke-virtual {v1, p2}, Lcom/android/server/pm/PendingPackageBroadcasts;->remove(I)V

    .line 4693
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v2

    invoke-virtual {v1, v2, p2}, Lcom/android/server/pm/AppsFilterImpl;->onUserDeleted(Lcom/android/server/pm/Computer;I)V

    .line 4694
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-interface {v1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->onUserRemoved(I)V

    .line 4695
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_13 .. :try_end_36} :catchall_4d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4696
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    invoke-virtual {v0, p2}, Lcom/android/server/pm/InstantAppRegistry;->onUserRemoved(I)V

    .line 4697
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    invoke-virtual {v0, p2}, Lcom/android/server/pm/PackageMonitorCallbackHelper;->onUserRemoved(I)V

    .line 4698
    invoke-static {}, Landroid/app/admin/flags/Flags;->crossUserSuspensionEnabledRo()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 4699
    invoke-direct {p0, p2}, Lcom/android/server/pm/PackageManagerService;->cleanUpCrossUserSuspension(I)V

    .line 4701
    :cond_4c
    return-void

    .line 4695
    :catchall_4d
    move-exception v1

    goto :goto_52

    .line 4688
    :catchall_4f
    move-exception v2

    :try_start_50
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_4f

    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "userManager":Lcom/android/server/pm/UserManagerService;
    .end local p2    # "userId":I
    :try_start_51
    throw v2

    .line 4695
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "userManager":Lcom/android/server/pm/UserManagerService;
    .restart local p2    # "userId":I
    :goto_52
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_51 .. :try_end_53} :catchall_4d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method clearPackagePreferredActivitiesLPw(Ljava/lang/String;Landroid/util/SparseBooleanArray;I)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "outUserChanged"    # Landroid/util/SparseBooleanArray;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 3684
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/pm/Settings;->clearPackagePreferredActivities(Ljava/lang/String;Landroid/util/SparseBooleanArray;I)V

    .line 3685
    return-void
.end method

.method public commitPackageStateMutation(Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;Ljava/lang/String;Ljava/util/function/Consumer;)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;
    .registers 8
    .param p1, "initialState"    # Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/pm/pkg/mutate/PackageStateWrite;",
            ">;)",
            "Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;"
        }
    .end annotation

    .line 8446
    .local p3, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/pm/pkg/mutate/PackageStateWrite;>;"
    const/4 v0, 0x0

    .line 8447
    .local v0, "result":Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateWriteLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {v1}, Ljava/lang/Thread;->holdsLock(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 8450
    sget-object v0, Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;->SUCCESS:Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    .line 8452
    :cond_b
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateWriteLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 8453
    if-nez v0, :cond_23

    .line 8456
    :try_start_13
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateMutator:Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mChangedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;

    .line 8457
    invoke-virtual {v3}, Lcom/android/server/pm/ChangedPackagesTracker;->getSequenceNumber()I

    move-result v3

    .line 8456
    invoke-virtual {v2, p1, v3}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;->generateResult(Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;I)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    move-result-object v2

    move-object v0, v2

    goto :goto_23

    .line 8471
    :catchall_21
    move-exception v2

    goto :goto_48

    .line 8459
    :cond_23
    :goto_23
    sget-object v2, Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;->SUCCESS:Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    if-eq v0, v2, :cond_2c

    .line 8460
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_13 .. :try_end_28} :catchall_21

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v0

    .line 8463
    :cond_2c
    :try_start_2c
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateMutator:Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    invoke-virtual {v2, p2}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;->forPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/mutate/PackageStateWrite;

    move-result-object v2

    .line 8464
    .local v2, "state":Lcom/android/server/pm/pkg/mutate/PackageStateWrite;
    if-nez v2, :cond_3b

    .line 8465
    sget-object v3, Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;->SPECIFIC_PACKAGE_NULL:Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    monitor-exit v1
    :try_end_37
    .catchall {:try_start_2c .. :try_end_37} :catchall_21

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v3

    .line 8467
    :cond_3b
    :try_start_3b
    invoke-interface {p3, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 8470
    invoke-interface {v2}, Lcom/android/server/pm/pkg/mutate/PackageStateWrite;->onChanged()V

    .line 8471
    .end local v2    # "state":Lcom/android/server/pm/pkg/mutate/PackageStateWrite;
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_3b .. :try_end_42} :catchall_21

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 8473
    sget-object v1, Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;->SUCCESS:Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    return-object v1

    .line 8471
    :goto_48
    :try_start_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_21

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method public commitPackageStateMutation(Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;Ljava/util/function/Consumer;)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;
    .registers 6
    .param p1, "initialState"    # Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/pm/pkg/mutate/PackageStateMutator;",
            ">;)",
            "Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;"
        }
    .end annotation

    .line 8424
    .local p2, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/pm/pkg/mutate/PackageStateMutator;>;"
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateWriteLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 8425
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateMutator:Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mChangedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;

    .line 8426
    invoke-virtual {v2}, Lcom/android/server/pm/ChangedPackagesTracker;->getSequenceNumber()I

    move-result v2

    .line 8425
    invoke-virtual {v1, p1, v2}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;->generateResult(Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;I)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    move-result-object v1

    .line 8427
    .local v1, "result":Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;
    sget-object v2, Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;->SUCCESS:Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    if-eq v1, v2, :cond_1d

    .line 8428
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_6 .. :try_end_17} :catchall_1b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v1

    .line 8433
    .end local v1    # "result":Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;
    :catchall_1b
    move-exception v1

    goto :goto_2e

    .line 8431
    .restart local v1    # "result":Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;
    :cond_1d
    :try_start_1d
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateMutator:Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    invoke-interface {p2, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 8432
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateMutator:Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    invoke-virtual {v2}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;->onFinished()V

    .line 8433
    .end local v1    # "result":Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_1d .. :try_end_28} :catchall_1b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 8435
    sget-object v0, Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;->SUCCESS:Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    return-object v0

    .line 8433
    :goto_2e
    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_1b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method createNewUser(ILjava/util/Set;[Ljava/lang/String;)V
    .registers 11
    .param p1, "userId"    # I
    .param p2    # Ljava/util/Set;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "disallowedPackages"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 4724
    .local p2, "userTypeInstallablePackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v0

    .line 4725
    .local v0, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mInstaller:Lcom/android/server/pm/Installer;

    move-object v2, p0

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/Settings;->createNewUserLI(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/Installer;ILjava/util/Set;[Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_36

    .line 4727
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V

    .line 4728
    .end local v0    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_16
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 4729
    :try_start_1c
    invoke-virtual {p0, p1}, Lcom/android/server/pm/PackageManagerService;->scheduleWritePackageRestrictions(I)V

    .line 4730
    invoke-virtual {p0, p1}, Lcom/android/server/pm/PackageManagerService;->scheduleWritePackageListLocked(I)V

    .line 4731
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v2

    invoke-virtual {v0, v2, p1}, Lcom/android/server/pm/AppsFilterImpl;->onUserCreated(Lcom/android/server/pm/Computer;I)V

    .line 4732
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_1c .. :try_end_2c} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4733
    return-void

    .line 4732
    :catchall_30
    move-exception v0

    :try_start_31
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 4724
    .restart local v0    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catchall_36
    move-exception v1

    if-eqz v0, :cond_41

    :try_start_39
    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    :goto_41
    throw v1
.end method

.method public deleteExistingPackageAsUser(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;I)V
    .registers 5
    .param p1, "versionedPackage"    # Landroid/content/pm/VersionedPackage;
    .param p2, "observer"    # Landroid/content/pm/IPackageDeleteObserver2;
    .param p3, "userId"    # I

    .line 3480
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/pm/DeletePackageHelper;->deleteExistingPackageAsUser(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;I)V

    .line 3482
    return-void
.end method

.method deleteOatArtifactsOfPackage(Lcom/android/server/pm/Computer;Ljava/lang/String;)J
    .registers 9
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;

    .line 7959
    const-string v0, "PackageManager"

    const-string v1, "Only the system or shell can delete oat artifacts"

    invoke-static {v1}, Lcom/android/server/pm/PackageManagerServiceUtils;->enforceSystemOrRootOrShell(Ljava/lang/String;)V

    .line 7964
    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceUtils;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object v1

    .line 7965
    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v1

    .line 7967
    .local v1, "filteredSnapshot":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const-wide/16 v2, -0x1

    :try_start_11
    invoke-static {}, Lcom/android/server/pm/DexOptHelper;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v4

    invoke-virtual {v4, v1, p2}, Lcom/android/server/art/ArtManagerLocal;->deleteDexoptArtifacts(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/DeleteResult;

    move-result-object v4

    .line 7969
    .local v4, "res":Lcom/android/server/art/model/DeleteResult;
    invoke-virtual {v4}, Lcom/android/server/art/model/DeleteResult;->getFreedBytes()J

    move-result-wide v2
    :try_end_1d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11 .. :try_end_1d} :catch_27
    .catch Ljava/lang/IllegalStateException; {:try_start_11 .. :try_end_1d} :catch_25
    .catchall {:try_start_11 .. :try_end_1d} :catchall_23

    .line 7977
    if-eqz v1, :cond_22

    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    .line 7969
    :cond_22
    return-wide v2

    .line 7963
    .end local v4    # "res":Lcom/android/server/art/model/DeleteResult;
    :catchall_23
    move-exception v0

    goto :goto_47

    .line 7973
    :catch_25
    move-exception v4

    goto :goto_29

    .line 7970
    :catch_27
    move-exception v4

    goto :goto_38

    .line 7973
    :goto_29
    nop

    .line 7974
    .local v4, "e":Ljava/lang/IllegalStateException;
    :try_start_2a
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->wtfStack(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catchall {:try_start_2a .. :try_end_31} :catchall_23

    .line 7975
    nop

    .line 7977
    if-eqz v1, :cond_37

    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    .line 7975
    :cond_37
    return-wide v2

    .line 7970
    .end local v4    # "e":Ljava/lang/IllegalStateException;
    :goto_38
    nop

    .line 7971
    .local v4, "e":Ljava/lang/IllegalArgumentException;
    :try_start_39
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_40
    .catchall {:try_start_39 .. :try_end_40} :catchall_23

    .line 7972
    nop

    .line 7977
    if-eqz v1, :cond_46

    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    .line 7972
    :cond_46
    return-wide v2

    .line 7963
    .end local v4    # "e":Ljava/lang/IllegalArgumentException;
    :goto_47
    if-eqz v1, :cond_51

    :try_start_49
    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_4d

    goto :goto_51

    :catchall_4d
    move-exception v2

    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_51
    :goto_51
    throw v0
.end method

.method public deletePackageVersioned(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;II)V
    .registers 11
    .param p1, "versionedPackage"    # Landroid/content/pm/VersionedPackage;
    .param p2, "observer"    # Landroid/content/pm/IPackageDeleteObserver2;
    .param p3, "userId"    # I
    .param p4, "deleteFlags"    # I

    .line 3486
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageVersionedInternal(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;IIZ)V

    .line 3488
    return-void
.end method

.method deletePackageX(Ljava/lang/String;JIIZ)I
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "versionCode"    # J
    .param p4, "userId"    # I
    .param p5, "deleteFlags"    # I
    .param p6, "removedBySystem"    # Z

    .line 8574
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    const/4 v5, 0x2

    const/4 v6, 0x1

    const-wide/16 v2, -0x1

    const/4 v4, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageX(Ljava/lang/String;JIIZ)I

    move-result v0

    return v0
.end method

.method deletePreloadsFileCache()V
    .registers 4

    .line 4796
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.CLEAR_APP_CACHE"

    const-string v2, "deletePreloadsFileCache"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 4798
    invoke-static {}, Landroid/os/Environment;->getDataPreloadsFileCacheDirectory()Ljava/io/File;

    move-result-object v0

    .line 4799
    .local v0, "dir":Ljava/io/File;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Deleting preloaded file cache "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PackageManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4800
    invoke-static {v0}, Landroid/os/FileUtils;->deleteContents(Ljava/io/File;)Z

    .line 4801
    return-void
.end method

.method enableCompressedPackage(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;)Z
    .registers 4
    .param p1, "stubPkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "stubPs"    # Lcom/android/server/pm/PackageSetting;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 8550
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/InstallPackageHelper;->enableCompressedPackage(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;)Z

    move-result v0

    return v0
.end method

.method ensureSystemPackageName(Lcom/android/server/pm/Computer;Ljava/lang/String;)Ljava/lang/String;
    .registers 10
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 3888
    const/4 v0, 0x0

    if-nez p2, :cond_4

    .line 3889
    return-object v0

    .line 3891
    :cond_4
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 3893
    .local v1, "token":J
    const-wide/32 v3, 0x200000

    const/4 v5, 0x0

    :try_start_c
    invoke-interface {p1, p2, v3, v4, v5}, Lcom/android/server/pm/Computer;->getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;

    move-result-object v3

    if-nez v3, :cond_59

    .line 3895
    nop

    .line 3896
    const-wide/16 v3, 0x0

    invoke-interface {p1, p2, v3, v4, v5}, Lcom/android/server/pm/Computer;->getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 3897
    .local v3, "packageInfo":Landroid/content/pm/PackageInfo;
    if-eqz v3, :cond_34

    .line 3898
    const-string v4, "145981139"

    iget-object v5, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, ""

    filled-new-array {v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v4

    const v5, 0x534e4554

    invoke-static {v5, v4}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    goto :goto_34

    .line 3906
    .end local v3    # "packageInfo":Landroid/content/pm/PackageInfo;
    :catchall_32
    move-exception v0

    goto :goto_5e

    .line 3901
    .restart local v3    # "packageInfo":Landroid/content/pm/PackageInfo;
    :cond_34
    :goto_34
    const-string v4, "PackageManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Missing required system package: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_48

    .line 3902
    const-string v6, ", but found with extended search."

    goto :goto_4a

    :cond_48
    const-string v6, "."

    :goto_4a
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 3901
    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_54
    .catchall {:try_start_c .. :try_end_54} :catchall_32

    .line 3903
    nop

    .line 3906
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3903
    return-object v0

    .line 3906
    .end local v3    # "packageInfo":Landroid/content/pm/PackageInfo;
    :cond_59
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3907
    nop

    .line 3908
    return-object p2

    .line 3906
    :goto_5e
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3907
    throw v0
.end method

.method finishPackageInstall(IZ)V
    .registers 6
    .param p1, "token"    # I
    .param p2, "didLaunch"    # Z

    .line 4879
    const-string v0, "Only the system is allowed to finish installs"

    invoke-static {v0}, Lcom/android/server/pm/PackageManagerServiceUtils;->enforceSystemOrRoot(Ljava/lang/String;)V

    .line 4882
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_1f

    .line 4883
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BM finishing package install for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PackageManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4885
    :cond_1f
    const-wide/32 v0, 0x40000

    const-string/jumbo v2, "restore"

    invoke-static {v0, v1, v2, p1}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 4887
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    .line 4888
    nop

    .line 4887
    const/16 v1, 0x9

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 4889
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 4890
    return-void
.end method

.method forEachInstalledPackage(Lcom/android/server/pm/Computer;Ljava/util/function/Consumer;I)V
    .registers 6
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ">;I)V"
        }
    .end annotation

    .line 7898
    .local p2, "action":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v0, p3, p2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda2;-><init>(ILjava/util/function/Consumer;)V

    .line 7904
    .local v0, "actionWrapped":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    invoke-interface {p1}, Lcom/android/server/pm/Computer;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/android/server/pm/PackageManagerService;->forEachPackageState(Landroid/util/ArrayMap;Ljava/util/function/Consumer;)V

    .line 7905
    return-void
.end method

.method forEachPackage(Lcom/android/server/pm/Computer;Ljava/util/function/Consumer;)V
    .registers 8
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ">;)V"
        }
    .end annotation

    .line 7862
    .local p2, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    nop

    .line 7863
    invoke-interface {p1}, Lcom/android/server/pm/Computer;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v0

    .line 7864
    .local v0, "packageStates":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v1

    .line 7865
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_a
    if-ge v2, v1, :cond_22

    .line 7866
    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 7867
    .local v3, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v4

    if-eqz v4, :cond_1f

    .line 7868
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 7865
    .end local v3    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    :cond_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_22
    nop

    .line 7871
    .end local v2    # "index":I
    return-void
.end method

.method forEachPackageInternal(Lcom/android/server/pm/Computer;Ljava/util/function/Consumer;)V
    .registers 8
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;",
            ">;)V"
        }
    .end annotation

    .line 7875
    .local p2, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;>;"
    nop

    .line 7876
    invoke-interface {p1}, Lcom/android/server/pm/Computer;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v0

    .line 7877
    .local v0, "packageStates":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v1

    .line 7878
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_a
    if-ge v2, v1, :cond_22

    .line 7879
    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 7880
    .local v3, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v4

    if-eqz v4, :cond_1f

    .line 7881
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 7878
    .end local v3    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    :cond_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_22
    nop

    .line 7884
    .end local v2    # "index":I
    return-void
.end method

.method forEachPackageSetting(Ljava/util/function/Consumer;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/pm/PackageSetting;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 7849
    .local p1, "actionLocked":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/pm/PackageSetting;>;"
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 7850
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1}, Lcom/android/server/pm/Settings;->getPackagesLocked()Lcom/android/server/utils/WatchedArrayMap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/utils/WatchedArrayMap;->size()I

    move-result v1

    .line 7851
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_11
    if-ge v2, v1, :cond_27

    .line 7852
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v3}, Lcom/android/server/pm/Settings;->getPackagesLocked()Lcom/android/server/utils/WatchedArrayMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/android/server/utils/WatchedArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/PackageSetting;

    invoke-interface {p1, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 7851
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 7854
    .end local v1    # "size":I
    .end local v2    # "index":I
    :catchall_25
    move-exception v1

    goto :goto_2d

    .line 7851
    .restart local v1    # "size":I
    .restart local v2    # "index":I
    :cond_27
    nop

    .line 7854
    .end local v1    # "size":I
    .end local v2    # "index":I
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_6 .. :try_end_29} :catchall_25

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 7855
    return-void

    .line 7854
    :goto_2d
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_25

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method forEachPackageState(Lcom/android/server/pm/Computer;Ljava/util/function/Consumer;)V
    .registers 4
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            ">;)V"
        }
    .end annotation

    .line 7858
    .local p2, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    invoke-interface {p1}, Lcom/android/server/pm/Computer;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/android/server/pm/PackageManagerService;->forEachPackageState(Landroid/util/ArrayMap;Ljava/util/function/Consumer;)V

    .line 7859
    return-void
.end method

.method public freeAllAppCacheAboveQuota(Ljava/lang/String;)V
    .registers 7
    .param p1, "volumeUuid"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3022
    :try_start_0
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v0
    :try_end_6
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_0 .. :try_end_6} :catch_18

    .line 3026
    .local v0, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mInstaller:Lcom/android/server/pm/Installer;

    const-wide v2, 0x7fffffffffffffffL

    const/16 v4, 0x900

    invoke-virtual {v1, p1, v2, v3, v4}, Lcom/android/server/pm/Installer;->freeCache(Ljava/lang/String;JI)V
    :try_end_12
    .catchall {:try_start_6 .. :try_end_12} :catchall_1b

    .line 3028
    if-eqz v0, :cond_1a

    :try_start_14
    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_17
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_14 .. :try_end_17} :catch_18

    goto :goto_1a

    .end local v0    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catch_18
    move-exception v0

    goto :goto_28

    .line 3029
    :cond_1a
    :goto_1a
    goto :goto_28

    .line 3022
    .restart local v0    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catchall_1b
    move-exception v1

    if-eqz v0, :cond_26

    :try_start_1e
    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_26

    :catchall_22
    move-exception v2

    :try_start_23
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    :goto_26
    nop

    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "volumeUuid":Ljava/lang/String;
    throw v1
    :try_end_28
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_23 .. :try_end_28} :catch_18

    .line 3030
    .end local v0    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "volumeUuid":Ljava/lang/String;
    :goto_28
    return-void
.end method

.method freeCacheForInstallation(ILandroid/content/pm/parsing/PackageLite;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 12
    .param p1, "recommendedInstallLocation"    # I
    .param p2, "pkgLite"    # Landroid/content/pm/parsing/PackageLite;
    .param p3, "resolvedPath"    # Ljava/lang/String;
    .param p4, "mPackageAbiOverride"    # Ljava/lang/String;
    .param p5, "installFlags"    # I

    .line 3063
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mFreeStorageHelper:Lcom/android/server/pm/FreeStorageHelper;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/pm/FreeStorageHelper;->freeCacheForInstallation(ILandroid/content/pm/parsing/PackageLite;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public freeStorage(Ljava/lang/String;JI)V
    .registers 6
    .param p1, "volumeUuid"    # Ljava/lang/String;
    .param p2, "bytes"    # J
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3038
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mFreeStorageHelper:Lcom/android/server/pm/FreeStorageHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/pm/FreeStorageHelper;->freeStorage(Ljava/lang/String;JI)V

    .line 3039
    return-void
.end method

.method public freezePackage(Ljava/lang/String;ILjava/lang/String;ILcom/android/server/pm/InstallRequest;)Lcom/android/server/pm/PackageFreezer;
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "killReason"    # Ljava/lang/String;
    .param p4, "exitInfoReason"    # I
    .param p5, "request"    # Lcom/android/server/pm/InstallRequest;

    .line 4663
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/PackageManagerService;->freezePackage(Ljava/lang/String;ILjava/lang/String;ILcom/android/server/pm/InstallRequest;Z)Lcom/android/server/pm/PackageFreezer;

    move-result-object v0

    return-object v0
.end method

.method public freezePackageForDelete(Ljava/lang/String;IILjava/lang/String;I)Lcom/android/server/pm/PackageFreezer;
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "deleteFlags"    # I
    .param p4, "killReason"    # Ljava/lang/String;
    .param p5, "exitInfoReason"    # I

    .line 4675
    and-int/lit8 v0, p3, 0x8

    if-eqz v0, :cond_b

    .line 4676
    new-instance v0, Lcom/android/server/pm/PackageFreezer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/pm/PackageFreezer;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/InstallRequest;)V

    return-object v0

    .line 4678
    :cond_b
    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p4

    move v6, p5

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/pm/PackageManagerService;->freezePackage(Ljava/lang/String;ILjava/lang/String;ILcom/android/server/pm/InstallRequest;)Lcom/android/server/pm/PackageFreezer;

    move-result-object v0

    return-object v0
.end method

.method getActiveLauncherPackageName(I)Ljava/lang/String;
    .registers 3
    .param p1, "userId"    # I

    .line 8233
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/DefaultAppProvider;->getDefaultHome(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getAppInstallDir()Ljava/io/File;
    .registers 2

    .line 8260
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAppInstallDir:Ljava/io/File;

    return-object v0
.end method

.method getArchivedPackageInternal(Ljava/lang/String;I)Landroid/content/pm/ArchivedPackageParcel;
    .registers 15
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 1517
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1518
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    .line 1520
    .local v6, "binderUid":I
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v7

    .line 1521
    .local v7, "snapshot":Lcom/android/server/pm/Computer;
    const/4 v4, 0x1

    const-string v5, "getArchivedPackage"

    const/4 v3, 0x1

    move-object v0, v7

    move v1, v6

    move v2, p2

    invoke-interface/range {v0 .. v5}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 1524
    new-instance v0, Landroid/content/pm/ArchivedPackageParcel;

    invoke-direct {v0}, Landroid/content/pm/ArchivedPackageParcel;-><init>()V

    .line 1525
    .local v0, "archPkg":Landroid/content/pm/ArchivedPackageParcel;
    iput-object p1, v0, Landroid/content/pm/ArchivedPackageParcel;->packageName:Ljava/lang/String;

    .line 1528
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 1529
    :try_start_22
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v2, p1}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v2

    .line 1530
    .local v2, "ps":Lcom/android/server/pm/PackageSetting;
    const/4 v3, 0x0

    if-nez v2, :cond_33

    .line 1531
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_22 .. :try_end_2c} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v3

    .line 1553
    .end local v2    # "ps":Lcom/android/server/pm/PackageSetting;
    :catchall_30
    move-exception v2

    goto/16 :goto_b8

    .line 1533
    .restart local v2    # "ps":Lcom/android/server/pm/PackageSetting;
    :cond_33
    :try_start_33
    invoke-interface {v2, p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v4

    .line 1534
    .local v4, "psi":Lcom/android/server/pm/pkg/PackageUserStateInternal;
    invoke-interface {v4}, Lcom/android/server/pm/pkg/PackageUserState;->getArchiveState()Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v5

    .line 1535
    .local v5, "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    if-nez v5, :cond_48

    invoke-interface {v4}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v8

    if-nez v8, :cond_48

    .line 1536
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_33 .. :try_end_44} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v3

    .line 1539
    :cond_48
    :try_start_48
    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v3

    iput-object v3, v0, Landroid/content/pm/ArchivedPackageParcel;->signingDetails:Landroid/content/pm/SigningDetails;

    .line 1541
    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v8

    .line 1542
    .local v8, "longVersionCode":J
    const/16 v3, 0x20

    shr-long v10, v8, v3

    long-to-int v3, v10

    iput v3, v0, Landroid/content/pm/ArchivedPackageParcel;->versionCodeMajor:I

    .line 1543
    long-to-int v3, v8

    iput v3, v0, Landroid/content/pm/ArchivedPackageParcel;->versionCode:I

    .line 1545
    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getTargetSdkVersion()I

    move-result v3

    iput v3, v0, Landroid/content/pm/ArchivedPackageParcel;->targetSdkVersion:I

    .line 1548
    nop

    .line 1549
    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->isDefaultToDeviceProtectedStorage()Z

    move-result v3

    .line 1548
    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Landroid/content/pm/ArchivedPackageParcel;->defaultToDeviceProtectedStorage:Ljava/lang/String;

    .line 1550
    nop

    .line 1551
    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->isRequestLegacyExternalStorage()Z

    move-result v3

    .line 1550
    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Landroid/content/pm/ArchivedPackageParcel;->requestLegacyExternalStorage:Ljava/lang/String;

    .line 1552
    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->isUserDataFragile()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Landroid/content/pm/ArchivedPackageParcel;->userDataFragile:Ljava/lang/String;

    .line 1553
    .end local v2    # "ps":Lcom/android/server/pm/PackageSetting;
    .end local v4    # "psi":Lcom/android/server/pm/pkg/PackageUserStateInternal;
    .end local v8    # "longVersionCode":J
    monitor-exit v1
    :try_end_83
    .catchall {:try_start_48 .. :try_end_83} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1556
    if-eqz v5, :cond_91

    .line 1557
    :try_start_88
    invoke-static {v5}, Lcom/android/server/pm/PackageArchiver;->createArchivedActivities(Lcom/android/server/pm/pkg/ArchiveState;)[Landroid/content/pm/ArchivedActivityParcel;

    move-result-object v1

    iput-object v1, v0, Landroid/content/pm/ArchivedPackageParcel;->archivedActivities:[Landroid/content/pm/ArchivedActivityParcel;

    goto :goto_ad

    .line 1569
    :catch_8f
    move-exception v1

    goto :goto_af

    .line 1560
    :cond_91
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-class v2, Landroid/app/ActivityManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 1561
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getLauncherLargeIconSize()I

    move-result v1

    .line 1563
    .local v1, "iconSize":I
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageInstallerService;->mPackageArchiver:Lcom/android/server/pm/PackageArchiver;

    .line 1564
    invoke-virtual {v2, p1, p2}, Lcom/android/server/pm/PackageArchiver;->getLauncherActivityInfos(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v2

    .line 1566
    .local v2, "mainActivities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    invoke-static {v2, v1}, Lcom/android/server/pm/PackageArchiver;->createArchivedActivities(Ljava/util/List;I)[Landroid/content/pm/ArchivedActivityParcel;

    move-result-object v3

    iput-object v3, v0, Landroid/content/pm/ArchivedPackageParcel;->archivedActivities:[Landroid/content/pm/ArchivedActivityParcel;
    :try_end_ad
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_ad} :catch_8f

    .line 1571
    .end local v1    # "iconSize":I
    .end local v2    # "mainActivities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    :goto_ad
    nop

    .line 1573
    return-object v0

    .line 1569
    :goto_af
    nop

    .line 1570
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Package does not have a main activity"

    invoke-direct {v2, v3, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 1553
    .end local v1    # "e":Ljava/lang/Exception;
    .end local v5    # "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    :goto_b8
    :try_start_b8
    monitor-exit v1
    :try_end_b9
    .catchall {:try_start_b8 .. :try_end_b9} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method getCacheDir()Ljava/io/File;
    .registers 2

    .line 8186
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mCacheDir:Ljava/io/File;

    return-object v0
.end method

.method getCoreAndroidApplication()Landroid/content/pm/ApplicationInfo;
    .registers 2

    .line 8348
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mAndroidApplication:Landroid/content/pm/ApplicationInfo;

    return-object v0
.end method

.method getDefParseFlags()I
    .registers 2

    .line 8268
    iget v0, p0, Lcom/android/server/pm/PackageManagerService;->mDefParseFlags:I

    return v0
.end method

.method getDefaultAppProvider()Lcom/android/server/pm/DefaultAppProvider;
    .registers 2

    .line 8182
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    return-object v0
.end method

.method getDefaultBrowser(I)Ljava/lang/String;
    .registers 3
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 8244
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/DefaultAppProvider;->getDefaultBrowser(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDevicePolicyManagementRoleHolderPackageName(I)Ljava/lang/String;
    .registers 3
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 3574
    new-instance v0, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p1}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/pm/PackageManagerService;I)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method getDexManager()Lcom/android/server/pm/dex/DexManager;
    .registers 2

    .line 3173
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    return-object v0
.end method

.method getDexOptHelper()Lcom/android/server/pm/DexOptHelper;
    .registers 2

    .line 3177
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDexOptHelper:Lcom/android/server/pm/DexOptHelper;

    return-object v0
.end method

.method getDisabledPackageSettingForMutation(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 7844
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/Settings;->getDisabledSystemPkgLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    return-object v0
.end method

.method getDynamicCodeLogger()Lcom/android/server/pm/dex/DynamicCodeLogger;
    .registers 2

    .line 3181
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDynamicCodeLogger:Lcom/android/server/pm/dex/DynamicCodeLogger;

    return-object v0
.end method

.method public getHandler()Landroid/os/Handler;
    .registers 2

    .line 1646
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;
    .registers 2

    .line 1639
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInitAppsHelper:Lcom/android/server/pm/InitAppsHelper;

    return-object v0
.end method

.method public getInjector()Lcom/android/server/pm/PackageManagerServiceInjector;
    .registers 2

    .line 1653
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    return-object v0
.end method

.method getInstantAppResolver(Lcom/android/server/pm/Computer;)Landroid/content/ComponentName;
    .registers 18
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2891
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 2892
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x1070070

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 2893
    .local v1, "packageArray":[Ljava/lang/String;
    array-length v2, v1

    const/4 v3, 0x0

    const-string v4, "PackageManager"

    if-nez v2, :cond_23

    sget-boolean v2, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-nez v2, :cond_23

    .line 2894
    sget-boolean v2, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v2, :cond_22

    .line 2895
    const-string v2, "Ephemeral resolver NOT found; empty package list"

    invoke-static {v4, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2897
    :cond_22
    return-object v3

    .line 2900
    :cond_23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 2901
    .local v2, "callingUid":I
    nop

    .line 2904
    sget-boolean v5, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-nez v5, :cond_2f

    const/high16 v5, 0x100000

    goto :goto_30

    :cond_2f
    const/4 v5, 0x0

    :goto_30
    const/high16 v6, 0xc0000

    or-int v15, v5, v6

    .line 2905
    .local v15, "resolveFlags":I
    new-instance v6, Landroid/content/Intent;

    const-string v5, "android.intent.action.RESOLVE_INSTANT_APP_PACKAGE"

    invoke-direct {v6, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2906
    .local v6, "resolverIntent":Landroid/content/Intent;
    int-to-long v8, v15

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v12, -0x1

    move-object/from16 v5, p1

    move v11, v2

    invoke-interface/range {v5 .. v14}, Lcom/android/server/pm/Computer;->queryIntentServicesInternal(Landroid/content/Intent;Ljava/lang/String;JIIIZZ)Ljava/util/List;

    move-result-object v5

    .line 2909
    .local v5, "resolvers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    .line 2910
    .local v7, "N":I
    if-nez v7, :cond_58

    .line 2911
    sget-boolean v8, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v8, :cond_57

    .line 2912
    const-string v8, "Ephemeral resolver NOT found; no matching intent filters"

    invoke-static {v4, v8}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2914
    :cond_57
    return-object v3

    .line 2917
    :cond_58
    new-instance v8, Landroid/util/ArraySet;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 2918
    .local v8, "possiblePackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_62
    if-ge v9, v7, :cond_c8

    .line 2919
    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/pm/ResolveInfo;

    .line 2921
    .local v10, "info":Landroid/content/pm/ResolveInfo;
    iget-object v11, v10, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-nez v11, :cond_6f

    .line 2922
    goto :goto_9d

    .line 2925
    :cond_6f
    iget-object v11, v10, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v11, v11, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 2926
    .local v11, "packageName":Ljava/lang/String;
    invoke-interface {v8, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    const-string v13, ", info:"

    if-nez v12, :cond_a0

    sget-boolean v12, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-nez v12, :cond_a0

    .line 2927
    sget-boolean v12, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v12, :cond_9d

    .line 2928
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Ephemeral resolver not in allowed package list; pkg: "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v4, v12}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2918
    .end local v10    # "info":Landroid/content/pm/ResolveInfo;
    .end local v11    # "packageName":Ljava/lang/String;
    :cond_9d
    :goto_9d
    add-int/lit8 v9, v9, 0x1

    goto :goto_62

    .line 2934
    .restart local v10    # "info":Landroid/content/pm/ResolveInfo;
    .restart local v11    # "packageName":Ljava/lang/String;
    :cond_a0
    sget-boolean v3, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v3, :cond_be

    .line 2935
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Ephemeral resolver found; pkg: "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2938
    :cond_be
    new-instance v3, Landroid/content/ComponentName;

    iget-object v4, v10, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v3, v11, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    .line 2918
    .end local v10    # "info":Landroid/content/pm/ResolveInfo;
    .end local v11    # "packageName":Ljava/lang/String;
    :cond_c8
    nop

    .line 2940
    .end local v9    # "i":I
    sget-boolean v9, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v9, :cond_d2

    .line 2941
    const-string v9, "Ephemeral resolver NOT found"

    invoke-static {v4, v9}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2943
    :cond_d2
    return-object v3
.end method

.method getInstrumentation()Lcom/android/server/utils/WatchedArrayMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Landroid/content/ComponentName;",
            "Lcom/android/internal/pm/pkg/component/ParsedInstrumentation;",
            ">;"
        }
    .end annotation

    .line 8194
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstrumentation:Lcom/android/server/utils/WatchedArrayMap;

    return-object v0
.end method

.method getKnownPackageNamesInternal(Lcom/android/server/pm/Computer;II)[Ljava/lang/String;
    .registers 24
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "knownPackage"    # I
    .param p3, "userId"    # I

    .line 8211
    move-object/from16 v0, p0

    new-instance v15, Lcom/android/server/pm/KnownPackages;

    move-object v1, v15

    iget-object v2, v0, Lcom/android/server/pm/PackageManagerService;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    iget-object v3, v0, Lcom/android/server/pm/PackageManagerService;->mRequiredInstallerPackage:Ljava/lang/String;

    iget-object v4, v0, Lcom/android/server/pm/PackageManagerService;->mRequiredUninstallerPackage:Ljava/lang/String;

    iget-object v5, v0, Lcom/android/server/pm/PackageManagerService;->mSetupWizardPackage:Ljava/lang/String;

    iget-object v6, v0, Lcom/android/server/pm/PackageManagerService;->mRequiredVerifierPackages:[Ljava/lang/String;

    iget-object v7, v0, Lcom/android/server/pm/PackageManagerService;->mDefaultTextClassifierPackage:Ljava/lang/String;

    iget-object v8, v0, Lcom/android/server/pm/PackageManagerService;->mSystemTextClassifierPackageName:Ljava/lang/String;

    iget-object v9, v0, Lcom/android/server/pm/PackageManagerService;->mRequiredPermissionControllerPackage:Ljava/lang/String;

    iget-object v10, v0, Lcom/android/server/pm/PackageManagerService;->mConfiguratorPackage:Ljava/lang/String;

    iget-object v11, v0, Lcom/android/server/pm/PackageManagerService;->mIncidentReportApproverPackage:Ljava/lang/String;

    iget-object v12, v0, Lcom/android/server/pm/PackageManagerService;->mAmbientContextDetectionPackage:Ljava/lang/String;

    iget-object v13, v0, Lcom/android/server/pm/PackageManagerService;->mWearableSensingPackage:Ljava/lang/String;

    iget-object v14, v0, Lcom/android/server/pm/PackageManagerService;->mAppPredictionServicePackage:Ljava/lang/String;

    move-object/from16 v19, v15

    iget-object v15, v0, Lcom/android/server/pm/PackageManagerService;->mRetailDemoPackage:Ljava/lang/String;

    move-object/from16 v16, v15

    iget-object v15, v0, Lcom/android/server/pm/PackageManagerService;->mOverlayConfigSignaturePackage:Ljava/lang/String;

    move-object/from16 v17, v15

    iget-object v15, v0, Lcom/android/server/pm/PackageManagerService;->mRecentsPackage:Ljava/lang/String;

    move-object/from16 v18, v15

    const-string v15, "com.android.companiondevicemanager"

    move-object/from16 v0, v19

    invoke-direct/range {v1 .. v18}, Lcom/android/server/pm/KnownPackages;-><init>(Lcom/android/server/pm/DefaultAppProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 8229
    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/pm/KnownPackages;->getKnownPackageNames(Lcom/android/server/pm/Computer;II)[Ljava/lang/String;

    move-result-object v0

    .line 8211
    return-object v0
.end method

.method getMimeGroupInternal(Lcom/android/server/pm/Computer;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 10
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "mimeGroup"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 7982
    invoke-interface {p1, p2}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 7983
    .local v0, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v0, :cond_b

    .line 7984
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 7987
    :cond_b
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getMimeGroups()Ljava/util/Map;

    move-result-object v1

    .line 7988
    .local v1, "mimeGroups":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-eqz v1, :cond_18

    invoke-interface {v1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    goto :goto_19

    :cond_18
    const/4 v2, 0x0

    .line 7989
    .local v2, "mimeTypes":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_19
    if-eqz v2, :cond_21

    .line 7993
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v3

    .line 7990
    :cond_21
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown MIME group "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " for package "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public getModuleInfo(Ljava/lang/String;I)Landroid/content/pm/ModuleInfo;
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "flags"    # I

    .line 3068
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mModuleInfoProvider:Lcom/android/server/pm/ModuleInfoProvider;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/ModuleInfoProvider;->getModuleInfo(Ljava/lang/String;I)Landroid/content/pm/ModuleInfo;

    move-result-object v0

    return-object v0
.end method

.method getModuleMetadataPackageName()Ljava/lang/String;
    .registers 2

    .line 8256
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mModuleInfoProvider:Lcom/android/server/pm/ModuleInfoProvider;

    invoke-virtual {v0}, Lcom/android/server/pm/ModuleInfoProvider;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOrCreateCompilerPackageStats(Lcom/android/server/pm/pkg/AndroidPackage;)Lcom/android/server/pm/CompilerStats$PackageStats;
    .registers 3
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 7912
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/pm/PackageManagerService;->getOrCreateCompilerPackageStats(Ljava/lang/String;)Lcom/android/server/pm/CompilerStats$PackageStats;

    move-result-object v0

    return-object v0
.end method

.method public getOrCreateCompilerPackageStats(Ljava/lang/String;)Lcom/android/server/pm/CompilerStats$PackageStats;
    .registers 3
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 7916
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mCompilerStats:Lcom/android/server/pm/CompilerStats;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/CompilerStats;->getOrCreatePackageStats(Ljava/lang/String;)Lcom/android/server/pm/CompilerStats$PackageStats;

    move-result-object v0

    return-object v0
.end method

.method getPackageFromComponentString(I)Ljava/lang/String;
    .registers 5
    .param p1, "stringResId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 3874
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 3875
    .local v0, "componentString":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    .line 3876
    return-object v2

    .line 3878
    :cond_e
    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    .line 3879
    .local v1, "component":Landroid/content/ComponentName;
    if-nez v1, :cond_15

    .line 3880
    return-object v2

    .line 3882
    :cond_15
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method getPackageInstallerPackageName()Ljava/lang/String;
    .registers 2

    .line 3108
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mRequiredInstallerPackage:Ljava/lang/String;

    return-object v0
.end method

.method getPackageProperty()Lcom/android/server/pm/PackageProperty;
    .registers 2

    .line 8190
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageProperty:Lcom/android/server/pm/PackageProperty;

    return-object v0
.end method

.method getPackageSettingForMutation(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 7836
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    return-object v0
.end method

.method getPackageUsage()Lcom/android/server/pm/PackageUsage;
    .registers 2

    .line 8252
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageUsage:Lcom/android/server/pm/PackageUsage;

    return-object v0
.end method

.method public getPerUidReadTimeouts(Lcom/android/server/pm/Computer;)[Landroid/os/incremental/PerUidReadTimeouts;
    .registers 3
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 8079
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPerUidReadTimeoutsCache:[Landroid/os/incremental/PerUidReadTimeouts;

    .line 8080
    .local v0, "result":[Landroid/os/incremental/PerUidReadTimeouts;
    if-nez v0, :cond_a

    .line 8081
    invoke-direct {p0, p1}, Lcom/android/server/pm/PackageManagerService;->parsePerUidReadTimeouts(Lcom/android/server/pm/Computer;)[Landroid/os/incremental/PerUidReadTimeouts;

    move-result-object v0

    .line 8082
    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPerUidReadTimeoutsCache:[Landroid/os/incremental/PerUidReadTimeouts;

    .line 8084
    :cond_a
    return-object v0
.end method

.method public getPermissionGroupInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;
    .registers 5
    .param p1, "groupName"    # Ljava/lang/String;
    .param p2, "flags"    # I

    .line 3014
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/permission/PermissionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/permission/PermissionManager;

    .line 3015
    invoke-virtual {v0, p1, p2}, Landroid/permission/PermissionManager;->getPermissionGroupInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;

    move-result-object v0

    .line 3014
    return-object v0
.end method

.method getPlatformPackage()Lcom/android/server/pm/pkg/AndroidPackage;
    .registers 2

    .line 8356
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackage:Lcom/android/server/pm/pkg/AndroidPackage;

    return-object v0
.end method

.method getResolveComponentName()Landroid/content/ComponentName;
    .registers 2

    .line 8178
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mResolveComponentName:Landroid/content/ComponentName;

    return-object v0
.end method

.method getSafeMode()Z
    .registers 2

    .line 8174
    iget-boolean v0, p0, Lcom/android/server/pm/PackageManagerService;->mSafeMode:Z

    return v0
.end method

.method public getSdkSandboxPackageName()Ljava/lang/String;
    .registers 2

    .line 3104
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mRequiredSdkSandboxPackage:Ljava/lang/String;

    return-object v0
.end method

.method getSdkVersion()I
    .registers 2

    .line 8198
    iget v0, p0, Lcom/android/server/pm/PackageManagerService;->mSdkVersion:I

    return v0
.end method

.method getSettingsVersionForPackage(Lcom/android/server/pm/pkg/AndroidPackage;)Lcom/android/server/pm/Settings$VersionInfo;
    .registers 4
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 3467
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isExternalStorage()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 3468
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getVolumeUuid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 3469
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0}, Lcom/android/server/pm/Settings;->getExternalVersion()Lcom/android/server/pm/Settings$VersionInfo;

    move-result-object v0

    return-object v0

    .line 3471
    :cond_17
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getVolumeUuid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/pm/Settings;->findOrCreateVersion(Ljava/lang/String;)Lcom/android/server/pm/Settings$VersionInfo;

    move-result-object v0

    return-object v0

    .line 3474
    :cond_22
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0}, Lcom/android/server/pm/Settings;->getInternalVersion()Lcom/android/server/pm/Settings$VersionInfo;

    move-result-object v0

    return-object v0
.end method

.method getSystemPackageRescanFlagsAndReparseFlags(Ljava/io/File;II)Landroid/util/Pair;
    .registers 11
    .param p1, "scanFile"    # Ljava/io/File;
    .param p2, "systemScanFlags"    # I
    .param p3, "systemParseFlags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "II)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 8386
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInitAppsHelper:Lcom/android/server/pm/InitAppsHelper;

    .line 8387
    invoke-virtual {v0}, Lcom/android/server/pm/InitAppsHelper;->getDirsToScanAsSystem()Ljava/util/List;

    move-result-object v0

    .line 8388
    .local v0, "dirsToScanAsSystem":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/ScanPartition;>;"
    const/4 v1, 0x0

    .line 8389
    .local v1, "reparseFlags":I
    const/4 v2, 0x0

    .line 8390
    .local v2, "rescanFlags":I
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .local v3, "i1":I
    :goto_e
    if-ltz v3, :cond_35

    .line 8391
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/ScanPartition;

    .line 8392
    .local v4, "partition":Lcom/android/server/pm/ScanPartition;
    invoke-virtual {v4, p1}, Landroid/content/pm/PackagePartitions$SystemPartition;->containsPrivApp(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_25

    .line 8393
    move v1, p3

    .line 8394
    const/high16 v5, 0x20000

    or-int/2addr v5, p2

    iget v6, v4, Lcom/android/server/pm/ScanPartition;->scanFlag:I

    or-int v2, v5, v6

    .line 8396
    goto :goto_35

    .line 8398
    :cond_25
    invoke-virtual {v4, p1}, Landroid/content/pm/PackagePartitions$SystemPartition;->containsApp(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_31

    .line 8399
    move v1, p3

    .line 8400
    iget v5, v4, Lcom/android/server/pm/ScanPartition;->scanFlag:I

    or-int v2, p2, v5

    .line 8401
    goto :goto_35

    .line 8398
    :cond_31
    nop

    .line 8390
    .end local v4    # "partition":Lcom/android/server/pm/ScanPartition;
    add-int/lit8 v3, v3, -0x1

    goto :goto_e

    .line 8404
    .end local v3    # "i1":I
    :cond_35
    :goto_35
    new-instance v3, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3
.end method

.method getSystemPackageScanFlags(Ljava/io/File;)I
    .registers 7
    .param p1, "codePath"    # Ljava/io/File;

    .line 8368
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInitAppsHelper:Lcom/android/server/pm/InitAppsHelper;

    .line 8369
    invoke-virtual {v0}, Lcom/android/server/pm/InitAppsHelper;->getDirsToScanAsSystem()Ljava/util/List;

    move-result-object v0

    .line 8370
    .local v0, "dirsToScanAsSystem":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/ScanPartition;>;"
    const/high16 v1, 0x10000

    .line 8371
    .local v1, "scanFlags":I
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_e
    if-ltz v2, :cond_2d

    .line 8372
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/ScanPartition;

    .line 8373
    .local v3, "partition":Lcom/android/server/pm/ScanPartition;
    invoke-virtual {v3, p1}, Landroid/content/pm/PackagePartitions$SystemPartition;->containsFile(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 8374
    iget v4, v3, Lcom/android/server/pm/ScanPartition;->scanFlag:I

    or-int/2addr v1, v4

    .line 8375
    invoke-virtual {v3, p1}, Landroid/content/pm/PackagePartitions$SystemPartition;->containsPrivApp(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 8376
    const/high16 v4, 0x20000

    or-int/2addr v1, v4

    goto :goto_2d

    .line 8373
    :cond_29
    nop

    .line 8371
    .end local v3    # "partition":Lcom/android/server/pm/ScanPartition;
    add-int/lit8 v2, v2, -0x1

    goto :goto_e

    .line 8381
    .end local v2    # "i":I
    :cond_2d
    :goto_2d
    return v1
.end method

.method public getTnServiceEx()Lcom/android/server/pm/ITnPackageManagerServiceEx;
    .registers 2

    .line 1632
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mTnPMSEx:Lcom/android/server/pm/ITnPackageManagerServiceEx;

    return-object v0
.end method

.method getUidForVerifier(Landroid/content/pm/VerifierInfo;)I
    .registers 3
    .param p1, "verifierInfo"    # Landroid/content/pm/VerifierInfo;

    .line 8569
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/InstallPackageHelper;->getUidForVerifier(Landroid/content/pm/VerifierInfo;)I

    move-result v0

    return v0
.end method

.method grantImplicitAccess(Lcom/android/server/pm/Computer;ILandroid/content/Intent;IIZZ)V
    .registers 13
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "intent"    # Landroid/content/Intent;
    .param p4, "recipientAppId"    # I
    .param p5, "visibleUid"    # I
    .param p6, "direct"    # Z
    .param p7, "retainOnUpdate"    # Z

    .line 7922
    invoke-interface {p1, p5}, Lcom/android/server/pm/Computer;->getPackage(I)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    .line 7923
    .local v0, "visiblePackage":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-static {p2, p4}, Landroid/os/UserHandle;->getUid(II)I

    move-result v1

    .line 7924
    .local v1, "recipientUid":I
    if-eqz v0, :cond_10

    invoke-interface {p1, v1}, Lcom/android/server/pm/Computer;->getPackage(I)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v2

    if-nez v2, :cond_11

    :cond_10
    goto :goto_36

    .line 7928
    :cond_11
    nop

    .line 7929
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 7928
    invoke-interface {p1, v2, p2, p5}, Lcom/android/server/pm/Computer;->isInstantAppInternal(Ljava/lang/String;II)Z

    move-result v2

    .line 7931
    .local v2, "instantApp":Z
    if-eqz v2, :cond_2a

    .line 7932
    if-nez p6, :cond_1f

    .line 7936
    return-void

    .line 7938
    :cond_1f
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    .line 7939
    invoke-static {p5}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v4

    .line 7938
    invoke-virtual {v3, p2, p3, p4, v4}, Lcom/android/server/pm/InstantAppRegistry;->grantInstantAccess(ILandroid/content/Intent;II)Z

    move-result v3

    .local v3, "accessGranted":Z
    goto :goto_30

    .line 7941
    .end local v3    # "accessGranted":Z
    :cond_2a
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    invoke-virtual {v3, v1, p5, p7}, Lcom/android/server/pm/AppsFilterImpl;->grantImplicitAccess(IIZ)Z

    move-result v3

    .line 7945
    .restart local v3    # "accessGranted":Z
    :goto_30
    if-eqz v3, :cond_35

    .line 7946
    invoke-static {}, Landroid/app/ApplicationPackageManager;->invalidateGetPackagesForUidCache()V

    .line 7948
    :cond_35
    return-void

    .line 7925
    .end local v2    # "instantApp":Z
    .end local v3    # "accessGranted":Z
    :goto_36
    return-void
.end method

.method handlePackagePostInstall(Lcom/android/server/pm/InstallRequest;Z)V
    .registers 4
    .param p1, "request"    # Lcom/android/server/pm/InstallRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "launchedForRestore"    # Z

    .line 8525
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/InstallPackageHelper;->handlePackagePostInstall(Lcom/android/server/pm/InstallRequest;Z)V

    .line 8526
    return-void
.end method

.method public hasSystemFeature(Ljava/lang/String;I)Z
    .registers 9
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "version"    # I

    .line 3077
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 3078
    .local v0, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 3080
    .local v1, "token":J
    :try_start_8
    iget-boolean v3, p0, Lcom/android/server/pm/PackageManagerService;->mSystemReady:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_1c

    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-static {v3, p1, v0}, Lcom/motorola/internal/security/MotoSecurityUtils;->isFeatureUnavailableForVaultApp(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v3
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_1a

    if-eqz v3, :cond_1c

    .line 3082
    nop

    .line 3085
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3082
    return v4

    .line 3085
    :catchall_1a
    move-exception v3

    goto :goto_31

    :cond_1c
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3086
    nop

    .line 3089
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mAvailableFeatures:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/FeatureInfo;

    .line 3090
    .local v3, "feat":Landroid/content/pm/FeatureInfo;
    if-nez v3, :cond_2b

    .line 3091
    return v4

    .line 3093
    :cond_2b
    iget v5, v3, Landroid/content/pm/FeatureInfo;->version:I

    if-lt v5, p2, :cond_30

    const/4 v4, 0x1

    :cond_30
    return v4

    .line 3085
    .end local v3    # "feat":Landroid/content/pm/FeatureInfo;
    :goto_31
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3086
    throw v3
.end method

.method initPackageTracedLI(Ljava/io/File;II)Lcom/android/server/pm/pkg/AndroidPackage;
    .registers 5
    .param p1, "scanFile"    # Ljava/io/File;
    .param p2, "parseFlags"    # I
    .param p3, "scanFlags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    .line 8539
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/pm/InstallPackageHelper;->initPackageTracedLI(Ljava/io/File;II)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    return-object v0
.end method

.method installExistingPackageAsUser(Ljava/lang/String;IIILjava/util/List;Landroid/content/IntentSender;)Landroid/util/Pair;
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "installFlags"    # I
    .param p4, "installReason"    # I
    .param p5    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "intentSender"    # Landroid/content/IntentSender;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "III",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/IntentSender;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/content/IntentSender;",
            ">;"
        }
    .end annotation

    .line 8534
    .local p5, "allowlistedRestrictedPermissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/pm/InstallPackageHelper;->installExistingPackageAsUser(Ljava/lang/String;IIILjava/util/List;Landroid/content/IntentSender;)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method installPackagesTraced(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/pm/InstallRequest;",
            ">;)V"
        }
    .end annotation

    .line 8554
    .local p1, "requests":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/InstallRequest;>;"
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/InstallPackageHelper;->installPackagesTraced(Ljava/util/List;)V

    .line 8555
    return-void
.end method

.method isCallerVerifier(Lcom/android/server/pm/Computer;I)Z
    .registers 11
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callingUid"    # I

    .line 3491
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 3492
    .local v0, "callingUserId":I
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mRequiredVerifierPackages:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_9
    if-ge v4, v2, :cond_1b

    aget-object v5, v1, v4

    .line 3493
    .local v5, "requiredVerifierPackage":Ljava/lang/String;
    const-wide/16 v6, 0x0

    invoke-interface {p1, v5, v6, v7, v0}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v6

    if-ne p2, v6, :cond_17

    .line 3494
    const/4 v1, 0x1

    return v1

    .line 3493
    :cond_17
    nop

    .line 3492
    .end local v5    # "requiredVerifierPackage":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 3497
    :cond_1b
    return v3
.end method

.method public isDeviceUpgrading()Z
    .registers 3

    .line 2696
    iget-boolean v0, p0, Lcom/android/server/pm/PackageManagerService;->mIsUpgrade:Z

    if-nez v0, :cond_e

    const-string/jumbo v0, "persist.pm.mock-upgrade"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_e
    const/4 v1, 0x1

    :cond_f
    return v1
.end method

.method isExpectingBetter(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 8264
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInitAppsHelper:Lcom/android/server/pm/InitAppsHelper;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/InitAppsHelper;->isExpectingBetter(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isFirstBoot()Z
    .registers 2

    .line 2690
    iget-boolean v0, p0, Lcom/android/server/pm/PackageManagerService;->mFirstBoot:Z

    return v0
.end method

.method isHistoricalPackageUsageAvailable()Z
    .registers 2

    .line 7908
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageUsage:Lcom/android/server/pm/PackageUsage;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageUsage;->isHistoricalPackageUsageAvailable()Z

    move-result v0

    return v0
.end method

.method isOverlayMutable(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 8364
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mOverlayConfig:Lcom/android/internal/content/om/OverlayConfig;

    invoke-virtual {v0, p1}, Lcom/android/internal/content/om/OverlayConfig;->isMutable(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method isPackageDeviceAdmin(Ljava/lang/String;I)Z
    .registers 20
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 3517
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->getDevicePolicyManager()Landroid/app/admin/IDevicePolicyManager;

    move-result-object v3

    .line 3518
    .local v3, "dpm":Landroid/app/admin/IDevicePolicyManager;
    iget-object v0, v1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v4, Landroid/app/admin/DevicePolicyManagerInternal;

    .line 3519
    invoke-virtual {v0, v4}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/app/admin/DevicePolicyManagerInternal;

    .line 3521
    .local v4, "dpmi":Landroid/app/admin/DevicePolicyManagerInternal;
    const/4 v5, 0x0

    if-eqz v3, :cond_7f

    if-eqz v4, :cond_7f

    .line 3522
    :try_start_18
    invoke-interface {v3, v5}, Landroid/app/admin/IDevicePolicyManager;->getDeviceOwnerComponent(Z)Landroid/content/ComponentName;

    move-result-object v0

    .line 3524
    .local v0, "deviceOwnerComponentName":Landroid/content/ComponentName;
    if-nez v0, :cond_20

    const/4 v6, 0x0

    goto :goto_24

    .line 3525
    :cond_20
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    :goto_24
    nop

    .line 3530
    .local v6, "deviceOwnerPackageName":Ljava/lang/String;
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_2d

    .line 3531
    return v8

    .line 3534
    :cond_2d
    iget-object v7, v1, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v7}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v7
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_33} :catch_7b

    .line 3536
    .local v7, "allUsers":[I
    const/4 v9, -0x1

    move/from16 v10, p2

    if-ne v10, v9, :cond_3a

    .line 3537
    move-object v9, v7

    .local v9, "targetUsers":[I
    goto :goto_3e

    .line 3539
    .end local v9    # "targetUsers":[I
    :cond_3a
    :try_start_3a
    filled-new-array/range {p2 .. p2}, [I

    move-result-object v9

    .line 3542
    .restart local v9    # "targetUsers":[I
    :goto_3e
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_3f
    array-length v12, v9

    if-ge v11, v12, :cond_50

    .line 3543
    aget v12, v9, v11

    invoke-interface {v3, v2, v12}, Landroid/app/admin/IDevicePolicyManager;->packageHasActiveAdmins(Ljava/lang/String;I)Z

    move-result v12

    if-eqz v12, :cond_4b

    .line 3544
    return v8

    .line 3542
    :cond_4b
    add-int/lit8 v11, v11, 0x1

    goto :goto_3f

    .line 3563
    .end local v0    # "deviceOwnerComponentName":Landroid/content/ComponentName;
    .end local v6    # "deviceOwnerPackageName":Ljava/lang/String;
    .end local v7    # "allUsers":[I
    .end local v9    # "targetUsers":[I
    .end local v11    # "i":I
    :catch_4e
    move-exception v0

    goto :goto_82

    .line 3542
    .restart local v0    # "deviceOwnerComponentName":Landroid/content/ComponentName;
    .restart local v6    # "deviceOwnerPackageName":Ljava/lang/String;
    .restart local v7    # "allUsers":[I
    .restart local v9    # "targetUsers":[I
    .restart local v11    # "i":I
    :cond_50
    nop

    .line 3552
    .end local v11    # "i":I
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v11

    invoke-interface {v11, v2}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v11

    .line 3553
    .local v11, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v11, :cond_5c

    .line 3554
    return v5

    .line 3556
    :cond_5c
    invoke-interface {v11}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v12

    if-eqz v12, :cond_64

    move-object v12, v7

    goto :goto_65

    :cond_64
    move-object v12, v9

    :goto_65
    array-length v13, v12

    move v14, v5

    :goto_67
    if-ge v14, v13, :cond_81

    aget v15, v12, v14

    .line 3557
    .local v15, "user":I
    invoke-direct {v1, v2, v15}, Lcom/android/server/pm/PackageManagerService;->isDeviceManagementRoleHolder(Ljava/lang/String;I)Z

    move-result v16

    if-eqz v16, :cond_78

    .line 3558
    invoke-virtual {v4, v15}, Landroid/app/admin/DevicePolicyManagerInternal;->isUserOrganizationManaged(I)Z

    move-result v16
    :try_end_75
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_75} :catch_4e

    if-eqz v16, :cond_78

    .line 3559
    return v8

    .line 3556
    .end local v15    # "user":I
    :cond_78
    add-int/lit8 v14, v14, 0x1

    goto :goto_67

    .line 3563
    .end local v0    # "deviceOwnerComponentName":Landroid/content/ComponentName;
    .end local v6    # "deviceOwnerPackageName":Ljava/lang/String;
    .end local v7    # "allUsers":[I
    .end local v9    # "targetUsers":[I
    .end local v11    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    :catch_7b
    move-exception v0

    move/from16 v10, p2

    goto :goto_82

    .line 3521
    :cond_7f
    move/from16 v10, p2

    .line 3564
    :cond_81
    nop

    .line 3565
    :goto_82
    return v5
.end method

.method public isPackageDeviceAdminOnAnyUser(Lcom/android/server/pm/Computer;Ljava/lang/String;)Z
    .registers 7
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;

    .line 3501
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 3502
    .local v0, "callingUid":I
    const-string v1, "android.permission.MANAGE_USERS"

    invoke-interface {p1, v1, v0}, Lcom/android/server/pm/Computer;->checkUidPermission(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_20

    .line 3508
    invoke-interface {p1, v0}, Lcom/android/server/pm/Computer;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1b

    .line 3509
    invoke-interface {p1, p2, v0}, Lcom/android/server/pm/Computer;->isCallerSameApp(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_1b

    .line 3510
    const/4 v1, 0x0

    return v1

    .line 3512
    :cond_1b
    invoke-virtual {p0, p2, v2}, Lcom/android/server/pm/PackageManagerService;->isPackageDeviceAdmin(Ljava/lang/String;I)Z

    move-result v1

    return v1

    .line 3504
    :cond_20
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    const-string v3, "128599183"

    filled-new-array {v3, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x534e4554

    invoke-static {v2, v1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 3505
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "android.permission.MANAGE_USERS permission is required to call this API"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method isPreNMR1Upgrade()Z
    .registers 2

    .line 8360
    iget-boolean v0, p0, Lcom/android/server/pm/PackageManagerService;->mIsPreNMR1Upgrade:Z

    return v0
.end method

.method public isStorageLow()Z
    .registers 5

    .line 4762
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 4765
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v3, Lcom/android/server/storage/DeviceStorageMonitorInternal;

    invoke-virtual {v2, v3}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/storage/DeviceStorageMonitorInternal;

    .line 4766
    .local v2, "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    if-eqz v2, :cond_1a

    .line 4767
    invoke-interface {v2}, Lcom/android/server/storage/DeviceStorageMonitorInternal;->isMemoryLow()Z

    move-result v3
    :try_end_14
    .catchall {:try_start_4 .. :try_end_14} :catchall_18

    .line 4772
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4767
    return v3

    .line 4772
    .end local v2    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    :catchall_18
    move-exception v2

    goto :goto_20

    .line 4769
    .restart local v2    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    :cond_1a
    nop

    .line 4772
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4769
    const/4 v3, 0x0

    return v3

    .line 4772
    .end local v2    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    :goto_20
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4773
    throw v2
.end method

.method isSystemReady()Z
    .registers 2

    .line 8352
    iget-boolean v0, p0, Lcom/android/server/pm/PackageManagerService;->mSystemReady:Z

    return v0
.end method

.method isUserRestricted(ILjava/lang/String;)Z
    .registers 6
    .param p1, "userId"    # I
    .param p2, "restrictionKey"    # Ljava/lang/String;

    .line 3308
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/UserManagerService;->getUserRestrictions(I)Landroid/os/Bundle;

    move-result-object v0

    .line 3309
    .local v0, "restrictions":Landroid/os/Bundle;
    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 3310
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User is restricted: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PackageManager"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3311
    const/4 v1, 0x1

    return v1

    .line 3313
    :cond_25
    return v1
.end method

.method killApplication(Ljava/lang/String;IILjava/lang/String;I)V
    .registers 15
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "appId"    # I
    .param p3, "userId"    # I
    .param p4, "reason"    # Ljava/lang/String;
    .param p5, "exitInfoReason"    # I

    .line 3244
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3246
    .local v0, "token":J
    :try_start_4
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v2
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_14

    .line 3247
    .local v2, "am":Landroid/app/IActivityManager;
    if-eqz v2, :cond_17

    .line 3249
    move-object v3, v2

    move-object v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    move v8, p5

    :try_start_10
    invoke-interface/range {v3 .. v8}, Landroid/app/IActivityManager;->killApplication(Ljava/lang/String;IILjava/lang/String;I)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    .line 3251
    goto :goto_17

    .line 3254
    .end local v2    # "am":Landroid/app/IActivityManager;
    :catchall_14
    move-exception v2

    goto :goto_1c

    .line 3250
    .restart local v2    # "am":Landroid/app/IActivityManager;
    :catch_16
    move-exception v3

    .line 3254
    .end local v2    # "am":Landroid/app/IActivityManager;
    :cond_17
    :goto_17
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3255
    nop

    .line 3256
    return-void

    .line 3254
    :goto_1c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3255
    throw v2
.end method

.method killApplication(Ljava/lang/String;ILjava/lang/String;I)V
    .registers 11
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "appId"    # I
    .param p3, "reason"    # Ljava/lang/String;
    .param p4, "exitInfoReason"    # I

    .line 3236
    const/4 v3, -0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/pm/PackageManagerService;->killApplication(Ljava/lang/String;IILjava/lang/String;I)V

    .line 3237
    return-void
.end method

.method killApplicationSync(Ljava/lang/String;IILjava/lang/String;I)V
    .registers 14
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "appId"    # I
    .param p3, "userId"    # I
    .param p4, "reason"    # Ljava/lang/String;
    .param p5, "exitInfoReason"    # I

    .line 3260
    const-class v0, Landroid/app/ActivityManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManagerInternal;

    .line 3261
    .local v0, "mAmi":Landroid/app/ActivityManagerInternal;
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {v1}, Ljava/lang/Thread;->holdsLock(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    if-nez v0, :cond_13

    :cond_12
    goto :goto_37

    .line 3266
    :cond_13
    new-instance v1, Lcom/android/server/pm/KillAppBlocker;

    invoke-direct {v1}, Lcom/android/server/pm/KillAppBlocker;-><init>()V

    move-object v7, v1

    .line 3268
    .local v7, "blocker":Lcom/android/server/pm/KillAppBlocker;
    :try_start_19
    invoke-virtual {v7}, Lcom/android/server/pm/KillAppBlocker;->register()V

    .line 3269
    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Landroid/app/ActivityManagerInternal;->killApplicationSync(Ljava/lang/String;IILjava/lang/String;I)V

    .line 3270
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v7, v0, v1, v2, p1}, Lcom/android/server/pm/KillAppBlocker;->waitAppProcessGone(Landroid/app/ActivityManagerInternal;Lcom/android/server/pm/Computer;Lcom/android/server/pm/UserManagerService;Ljava/lang/String;)V
    :try_end_2e
    .catchall {:try_start_19 .. :try_end_2e} :catchall_32

    .line 3272
    invoke-virtual {v7}, Lcom/android/server/pm/KillAppBlocker;->unregister()V

    .line 3273
    goto :goto_41

    .line 3272
    :catchall_32
    move-exception v1

    invoke-virtual {v7}, Lcom/android/server/pm/KillAppBlocker;->unregister()V

    .line 3273
    throw v1

    .line 3263
    .end local v7    # "blocker":Lcom/android/server/pm/KillAppBlocker;
    :goto_37
    const-string v1, "PackageManager"

    const-string v2, "Holds PM\'s lock, unable kill application synchronized"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3264
    invoke-virtual/range {p0 .. p5}, Lcom/android/server/pm/PackageManagerService;->killApplication(Ljava/lang/String;IILjava/lang/String;I)V

    .line 3275
    :goto_41
    return-void
.end method

.method markPackageAsArchivedIfNeeded(Lcom/android/server/pm/PackageSetting;Landroid/content/pm/ArchivedPackageParcel;Landroid/util/SparseArray;[I)V
    .registers 11
    .param p1, "pkgSetting"    # Lcom/android/server/pm/PackageSetting;
    .param p2, "archivePackage"    # Landroid/content/pm/ArchivedPackageParcel;
    .param p4, "userIds"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/PackageSetting;",
            "Landroid/content/pm/ArchivedPackageParcel;",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;[I)V"
        }
    .end annotation

    .line 1579
    .local p3, "responsibleInstallerTitles":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    if-eqz p1, :cond_f

    if-eqz p2, :cond_f

    iget-object v0, p2, Landroid/content/pm/ArchivedPackageParcel;->archivedActivities:[Landroid/content/pm/ArchivedActivityParcel;

    if-eqz v0, :cond_f

    if-eqz p3, :cond_f

    if-eqz p4, :cond_f

    array-length v0, p4

    if-nez v0, :cond_10

    :cond_f
    goto :goto_5f

    .line 1587
    :cond_10
    nop

    .line 1589
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/server/pm/PackageSetting;->setPkg(Lcom/android/server/pm/pkg/AndroidPackage;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    .line 1591
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/pm/PackageSetting;->setPendingRestore(Z)Lcom/android/server/pm/PackageSetting;

    .line 1592
    array-length v0, p4

    const/4 v1, 0x0

    move v2, v1

    :goto_1d
    if-ge v2, v0, :cond_2c

    aget v3, p4, v2

    .line 1594
    .local v3, "userId":I
    nop

    .line 1595
    invoke-virtual {p1, v3}, Lcom/android/server/pm/PackageSetting;->modifyUserState(I)Lcom/android/server/pm/pkg/PackageUserStateImpl;

    move-result-object v4

    .line 1596
    invoke-virtual {v4, v1}, Lcom/android/server/pm/pkg/PackageUserStateImpl;->setInstalled(Z)Lcom/android/server/pm/pkg/PackageUserStateImpl;

    .line 1592
    .end local v3    # "userId":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 1599
    :cond_2c
    invoke-static {p1}, Lcom/android/server/pm/PackageArchiver;->getResponsibleInstallerPackage(Lcom/android/server/pm/pkg/PackageStateInternal;)Ljava/lang/String;

    move-result-object v0

    .line 1602
    .local v0, "responsibleInstallerPackage":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 1603
    const-string v1, "PackageManager"

    const-string v2, "Can\'t create archive state: responsible installer is empty"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1604
    return-void

    .line 1606
    :cond_3e
    array-length v2, p4

    :goto_3f
    if-ge v1, v2, :cond_5e

    aget v3, p4, v1

    .line 1607
    .restart local v3    # "userId":I
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageInstallerService;->mPackageArchiver:Lcom/android/server/pm/PackageArchiver;

    .line 1609
    invoke-virtual {p3, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1607
    invoke-virtual {v4, p2, v3, v0, v5}, Lcom/android/server/pm/PackageArchiver;->createArchiveState(Landroid/content/pm/ArchivedPackageParcel;ILjava/lang/String;Ljava/lang/String;)Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v4

    .line 1610
    .local v4, "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    if-eqz v4, :cond_5b

    .line 1611
    nop

    .line 1612
    invoke-virtual {p1, v3}, Lcom/android/server/pm/PackageSetting;->modifyUserState(I)Lcom/android/server/pm/pkg/PackageUserStateImpl;

    move-result-object v5

    .line 1613
    invoke-virtual {v5, v4}, Lcom/android/server/pm/pkg/PackageUserStateImpl;->setArchiveState(Lcom/android/server/pm/pkg/ArchiveState;)Lcom/android/server/pm/pkg/PackageUserStateImpl;

    .line 1606
    .end local v3    # "userId":I
    .end local v4    # "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    :cond_5b
    add-int/lit8 v1, v1, 0x1

    goto :goto_3f

    .line 1616
    :cond_5e
    return-void

    .line 1583
    .end local v0    # "responsibleInstallerPackage":Ljava/lang/String;
    :goto_5f
    return-void
.end method

.method notifyComponentUsed(Lcom/android/server/pm/Computer;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 11
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .param p4, "recentCallingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "debugInfo"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 5005
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 5006
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1, p2}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v1

    .line 5008
    .local v1, "pkgSetting":Lcom/android/server/pm/PackageSetting;
    if-nez v1, :cond_15

    .line 5009
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_13

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 5017
    .end local v1    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    :catchall_13
    move-exception v1

    goto :goto_4f

    .line 5011
    .restart local v1    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    :cond_15
    :try_start_15
    invoke-interface {v1, p3}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageUserState;->isQuarantined()Z

    move-result v2

    if-eqz v2, :cond_45

    .line 5012
    const-string v2, "PackageManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Component is quarantined+suspended but being used: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " by "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", debugInfo: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5017
    .end local v1    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    :cond_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_15 .. :try_end_46} :catchall_13

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 5018
    nop

    .line 5019
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/android/server/pm/PackageManagerService;->setPackageStoppedState(Lcom/android/server/pm/Computer;Ljava/lang/String;ZI)V

    .line 5021
    return-void

    .line 5017
    :goto_4f
    :try_start_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_13

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method notifyFirstLaunch(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "installerPackage"    # Ljava/lang/String;
    .param p3, "userId"    # I

    .line 3433
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3463
    return-void
.end method

.method notifyInstallObserver(Lcom/android/server/pm/InstallRequest;)V
    .registers 7
    .param p1, "request"    # Lcom/android/server/pm/InstallRequest;

    .line 1333
    invoke-virtual {p1}, Lcom/android/server/pm/InstallRequest;->getObserver()Landroid/content/pm/IPackageInstallObserver2;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 1335
    :try_start_6
    invoke-static {p1}, Lcom/android/server/pm/PackageManagerService;->extrasForInstallResult(Lcom/android/server/pm/InstallRequest;)Landroid/os/Bundle;

    move-result-object v0

    .line 1336
    .local v0, "extras":Landroid/os/Bundle;
    invoke-virtual {p1}, Lcom/android/server/pm/InstallRequest;->getObserver()Landroid/content/pm/IPackageInstallObserver2;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/server/pm/InstallRequest;->getName()Ljava/lang/String;

    move-result-object v2

    .line 1337
    invoke-virtual {p1}, Lcom/android/server/pm/InstallRequest;->getReturnCode()I

    move-result v3

    invoke-virtual {p1}, Lcom/android/server/pm/InstallRequest;->getReturnMsg()Ljava/lang/String;

    move-result-object v4

    .line 1336
    invoke-interface {v1, v2, v3, v4, v0}, Landroid/content/pm/IPackageInstallObserver2;->onPackageInstalled(Ljava/lang/String;ILjava/lang/String;Landroid/os/Bundle;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_1d} :catch_1e

    .line 1340
    .end local v0    # "extras":Landroid/os/Bundle;
    goto :goto_26

    .line 1338
    :catch_1e
    move-exception v0

    .line 1339
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "PackageManager"

    const-string v2, "Observer no longer exists."

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1342
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_26
    :goto_26
    return-void
.end method

.method notifyInstallObserver(Ljava/lang/String;Z)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "killApp"    # Z

    .line 1324
    if-eqz p2, :cond_b

    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPendingKillInstallObservers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/InstallRequest;

    goto :goto_13

    .line 1325
    :cond_b
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mNoKillInstallObservers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/InstallRequest;

    :goto_13
    nop

    .line 1327
    .local v0, "installRequest":Lcom/android/server/pm/InstallRequest;
    if-eqz v0, :cond_19

    .line 1328
    invoke-virtual {p0, v0}, Lcom/android/server/pm/PackageManagerService;->notifyInstallObserver(Lcom/android/server/pm/InstallRequest;)V

    .line 1330
    :cond_19
    return-void
.end method

.method notifyInstantAppPackageInstalled(Ljava/lang/String;[I)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "newUsers"    # [I

    .line 8477
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/server/pm/InstantAppRegistry;->onPackageInstalled(Lcom/android/server/pm/Computer;Ljava/lang/String;[I)V

    .line 8478
    return-void
.end method

.method public notifyPackageAdded(Ljava/lang/String;I)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 3279
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageObserverHelper:Lcom/android/server/pm/PackageObserverHelper;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/PackageObserverHelper;->notifyAdded(Ljava/lang/String;I)V

    .line 3282
    :try_start_5
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mTnPMSEx:Lcom/android/server/pm/ITnPackageManagerServiceEx;

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-interface {v0, v1, p1}, Lcom/android/server/pm/ITnPackageManagerServiceEx;->onPackagedChangedForXts(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/AbstractMethodError; {:try_start_5 .. :try_end_c} :catch_d

    .line 3285
    goto :goto_16

    .line 3283
    :catch_d
    move-exception v0

    .line 3284
    .local v0, "e":Ljava/lang/AbstractMethodError;
    const-string v1, "PackageManager"

    const-string/jumbo v2, "need implement the abstract method: onPackagedChangedForXts"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3287
    .end local v0    # "e":Ljava/lang/AbstractMethodError;
    :goto_16
    return-void
.end method

.method public notifyPackageChanged(Ljava/lang/String;I)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 3291
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageObserverHelper:Lcom/android/server/pm/PackageObserverHelper;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/PackageObserverHelper;->notifyChanged(Ljava/lang/String;I)V

    .line 3292
    return-void
.end method

.method public notifyPackageRemoved(Ljava/lang/String;I)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 3296
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageObserverHelper:Lcom/android/server/pm/PackageObserverHelper;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/PackageObserverHelper;->notifyRemoved(Ljava/lang/String;I)V

    .line 3297
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    invoke-static {v0, p1}, Landroid/content/pm/UserPackage;->removeFromCache(ILjava/lang/String;)V

    .line 3300
    :try_start_c
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mTnPMSEx:Lcom/android/server/pm/ITnPackageManagerServiceEx;

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-interface {v0, v1, p1}, Lcom/android/server/pm/ITnPackageManagerServiceEx;->onPackagedChangedForXts(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/lang/AbstractMethodError; {:try_start_c .. :try_end_13} :catch_14

    .line 3303
    goto :goto_1d

    .line 3301
    :catch_14
    move-exception v0

    .line 3302
    .local v0, "e":Ljava/lang/AbstractMethodError;
    const-string v1, "PackageManager"

    const-string/jumbo v2, "need implement the abstract method: onPackagedChangedForXts "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3305
    .end local v0    # "e":Ljava/lang/AbstractMethodError;
    :goto_1d
    return-void
.end method

.method onNewUserCreated(IZ)V
    .registers 5
    .param p1, "userId"    # I
    .param p2, "convertedFromPreCreated"    # Z

    .line 4736
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    if-eqz v0, :cond_28

    .line 4737
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onNewUserCreated(id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", convertedFromPreCreated="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PackageManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4740
    :cond_28
    if-eqz p2, :cond_30

    invoke-direct {p0, p1}, Lcom/android/server/pm/PackageManagerService;->readPermissionStateForUser(I)Z

    move-result v0

    if-nez v0, :cond_46

    .line 4741
    :cond_30
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-interface {v0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->onUserCreated(I)V

    .line 4742
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLegacyPermissionManager:Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;

    invoke-interface {v0, p1}, Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;->grantDefaultPermissions(I)V

    .line 4743
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->setDefaultPermissionGrantFingerprint(Ljava/lang/String;I)V

    .line 4744
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    invoke-interface {v0, p1}, Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;->clearUser(I)V

    .line 4746
    :cond_46
    return-void
.end method

.method public performFstrimIfNeeded()V
    .registers 2

    .line 3154
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mFreeStorageHelper:Lcom/android/server/pm/FreeStorageHelper;

    invoke-virtual {v0}, Lcom/android/server/pm/FreeStorageHelper;->performFstrimIfNeeded()V

    .line 3155
    return-void
.end method

.method public queryIntentReceivers(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JI)Landroid/content/pm/ParceledListSlice;
    .registers 16
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "flags"    # J
    .param p6, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Landroid/content/Intent;",
            "Ljava/lang/String;",
            "JI)",
            "Landroid/content/pm/ParceledListSlice<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 3133
    new-instance v0, Landroid/content/pm/ParceledListSlice;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveIntentHelper:Lcom/android/server/pm/ResolveIntentHelper;

    .line 3134
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v8

    .line 3133
    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    move v7, p6

    invoke-virtual/range {v1 .. v8}, Lcom/android/server/pm/ResolveIntentHelper;->queryIntentReceiversInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JII)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/pm/ParceledListSlice;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public reconcileSdkData(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IIILjava/lang/String;I)V
    .registers 16
    .param p1, "volumeUuid"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userId"    # I
    .param p5, "appId"    # I
    .param p6, "previousAppId"    # I
    .param p7, "seInfo"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p8, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;III",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8489
    .local p3, "subDirNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move v3, p4

    move v4, p5

    move-object v5, p7

    move v6, p8

    invoke-static/range {v0 .. v6}, Lcom/android/server/pm/Installer;->buildReconcileSdkDataArgs(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IILjava/lang/String;I)Landroid/os/ReconcileSdkDataArgs;

    move-result-object v0

    .line 8492
    .local v0, "args":Landroid/os/ReconcileSdkDataArgs;
    iput p6, v0, Landroid/os/ReconcileSdkDataArgs;->previousAppId:I

    .line 8493
    :try_start_d
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v1
    :try_end_13
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_d .. :try_end_13} :catch_1e

    .line 8494
    .local v1, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_13
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mInstaller:Lcom/android/server/pm/Installer;

    invoke-virtual {v2, v0}, Lcom/android/server/pm/Installer;->reconcileSdkData(Landroid/os/ReconcileSdkDataArgs;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_22

    .line 8495
    if-eqz v1, :cond_20

    :try_start_1a
    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_1d
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_1a .. :try_end_1d} :catch_1e

    goto :goto_20

    .end local v1    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catch_1e
    move-exception v1

    goto :goto_2f

    .line 8497
    :cond_20
    :goto_20
    nop

    .line 8498
    return-void

    .line 8493
    .restart local v1    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catchall_22
    move-exception v2

    if-eqz v1, :cond_2d

    :try_start_25
    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2d

    :catchall_29
    move-exception v3

    :try_start_2a
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2d
    :goto_2d
    nop

    .end local v0    # "args":Landroid/os/ReconcileSdkDataArgs;
    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "volumeUuid":Ljava/lang/String;
    .end local p2    # "packageName":Ljava/lang/String;
    .end local p3    # "subDirNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p4    # "userId":I
    .end local p5    # "appId":I
    .end local p6    # "previousAppId":I
    .end local p7    # "seInfo":Ljava/lang/String;
    .end local p8    # "flags":I
    throw v2
    :try_end_2f
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_2a .. :try_end_2f} :catch_1e

    .line 8495
    .end local v1    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local v0    # "args":Landroid/os/ReconcileSdkDataArgs;
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "volumeUuid":Ljava/lang/String;
    .restart local p2    # "packageName":Ljava/lang/String;
    .restart local p3    # "subDirNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p4    # "userId":I
    .restart local p5    # "appId":I
    .restart local p6    # "previousAppId":I
    .restart local p7    # "seInfo":Ljava/lang/String;
    .restart local p8    # "flags":I
    :goto_2f
    nop

    .line 8496
    .local v1, "e":Lcom/android/server/pm/Installer$InstallerException;
    new-instance v2, Ljava/io/IOException;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public recordInitialState()Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 8413
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPackageStateMutator:Lcom/android/server/pm/pkg/mutate/PackageStateMutator;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mChangedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;

    invoke-virtual {v1}, Lcom/android/server/pm/ChangedPackagesTracker;->getSequenceNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/pm/pkg/mutate/PackageStateMutator;->initialState(I)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;

    move-result-object v0

    return-object v0
.end method

.method removeAllDistractingPackageRestrictions(Lcom/android/server/pm/Computer;I)V
    .registers 5
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 3392
    invoke-interface {p1}, Lcom/android/server/pm/Computer;->getAllAvailablePackageNames()[Ljava/lang/String;

    move-result-object v0

    .line 3393
    .local v0, "allPackages":[Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mDistractingPackageHelper:Lcom/android/server/pm/DistractingPackageHelper;

    invoke-virtual {v1, p1, v0, p2}, Lcom/android/server/pm/DistractingPackageHelper;->removeDistractingPackageRestrictions(Lcom/android/server/pm/Computer;[Ljava/lang/String;I)V

    .line 3395
    return-void
.end method

.method removeCodePath(Ljava/io/File;)V
    .registers 3
    .param p1, "codePath"    # Ljava/io/File;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 8508
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/RemovePackageHelper;->removeCodePath(Ljava/io/File;)V

    .line 8509
    return-void
.end method

.method requestChecksumsInternal(Lcom/android/server/pm/Computer;Ljava/lang/String;ZIILjava/util/List;Landroid/content/pm/IOnChecksumsReadyListener;ILjava/util/concurrent/Executor;Landroid/os/Handler;)V
    .registers 28
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "includeSplits"    # Z
    .param p4, "optional"    # I
    .param p5, "required"    # I
    .param p6, "trustedInstallers"    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "onChecksumsReadyListener"    # Landroid/content/pm/IOnChecksumsReadyListener;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p8, "userId"    # I
    .param p9, "executor"    # Ljava/util/concurrent/Executor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p10, "handler"    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1424
    move-object/from16 v6, p2

    invoke-static/range {p2 .. p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1425
    invoke-static/range {p7 .. p7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1426
    invoke-static/range {p9 .. p9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1427
    invoke-static/range {p10 .. p10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1429
    nop

    .line 1430
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    .line 1429
    const-wide/16 v2, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v5, p8

    invoke-interface/range {v0 .. v5}, Lcom/android/server/pm/Computer;->getApplicationInfoInternal(Ljava/lang/String;JII)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 1431
    .local v0, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v0, :cond_99

    .line 1435
    move-object/from16 v1, p1

    move/from16 v2, p8

    invoke-interface {v1, v6, v2}, Lcom/android/server/pm/Computer;->getInstallSourceInfo(Ljava/lang/String;I)Landroid/content/pm/InstallSourceInfo;

    move-result-object v3

    .line 1438
    .local v3, "installSourceInfo":Landroid/content/pm/InstallSourceInfo;
    if-eqz v3, :cond_3c

    .line 1439
    invoke-virtual {v3}, Landroid/content/pm/InstallSourceInfo;->getInitiatingPackageName()Ljava/lang/String;

    move-result-object v4

    .line 1440
    .local v4, "initiatingPackageName":Ljava/lang/String;
    invoke-static {v4}, Lcom/android/server/pm/PackageManagerServiceUtils;->isInstalledByAdb(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_37

    .line 1441
    move-object v5, v4

    .local v5, "installerPackageName":Ljava/lang/String;
    goto :goto_3b

    .line 1443
    .end local v5    # "installerPackageName":Ljava/lang/String;
    :cond_37
    invoke-virtual {v3}, Landroid/content/pm/InstallSourceInfo;->getInstallingPackageName()Ljava/lang/String;

    move-result-object v5

    .line 1445
    .end local v4    # "initiatingPackageName":Ljava/lang/String;
    .restart local v5    # "installerPackageName":Ljava/lang/String;
    :goto_3b
    goto :goto_3d

    .line 1446
    .end local v5    # "installerPackageName":Ljava/lang/String;
    :cond_3c
    const/4 v5, 0x0

    .line 1449
    .restart local v5    # "installerPackageName":Ljava/lang/String;
    :goto_3d
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1452
    .local v4, "filesToChecksum":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/io/File;>;>;"
    new-instance v7, Ljava/io/File;

    iget-object v8, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x0

    invoke-static {v8, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1455
    if-eqz p3, :cond_74

    iget-object v7, v0, Landroid/content/pm/ApplicationInfo;->splitNames:[Ljava/lang/String;

    if-eqz v7, :cond_74

    .line 1456
    const/4 v7, 0x0

    .local v7, "i":I
    iget-object v9, v0, Landroid/content/pm/ApplicationInfo;->splitNames:[Ljava/lang/String;

    array-length v9, v9

    .local v9, "size":I
    :goto_5b
    if-ge v7, v9, :cond_74

    .line 1457
    iget-object v10, v0, Landroid/content/pm/ApplicationInfo;->splitNames:[Ljava/lang/String;

    aget-object v10, v10, v7

    new-instance v11, Ljava/io/File;

    iget-object v12, v0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    aget-object v12, v12, v7

    invoke-direct {v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v10, v11}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1456
    add-int/lit8 v7, v7, 0x1

    goto :goto_5b

    .line 1462
    .end local v7    # "i":I
    .end local v9    # "size":I
    :cond_74
    if-eqz p6, :cond_7c

    invoke-static/range {p6 .. p6}, Lcom/android/server/pm/PackageManagerService;->decodeCertificates(Ljava/util/List;)[Ljava/security/cert/Certificate;

    move-result-object v7

    move-object v14, v7

    goto :goto_7d

    .line 1463
    :cond_7c
    move-object v14, v8

    :goto_7d
    nop

    .line 1465
    .local v14, "trustedCerts":[Ljava/security/cert/Certificate;
    new-instance v15, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda65;

    move-object v7, v15

    move-object/from16 v8, p0

    move-object/from16 v9, p10

    move-object v10, v4

    move/from16 v11, p4

    move/from16 v12, p5

    move-object v13, v5

    move-object/from16 v16, v0

    move-object v0, v15

    .end local v0    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    .local v16, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    move-object/from16 v15, p7

    invoke-direct/range {v7 .. v15}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda65;-><init>(Lcom/android/server/pm/PackageManagerService;Landroid/os/Handler;Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;)V

    move-object/from16 v7, p9

    invoke-interface {v7, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 1474
    return-void

    .line 1432
    .end local v3    # "installSourceInfo":Landroid/content/pm/InstallSourceInfo;
    .end local v4    # "filesToChecksum":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/io/File;>;>;"
    .end local v5    # "installerPackageName":Ljava/lang/String;
    .end local v14    # "trustedCerts":[Ljava/security/cert/Certificate;
    .end local v16    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    .restart local v0    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    :cond_99
    move-object/from16 v16, v0

    .end local v0    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    .restart local v16    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    new-instance v0, Landroid/os/ParcelableException;

    new-instance v3, Landroid/content/pm/PackageManager$NameNotFoundException;

    invoke-direct {v3, v6}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v3}, Landroid/os/ParcelableException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public requestFileChecksums(Ljava/io/File;Ljava/lang/String;IILjava/util/List;Landroid/content/pm/IOnChecksumsReadyListener;)V
    .registers 22
    .param p1, "file"    # Ljava/io/File;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "installerPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "optional"    # I
    .param p4, "required"    # I
    .param p5, "trustedInstallers"    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "onChecksumsReadyListener"    # Landroid/content/pm/IOnChecksumsReadyListener;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 1396
    move-object v9, p0

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 1400
    iget-object v0, v9, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getBackgroundExecutor()Ljava/util/concurrent/Executor;

    move-result-object v10

    .line 1401
    .local v10, "executor":Ljava/util/concurrent/Executor;
    iget-object v0, v9, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v11

    .line 1402
    .local v11, "handler":Landroid/os/Handler;
    const/4 v0, 0x0

    if-eqz p5, :cond_1c

    invoke-static/range {p5 .. p5}, Lcom/android/server/pm/PackageManagerService;->decodeCertificates(Ljava/util/List;)[Ljava/security/cert/Certificate;

    move-result-object v1

    move-object v7, v1

    goto :goto_1d

    .line 1403
    :cond_1c
    move-object v7, v0

    :goto_1d
    nop

    .line 1405
    .local v7, "trustedCerts":[Ljava/security/cert/Certificate;
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v12, v1

    .line 1406
    .local v12, "filesToChecksum":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/io/File;>;>;"
    move-object/from16 v13, p1

    invoke-static {v0, v13}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1408
    new-instance v14, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda11;

    move-object v0, v14

    move-object v1, p0

    move-object v2, v11

    move-object v3, v12

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p2

    move-object/from16 v8, p6

    invoke-direct/range {v0 .. v8}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/pm/PackageManagerService;Landroid/os/Handler;Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;)V

    invoke-interface {v10, v14}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 1417
    return-void

    .line 1397
    .end local v7    # "trustedCerts":[Ljava/security/cert/Certificate;
    .end local v10    # "executor":Ljava/util/concurrent/Executor;
    .end local v11    # "handler":Landroid/os/Handler;
    .end local v12    # "filesToChecksum":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/io/File;>;>;"
    :cond_43
    move-object/from16 v13, p1

    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method requestInstantAppResolutionPhaseTwo(Landroid/content/pm/AuxiliaryResolveInfo;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/os/Bundle;I)V
    .registers 25
    .param p1, "responseObj"    # Landroid/content/pm/AuxiliaryResolveInfo;
    .param p2, "origIntent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "callingPackage"    # Ljava/lang/String;
    .param p5, "callingFeatureId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "isRequesterInstantApp"    # Z
    .param p7, "verificationBundle"    # Landroid/os/Bundle;
    .param p8, "userId"    # I

    .line 3115
    move-object/from16 v0, p0

    move-object/from16 v13, p1

    iget-object v14, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v15, Landroid/content/pm/InstantAppRequest;

    iget-object v11, v13, Landroid/content/pm/AuxiliaryResolveInfo;->hostDigestPrefixSecure:[I

    iget-object v12, v13, Landroid/content/pm/AuxiliaryResolveInfo;->token:Ljava/lang/String;

    const/4 v10, 0x0

    move-object v1, v15

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p8

    move-object/from16 v9, p7

    invoke-direct/range {v1 .. v12}, Landroid/content/pm/InstantAppRequest;-><init>(Landroid/content/pm/AuxiliaryResolveInfo;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILandroid/os/Bundle;Z[ILjava/lang/String;)V

    const/16 v1, 0x14

    invoke-virtual {v14, v1, v15}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 3120
    .local v1, "msg":Landroid/os/Message;
    iget-object v2, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 3121
    return-void
.end method

.method resolveUserIds(I)[I
    .registers 4
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 3203
    const/4 v0, -0x1

    if-ne p1, v0, :cond_a

    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v0

    goto :goto_10

    :cond_a
    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    :goto_10
    return-object v0
.end method

.method restoreAndPostInstall(Lcom/android/server/pm/InstallRequest;)V
    .registers 3
    .param p1, "request"    # Lcom/android/server/pm/InstallRequest;

    .line 8558
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/InstallPackageHelper;->restoreAndPostInstall(Lcom/android/server/pm/InstallRequest;)V

    .line 8559
    return-void
.end method

.method restoreDisabledSystemPackageLIF(Lcom/android/server/pm/DeletePackageAction;[IZ)V
    .registers 5
    .param p1, "action"    # Lcom/android/server/pm/DeletePackageAction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "allUserHandles"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "writeSettings"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/SystemDeleteException;
        }
    .end annotation

    .line 8545
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/pm/InstallPackageHelper;->restoreDisabledSystemPackageLIF(Lcom/android/server/pm/DeletePackageAction;[IZ)V

    .line 8547
    return-void
.end method

.method restorePermissionsAndUpdateRolesForNewUserInstall(Ljava/lang/String;I)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 3691
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-interface {v0, p1, p2}, Landroid/permission/PermissionManagerInternal;->restoreDelayedRuntimePermissions(Ljava/lang/String;I)V

    .line 3695
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 3696
    :try_start_b
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1, p2}, Lcom/android/server/pm/Settings;->getPendingDefaultBrowserLPr(I)Ljava/lang/String;

    move-result-object v1

    .line 3697
    .local v1, "defaultBrowser":Ljava/lang/String;
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_40

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 3698
    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 3699
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/DefaultAppProvider;->setDefaultBrowser(Ljava/lang/String;I)V

    .line 3700
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 3701
    :try_start_26
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v2, p2}, Lcom/android/server/pm/Settings;->removePendingDefaultBrowserLPw(I)Ljava/lang/String;

    .line 3702
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_26 .. :try_end_2c} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto :goto_36

    :catchall_30
    move-exception v2

    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2

    .line 3707
    :cond_36
    :goto_36
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPreferredActivityHelper:Lcom/android/server/pm/PreferredActivityHelper;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v2

    invoke-virtual {v0, v2, p2}, Lcom/android/server/pm/PreferredActivityHelper;->updateDefaultHomeNotLocked(Lcom/android/server/pm/Computer;I)Z

    .line 3708
    return-void

    .line 3697
    .end local v1    # "defaultBrowser":Ljava/lang/String;
    :catchall_40
    move-exception v1

    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method scheduleDeferredNoKillInstallObserver(Lcom/android/server/pm/InstallRequest;)V
    .registers 7
    .param p1, "request"    # Lcom/android/server/pm/InstallRequest;

    .line 1345
    invoke-virtual {p1}, Lcom/android/server/pm/InstallRequest;->getPkg()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1346
    .local v0, "packageName":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mNoKillInstallObservers:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1347
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v2, 0x18

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1348
    .local v1, "message":Landroid/os/Message;
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const-wide/16 v3, 0x1f4

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1349
    return-void
.end method

.method scheduleDeferredNoKillPostDelete(Lcom/android/server/pm/CleanUpArgs;)V
    .registers 7
    .param p1, "args"    # Lcom/android/server/pm/CleanUpArgs;

    .line 1352
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x17

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1355
    .local v0, "message":Landroid/os/Message;
    const-wide/16 v1, 0xbb8

    .line 1356
    .local v1, "deleteDelayMillis":J
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->improveInstallDontKill()Z

    move-result v3

    if-eqz v3, :cond_47

    .line 1357
    new-instance v3, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v3}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 1362
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Delaying the deletion of <"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/pm/CleanUpArgs;->getCodePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "> by "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "ms or till the next reboot"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PackageManager"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1365
    :cond_47
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v3, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1366
    return-void
.end method

.method scheduleDeferredPendingKillInstallObserver(Lcom/android/server/pm/InstallRequest;)V
    .registers 7
    .param p1, "request"    # Lcom/android/server/pm/InstallRequest;

    .line 1375
    invoke-virtual {p1}, Lcom/android/server/pm/InstallRequest;->getPkg()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1376
    .local v0, "packageName":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPendingKillInstallObservers:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1377
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v2, 0x1d

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1379
    .local v1, "message":Landroid/os/Message;
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1380
    return-void
.end method

.method schedulePruneUnusedStaticSharedLibraries(Z)V
    .registers 6
    .param p1, "delay"    # Z

    .line 1369
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x1c

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1370
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    .line 1371
    if-eqz p1, :cond_10

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->getPruneUnusedSharedLibrariesDelay()J

    move-result-wide v2

    goto :goto_12

    :cond_10
    const-wide/16 v2, 0x0

    .line 1370
    :goto_12
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1372
    return-void
.end method

.method scheduleWritePackageListLocked(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 1658
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->invalidatePackageInfoCache()V

    .line 1659
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 1660
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 1661
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 1662
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x2710

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1664
    .end local v0    # "msg":Landroid/os/Message;
    :cond_1c
    return-void
.end method

.method scheduleWritePackageRestrictions(I)V
    .registers 9
    .param p1, "userId"    # I

    .line 1672
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->invalidatePackageInfoCache()V

    .line 1673
    const/4 v0, -0x1

    if-ne p1, v0, :cond_28

    .line 1674
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    monitor-enter v0

    .line 1675
    :try_start_9
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_11
    if-ge v3, v2, :cond_24

    aget v4, v1, v3

    .line 1676
    .local v4, "aUserId":I
    iget-object v5, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1675
    nop

    .end local v4    # "aUserId":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 1678
    :catchall_22
    move-exception v1

    goto :goto_26

    :cond_24
    monitor-exit v0

    goto :goto_3e

    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_9 .. :try_end_27} :catchall_22

    throw v1

    .line 1680
    :cond_28
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/UserManagerService;->exists(I)Z

    move-result v0

    if-nez v0, :cond_31

    .line 1681
    return-void

    .line 1683
    :cond_31
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    monitor-enter v0

    .line 1684
    :try_start_34
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1685
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_34 .. :try_end_3e} :catchall_56

    .line 1687
    :goto_3e
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mBackgroundHandler:Landroid/os/Handler;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_55

    .line 1688
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mBackgroundHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mBackgroundHandler:Landroid/os/Handler;

    .line 1689
    invoke-virtual {v2, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1688
    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1692
    :cond_55
    return-void

    .line 1685
    :catchall_56
    move-exception v1

    :try_start_57
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_56

    throw v1
.end method

.method scheduleWritePackageRestrictions(Landroid/os/UserHandle;)V
    .registers 3
    .param p1, "user"    # Landroid/os/UserHandle;

    .line 1667
    if-nez p1, :cond_4

    const/4 v0, -0x1

    goto :goto_8

    :cond_4
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    .line 1668
    .local v0, "userId":I
    :goto_8
    invoke-virtual {p0, v0}, Lcom/android/server/pm/PackageManagerService;->scheduleWritePackageRestrictions(I)V

    .line 1669
    return-void
.end method

.method public scheduleWriteSettings()V
    .registers 5

    .line 1623
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->invalidatePackageInfoCache()V

    .line 1624
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_14

    .line 1625
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1627
    :cond_14
    return-void
.end method

.method sendPendingBroadcasts()V
    .registers 2

    .line 8521
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    invoke-virtual {v0}, Lcom/android/server/pm/InstallPackageHelper;->sendPendingBroadcasts()V

    .line 8522
    return-void
.end method

.method public sendSessionCommitBroadcast(Landroid/content/pm/PackageInstaller$SessionInfo;I)V
    .registers 6
    .param p1, "sessionInfo"    # Landroid/content/pm/PackageInstaller$SessionInfo;
    .param p2, "userId"    # I

    .line 3779
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mAppPredictionServicePackage:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2, v2}, Lcom/android/server/pm/BroadcastHelper;->sendSessionCommitBroadcast(Lcom/android/server/pm/Computer;Landroid/content/pm/PackageInstaller$SessionInfo;ILjava/lang/String;)V

    .line 3781
    return-void
.end method

.method setActiveLauncherPackage(Ljava/lang/String;ILjava/util/function/Consumer;)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 8238
    .local p3, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/android/server/pm/DefaultAppProvider;->setDefaultHome(Ljava/lang/String;ILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)Z

    move-result v0

    return v0
.end method

.method public setApplicationEnabledSetting(Ljava/lang/String;IIILjava/lang/String;)V
    .registers 7
    .param p1, "appPackageName"    # Ljava/lang/String;
    .param p2, "newState"    # I
    .param p3, "flags"    # I
    .param p4, "userId"    # I
    .param p5, "callingPackage"    # Ljava/lang/String;

    .line 4628
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0, p4}, Lcom/android/server/pm/UserManagerService;->exists(I)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 4629
    :cond_9
    if-nez p5, :cond_13

    .line 4630
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p5

    .line 4633
    :cond_13
    new-instance v0, Landroid/content/pm/PackageManager$ComponentEnabledSetting;

    invoke-direct {v0, p1, p2, p3}, Landroid/content/pm/PackageManager$ComponentEnabledSetting;-><init>(Ljava/lang/String;II)V

    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0, p4, p5}, Lcom/android/server/pm/PackageManagerService;->setEnabledSettings(Ljava/util/List;ILjava/lang/String;)V

    .line 4635
    return-void
.end method

.method setDefaultBrowser(Ljava/lang/String;I)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 8248
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/DefaultAppProvider;->setDefaultBrowser(Ljava/lang/String;I)V

    .line 8249
    return-void
.end method

.method setEnableRollbackCode(II)V
    .registers 5
    .param p1, "token"    # I
    .param p2, "enableRollbackCode"    # I

    .line 3410
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 3411
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 3412
    iput p2, v0, Landroid/os/Message;->arg2:I

    .line 3413
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 3414
    return-void
.end method

.method setKeepUninstalledPackagesInternal(Lcom/android/server/pm/Computer;Ljava/util/List;)V
    .registers 7
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 8153
    .local p2, "packageList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {p2}, Lcom/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8154
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mKeepUninstalledPackages:Landroid/util/ArraySet;

    monitor-enter v0

    .line 8155
    :try_start_6
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mKeepUninstalledPackages:Landroid/util/ArraySet;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 8156
    .local v1, "toRemove":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1, p2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 8158
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mKeepUninstalledPackages:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->clear()V

    .line 8159
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mKeepUninstalledPackages:Landroid/util/ArraySet;

    invoke-virtual {v2, p2}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 8161
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1b
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2f

    .line 8162
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {p0, p1, v3}, Lcom/android/server/pm/PackageManagerService;->deletePackageIfUnused(Lcom/android/server/pm/Computer;Ljava/lang/String;)V

    .line 8161
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 8164
    .end local v1    # "toRemove":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "i":I
    :catchall_2d
    move-exception v1

    goto :goto_32

    .line 8161
    .restart local v1    # "toRemove":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "i":I
    :cond_2f
    nop

    .line 8164
    .end local v1    # "toRemove":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "i":I
    monitor-exit v0

    .line 8165
    return-void

    .line 8164
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_6 .. :try_end_33} :catchall_2d

    throw v1
.end method

.method public setPackageRemovable(Ljava/lang/String;)V
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 8503
    sget-object v0, Lcom/android/server/pm/PackageManagerService;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/pm/PmsExt;->setRemovableSysApp(Ljava/lang/String;)V

    .line 8504
    return-void
.end method

.method setPackageStoppedState(Lcom/android/server/pm/Computer;Ljava/lang/String;ZI)V
    .registers 27
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "stopped"    # Z
    .param p4, "userId"    # I

    .line 4919
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v15, p2

    move/from16 v14, p3

    move/from16 v13, p4

    iget-object v0, v6, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0, v13}, Lcom/android/server/pm/UserManagerService;->exists(I)Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    .line 4920
    :cond_13
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v12

    .line 4921
    .local v12, "callingUid":I
    const/4 v8, 0x0

    .line 4922
    .local v8, "wasStopped":Z
    invoke-interface {v7, v12}, Lcom/android/server/pm/Computer;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_ab

    .line 4923
    iget-object v0, v6, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.CHANGE_COMPONENT_ENABLED_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v9

    .line 4925
    .local v9, "permission":I
    if-nez v9, :cond_2a

    const/4 v0, 0x1

    goto :goto_2b

    :cond_2a
    const/4 v0, 0x0

    :goto_2b
    move v10, v0

    .line 4926
    .local v10, "allowedByPermission":Z
    if-nez v10, :cond_64

    .line 4927
    invoke-interface {v7, v12}, Lcom/android/server/pm/Computer;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v15}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    goto :goto_64

    .line 4928
    :cond_39
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Permission Denial: attempt to change stopped state from pid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4930
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", package="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4933
    :cond_64
    :goto_64
    const/4 v4, 0x1

    const-string/jumbo v5, "stop package"

    const/4 v3, 0x1

    move-object/from16 v0, p1

    move v1, v12

    move/from16 v2, p4

    invoke-interface/range {v0 .. v5}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 4936
    nop

    .line 4937
    invoke-interface {v7, v15, v12, v13}, Lcom/android/server/pm/Computer;->getPackageStateForInstalledAndFiltered(Ljava/lang/String;II)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 4939
    .local v0, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    const/4 v1, 0x0

    if-nez v0, :cond_7b

    .line 4940
    move-object v2, v1

    goto :goto_7f

    :cond_7b
    invoke-interface {v0, v13}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v2

    .line 4941
    .local v2, "packageUserState":Lcom/android/server/pm/pkg/PackageUserState;
    :goto_7f
    if-eqz v0, :cond_ab

    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageUserState;->isStopped()Z

    move-result v3

    if-eq v3, v14, :cond_ab

    .line 4942
    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageUserState;->isNotLaunched()Z

    move-result v3

    .line 4943
    .local v3, "wasNotLaunched":Z
    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageUserState;->isStopped()Z

    move-result v8

    .line 4944
    new-instance v4, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda19;

    invoke-direct {v4, v13, v14, v3}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda19;-><init>(IZZ)V

    invoke-virtual {v6, v1, v15, v4}, Lcom/android/server/pm/PackageManagerService;->commitPackageStateMutation(Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;Ljava/lang/String;Ljava/util/function/Consumer;)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    .line 4952
    if-eqz v3, :cond_a5

    .line 4953
    nop

    .line 4954
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getInstallSource()Lcom/android/server/pm/InstallSource;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/pm/InstallSource;->mInstallerPackageName:Ljava/lang/String;

    .line 4955
    .local v1, "installerPackageName":Ljava/lang/String;
    if-eqz v1, :cond_a5

    .line 4956
    invoke-virtual {v6, v15, v1, v13}, Lcom/android/server/pm/PackageManagerService;->notifyFirstLaunch(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4960
    .end local v1    # "installerPackageName":Ljava/lang/String;
    :cond_a5
    invoke-virtual {v6, v13}, Lcom/android/server/pm/PackageManagerService;->scheduleWritePackageRestrictions(I)V

    move/from16 v17, v8

    goto :goto_ad

    .line 4966
    .end local v0    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v2    # "packageUserState":Lcom/android/server/pm/pkg/PackageUserState;
    .end local v3    # "wasNotLaunched":Z
    .end local v9    # "permission":I
    .end local v10    # "allowedByPermission":Z
    :cond_ab
    move/from16 v17, v8

    .end local v8    # "wasStopped":Z
    .local v17, "wasStopped":Z
    :goto_ad
    if-nez v14, :cond_13a

    .line 4967
    iget-object v0, v6, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda20;

    invoke-direct {v1, v6, v15, v13}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 4976
    if-eqz v17, :cond_138

    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->stayStopped()Z

    move-result v0

    if-eqz v0, :cond_138

    .line 4977
    const-string/jumbo v0, "unstoppedBroadcast"

    const-wide/32 v10, 0x40000

    invoke-static {v10, v11, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 4978
    iget-object v0, v6, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 4979
    const-class v1, Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/content/pm/PackageManagerInternal;

    .line 4980
    .local v9, "pmi":Landroid/content/pm/PackageManagerInternal;
    invoke-virtual {v6, v13}, Lcom/android/server/pm/PackageManagerService;->resolveUserIds(I)[I

    move-result-object v8

    .line 4981
    .local v8, "userIds":[I
    nop

    .line 4982
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    invoke-interface {v0, v15, v8}, Lcom/android/server/pm/Computer;->getVisibilityAllowLists(Ljava/lang/String;[I)Landroid/util/SparseArray;

    move-result-object v18

    .line 4983
    .local v18, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v5, v0

    .line 4984
    .local v5, "extras":Landroid/os/Bundle;
    const-wide/16 v0, 0x0

    invoke-virtual {v9, v15, v0, v1, v13}, Landroid/content/pm/PackageManagerInternal;->getPackageUid(Ljava/lang/String;JI)I

    move-result v0

    const-string v1, "android.intent.extra.UID"

    invoke-virtual {v5, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 4985
    const-string v0, "android.intent.extra.user_handle"

    invoke-virtual {v5, v0, v13}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 4986
    const-string v0, "android.intent.extra.TIME"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v5, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 4987
    iget-object v4, v6, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda21;

    move-object v0, v3

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object v10, v3

    move-object v3, v5

    move-object v11, v4

    move-object v4, v8

    move-object/from16 v21, v5

    .end local v5    # "extras":Landroid/os/Bundle;
    .local v21, "extras":Landroid/os/Bundle;
    move-object/from16 v5, v18

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/pm/PackageManagerService;Ljava/lang/String;Landroid/os/Bundle;[ILandroid/util/SparseArray;)V

    invoke-virtual {v11, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 4994
    iget-object v0, v6, Lcom/android/server/pm/PackageManagerService;->mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    iget-object v1, v6, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v16, 0x0

    const-string v2, "android.intent.action.PACKAGE_UNSTOPPED"

    const/4 v3, 0x0

    .end local v8    # "userIds":[I
    .local v4, "userIds":[I
    move-object v8, v0

    move-object v0, v9

    .end local v9    # "pmi":Landroid/content/pm/PackageManagerInternal;
    .local v0, "pmi":Landroid/content/pm/PackageManagerInternal;
    move-object v9, v2

    const-wide/32 v19, 0x40000

    move-object/from16 v10, p2

    move-object/from16 v11, v21

    move v2, v12

    .end local v12    # "callingUid":I
    .local v2, "callingUid":I
    move-object v12, v4

    move-object v13, v3

    move-object/from16 v14, v18

    move-object v15, v1

    invoke-virtual/range {v8 .. v16}, Lcom/android/server/pm/PackageMonitorCallbackHelper;->notifyPackageMonitor(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;[I[ILandroid/util/SparseArray;Landroid/os/Handler;Ljava/util/function/BiFunction;)V

    .line 4997
    invoke-static/range {v19 .. v20}, Landroid/os/Trace;->traceEnd(J)V

    goto :goto_13b

    .line 4976
    .end local v0    # "pmi":Landroid/content/pm/PackageManagerInternal;
    .end local v2    # "callingUid":I
    .end local v4    # "userIds":[I
    .end local v18    # "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local v21    # "extras":Landroid/os/Bundle;
    .restart local v12    # "callingUid":I
    :cond_138
    move v2, v12

    .end local v12    # "callingUid":I
    .restart local v2    # "callingUid":I
    goto :goto_13b

    .line 4966
    .end local v2    # "callingUid":I
    .restart local v12    # "callingUid":I
    :cond_13a
    move v2, v12

    .line 5000
    .end local v12    # "callingUid":I
    .restart local v2    # "callingUid":I
    :goto_13b
    return-void
.end method

.method setPlatformPackage(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;)V
    .registers 10
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "pkgSetting"    # Lcom/android/server/pm/PackageSetting;

    .line 8305
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 8307
    :try_start_6
    iput-object p1, p0, Lcom/android/server/pm/PackageManagerService;->mPlatformPackage:Lcom/android/server/pm/pkg/AndroidPackage;

    .line 8311
    sget-object v4, Lcom/android/server/pm/pkg/PackageUserStateInternal;->DEFAULT:Lcom/android/server/pm/pkg/PackageUserStateInternal;

    const/4 v5, 0x0

    const-wide/16 v2, 0x0

    move-object v1, p1

    move-object v6, p2

    invoke-static/range {v1 .. v6}, Lcom/android/server/pm/parsing/PackageInfoUtils;->generateApplicationInfo(Lcom/android/server/pm/pkg/AndroidPackage;JLcom/android/server/pm/pkg/PackageUserStateInternal;ILcom/android/server/pm/pkg/PackageStateInternal;)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mAndroidApplication:Landroid/content/pm/ApplicationInfo;

    .line 8314
    iget-boolean v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolverReplaced:Z

    if-nez v1, :cond_88

    .line 8315
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mAndroidApplication:Landroid/content/pm/ApplicationInfo;

    iput-object v2, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 8316
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const-class v2, Lcom/android/internal/app/ResolverActivity;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 8317
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mAndroidApplication:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v2, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 8318
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const-string/jumbo v2, "system:ui"

    iput-object v2, v1, Landroid/content/pm/ActivityInfo;->processName:Ljava/lang/String;

    .line 8319
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const/4 v2, 0x0

    iput v2, v1, Landroid/content/pm/ActivityInfo;->launchMode:I

    .line 8320
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const/4 v3, 0x3

    iput v3, v1, Landroid/content/pm/ActivityInfo;->documentLaunchMode:I

    .line 8321
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const v3, 0x11220

    iput v3, v1, Landroid/content/pm/ActivityInfo;->flags:I

    .line 8325
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const v3, 0x1030226

    iput v3, v1, Landroid/content/pm/ActivityInfo;->theme:I

    .line 8326
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const/4 v3, 0x1

    iput-boolean v3, v1, Landroid/content/pm/ActivityInfo;->exported:Z

    .line 8327
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iput-boolean v3, v1, Landroid/content/pm/ActivityInfo;->enabled:Z

    .line 8328
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const/4 v3, 0x2

    iput v3, v1, Landroid/content/pm/ActivityInfo;->resizeMode:I

    .line 8329
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const/16 v3, 0xdb0

    iput v3, v1, Landroid/content/pm/ActivityInfo;->configChanges:I

    .line 8335
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iput-object v3, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 8336
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    iput v2, v1, Landroid/content/pm/ResolveInfo;->priority:I

    .line 8337
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    iput v2, v1, Landroid/content/pm/ResolveInfo;->preferredOrder:I

    .line 8338
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    iput v2, v1, Landroid/content/pm/ResolveInfo;->match:I

    .line 8339
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mAndroidApplication:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveComponentName:Landroid/content/ComponentName;

    goto :goto_88

    .line 8343
    :catchall_86
    move-exception v1

    goto :goto_93

    .line 8342
    :cond_88
    :goto_88
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->onChanged()V

    .line 8343
    monitor-exit v0
    :try_end_8c
    .catchall {:try_start_6 .. :try_end_8c} :catchall_86

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 8344
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->applyUpdatedSystemOverlayPaths()V

    .line 8345
    return-void

    .line 8343
    :goto_93
    :try_start_93
    monitor-exit v0
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_86

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method setSystemAppHiddenUntilInstalled(Lcom/android/server/pm/Computer;Ljava/lang/String;Z)V
    .registers 9
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "hidden"    # Z

    .line 4805
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4806
    .local v0, "callingUid":I
    const/16 v1, 0x3e9

    if-eq v0, v1, :cond_c

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v1, 0x0

    goto :goto_10

    :goto_f
    const/4 v1, 0x1

    .line 4808
    .local v1, "calledFromSystemOrPhone":Z
    :goto_10
    if-nez v1, :cond_1c

    .line 4809
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.SUSPEND_APPS"

    const-string/jumbo v4, "setSystemAppHiddenUntilInstalled"

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 4813
    :cond_1c
    invoke-interface {p1, p2}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v2

    .line 4814
    .local v2, "stateRead":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v2, :cond_2e

    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v3

    if-nez v3, :cond_2f

    :cond_2e
    goto :goto_4e

    .line 4817
    :cond_2f
    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->isCoreApp()Z

    move-result v3

    if-eqz v3, :cond_3b

    if-eqz v1, :cond_3c

    :cond_3b
    goto :goto_44

    .line 4818
    :cond_3c
    new-instance v3, Ljava/lang/SecurityException;

    const-string v4, "Only system or phone callers can modify core apps"

    invoke-direct {v3, v4}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 4821
    :goto_44
    new-instance v3, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda66;

    invoke-direct {v3, p2, p3}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda66;-><init>(Ljava/lang/String;Z)V

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v3}, Lcom/android/server/pm/PackageManagerService;->commitPackageStateMutation(Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;Ljava/util/function/Consumer;)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    .line 4827
    return-void

    .line 4815
    :goto_4e
    return-void
.end method

.method setSystemAppInstallState(Lcom/android/server/pm/Computer;Ljava/lang/String;ZI)Z
    .registers 22
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "installed"    # Z
    .param p4, "userId"    # I

    .line 4831
    move-object/from16 v1, p0

    move/from16 v2, p3

    move/from16 v10, p4

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v11

    .line 4832
    .local v11, "callingUid":I
    const/16 v0, 0x3e9

    const/4 v12, 0x1

    const/4 v3, 0x0

    if-eq v11, v0, :cond_14

    const/16 v0, 0x3e8

    if-ne v11, v0, :cond_15

    :cond_14
    goto :goto_17

    :cond_15
    move v0, v3

    goto :goto_18

    :goto_17
    move v0, v12

    :goto_18
    move v13, v0

    .line 4834
    .local v13, "calledFromSystemOrPhone":Z
    if-nez v13, :cond_25

    .line 4835
    iget-object v0, v1, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v4, "android.permission.SUSPEND_APPS"

    const-string/jumbo v5, "setSystemAppHiddenUntilInstalled"

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 4839
    :cond_25
    invoke-interface/range {p1 .. p2}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v14

    .line 4841
    .local v14, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v14, :cond_97

    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v0

    if-eqz v0, :cond_97

    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v0

    if-nez v0, :cond_3a

    move-object/from16 v4, p2

    goto :goto_99

    .line 4844
    :cond_3a
    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->isCoreApp()Z

    move-result v0

    if-eqz v0, :cond_46

    if-eqz v13, :cond_47

    :cond_46
    goto :goto_4f

    .line 4845
    :cond_47
    new-instance v0, Ljava/lang/SecurityException;

    const-string v3, "Only system or phone callers can modify core apps"

    invoke-direct {v0, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4848
    :goto_4f
    invoke-interface {v14, v10}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v0

    if-ne v0, v2, :cond_5a

    .line 4849
    return v3

    .line 4852
    :cond_5a
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v15

    .line 4854
    .local v15, "callingId":J
    if-eqz v2, :cond_77

    .line 4856
    :try_start_60
    iget-object v3, v1, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/high16 v6, 0x400000

    const/4 v7, 0x3

    move-object/from16 v4, p2

    move/from16 v5, p4

    invoke-virtual/range {v3 .. v9}, Lcom/android/server/pm/InstallPackageHelper;->installExistingPackageAsUser(Ljava/lang/String;IIILjava/util/List;Landroid/content/IntentSender;)Landroid/util/Pair;
    :try_end_6e
    .catchall {:try_start_60 .. :try_end_6e} :catchall_73

    .line 4863
    nop

    .line 4874
    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4863
    return v12

    .line 4874
    :catchall_73
    move-exception v0

    move-object/from16 v4, p2

    goto :goto_93

    .line 4867
    :cond_77
    :try_start_77
    new-instance v0, Landroid/content/pm/VersionedPackage;
    :try_end_79
    .catchall {:try_start_77 .. :try_end_79} :catchall_73

    const/4 v3, -0x1

    move-object/from16 v4, p2

    :try_start_7c
    invoke-direct {v0, v4, v3}, Landroid/content/pm/VersionedPackage;-><init>(Ljava/lang/String;I)V

    new-instance v3, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;

    const/4 v5, 0x0

    invoke-direct {v3, v5}, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;-><init>(Landroid/content/pm/IPackageDeleteObserver;)V

    .line 4869
    invoke-virtual {v3}, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;->getBinder()Landroid/content/pm/IPackageDeleteObserver2;

    move-result-object v3

    .line 4867
    const/4 v5, 0x4

    invoke-virtual {v1, v0, v3, v10, v5}, Lcom/android/server/pm/PackageManagerService;->deletePackageVersioned(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;II)V
    :try_end_8d
    .catchall {:try_start_7c .. :try_end_8d} :catchall_92

    .line 4872
    nop

    .line 4874
    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4872
    return v12

    .line 4874
    :catchall_92
    move-exception v0

    :goto_93
    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4875
    throw v0

    .line 4841
    .end local v15    # "callingId":J
    :cond_97
    move-object/from16 v4, p2

    .line 4842
    :goto_99
    return v3
.end method

.method setUpCustomResolverActivity(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;)V
    .registers 11
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "pkgSetting"    # Lcom/android/server/pm/PackageSetting;

    .line 8272
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 8273
    const/4 v1, 0x1

    :try_start_7
    iput-boolean v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolverReplaced:Z

    .line 8277
    sget-object v5, Lcom/android/server/pm/pkg/PackageUserStateInternal;->DEFAULT:Lcom/android/server/pm/pkg/PackageUserStateInternal;

    const/4 v6, 0x0

    const-wide/16 v3, 0x0

    move-object v2, p1

    move-object v7, p2

    invoke-static/range {v2 .. v7}, Lcom/android/server/pm/parsing/PackageInfoUtils;->generateApplicationInfo(Lcom/android/server/pm/pkg/AndroidPackage;JLcom/android/server/pm/pkg/PackageUserStateInternal;ILcom/android/server/pm/pkg/PackageStateInternal;)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 8281
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iput-object v2, v3, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 8282
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mCustomResolverComponentName:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 8283
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 8284
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getProcessName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Landroid/content/pm/ActivityInfo;->processName:Ljava/lang/String;

    .line 8285
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const/4 v4, 0x0

    iput v4, v3, Landroid/content/pm/ActivityInfo;->launchMode:I

    .line 8286
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    const v5, 0x10320

    iput v5, v3, Landroid/content/pm/ActivityInfo;->flags:I

    .line 8290
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iput v4, v3, Landroid/content/pm/ActivityInfo;->theme:I

    .line 8291
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iput-boolean v1, v3, Landroid/content/pm/ActivityInfo;->exported:Z

    .line 8292
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iput-boolean v1, v3, Landroid/content/pm/ActivityInfo;->enabled:Z

    .line 8293
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mResolveActivity:Landroid/content/pm/ActivityInfo;

    iput-object v3, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 8294
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    iput v4, v1, Landroid/content/pm/ResolveInfo;->priority:I

    .line 8295
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    iput v4, v1, Landroid/content/pm/ResolveInfo;->preferredOrder:I

    .line 8296
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveInfo:Landroid/content/pm/ResolveInfo;

    iput v4, v1, Landroid/content/pm/ResolveInfo;->match:I

    .line 8297
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mCustomResolverComponentName:Landroid/content/ComponentName;

    iput-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mResolveComponentName:Landroid/content/ComponentName;

    .line 8298
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->onChanged()V

    .line 8299
    const-string v1, "PackageManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Replacing default ResolverActivity with custom activity: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mResolveComponentName:Landroid/content/ComponentName;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8301
    nop

    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    monitor-exit v0
    :try_end_7d
    .catchall {:try_start_7 .. :try_end_7d} :catchall_81

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 8302
    return-void

    .line 8301
    :catchall_81
    move-exception v1

    :try_start_82
    monitor-exit v0
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_81

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method shouldKeepUninstalledPackageLPr(Ljava/lang/String;)Z
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 8168
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mKeepUninstalledPackages:Landroid/util/ArraySet;

    monitor-enter v0

    .line 8169
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mKeepUninstalledPackages:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 8170
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public shutdown()V
    .registers 4

    .line 3185
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mCompilerStats:Lcom/android/server/pm/CompilerStats;

    invoke-virtual {v0}, Lcom/android/server/pm/CompilerStats;->writeNow()V

    .line 3186
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    invoke-virtual {v0}, Lcom/android/server/pm/dex/DexManager;->writePackageDexUsageNow()V

    .line 3187
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDynamicCodeLogger:Lcom/android/server/pm/dex/DynamicCodeLogger;

    invoke-virtual {v0}, Lcom/android/server/pm/dex/DynamicCodeLogger;->writeNow()V

    .line 3188
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/PackageWatchdog;->getInstance(Landroid/content/Context;)Lcom/android/server/PackageWatchdog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/PackageWatchdog;->writeNow()V

    .line 3190
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 3191
    :try_start_1e
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mPackageUsage:Lcom/android/server/pm/PackageUsage;

    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v2}, Lcom/android/server/pm/Settings;->getPackagesLocked()Lcom/android/server/utils/WatchedArrayMap;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/pm/AbstractStatsBase;->writeNow(Ljava/lang/Object;)V

    .line 3193
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-nez v1, :cond_4a

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mBackgroundHandler:Landroid/os/Handler;

    .line 3194
    const/16 v2, 0xe

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-nez v1, :cond_4a

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    .line 3195
    const/16 v2, 0x13

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_4e

    goto :goto_4a

    .line 3198
    :catchall_48
    move-exception v1

    goto :goto_53

    .line 3196
    :cond_4a
    :goto_4a
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/android/server/pm/PackageManagerService;->writeSettings(Z)V

    .line 3198
    :cond_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_1e .. :try_end_4f} :catchall_48

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 3199
    return-void

    .line 3198
    :goto_53
    :try_start_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_48

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method public snapshotComputer()Lcom/android/server/pm/Computer;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 1209
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer(Z)Lcom/android/server/pm/Computer;

    move-result-object v0

    return-object v0
.end method

.method public snapshotComputer(Z)Lcom/android/server/pm/Computer;
    .registers 11
    .param p1, "allowLiveComputer"    # Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1224
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {v0}, Ljava/lang/Thread;->holdsLock(Ljava/lang/Object;)Z

    move-result v0

    .line 1225
    .local v0, "isHoldingPackageLock":Z
    if-eqz p1, :cond_d

    .line 1226
    if-eqz v0, :cond_d

    .line 1229
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mLiveComputer:Lcom/android/server/pm/ComputerLocked;

    return-object v1

    .line 1233
    :cond_d
    sget-object v1, Lcom/android/server/pm/PackageManagerService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/Computer;

    .line 1234
    .local v1, "oldSnapshot":Lcom/android/server/pm/Computer;
    sget-object v2, Lcom/android/server/pm/PackageManagerService;->sSnapshotPendingVersion:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    .line 1236
    .local v2, "pendingVersion":I
    if-eqz v1, :cond_28

    invoke-interface {v1}, Lcom/android/server/pm/Computer;->getVersion()I

    move-result v3

    if-ne v3, v2, :cond_28

    .line 1237
    invoke-interface {v1}, Lcom/android/server/pm/Computer;->use()Lcom/android/server/pm/Computer;

    move-result-object v3

    return-object v3

    .line 1240
    :cond_28
    if-eqz v0, :cond_38

    .line 1244
    invoke-direct {p0, v1, v2}, Lcom/android/server/pm/PackageManagerService;->rebuildSnapshot(Lcom/android/server/pm/Computer;I)Lcom/android/server/pm/Computer;

    move-result-object v3

    .line 1245
    .local v3, "newSnapshot":Lcom/android/server/pm/Computer;
    sget-object v4, Lcom/android/server/pm/PackageManagerService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 1246
    invoke-interface {v3}, Lcom/android/server/pm/Computer;->use()Lcom/android/server/pm/Computer;

    move-result-object v4

    return-object v4

    .line 1249
    .end local v3    # "newSnapshot":Lcom/android/server/pm/Computer;
    :cond_38
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mSnapshotLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1251
    :try_start_3b
    sget-object v4, Lcom/android/server/pm/PackageManagerService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/Computer;

    .line 1252
    .local v4, "rebuildSnapshot":Lcom/android/server/pm/Computer;
    sget-object v5, Lcom/android/server/pm/PackageManagerService;->sSnapshotPendingVersion:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    .line 1258
    .local v5, "rebuildVersion":I
    if-eqz v4, :cond_59

    invoke-interface {v4}, Lcom/android/server/pm/Computer;->getVersion()I

    move-result v6

    if-ne v6, v5, :cond_59

    .line 1259
    invoke-interface {v4}, Lcom/android/server/pm/Computer;->use()Lcom/android/server/pm/Computer;

    move-result-object v6

    monitor-exit v3

    return-object v6

    .line 1277
    .end local v4    # "rebuildSnapshot":Lcom/android/server/pm/Computer;
    .end local v5    # "rebuildVersion":I
    :catchall_57
    move-exception v4

    goto :goto_9b

    .line 1262
    .restart local v4    # "rebuildSnapshot":Lcom/android/server/pm/Computer;
    .restart local v5    # "rebuildVersion":I
    :cond_59
    iget-object v6, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v6
    :try_end_5f
    .catchall {:try_start_3b .. :try_end_5f} :catchall_57

    .line 1266
    :try_start_5f
    sget-object v7, Lcom/android/server/pm/PackageManagerService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/Computer;

    move-object v4, v7

    .line 1267
    sget-object v7, Lcom/android/server/pm/PackageManagerService;->sSnapshotPendingVersion:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v7

    move v5, v7

    .line 1268
    if-eqz v4, :cond_83

    invoke-interface {v4}, Lcom/android/server/pm/Computer;->getVersion()I

    move-result v7

    if-ne v7, v5, :cond_83

    .line 1269
    invoke-interface {v4}, Lcom/android/server/pm/Computer;->use()Lcom/android/server/pm/Computer;

    move-result-object v7

    monitor-exit v6
    :try_end_7c
    .catchall {:try_start_5f .. :try_end_7c} :catchall_81

    :try_start_7c
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    monitor-exit v3
    :try_end_80
    .catchall {:try_start_7c .. :try_end_80} :catchall_57

    return-object v7

    .line 1276
    :catchall_81
    move-exception v7

    goto :goto_96

    .line 1273
    :cond_83
    :try_start_83
    invoke-direct {p0, v4, v5}, Lcom/android/server/pm/PackageManagerService;->rebuildSnapshot(Lcom/android/server/pm/Computer;I)Lcom/android/server/pm/Computer;

    move-result-object v7

    .line 1274
    .local v7, "newSnapshot":Lcom/android/server/pm/Computer;
    sget-object v8, Lcom/android/server/pm/PackageManagerService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v8, v7}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 1275
    invoke-interface {v7}, Lcom/android/server/pm/Computer;->use()Lcom/android/server/pm/Computer;

    move-result-object v8

    monitor-exit v6
    :try_end_91
    .catchall {:try_start_83 .. :try_end_91} :catchall_81

    :try_start_91
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    monitor-exit v3
    :try_end_95
    .catchall {:try_start_91 .. :try_end_95} :catchall_57

    return-object v8

    .line 1276
    .end local v7    # "newSnapshot":Lcom/android/server/pm/Computer;
    :goto_96
    :try_start_96
    monitor-exit v6
    :try_end_97
    .catchall {:try_start_96 .. :try_end_97} :catchall_81

    :try_start_97
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .end local v0    # "isHoldingPackageLock":Z
    .end local v1    # "oldSnapshot":Lcom/android/server/pm/Computer;
    .end local v2    # "pendingVersion":I
    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "allowLiveComputer":Z
    throw v7

    .line 1277
    .end local v4    # "rebuildSnapshot":Lcom/android/server/pm/Computer;
    .end local v5    # "rebuildVersion":I
    .restart local v0    # "isHoldingPackageLock":Z
    .restart local v1    # "oldSnapshot":Lcom/android/server/pm/Computer;
    .restart local v2    # "pendingVersion":I
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "allowLiveComputer":Z
    :goto_9b
    monitor-exit v3
    :try_end_9c
    .catchall {:try_start_97 .. :try_end_9c} :catchall_57

    throw v4
.end method

.method public systemReady()V
    .registers 15

    .line 4353
    const-string v0, "Only the system can claim the system is ready"

    invoke-static {v0}, Lcom/android/server/pm/PackageManagerServiceUtils;->enforceSystemOrRoot(Ljava/lang/String;)V

    .line 4356
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 4357
    .local v0, "resolver":Landroid/content/ContentResolver;
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mReleaseOnSystemReady:Ljava/util/List;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2b

    .line 4358
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mReleaseOnSystemReady:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v3

    .local v1, "i":I
    :goto_18
    if-ltz v1, :cond_28

    .line 4359
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mReleaseOnSystemReady:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 4360
    .local v4, "dstCodePath":Ljava/io/File;
    invoke-static {v0, v4}, Lcom/android/internal/content/F2fsUtils;->releaseCompressedBlocks(Landroid/content/ContentResolver;Ljava/io/File;)V

    .line 4358
    .end local v4    # "dstCodePath":Ljava/io/File;
    add-int/lit8 v1, v1, -0x1

    goto :goto_18

    :cond_28
    nop

    .line 4362
    .end local v1    # "i":I
    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mReleaseOnSystemReady:Ljava/util/List;

    .line 4364
    :cond_2b
    iput-boolean v3, p0, Lcom/android/server/pm/PackageManagerService;->mSystemReady:Z

    .line 4365
    new-instance v1, Lcom/android/server/pm/PackageManagerService$4;

    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, v4, v0}, Lcom/android/server/pm/PackageManagerService$4;-><init>(Lcom/android/server/pm/PackageManagerService;Landroid/os/Handler;Landroid/content/ContentResolver;)V

    .line 4378
    .local v1, "co":Landroid/database/ContentObserver;
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "enable_ephemeral_feature"

    .line 4379
    invoke-static {v5}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 4378
    const/4 v6, 0x0

    const/4 v7, -0x1

    invoke-virtual {v4, v5, v6, v1, v7}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 4381
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v5, "instant_apps_enabled"

    .line 4382
    invoke-static {v5}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 4381
    invoke-virtual {v4, v5, v6, v1, v7}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 4383
    invoke-virtual {v1, v3}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 4385
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    const-class v5, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v5}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v4, v5}, Lcom/android/server/pm/AppsFilterImpl;->onSystemReady(Landroid/content/pm/PackageManagerInternal;)V

    .line 4389
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 4390
    invoke-virtual {v4}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 4389
    invoke-static {v4, v6, v5}, Lcom/android/internal/telephony/CarrierAppUtils;->disableCarrierAppsUntilPrivileged(Ljava/lang/String;ILandroid/content/Context;)V

    .line 4392
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->disableSkuSpecificApps()V

    .line 4395
    iget-object v4, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 4396
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "compatibility_mode"

    .line 4395
    invoke-static {v4, v5, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_83

    move v4, v3

    goto :goto_84

    :cond_83
    move v4, v6

    .line 4398
    .local v4, "compatibilityModeEnabled":Z
    :goto_84
    invoke-static {v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->setCompatibilityModeEnabled(Z)V

    .line 4400
    sget-boolean v5, Lcom/android/server/pm/PackageManagerService;->DEBUG_SETTINGS:Z

    if-eqz v5, :cond_a1

    .line 4401
    const-string v5, "PackageManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "compatibility mode:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4404
    :cond_a1
    iget-object v5, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v5

    .line 4405
    :try_start_a7
    iget-object v7, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v8, p0, Lcom/android/server/pm/PackageManagerService;->mComponentResolver:Lcom/android/server/pm/resolution/ComponentResolver;

    invoke-virtual {v7, v8}, Lcom/android/server/pm/Settings;->systemReady(Lcom/android/server/pm/resolution/ComponentResolver;)Ljava/util/ArrayList;

    move-result-object v7

    .line 4406
    .local v7, "changed":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_b0
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v8, v9, :cond_cb

    .line 4407
    iget-object v9, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/android/server/pm/Settings;->writePackageRestrictionsLPr(I)V

    .line 4406
    add-int/lit8 v8, v8, 0x1

    goto :goto_b0

    .line 4409
    .end local v7    # "changed":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v8    # "i":I
    :catchall_c8
    move-exception v2

    goto/16 :goto_1d8

    .line 4406
    .restart local v7    # "changed":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v8    # "i":I
    :cond_cb
    nop

    .line 4409
    .end local v7    # "changed":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v8    # "i":I
    monitor-exit v5
    :try_end_cd
    .catchall {:try_start_a7 .. :try_end_cd} :catchall_c8

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4411
    iget-object v5, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v5}, Lcom/android/server/pm/UserManagerService;->systemReady()V

    .line 4414
    iget-object v5, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v7, Landroid/os/storage/StorageManager;

    invoke-virtual {v5, v7}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/storage/StorageManager;

    .line 4415
    .local v5, "storage":Landroid/os/storage/StorageManager;
    iget-object v7, p0, Lcom/android/server/pm/PackageManagerService;->mStorageEventHelper:Lcom/android/server/pm/StorageEventHelper;

    invoke-virtual {v5, v7}, Landroid/os/storage/StorageManager;->registerListener(Landroid/os/storage/StorageEventListener;)V

    .line 4417
    iget-object v7, p0, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    invoke-virtual {v7}, Lcom/android/server/pm/PackageInstallerService;->systemReady()V

    .line 4418
    iget-object v7, p0, Lcom/android/server/pm/PackageManagerService;->mPackageDexOptimizer:Lcom/android/server/pm/PackageDexOptimizer;

    invoke-virtual {v7}, Lcom/android/server/pm/PackageDexOptimizer;->systemReady()V

    .line 4421
    iget-object v7, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    sget-object v8, Landroid/os/storage/StorageManager;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/android/server/pm/UserManagerService;->reconcileUsers(Ljava/lang/String;)V

    .line 4422
    iget-object v7, p0, Lcom/android/server/pm/PackageManagerService;->mStorageEventHelper:Lcom/android/server/pm/StorageEventHelper;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v8

    sget-object v9, Landroid/os/storage/StorageManager;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    invoke-virtual {v7, v8, v9}, Lcom/android/server/pm/StorageEventHelper;->reconcileApps(Lcom/android/server/pm/Computer;Ljava/lang/String;)V

    .line 4424
    iget-object v7, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-interface {v7}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->onSystemReady()V

    .line 4426
    sget-object v7, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    .line 4427
    .local v7, "grantPermissionsUserIds":[I
    iget-object v8, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v8}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v8

    invoke-virtual {v8, v3, v3, v6}, Lcom/android/server/pm/UserManagerInternal;->getUsers(ZZZ)Ljava/util/List;

    move-result-object v8

    .line 4431
    .local v8, "livingUsers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    .line 4432
    .local v9, "livingUserCount":I
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_116
    if-ge v10, v9, :cond_136

    .line 4433
    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/pm/UserInfo;

    iget v11, v11, Landroid/content/pm/UserInfo;->id:I

    .line 4434
    .local v11, "userId":I
    iget-object v12, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    .line 4435
    invoke-interface {v12, v11}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->getDefaultPermissionGrantFingerprint(I)Ljava/lang/String;

    move-result-object v12

    sget-object v13, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 4434
    invoke-static {v12, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    xor-int/2addr v12, v3

    .line 4437
    .local v12, "isPermissionUpgradeNeeded":Z
    if-eqz v12, :cond_133

    .line 4438
    invoke-static {v7, v11}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v7

    .line 4432
    .end local v11    # "userId":I
    .end local v12    # "isPermissionUpgradeNeeded":Z
    :cond_133
    add-int/lit8 v10, v10, 0x1

    goto :goto_116

    :cond_136
    nop

    .line 4443
    .end local v10    # "i":I
    array-length v3, v7

    move v10, v6

    :goto_139
    if-ge v10, v3, :cond_14c

    aget v11, v7, v10

    .line 4444
    .restart local v11    # "userId":I
    iget-object v12, p0, Lcom/android/server/pm/PackageManagerService;->mLegacyPermissionManager:Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;

    invoke-interface {v12, v11}, Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;->grantDefaultPermissions(I)V

    .line 4445
    iget-object v12, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    sget-object v13, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-interface {v12, v13, v11}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->setDefaultPermissionGrantFingerprint(Ljava/lang/String;I)V

    .line 4443
    .end local v11    # "userId":I
    add-int/lit8 v10, v10, 0x1

    goto :goto_139

    .line 4447
    :cond_14c
    sget-object v3, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    if-ne v7, v3, :cond_155

    .line 4451
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mLegacyPermissionManager:Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;

    invoke-interface {v3}, Lcom/android/server/pm/permission/LegacyPermissionManagerInternal;->scheduleReadDefaultPermissionExceptions()V

    .line 4454
    :cond_155
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppResolverConnection:Lcom/android/server/pm/InstantAppResolverConnection;

    if-eqz v3, :cond_16a

    .line 4455
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    new-instance v10, Lcom/android/server/pm/PackageManagerService$5;

    invoke-direct {v10, p0}, Lcom/android/server/pm/PackageManagerService$5;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    new-instance v11, Landroid/content/IntentFilter;

    const-string v12, "android.intent.action.BOOT_COMPLETED"

    invoke-direct {v11, v12}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v10, v11}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 4465
    :cond_16a
    sget-boolean v3, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_FACEBOOK_DISABLEMENT:Z

    if-eqz v3, :cond_180

    .line 4466
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    new-instance v10, Lcom/android/server/pm/PackageManagerService$6;

    invoke-direct {v10, p0}, Lcom/android/server/pm/PackageManagerService$6;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    new-instance v11, Landroid/content/IntentFilter;

    const-string v12, "com.motorola.blur.service.blur.Actions.CCE_PROVISION_DEVICE_RESPONSE"

    invoke-direct {v11, v12}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v12, 0x2

    invoke-virtual {v3, v10, v11, v12}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 4484
    :cond_180
    new-instance v3, Landroid/content/IntentFilter;

    const-string v10, "android.intent.action.OVERLAY_CHANGED"

    invoke-direct {v3, v10}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 4485
    .local v3, "overlayFilter":Landroid/content/IntentFilter;
    const-string/jumbo v10, "package"

    invoke-virtual {v3, v10}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 4486
    iget-object v10, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    new-instance v11, Lcom/android/server/pm/PackageManagerService$7;

    invoke-direct {v11, p0}, Lcom/android/server/pm/PackageManagerService$7;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    invoke-virtual {v10, v11, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 4513
    iget-object v10, p0, Lcom/android/server/pm/PackageManagerService;->mModuleInfoProvider:Lcom/android/server/pm/ModuleInfoProvider;

    invoke-virtual {v10}, Lcom/android/server/pm/ModuleInfoProvider;->systemReady()V

    .line 4518
    iget-object v10, p0, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    invoke-virtual {v10}, Lcom/android/server/pm/PackageInstallerService;->restoreAndApplyStagedSessionIfNeeded()V

    .line 4520
    iput-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mExistingPackages:Landroid/util/ArraySet;

    .line 4523
    const-string/jumbo v2, "package_manager_service"

    iget-object v10, p0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 4524
    invoke-virtual {v10}, Lcom/android/server/pm/PackageManagerServiceInjector;->getBackgroundExecutor()Ljava/util/concurrent/Executor;

    move-result-object v10

    new-instance v11, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda12;

    invoke-direct {v11, p0}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    .line 4523
    invoke-static {v2, v10, v11}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 4534
    invoke-virtual {p0, v6}, Lcom/android/server/pm/PackageManagerService;->schedulePruneUnusedStaticSharedLibraries(Z)V

    .line 4536
    invoke-static {}, Lcom/android/server/pm/DexOptHelper;->getDexUseManagerLocal()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object v2

    .line 4537
    .local v2, "dexUseManager":Lcom/android/server/art/DexUseManagerLocal;
    if-eqz v2, :cond_1c0

    .line 4538
    invoke-virtual {v2}, Lcom/android/server/art/DexUseManagerLocal;->systemReady()V

    .line 4542
    :cond_1c0
    iget-object v6, p0, Lcom/android/server/pm/PackageManagerService;->mTnPMSEx:Lcom/android/server/pm/ITnPackageManagerServiceEx;

    invoke-interface {v6}, Lcom/android/server/pm/ITnPackageManagerServiceEx;->systemReady()V

    .line 4546
    sget-boolean v6, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_FACEBOOK:Z

    if-eqz v6, :cond_1d7

    .line 4547
    new-instance v6, Landroid/content/IntentFilter;

    const-string v10, "android.intent.action.SIM_STATE_CHANGED"

    invoke-direct {v6, v10}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 4548
    .local v6, "mccmncFilter":Landroid/content/IntentFilter;
    iget-object v10, p0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    iget-object v11, p0, Lcom/android/server/pm/PackageManagerService;->sMccmncReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v10, v11, v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 4551
    .end local v6    # "mccmncFilter":Landroid/content/IntentFilter;
    :cond_1d7
    return-void

    .line 4409
    .end local v2    # "dexUseManager":Lcom/android/server/art/DexUseManagerLocal;
    .end local v3    # "overlayFilter":Landroid/content/IntentFilter;
    .end local v5    # "storage":Landroid/os/storage/StorageManager;
    .end local v7    # "grantPermissionsUserIds":[I
    .end local v8    # "livingUsers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    .end local v9    # "livingUserCount":I
    :goto_1d8
    :try_start_1d8
    monitor-exit v5
    :try_end_1d9
    .catchall {:try_start_1d8 .. :try_end_1d9} :catchall_c8

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method public tryGetMccMncForFacebook()V
    .registers 5

    .line 4579
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 4580
    .local v0, "handler":Landroid/os/Handler;
    new-instance v1, Lcom/android/server/pm/PackageManagerService$9;

    invoke-direct {v1, p0, v0}, Lcom/android/server/pm/PackageManagerService$9;-><init>(Lcom/android/server/pm/PackageManagerService;Landroid/os/Handler;)V

    .line 4623
    .local v1, "r":Ljava/lang/Runnable;
    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4624
    return-void
.end method

.method unsuspendForSuspendingPackage(Lcom/android/server/pm/Computer;Ljava/lang/String;IZ)V
    .registers 12
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "suspendingPackage"    # Ljava/lang/String;
    .param p3, "suspendingUserId"    # I
    .param p4, "inAllUsers"    # Z

    .line 3377
    invoke-interface {p1}, Lcom/android/server/pm/Computer;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 3378
    .local v0, "allPackages":[Ljava/lang/String;
    nop

    .line 3379
    invoke-static {p3, p2}, Landroid/content/pm/UserPackage;->of(ILjava/lang/String;)Landroid/content/pm/UserPackage;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda61;

    invoke-direct {v3, v2}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda61;-><init>(Landroid/content/pm/UserPackage;)V

    move-object v2, v3

    .line 3380
    .local v2, "suspenderPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/content/pm/UserPackage;>;"
    invoke-static {}, Landroid/app/admin/flags/Flags;->crossUserSuspensionEnabledRo()Z

    move-result v3

    if-eqz v3, :cond_27

    if-nez p4, :cond_28

    :cond_27
    goto :goto_3c

    .line 3384
    :cond_28
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v3}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v3

    array-length v4, v3

    :goto_2f
    nop

    if-ge v1, v4, :cond_41

    aget v5, v3, v1

    .line 3385
    .local v5, "targetUserId":I
    iget-object v6, p0, Lcom/android/server/pm/PackageManagerService;->mSuspendPackageHelper:Lcom/android/server/pm/SuspendPackageHelper;

    invoke-virtual {v6, p1, v0, v2, v5}, Lcom/android/server/pm/SuspendPackageHelper;->removeSuspensionsBySuspendingPackage(Lcom/android/server/pm/Computer;[Ljava/lang/String;Ljava/util/function/Predicate;I)V

    .line 3384
    .end local v5    # "targetUserId":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 3381
    :goto_3c
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSuspendPackageHelper:Lcom/android/server/pm/SuspendPackageHelper;

    invoke-virtual {v1, p1, v0, v2, p3}, Lcom/android/server/pm/SuspendPackageHelper;->removeSuspensionsBySuspendingPackage(Lcom/android/server/pm/Computer;[Ljava/lang/String;Ljava/util/function/Predicate;I)V

    .line 3389
    :cond_41
    return-void
.end method

.method public updateComponentLabelIcon(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;I)V
    .registers 22
    .param p1, "componentName"    # Landroid/content/ComponentName;
    .param p2, "nonLocalizedLabel"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "icon"    # Ljava/lang/Integer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "userId"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 3914
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    if-eqz v1, :cond_12d

    .line 3918
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v5

    .line 3919
    .local v5, "callingUid":I
    invoke-virtual/range {p1 .. p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 3921
    .local v6, "componentPkgName":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v7

    .line 3923
    .local v7, "computer":Lcom/android/server/pm/Computer;
    const-wide/16 v8, 0x0

    invoke-interface {v7, v6, v8, v9, v4}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v8

    .line 3924
    .local v8, "componentUid":I
    invoke-static {v5, v8}, Landroid/os/UserHandle;->isSameApp(II)Z

    move-result v9

    const-string v10, "The calling UID ("

    if-eqz v9, :cond_111

    .line 3929
    iget-object v9, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    .line 3930
    const v11, 0x1040291

    invoke-virtual {v9, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 3931
    .local v9, "allowedCallerPkg":Ljava/lang/String;
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_109

    .line 3936
    const-wide/32 v11, 0x100000

    invoke-interface {v7, v9, v11, v12, v4}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v11

    .line 3938
    .local v11, "allowedCallerUid":I
    const/4 v12, -0x1

    if-eq v11, v12, :cond_ed

    invoke-static {v5, v11}, Landroid/os/UserHandle;->isSameApp(II)Z

    move-result v12

    if-eqz v12, :cond_ed

    .line 3942
    invoke-interface {v7, v6}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v10

    .line 3943
    .local v10, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v10, :cond_d4

    invoke-interface {v10}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v12

    if-eqz v12, :cond_d4

    .line 3944
    invoke-interface {v10}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v12

    if-nez v12, :cond_62

    .line 3945
    invoke-interface {v10}, Lcom/android/server/pm/pkg/PackageState;->isUpdatedSystemApp()Z

    move-result v12

    if-eqz v12, :cond_5e

    goto :goto_62

    :cond_5e
    move-object/from16 v16, v7

    goto/16 :goto_d6

    .line 3950
    :cond_62
    :goto_62
    invoke-interface {v7}, Lcom/android/server/pm/Computer;->getComponentResolver()Lcom/android/server/pm/resolution/ComponentResolverApi;

    move-result-object v12

    invoke-interface {v12, v1}, Lcom/android/server/pm/resolution/ComponentResolverApi;->componentExists(Landroid/content/ComponentName;)Z

    move-result v12

    if-eqz v12, :cond_b6

    .line 3954
    invoke-interface {v10, v4}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v12

    .line 3955
    invoke-interface {v12, v1}, Lcom/android/server/pm/pkg/PackageUserStateInternal;->getOverrideLabelIconForComponent(Landroid/content/ComponentName;)Landroid/util/Pair;

    move-result-object v12

    .line 3957
    .local v12, "overrideLabelIcon":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/4 v13, 0x0

    if-nez v12, :cond_79

    move-object v14, v13

    goto :goto_7d

    :cond_79
    iget-object v14, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    .line 3958
    .local v14, "existingLabel":Ljava/lang/String;
    :goto_7d
    if-nez v12, :cond_81

    move-object v15, v13

    goto :goto_85

    :cond_81
    iget-object v15, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v15, Ljava/lang/Integer;

    .line 3960
    .local v15, "existingIcon":Ljava/lang/Integer;
    :goto_85
    invoke-static {v14, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_92

    .line 3961
    invoke-static {v15, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_92

    .line 3963
    return-void

    .line 3966
    :cond_92
    move-object/from16 v16, v7

    .end local v7    # "computer":Lcom/android/server/pm/Computer;
    .local v16, "computer":Lcom/android/server/pm/Computer;
    new-instance v7, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v7, v4, v1, v2, v3}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda3;-><init>(ILandroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v0, v13, v6, v7}, Lcom/android/server/pm/PackageManagerService;->commitPackageStateMutation(Lcom/android/server/pm/pkg/mutate/PackageStateMutator$InitialState;Ljava/lang/String;Ljava/util/function/Consumer;)Lcom/android/server/pm/pkg/mutate/PackageStateMutator$Result;

    .line 3970
    iget-object v7, v0, Lcom/android/server/pm/PackageManagerService;->mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    invoke-virtual/range {p1 .. p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v4, v6, v13}, Lcom/android/server/pm/PendingPackageBroadcasts;->addComponent(ILjava/lang/String;Ljava/lang/String;)V

    .line 3972
    iget-object v7, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/4 v13, 0x1

    invoke-virtual {v7, v13}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v7

    if-nez v7, :cond_b5

    .line 3973
    iget-object v7, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v7, v13, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 3975
    :cond_b5
    return-void

    .line 3951
    .end local v12    # "overrideLabelIcon":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v14    # "existingLabel":Ljava/lang/String;
    .end local v15    # "existingIcon":Ljava/lang/Integer;
    .end local v16    # "computer":Lcom/android/server/pm/Computer;
    .restart local v7    # "computer":Lcom/android/server/pm/Computer;
    :cond_b6
    move-object/from16 v16, v7

    .end local v7    # "computer":Lcom/android/server/pm/Computer;
    .restart local v16    # "computer":Lcom/android/server/pm/Computer;
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Component "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " not found"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3943
    .end local v16    # "computer":Lcom/android/server/pm/Computer;
    .restart local v7    # "computer":Lcom/android/server/pm/Computer;
    :cond_d4
    move-object/from16 v16, v7

    .line 3946
    .end local v7    # "computer":Lcom/android/server/pm/Computer;
    .restart local v16    # "computer":Lcom/android/server/pm/Computer;
    :goto_d6
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Changing the label is not allowed for "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3938
    .end local v10    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v16    # "computer":Lcom/android/server/pm/Computer;
    .restart local v7    # "computer":Lcom/android/server/pm/Computer;
    :cond_ed
    move-object/from16 v16, v7

    .line 3939
    .end local v7    # "computer":Lcom/android/server/pm/Computer;
    .restart local v16    # "computer":Lcom/android/server/pm/Computer;
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ") is not allowed to change a component\'s label or icon"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3932
    .end local v11    # "allowedCallerUid":I
    .end local v16    # "computer":Lcom/android/server/pm/Computer;
    .restart local v7    # "computer":Lcom/android/server/pm/Computer;
    :cond_109
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "There is no package defined as allowed to change a component\'s label or icon"

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3925
    .end local v9    # "allowedCallerPkg":Ljava/lang/String;
    :cond_111
    move-object/from16 v16, v7

    .end local v7    # "computer":Lcom/android/server/pm/Computer;
    .restart local v16    # "computer":Lcom/android/server/pm/Computer;
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ") does not match the target UID"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3915
    .end local v5    # "callingUid":I
    .end local v6    # "componentPkgName":Ljava/lang/String;
    .end local v8    # "componentUid":I
    .end local v16    # "computer":Lcom/android/server/pm/Computer;
    :cond_12d
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Must specify a component"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method updateInstantAppInstallerLocked(Ljava/lang/String;)V
    .registers 3
    .param p1, "modifiedPackage"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 2680
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    nop

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstantAppInstallerActivity:Landroid/content/pm/ActivityInfo;

    .line 2681
    invoke-virtual {v0}, Landroid/content/pm/ActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 2682
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 2683
    return-void

    .line 2685
    :cond_16
    invoke-direct {p0}, Lcom/android/server/pm/PackageManagerService;->getInstantAppInstallerLPr()Landroid/content/pm/ActivityInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/pm/PackageManagerService;->setUpInstantAppInstallerActivityLP(Landroid/content/pm/ActivityInfo;)V

    .line 2686
    return-void
.end method

.method public updatePackagesIfNeeded()V
    .registers 2

    .line 3158
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mDexOptHelper:Lcom/android/server/pm/DexOptHelper;

    invoke-virtual {v0}, Lcom/android/server/pm/DexOptHelper;->performPackageDexOptUpgradeIfNeeded()V

    .line 3159
    return-void
.end method

.method updateSequenceNumberLP(Lcom/android/server/pm/PackageSetting;[I)V
    .registers 5
    .param p1, "pkgSetting"    # Lcom/android/server/pm/PackageSetting;
    .param p2, "userList"    # [I

    .line 3072
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mChangedPackagesTracker:Lcom/android/server/pm/ChangedPackagesTracker;

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lcom/android/server/pm/ChangedPackagesTracker;->updateSequenceNumber(Ljava/lang/String;[I)V

    .line 3073
    return-void
.end method

.method public verifyHoldLockToken(Landroid/os/IBinder;)V
    .registers 4
    .param p1, "token"    # Landroid/os/IBinder;

    .line 8017
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_34

    .line 8021
    if-eqz p1, :cond_2b

    .line 8025
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "holdLock:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-ne v0, p0, :cond_23

    .line 8028
    return-void

    .line 8026
    :cond_23
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Invalid holdLock() token"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 8022
    :cond_2b
    new-instance v0, Ljava/lang/SecurityException;

    const-string/jumbo v1, "null holdLockToken"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 8018
    :cond_34
    new-instance v0, Ljava/lang/SecurityException;

    const-string/jumbo v1, "holdLock requires a debuggable build"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method verifyReplacingVersionCode(Landroid/content/pm/PackageInfoLite;JI)Landroid/util/Pair;
    .registers 6
    .param p1, "pkgLite"    # Landroid/content/pm/PackageInfoLite;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "requiredInstalledVersionCode"    # J
    .param p4, "installFlags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageInfoLite;",
            "JI)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 8564
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mInstallPackageHelper:Lcom/android/server/pm/InstallPackageHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/pm/InstallPackageHelper;->verifyReplacingVersionCode(Landroid/content/pm/PackageInfoLite;JI)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method public waitForAppDataPrepared()V
    .registers 3

    .line 4345
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPrepareAppDataFuture:Ljava/util/concurrent/Future;

    if-nez v0, :cond_5

    .line 4346
    return-void

    .line 4348
    :cond_5
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPrepareAppDataFuture:Ljava/util/concurrent/Future;

    const-string/jumbo v1, "wait for prepareAppData"

    invoke-static {v0, v1}, Lcom/android/internal/util/ConcurrentUtils;->waitForFutureNoInterrupt(Ljava/util/concurrent/Future;Ljava/lang/String;)Ljava/lang/Object;

    .line 4349
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPrepareAppDataFuture:Ljava/util/concurrent/Future;

    .line 4350
    return-void
.end method

.method writePackageList(I)V
    .registers 5
    .param p1, "userId"    # I

    .line 1721
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 1722
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v2, 0x13

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1723
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/Settings;->writePackageListLPr(I)V

    .line 1724
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_17

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1725
    return-void

    .line 1724
    :catchall_17
    move-exception v1

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method writePendingRestrictions()V
    .registers 5

    .line 1696
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 1697
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mBackgroundHandler:Landroid/os/Handler;

    const/16 v2, 0xe

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1698
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    monitor-enter v1
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_1e

    .line 1699
    :try_start_10
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_22

    .line 1700
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_10 .. :try_end_19} :catchall_20

    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_1e

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1705
    :catchall_1e
    move-exception v1

    goto :goto_41

    .line 1704
    :catchall_20
    move-exception v2

    goto :goto_3f

    .line 1702
    :cond_22
    :try_start_22
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    new-instance v3, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda67;

    invoke-direct {v3}, Lcom/android/server/pm/PackageManagerService$$ExternalSyntheticLambda67;-><init>()V

    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Integer;

    .line 1703
    .local v2, "dirtyUsers":[Ljava/lang/Integer;
    iget-object v3, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    invoke-virtual {v3}, Landroid/util/ArraySet;->clear()V

    .line 1704
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_22 .. :try_end_35} :catchall_20

    .line 1705
    :try_start_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_1e

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1706
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v2}, Lcom/android/server/pm/Settings;->writePackageRestrictions([Ljava/lang/Integer;)V

    .line 1707
    return-void

    .line 1704
    .end local v2    # "dirtyUsers":[Ljava/lang/Integer;
    :goto_3f
    :try_start_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_20

    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    :try_start_40
    throw v2

    .line 1705
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_40 .. :try_end_42} :catchall_1e

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method writeSettings(Z)V
    .registers 5
    .param p1, "sync"    # Z

    .line 1710
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 1711
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1712
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mBackgroundHandler:Landroid/os/Handler;

    const/16 v2, 0xe

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1713
    invoke-virtual {p0, p1}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP(Z)V

    .line 1714
    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    monitor-enter v1
    :try_end_1a
    .catchall {:try_start_6 .. :try_end_1a} :catchall_25

    .line 1715
    :try_start_1a
    iget-object v2, p0, Lcom/android/server/pm/PackageManagerService;->mDirtyUsers:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->clear()V

    .line 1716
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_1a .. :try_end_20} :catchall_27

    .line 1717
    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_25

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1718
    return-void

    .line 1717
    :catchall_25
    move-exception v1

    goto :goto_2a

    .line 1716
    :catchall_27
    move-exception v2

    :try_start_28
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    .end local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .end local p1    # "sync":Z
    :try_start_29
    throw v2

    .line 1717
    .restart local p0    # "this":Lcom/android/server/pm/PackageManagerService;
    .restart local p1    # "sync":Z
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_29 .. :try_end_2b} :catchall_25

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method writeSettingsLPrTEMP()V
    .registers 2

    .line 8012
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP(Z)V

    .line 8013
    return-void
.end method

.method writeSettingsLPrTEMP(Z)V
    .registers 4
    .param p1, "sync"    # Z

    .line 8005
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer(Z)Lcom/android/server/pm/Computer;

    .line 8006
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v1, v1, Lcom/android/server/pm/Settings;->mPermissions:Lcom/android/server/pm/permission/LegacyPermissionSettings;

    invoke-interface {v0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->writeLegacyPermissionsTEMP(Lcom/android/server/pm/permission/LegacyPermissionSettings;)V

    .line 8007
    iget-object v0, p0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v1, p0, Lcom/android/server/pm/PackageManagerService;->mLiveComputer:Lcom/android/server/pm/ComputerLocked;

    invoke-virtual {v0, v1, p1}, Lcom/android/server/pm/Settings;->writeLPr(Lcom/android/server/pm/Computer;Z)V

    .line 8008
    return-void
.end method
