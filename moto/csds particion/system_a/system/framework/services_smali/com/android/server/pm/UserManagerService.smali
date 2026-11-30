.class public Lcom/android/server/pm/UserManagerService;
.super Landroid/os/IUserManager$Stub;
.source "UserManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;,
        Lcom/android/server/pm/UserManagerService$WatchedUserStates;,
        Lcom/android/server/pm/UserManagerService$MainHandler;,
        Lcom/android/server/pm/UserManagerService$LocalService;,
        Lcom/android/server/pm/UserManagerService$SettingsObserver;,
        Lcom/android/server/pm/UserManagerService$UserData;,
        Lcom/android/server/pm/UserManagerService$DisableQuietModeUserUnlockedCallback;,
        Lcom/android/server/pm/UserManagerService$LifeCycle;
    }
.end annotation


# static fields
.field private static final ALLOWED_FLAGS_FOR_CREATE_USERS_PERMISSION:I = 0x100972c

.field private static final ATTR_CONVERTED_FROM_PRE_CREATED:Ljava/lang/String; = "convertedFromPreCreated"

.field private static final ATTR_CREATION_TIME:Ljava/lang/String; = "created"

.field private static final ATTR_FLAGS:Ljava/lang/String; = "flags"

.field private static final ATTR_GUEST_TO_REMOVE:Ljava/lang/String; = "guestToRemove"

.field private static final ATTR_ICON_PATH:Ljava/lang/String; = "icon"

.field private static final ATTR_ID:Ljava/lang/String; = "id"

.field private static final ATTR_KEY:Ljava/lang/String; = "key"

.field private static final ATTR_LAST_ENTERED_FOREGROUND_TIME:Ljava/lang/String; = "lastEnteredForeground"

.field private static final ATTR_LAST_LOGGED_IN_FINGERPRINT:Ljava/lang/String; = "lastLoggedInFingerprint"

.field private static final ATTR_LAST_LOGGED_IN_TIME:Ljava/lang/String; = "lastLoggedIn"

.field private static final ATTR_MULTIPLE:Ljava/lang/String; = "m"

.field private static final ATTR_NEXT_SERIAL_NO:Ljava/lang/String; = "nextSerialNumber"

.field private static final ATTR_PARTIAL:Ljava/lang/String; = "partial"

.field private static final ATTR_PRE_CREATED:Ljava/lang/String; = "preCreated"

.field private static final ATTR_PROFILE_BADGE:Ljava/lang/String; = "profileBadge"

.field private static final ATTR_PROFILE_GROUP_ID:Ljava/lang/String; = "profileGroupId"

.field private static final ATTR_RESTRICTED_PROFILE_PARENT_ID:Ljava/lang/String; = "restrictedProfileParentId"

.field private static final ATTR_SEED_ACCOUNT_NAME:Ljava/lang/String; = "seedAccountName"

.field private static final ATTR_SEED_ACCOUNT_TYPE:Ljava/lang/String; = "seedAccountType"

.field private static final ATTR_SERIAL_NO:Ljava/lang/String; = "serialNumber"

.field private static final ATTR_TYPE:Ljava/lang/String; = "type"

.field private static final ATTR_TYPE_BOOLEAN:Ljava/lang/String; = "b"

.field private static final ATTR_TYPE_BUNDLE:Ljava/lang/String; = "B"

.field private static final ATTR_TYPE_BUNDLE_ARRAY:Ljava/lang/String; = "BA"

.field private static final ATTR_TYPE_INTEGER:Ljava/lang/String; = "i"

.field private static final ATTR_TYPE_STRING:Ljava/lang/String; = "s"

.field private static final ATTR_TYPE_STRING_ARRAY:Ljava/lang/String; = "sa"

.field private static final ATTR_USER_TYPE_VERSION:Ljava/lang/String; = "userTypeConfigVersion"

.field private static final ATTR_USER_VERSION:Ljava/lang/String; = "version"

.field private static final ATTR_VALUE_TYPE:Ljava/lang/String; = "type"

.field private static final BOOT_USER_SET_TIMEOUT_MS:J = 0x493e0L

.field private static final CUSTOM_BIOMETRIC_PROMPT_LOGO_DESCRIPTION_KEY:Ljava/lang/String; = "custom_logo_description"

.field private static final CUSTOM_BIOMETRIC_PROMPT_LOGO_RES_ID_KEY:Ljava/lang/String; = "custom_logo_res_id"

.field static final DBG:Z = false

.field public static final DBG_ALLOCATION:Z = false

.field static final DBG_MUMD:Z = false

.field private static final DBG_WITH_STACKTRACE:Z = false

.field private static final EPOCH_PLUS_30_YEARS:J = 0xdc46c32800L

.field private static final LOG_TAG:Ljava/lang/String; = "UserManagerService"

.field static final MAX_RECENTLY_REMOVED_IDS_SIZE:I = 0x64
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MAX_USER_ID:I = 0x53e1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MIN_USER_ID:I = 0xa
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final PRIVATE_SPACE_AUTO_LOCK_INACTIVITY_ALARM_WINDOW_MS:J

.field private static final PRIVATE_SPACE_AUTO_LOCK_INACTIVITY_TIMEOUT_MS:J = 0x493e0L

.field private static final PRIVATE_SPACE_AUTO_LOCK_TIMER_TAG:Ljava/lang/String; = "PrivateSpaceAutoLockTimer"

.field private static final RELEASE_DELETED_USER_ID:Z = false

.field private static final RESTRICTIONS_FILE_PREFIX:Ljava/lang/String; = "res_"

.field private static final TAG_ACCOUNT:Ljava/lang/String; = "account"

.field private static final TAG_DEVICE_OWNER_USER_ID:Ljava/lang/String; = "deviceOwnerUserId"

.field private static final TAG_DEVICE_POLICY_GLOBAL_RESTRICTIONS:Ljava/lang/String; = "device_policy_global_restrictions"

.field private static final TAG_DEVICE_POLICY_LOCAL_RESTRICTIONS:Ljava/lang/String; = "device_policy_local_restrictions"

.field private static final TAG_DEVICE_POLICY_RESTRICTIONS:Ljava/lang/String; = "device_policy_restrictions"

.field private static final TAG_ENTRY:Ljava/lang/String; = "entry"

.field private static final TAG_GLOBAL_RESTRICTION_OWNER_ID:Ljava/lang/String; = "globalRestrictionOwnerUserId"

.field private static final TAG_GUEST_RESTRICTIONS:Ljava/lang/String; = "guestRestrictions"

.field private static final TAG_IGNORE_PREPARE_STORAGE_ERRORS:Ljava/lang/String; = "ignorePrepareStorageErrors"

.field private static final TAG_LAST_REQUEST_QUIET_MODE_ENABLED_CALL:Ljava/lang/String; = "lastRequestQuietModeEnabledCall"

.field private static final TAG_NAME:Ljava/lang/String; = "name"

.field private static final TAG_RESTRICTIONS:Ljava/lang/String; = "restrictions"

.field private static final TAG_SEED_ACCOUNT_OPTIONS:Ljava/lang/String; = "seedAccountOptions"

.field private static final TAG_USER:Ljava/lang/String; = "user"

.field private static final TAG_USERS:Ljava/lang/String; = "users"

.field private static final TAG_USER_PROPERTIES:Ljava/lang/String; = "userProperties"

.field private static final TAG_VALUE:Ljava/lang/String; = "value"

.field private static final TRON_DEMO_CREATED:Ljava/lang/String; = "users_demo_created"

.field private static final TRON_GUEST_CREATED:Ljava/lang/String; = "users_guest_created"

.field private static final TRON_USER_CREATED:Ljava/lang/String; = "users_user_created"

.field private static final USER_INFO_DIR:Ljava/lang/String;

.field private static final USER_LIST_FILENAME:Ljava/lang/String; = "userlist.xml"

.field private static final USER_PHOTO_FILENAME:Ljava/lang/String; = "photo.png"

.field private static final USER_PHOTO_FILENAME_TMP:Ljava/lang/String; = "photo.png.tmp"

.field private static final USER_VERSION:I = 0xb

.field static final WRITE_USER_DELAY:I = 0x7d0

.field static final WRITE_USER_LIST_MSG:I = 0x2

.field static final WRITE_USER_MSG:I = 0x1

.field private static final XML_SUFFIX:Ljava/lang/String; = ".xml"

.field private static sInstance:Lcom/android/server/pm/UserManagerService;


# instance fields
.field private final ACTION_DISABLE_QUIET_MODE_AFTER_UNLOCK:Ljava/lang/String;

.field private mAmInternal:Landroid/app/ActivityManagerInternal;

.field private mAppOpsService:Lcom/android/internal/app/IAppOpsService;

.field private final mAppRestrictionsLock:Ljava/lang/Object;

.field private final mAppliedUserRestrictions:Lcom/android/server/pm/RestrictionsSet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRestrictionsLock"
        }
    .end annotation
.end field

.field private final mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRestrictionsLock"
        }
    .end annotation
.end field

.field private mBootUser:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation
.end field

.field private final mBootUserLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRestrictionsLock"
        }
    .end annotation
.end field

.field private final mConfigurationChangeReceiver:Landroid/content/BroadcastReceiver;

.field private final mContext:Landroid/content/Context;

.field private final mDeviceInactivityBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mDevicePolicyManagerInternal:Landroid/app/admin/DevicePolicyManagerInternal;

.field private final mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRestrictionsLock"
        }
    .end annotation
.end field

.field private final mDisableQuietModeCallback:Landroid/content/BroadcastReceiver;

.field private mForceEphemeralUsers:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation
.end field

.field private final mGuestRestrictions:Landroid/os/Bundle;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mGuestRestrictions"
        }
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field private final mInternalExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private mIsDeviceInactivityBroadcastReceiverRegistered:Z

.field private mIsDeviceManaged:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation
.end field

.field private final mIsUserManaged:Landroid/util/SparseBooleanArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation
.end field

.field private mKeyguardLockedStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

.field private final mLastConfiguration:Landroid/content/res/Configuration;

.field private final mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

.field private final mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

.field private mNextSerialNumber:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation
.end field

.field private final mOwnerName:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mOwnerNameTypedValue:Landroid/util/TypedValue;

.field private final mPackagesLock:Ljava/lang/Object;

.field private final mPm:Lcom/android/server/pm/PackageManagerService;

.field private mPmInternal:Landroid/content/pm/PackageManagerInternal;

.field private final mPrivateSpaceAutoLockSettingsObserver:Lcom/android/server/pm/UserManagerService$SettingsObserver;

.field private mPrivateSpaceAutoLockTimer:Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;

.field private final mRecentlyRemovedIds:Ljava/util/LinkedList;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mRemovingUserIds:Landroid/util/SparseBooleanArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation
.end field

.field private final mRestrictionsLock:Ljava/lang/Object;

.field private final mSystemPackageInstaller:Lcom/android/server/pm/UserSystemPackageInstaller;

.field private mUpdatingSystemUserMode:Z

.field public final mUser0Allocations:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mUserDataPreparer:Lcom/android/server/pm/UserDataPreparer;

.field private mUserIds:[I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation
.end field

.field private mUserIdsIncludingPreCreated:[I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation
.end field

.field private final mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

.field private final mUserLifecycleListeners:Ljava/util/ArrayList;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUserLifecycleListeners"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/pm/UserManagerInternal$UserLifecycleListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mUserListFile:Ljava/io/File;

.field private final mUserRestrictionToken:Landroid/os/IBinder;

.field private final mUserRestrictionsListeners:Ljava/util/ArrayList;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUserRestrictionsListeners"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/pm/UserManagerInternal$UserRestrictionsListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUserStates"
        }
    .end annotation
.end field

.field private mUserTypeVersion:I

.field private final mUserTypes:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/UserTypeDetails;",
            ">;"
        }
    .end annotation
.end field

.field private mUserVersion:I

.field private final mUserVisibilityMediator:Lcom/android/server/pm/UserVisibilityMediator;

.field private final mUsers:Landroid/util/SparseArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/pm/UserManagerService$UserData;",
            ">;"
        }
    .end annotation
.end field

.field private final mUsersDir:Ljava/io/File;

.field private final mUsersLock:Ljava/lang/Object;


# direct methods
.method public static synthetic $r8$lambda$-nIi6LRodwAORSqw6XAooGUSiIc(Lcom/android/server/pm/UserManagerService;Landroid/content/pm/UserInfo;Ljava/lang/Object;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->lambda$convertPreCreatedUserIfPossible$6(Landroid/content/pm/UserInfo;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$26ui7_lCqlzkPpzw0dz2f9n5uFs(Lcom/android/server/pm/UserManagerService;Landroid/os/Bundle;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->lambda$updateUserRestrictionsInternalLR$3(Landroid/os/Bundle;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$8eV6Xmej9_mxKEMO7xMgASyHpwA(Lcom/android/server/pm/UserManagerService;Landroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/UserManagerService;->lambda$someUserHasAccountNoChecks$7(Landroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$IDqJCV1QygbphXUPbZPRN4aTFhA(Lcom/android/server/pm/UserManagerService;IZLandroid/content/IntentSender;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/UserManagerService;->lambda$setQuietModeEnabledAsync$1(IZLandroid/content/IntentSender;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NMj-qB85ijSYwf8IH4Vvg91OKvo(Landroid/os/IUserRestrictionsListener;ILandroid/os/Bundle;Landroid/os/Bundle;)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/pm/UserManagerService;->lambda$addUserRestrictionsListener$2(Landroid/os/IUserRestrictionsListener;ILandroid/os/Bundle;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rRhoSdlK7ENXzeQ0MuUSUFWjg60(Lcom/android/server/pm/UserManagerService;IZLandroid/content/IntentSender;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/UserManagerService;->lambda$setQuietModeEnabledAsync$0(IZLandroid/content/IntentSender;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tsX7gCLULeeS3JBY0HD-bzVn0iQ(Lcom/android/server/pm/UserManagerService;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->lambda$getUserListFile$4(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vpJVddHmPlPLapyRDgqvMTpabok(Lcom/android/server/pm/UserManagerService;IILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/UserManagerService;->lambda$getUserFile$5(IILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yIybRUvnMFarqB2JHfYXkMUsauk(Lcom/android/server/pm/UserManagerService;ILjava/util/List;)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->onPullAtom(ILjava/util/List;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmBootUserLatch(Lcom/android/server/pm/UserManagerService;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mBootUserLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/pm/UserManagerService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/pm/UserManagerService;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsDeviceManaged(Lcom/android/server/pm/UserManagerService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/pm/UserManagerService;->mIsDeviceManaged:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsUserManaged(Lcom/android/server/pm/UserManagerService;)Landroid/util/SparseBooleanArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mIsUserManaged:Landroid/util/SparseBooleanArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackagesLock(Lcom/android/server/pm/UserManagerService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPm(Lcom/android/server/pm/UserManagerService;)Lcom/android/server/pm/PackageManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRestrictionsLock(Lcom/android/server/pm/UserManagerService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserJourneyLogger(Lcom/android/server/pm/UserManagerService;)Lcom/android/server/pm/UserJourneyLogger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserLifecycleListeners(Lcom/android/server/pm/UserManagerService;)Ljava/util/ArrayList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mUserLifecycleListeners:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserRestrictionsListeners(Lcom/android/server/pm/UserManagerService;)Ljava/util/ArrayList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mUserRestrictionsListeners:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserStates(Lcom/android/server/pm/UserManagerService;)Lcom/android/server/pm/UserManagerService$WatchedUserStates;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserVisibilityMediator(Lcom/android/server/pm/UserManagerService;)Lcom/android/server/pm/UserVisibilityMediator;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mUserVisibilityMediator:Lcom/android/server/pm/UserVisibilityMediator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUsers(Lcom/android/server/pm/UserManagerService;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUsersLock(Lcom/android/server/pm/UserManagerService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmForceEphemeralUsers(Lcom/android/server/pm/UserManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/pm/UserManagerService;->mForceEphemeralUsers:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsDeviceManaged(Lcom/android/server/pm/UserManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/pm/UserManagerService;->mIsDeviceManaged:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyUserRestrictionsLR(Lcom/android/server/pm/UserManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->applyUserRestrictionsLR(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelPendingAutoLockAlarms(Lcom/android/server/pm/UserManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->cancelPendingAutoLockAlarms()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcleanupPartialUsers(Lcom/android/server/pm/UserManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->cleanupPartialUsers()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcleanupPreCreatedUsers(Lcom/android/server/pm/UserManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->cleanupPreCreatedUsers()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateUserInternalUnchecked(Lcom/android/server/pm/UserManagerService;Ljava/lang/String;Ljava/lang/String;IIZ[Ljava/lang/String;Ljava/lang/Object;)Landroid/content/pm/UserInfo;
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/pm/UserManagerService;->createUserInternalUnchecked(Ljava/lang/String;Ljava/lang/String;IIZ[Ljava/lang/String;Ljava/lang/Object;)Landroid/content/pm/UserInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfinishRemoveUser(Lcom/android/server/pm/UserManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->finishRemoveUser(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetActivityManagerInternal(Lcom/android/server/pm/UserManagerService;)Landroid/app/ActivityManagerInternal;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getActivityManagerInternal()Landroid/app/ActivityManagerInternal;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetBootUserUnchecked(Lcom/android/server/pm/UserManagerService;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getBootUserUnchecked()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetCommunalProfileIdUnchecked(Lcom/android/server/pm/UserManagerService;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getCommunalProfileIdUnchecked()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetEffectiveUserRestrictions(Lcom/android/server/pm/UserManagerService;I)Landroid/os/Bundle;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getEffectiveUserRestrictions(I)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetMainUserIdUnchecked(Lcom/android/server/pm/UserManagerService;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getMainUserIdUnchecked()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetProfileIdsLU(Lcom/android/server/pm/UserManagerService;ILjava/lang/String;ZZ)Landroid/util/IntArray;
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/UserManagerService;->getProfileIdsLU(ILjava/lang/String;ZZ)Landroid/util/IntArray;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetProfileParentIdUnchecked(Lcom/android/server/pm/UserManagerService;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getProfileParentIdUnchecked(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetUserDataLU(Lcom/android/server/pm/UserManagerService;I)Lcom/android/server/pm/UserManagerService$UserData;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetUserDataNoChecks(Lcom/android/server/pm/UserManagerService;I)Lcom/android/server/pm/UserManagerService$UserData;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetUserInfoLU(Lcom/android/server/pm/UserManagerService;I)Landroid/content/pm/UserInfo;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetUserInfoNoChecks(Lcom/android/server/pm/UserManagerService;I)Landroid/content/pm/UserInfo;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoNoChecks(I)Landroid/content/pm/UserInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetUserPropertiesInternal(Lcom/android/server/pm/UserManagerService;I)Landroid/content/pm/UserProperties;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserPropertiesInternal(I)Landroid/content/pm/UserProperties;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetUserTypeDetails(Lcom/android/server/pm/UserManagerService;Landroid/content/pm/UserInfo;)Lcom/android/server/pm/UserTypeDetails;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetails(Landroid/content/pm/UserInfo;)Lcom/android/server/pm/UserTypeDetails;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetUserTypeDetailsNoChecks(Lcom/android/server/pm/UserManagerService;I)Lcom/android/server/pm/UserTypeDetails;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetailsNoChecks(I)Lcom/android/server/pm/UserTypeDetails;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetUsersInternal(Lcom/android/server/pm/UserManagerService;ZZZ)Ljava/util/List;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/UserManagerService;->getUsersInternal(ZZZ)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minvalidateOwnerNameIfNecessary(Lcom/android/server/pm/UserManagerService;Landroid/content/res/Resources;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->invalidateOwnerNameIfNecessary(Landroid/content/res/Resources;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mregisterStatsCallbacks(Lcom/android/server/pm/UserManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->registerStatsCallbacks()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveAllUsersExceptSystemAndPermanentAdminMain(Lcom/android/server/pm/UserManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->removeAllUsersExceptSystemAndPermanentAdminMain()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveUserState(Lcom/android/server/pm/UserManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->removeUserState(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveUserWithProfilesUnchecked(Lcom/android/server/pm/UserManagerService;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->removeUserWithProfilesUnchecked(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msendUserInfoChangedBroadcast(Lcom/android/server/pm/UserManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->sendUserInfoChangedBroadcast(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDefaultCrossProfileIntentFilters(Lcom/android/server/pm/UserManagerService;ILcom/android/server/pm/UserTypeDetails;Landroid/os/Bundle;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/UserManagerService;->setDefaultCrossProfileIntentFilters(ILcom/android/server/pm/UserTypeDetails;Landroid/os/Bundle;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDevicePolicyUserRestrictionsInner(Lcom/android/server/pm/UserManagerService;ILandroid/os/Bundle;Lcom/android/server/pm/RestrictionsSet;Z)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/UserManagerService;->setDevicePolicyUserRestrictionsInner(ILandroid/os/Bundle;Lcom/android/server/pm/RestrictionsSet;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetLastEnteredForegroundTimeToNow(Lcom/android/server/pm/UserManagerService;Lcom/android/server/pm/UserManagerService$UserData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->setLastEnteredForegroundTimeToNow(Lcom/android/server/pm/UserManagerService$UserData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartCommunalProfile(Lcom/android/server/pm/UserManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->startCommunalProfile()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwriteBitmapLP(Lcom/android/server/pm/UserManagerService;Landroid/content/pm/UserInfo;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->writeBitmapLP(Landroid/content/pm/UserInfo;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwriteUserLP(Lcom/android/server/pm/UserManagerService;Lcom/android/server/pm/UserManagerService$UserData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwriteUserListLP(Lcom/android/server/pm/UserManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->writeUserListLP()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smisAutoLockForPrivateSpaceEnabled()Z
    .registers 1

    .line 0
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->isAutoLockForPrivateSpaceEnabled()Z

    move-result v0

    return v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "system"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "users"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/UserManagerService;->USER_INFO_DIR:Ljava/lang/String;

    .line 334
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 335
    const-wide/16 v1, 0x37

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/pm/UserManagerService;->PRIVATE_SPACE_AUTO_LOCK_INACTIVITY_ALARM_WINDOW_MS:J

    .line 334
    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1034
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 1035
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    .line 1034
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/UserManagerService;-><init>(Landroid/content/Context;Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/UserDataPreparer;Ljava/lang/Object;Ljava/io/File;Landroid/util/SparseArray;)V

    .line 1036
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/UserDataPreparer;Ljava/lang/Object;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pm"    # Lcom/android/server/pm/PackageManagerService;
    .param p3, "userDataPreparer"    # Lcom/android/server/pm/UserDataPreparer;
    .param p4, "packagesLock"    # Ljava/lang/Object;

    .line 1045
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v5

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/UserManagerService;-><init>(Landroid/content/Context;Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/UserDataPreparer;Ljava/lang/Object;Ljava/io/File;Landroid/util/SparseArray;)V

    .line 1047
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/UserDataPreparer;Ljava/lang/Object;Ljava/io/File;Landroid/util/SparseArray;)V
    .registers 21
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pm"    # Lcom/android/server/pm/PackageManagerService;
    .param p3, "userDataPreparer"    # Lcom/android/server/pm/UserDataPreparer;
    .param p4, "packagesLock"    # Ljava/lang/Object;
    .param p5, "dataDir"    # Ljava/io/File;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/server/pm/PackageManagerService;",
            "Lcom/android/server/pm/UserDataPreparer;",
            "Ljava/lang/Object;",
            "Ljava/io/File;",
            "Landroid/util/SparseArray<",
            "Lcom/android/server/pm/UserManagerService$UserData;",
            ">;)V"
        }
    .end annotation

    .line 1052
    .local p6, "users":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/UserManagerService$UserData;>;"
    move-object v1, p0

    invoke-direct {p0}, Landroid/os/IUserManager$Stub;-><init>()V

    .line 355
    const/4 v0, 0x2

    invoke-static {v0}, Lcom/android/server/LockGuard;->installNewLock(I)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    .line 356
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    .line 358
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mAppRestrictionsLock:Ljava/lang/Object;

    .line 367
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mUserRestrictionToken:Landroid/os/IBinder;

    .line 380
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mBootUserLatch:Ljava/util/concurrent/CountDownLatch;

    .line 477
    new-instance v0, Lcom/android/server/pm/RestrictionsSet;

    invoke-direct {v0}, Lcom/android/server/pm/RestrictionsSet;-><init>()V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 492
    new-instance v0, Lcom/android/server/pm/RestrictionsSet;

    invoke-direct {v0}, Lcom/android/server/pm/RestrictionsSet;-><init>()V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 501
    new-instance v0, Lcom/android/server/pm/RestrictionsSet;

    invoke-direct {v0}, Lcom/android/server/pm/RestrictionsSet;-><init>()V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mAppliedUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 510
    new-instance v0, Lcom/android/server/pm/RestrictionsSet;

    invoke-direct {v0}, Lcom/android/server/pm/RestrictionsSet;-><init>()V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 513
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    .line 524
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    .line 530
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mRecentlyRemovedIds:Ljava/util/LinkedList;

    .line 541
    const/4 v0, 0x0

    iput v0, v1, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    .line 542
    iput v0, v1, Lcom/android/server/pm/UserManagerService;->mUserTypeVersion:I

    .line 551
    new-instance v3, Landroid/util/SparseBooleanArray;

    invoke-direct {v3}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mIsUserManaged:Landroid/util/SparseBooleanArray;

    .line 554
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mUserRestrictionsListeners:Ljava/util/ArrayList;

    .line 558
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mUserLifecycleListeners:Ljava/util/ArrayList;

    .line 561
    new-instance v3, Lcom/android/server/pm/UserJourneyLogger;

    invoke-direct {v3}, Lcom/android/server/pm/UserJourneyLogger;-><init>()V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    .line 602
    const-string v3, "com.android.server.pm.DISABLE_QUIET_MODE_AFTER_UNLOCK"

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->ACTION_DISABLE_QUIET_MODE_AFTER_UNLOCK:Ljava/lang/String;

    .line 605
    new-instance v3, Lcom/android/server/pm/UserManagerService$1;

    invoke-direct {v3, p0}, Lcom/android/server/pm/UserManagerService$1;-><init>(Lcom/android/server/pm/UserManagerService;)V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mDisableQuietModeCallback:Landroid/content/BroadcastReceiver;

    .line 619
    iput-boolean v0, v1, Lcom/android/server/pm/UserManagerService;->mIsDeviceInactivityBroadcastReceiverRegistered:Z

    .line 621
    new-instance v3, Lcom/android/server/pm/UserManagerService$2;

    invoke-direct {v3, p0}, Lcom/android/server/pm/UserManagerService$2;-><init>(Lcom/android/server/pm/UserManagerService;)V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mDeviceInactivityBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 836
    new-instance v3, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mOwnerName:Ljava/util/concurrent/atomic/AtomicReference;

    .line 838
    new-instance v3, Landroid/util/TypedValue;

    invoke-direct {v3}, Landroid/util/TypedValue;-><init>()V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mOwnerNameTypedValue:Landroid/util/TypedValue;

    .line 840
    new-instance v3, Landroid/content/res/Configuration;

    invoke-direct {v3}, Landroid/content/res/Configuration;-><init>()V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mLastConfiguration:Landroid/content/res/Configuration;

    .line 842
    new-instance v3, Lcom/android/server/pm/UserManagerService$3;

    invoke-direct {v3, p0}, Lcom/android/server/pm/UserManagerService$3;-><init>(Lcom/android/server/pm/UserManagerService;)V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mConfigurationChangeReceiver:Landroid/content/BroadcastReceiver;

    .line 935
    new-instance v3, Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    invoke-direct {v3, p0}, Lcom/android/server/pm/UserManagerService$WatchedUserStates;-><init>(Lcom/android/server/pm/UserManagerService;)V

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    .line 940
    const/16 v3, -0x2710

    iput v3, v1, Lcom/android/server/pm/UserManagerService;->mBootUser:I

    .line 1053
    move-object v3, p1

    iput-object v3, v1, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 1054
    move-object/from16 v4, p2

    iput-object v4, v1, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 1055
    move-object/from16 v5, p4

    iput-object v5, v1, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    .line 1056
    if-eqz p6, :cond_c5

    move-object/from16 v6, p6

    goto :goto_ca

    :cond_c5
    new-instance v6, Landroid/util/SparseArray;

    invoke-direct {v6}, Landroid/util/SparseArray;-><init>()V

    :goto_ca
    iput-object v6, v1, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    .line 1057
    new-instance v6, Lcom/android/server/pm/UserManagerService$MainHandler;

    invoke-direct {v6, p0}, Lcom/android/server/pm/UserManagerService$MainHandler;-><init>(Lcom/android/server/pm/UserManagerService;)V

    iput-object v6, v1, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    .line 1058
    new-instance v6, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v12, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    new-instance v13, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v13}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-wide/16 v10, 0x18

    move-object v7, v6

    invoke-direct/range {v7 .. v13}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v6, v1, Lcom/android/server/pm/UserManagerService;->mInternalExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 1060
    new-instance v6, Lcom/android/server/pm/UserVisibilityMediator;

    iget-object v7, v1, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    invoke-direct {v6, v7}, Lcom/android/server/pm/UserVisibilityMediator;-><init>(Landroid/os/Handler;)V

    iput-object v6, v1, Lcom/android/server/pm/UserManagerService;->mUserVisibilityMediator:Lcom/android/server/pm/UserVisibilityMediator;

    .line 1061
    move-object/from16 v6, p3

    iput-object v6, v1, Lcom/android/server/pm/UserManagerService;->mUserDataPreparer:Lcom/android/server/pm/UserDataPreparer;

    .line 1062
    invoke-static {}, Lcom/android/server/pm/UserTypeFactory;->getUserTypes()Landroid/util/ArrayMap;

    move-result-object v7

    iput-object v7, v1, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    .line 1063
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-direct {p0, v7, v2}, Lcom/android/server/pm/UserManagerService;->invalidateOwnerNameIfNecessary(Landroid/content/res/Resources;Z)V

    .line 1064
    iget-object v2, v1, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1065
    :try_start_103
    new-instance v7, Ljava/io/File;

    sget-object v8, Lcom/android/server/pm/UserManagerService;->USER_INFO_DIR:Ljava/lang/String;
    :try_end_107
    .catchall {:try_start_103 .. :try_end_107} :catchall_179

    move-object/from16 v9, p5

    :try_start_109
    invoke-direct {v7, v9, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v7, v1, Lcom/android/server/pm/UserManagerService;->mUsersDir:Ljava/io/File;

    .line 1066
    iget-object v7, v1, Lcom/android/server/pm/UserManagerService;->mUsersDir:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    .line 1068
    new-instance v7, Ljava/io/File;

    iget-object v8, v1, Lcom/android/server/pm/UserManagerService;->mUsersDir:Ljava/io/File;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v7, v8, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1069
    .local v7, "userZeroDir":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    .line 1070
    iget-object v8, v1, Lcom/android/server/pm/UserManagerService;->mUsersDir:Ljava/io/File;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x1fd

    const/4 v11, -0x1

    invoke-static {v8, v10, v11, v11}, Landroid/os/FileUtils;->setPermissions(Ljava/lang/String;III)I

    .line 1073
    new-instance v8, Ljava/io/File;

    iget-object v10, v1, Lcom/android/server/pm/UserManagerService;->mUsersDir:Ljava/io/File;

    const-string/jumbo v11, "userlist.xml"

    invoke-direct {v8, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v8, v1, Lcom/android/server/pm/UserManagerService;->mUserListFile:Ljava/io/File;

    .line 1074
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->initDefaultGuestRestrictions()V

    .line 1075
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->readUserListLP()V

    .line 1076
    sput-object v1, Lcom/android/server/pm/UserManagerService;->sInstance:Lcom/android/server/pm/UserManagerService;

    .line 1077
    .end local v7    # "userZeroDir":Ljava/io/File;
    monitor-exit v2
    :try_end_142
    .catchall {:try_start_109 .. :try_end_142} :catchall_177

    .line 1078
    new-instance v2, Lcom/android/server/pm/UserSystemPackageInstaller;

    iget-object v7, v1, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-direct {v2, p0, v7}, Lcom/android/server/pm/UserSystemPackageInstaller;-><init>(Lcom/android/server/pm/UserManagerService;Landroid/util/ArrayMap;)V

    iput-object v2, v1, Lcom/android/server/pm/UserManagerService;->mSystemPackageInstaller:Lcom/android/server/pm/UserSystemPackageInstaller;

    .line 1079
    new-instance v2, Lcom/android/server/pm/UserManagerService$LocalService;

    const/4 v7, 0x0

    invoke-direct {v2, p0, v7}, Lcom/android/server/pm/UserManagerService$LocalService;-><init>(Lcom/android/server/pm/UserManagerService;Lcom/android/server/pm/UserManagerService$LocalService-IA;)V

    iput-object v2, v1, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    .line 1080
    const-class v2, Lcom/android/server/pm/UserManagerInternal;

    iget-object v8, v1, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    invoke-static {v2, v8}, Lcom/android/server/LocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 1081
    new-instance v2, Lcom/android/internal/widget/LockPatternUtils;

    iget-object v8, v1, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-direct {v2, v8}, Lcom/android/internal/widget/LockPatternUtils;-><init>(Landroid/content/Context;)V

    iput-object v2, v1, Lcom/android/server/pm/UserManagerService;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    .line 1082
    iget-object v2, v1, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    invoke-virtual {v2, v0, v0}, Lcom/android/server/pm/UserManagerService$WatchedUserStates;->put(II)V

    .line 1083
    iput-object v7, v1, Lcom/android/server/pm/UserManagerService;->mUser0Allocations:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1084
    new-instance v0, Lcom/android/server/pm/UserManagerService$SettingsObserver;

    iget-object v2, v1, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v2}, Lcom/android/server/pm/UserManagerService$SettingsObserver;-><init>(Lcom/android/server/pm/UserManagerService;Landroid/os/Handler;)V

    iput-object v0, v1, Lcom/android/server/pm/UserManagerService;->mPrivateSpaceAutoLockSettingsObserver:Lcom/android/server/pm/UserManagerService$SettingsObserver;

    .line 1085
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->emulateSystemUserModeIfNeeded()V

    .line 1086
    return-void

    .line 1077
    :catchall_177
    move-exception v0

    goto :goto_17c

    :catchall_179
    move-exception v0

    move-object/from16 v9, p5

    :goto_17c
    :try_start_17c
    monitor-exit v2
    :try_end_17d
    .catchall {:try_start_17c .. :try_end_17d} :catchall_177

    throw v0
.end method

.method private applyDefaultUserSettings(Lcom/android/server/pm/UserTypeDetails;I)V
    .registers 14
    .param p1, "userTypeDetails"    # Lcom/android/server/pm/UserTypeDetails;
    .param p2, "userId"    # I

    .line 5741
    invoke-virtual {p1}, Lcom/android/server/pm/UserTypeDetails;->getDefaultSystemSettings()Landroid/os/Bundle;

    move-result-object v0

    .line 5742
    .local v0, "systemSettings":Landroid/os/Bundle;
    invoke-virtual {p1}, Lcom/android/server/pm/UserTypeDetails;->getDefaultSecureSettings()Landroid/os/Bundle;

    move-result-object v1

    .line 5743
    .local v1, "secureSettings":Landroid/os/Bundle;
    invoke-virtual {v0}, Landroid/os/Bundle;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-virtual {v1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_15

    .line 5744
    return-void

    .line 5747
    :cond_15
    invoke-virtual {v0}, Landroid/os/Bundle;->size()I

    move-result v2

    .line 5748
    .local v2, "systemSettingsSize":I
    invoke-virtual {v0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 5750
    .local v3, "systemSettingsArray":[Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_26
    const-string v5, "UserManagerService"

    if-ge v4, v2, :cond_53

    .line 5751
    aget-object v6, v3, v4

    .line 5752
    .local v6, "setting":Ljava/lang/String;
    iget-object v7, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 5753
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 5752
    invoke-static {v7, v6, v8, p2}, Landroid/provider/Settings$System;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v7

    if-nez v7, :cond_50

    .line 5755
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Failed to insert default system setting: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5750
    .end local v6    # "setting":Ljava/lang/String;
    :cond_50
    add-int/lit8 v4, v4, 0x1

    goto :goto_26

    :cond_53
    nop

    .line 5759
    .end local v4    # "i":I
    invoke-virtual {v1}, Landroid/os/Bundle;->size()I

    move-result v4

    .line 5760
    .local v4, "secureSettingsSize":I
    invoke-virtual {v1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 5762
    .local v6, "secureSettingsArray":[Ljava/lang/String;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_65
    if-ge v7, v4, :cond_90

    .line 5763
    aget-object v8, v6, v7

    .line 5764
    .local v8, "setting":Ljava/lang/String;
    iget-object v9, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 5765
    invoke-virtual {v9}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 5764
    invoke-static {v9, v8, v10, p2}, Landroid/provider/Settings$Secure;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v9

    if-nez v9, :cond_8d

    .line 5767
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Failed to insert default secure setting: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5762
    .end local v8    # "setting":Ljava/lang/String;
    :cond_8d
    add-int/lit8 v7, v7, 0x1

    goto :goto_65

    :cond_90
    nop

    .line 5770
    .end local v7    # "i":I
    return-void
.end method

.method private applyUserRestrictionsForAllUsersLR()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRestrictionsLock"
        }
    .end annotation

    .line 3638
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v0}, Lcom/android/server/pm/RestrictionsSet;->removeAllRestrictions()V

    .line 3642
    new-instance v0, Lcom/android/server/pm/UserManagerService$5;

    invoke-direct {v0, p0}, Lcom/android/server/pm/UserManagerService$5;-><init>(Lcom/android/server/pm/UserManagerService;)V

    .line 3664
    .local v0, "r":Ljava/lang/Runnable;
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3665
    return-void
.end method

.method private applyUserRestrictionsLR(I)V
    .registers 3
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRestrictionsLock"
        }
    .end annotation

    .line 3627
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/android/server/pm/UserManagerService;->updateUserRestrictionsInternalLR(Landroid/os/Bundle;I)V

    .line 3628
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->scheduleWriteUser(I)V

    .line 3629
    return-void
.end method

.method private areThereMultipleSwitchableUsers()Z
    .registers 7

    .line 2865
    const/4 v0, 0x1

    invoke-virtual {p0, v0, v0, v0}, Lcom/android/server/pm/UserManagerService;->getUsers(ZZZ)Ljava/util/List;

    move-result-object v1

    .line 2866
    .local v1, "aliveUsers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    const/4 v2, 0x0

    .line 2867
    .local v2, "isAnyAliveUser":Z
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_21

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/UserInfo;

    .line 2868
    .local v4, "userInfo":Landroid/content/pm/UserInfo;
    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->supportsSwitchToByUser()Z

    move-result v5

    if-eqz v5, :cond_20

    .line 2869
    if-eqz v2, :cond_1f

    .line 2870
    return v0

    .line 2872
    :cond_1f
    const/4 v2, 0x1

    .line 2874
    .end local v4    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_20
    goto :goto_a

    .line 2875
    :cond_21
    const/4 v0, 0x0

    return v0
.end method

.method private broadcastProfileAvailabilityChanges(Landroid/content/pm/UserInfo;Landroid/os/UserHandle;ZZ)V
    .registers 9
    .param p1, "profileInfo"    # Landroid/content/pm/UserInfo;
    .param p2, "parentHandle"    # Landroid/os/UserHandle;
    .param p3, "enableQuietMode"    # Z
    .param p4, "useManagedActions"    # Z

    .line 1731
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1732
    .local v0, "availabilityIntent":Landroid/content/Intent;
    nop

    .line 1733
    invoke-direct {p0, p3, p4}, Lcom/android/server/pm/UserManagerService;->getAvailabilityIntentAction(ZZ)Ljava/lang/String;

    move-result-object v1

    .line 1732
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1734
    const-string v1, "android.intent.extra.QUIET_MODE"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1735
    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    const-string v2, "android.intent.extra.USER"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1736
    nop

    .line 1737
    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    .line 1736
    const-string v2, "android.intent.extra.user_handle"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1738
    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_37

    .line 1739
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getDevicePolicyManagerInternal()Landroid/app/admin/DevicePolicyManagerInternal;

    move-result-object v1

    invoke-virtual {v1, v0, p2, v2}, Landroid/app/admin/DevicePolicyManagerInternal;->broadcastIntentToManifestReceivers(Landroid/content/Intent;Landroid/os/UserHandle;Z)V

    .line 1742
    :cond_37
    const/high16 v1, 0x50000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1747
    new-instance v1, Landroid/app/BroadcastOptions;

    invoke-direct {v1}, Landroid/app/BroadcastOptions;-><init>()V

    .line 1748
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/app/BroadcastOptions;->setDeferralPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object v1

    .line 1749
    invoke-virtual {v1, v2}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object v1

    .line 1752
    if-eqz p4, :cond_4f

    const-string v2, "android.intent.action.MANAGED_PROFILE_AVAILABLE"

    goto :goto_51

    .line 1753
    :cond_4f
    const-string v2, "android.intent.action.PROFILE_AVAILABLE"

    .line 1754
    :goto_51
    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 1751
    invoke-virtual {v1, v2, v3}, Landroid/app/BroadcastOptions;->setDeliveryGroupMatchingKey(Ljava/lang/String;Ljava/lang/String;)Landroid/app/BroadcastOptions;

    move-result-object v1

    .line 1755
    invoke-virtual {v1}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    .line 1756
    .local v1, "options":Landroid/os/Bundle;
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, p2, v3, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1758
    return-void
.end method

.method private canAddMoreUsersOfType(Lcom/android/server/pm/UserTypeDetails;)Z
    .registers 6
    .param p1, "userTypeDetails"    # Lcom/android/server/pm/UserTypeDetails;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3687
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->isUserTypeEnabled(Lcom/android/server/pm/UserTypeDetails;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 3688
    return v1

    .line 3690
    :cond_8
    invoke-virtual {p1}, Lcom/android/server/pm/UserTypeDetails;->getMaxAllowed()I

    move-result v0

    .line 3691
    .local v0, "max":I
    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne v0, v2, :cond_11

    .line 3692
    return v3

    .line 3694
    :cond_11
    invoke-virtual {p1}, Lcom/android/server/pm/UserTypeDetails;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/pm/UserManagerService;->getNumberOfUsersOfType(Ljava/lang/String;)I

    move-result v2

    if-lt v2, v0, :cond_21

    .line 3695
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->isCreationOverrideEnabled()Z

    move-result v2

    if-eqz v2, :cond_22

    :cond_21
    move v1, v3

    .line 3694
    :cond_22
    return v1
.end method

.method private cancelPendingAutoLockAlarms()V
    .registers 3

    .line 638
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 639
    .local v0, "alarmManager":Landroid/app/AlarmManager;
    if-eqz v0, :cond_15

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mPrivateSpaceAutoLockTimer:Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;

    if-eqz v1, :cond_15

    .line 640
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mPrivateSpaceAutoLockTimer:Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 642
    :cond_15
    return-void
.end method

.method private static final checkCreateUsersPermission(I)V
    .registers 4
    .param p0, "creationFlags"    # I

    .line 4020
    const v0, -0x100972d

    and-int/2addr v0, p0

    if-nez v0, :cond_24

    .line 4021
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasCreateUsersPermission()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_2a

    .line 4022
    :cond_d
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "You either need MANAGE_USERS or CREATE_USERS permission to create an user with flags: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4025
    :cond_24
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasManageUsersPermission()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 4029
    :goto_2a
    return-void

    .line 4026
    :cond_2b
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "You need MANAGE_USERS permission to create an user  with flags: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final checkCreateUsersPermission(Ljava/lang/String;)V
    .registers 4
    .param p0, "message"    # Ljava/lang/String;

    .line 3973
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasCreateUsersPermission()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3977
    return-void

    .line 3974
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "You either need MANAGE_USERS or CREATE_USERS permission to: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V
    .registers 7
    .param p1, "userId"    # I
    .param p2, "name"    # Ljava/lang/String;

    .line 2671
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 2672
    .local v0, "callingUserId":I
    if-eq v0, p1, :cond_c

    invoke-direct {p0, v0, p1}, Lcom/android/server/pm/UserManagerService;->isSameProfileGroupNoChecks(II)Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    goto :goto_39

    .line 2675
    :cond_d
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasManageUsersPermission()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 2676
    return-void

    .line 2678
    :cond_14
    nop

    .line 2679
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 2678
    const-string v2, "android.permission.INTERACT_ACROSS_USERS"

    invoke-static {v2, v1}, Lcom/android/server/pm/UserManagerService;->hasPermissionGranted(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 2680
    return-void

    .line 2682
    :cond_22
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "You need INTERACT_ACROSS_USERS or MANAGE_USERS permission to: check "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2673
    :goto_39
    return-void
.end method

.method private static final checkManageUserAndAcrossUsersFullPermission(Ljava/lang/String;)V
    .registers 5
    .param p0, "message"    # Ljava/lang/String;

    .line 3924
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 3926
    .local v0, "uid":I
    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_a

    if-nez v0, :cond_b

    :cond_a
    goto :goto_34

    .line 3931
    :cond_b
    const-string v1, "android.permission.MANAGE_USERS"

    invoke-static {v1, v0}, Lcom/android/server/pm/UserManagerService;->hasPermissionGranted(Ljava/lang/String;I)Z

    move-result v1

    nop

    if-eqz v1, :cond_1d

    .line 3932
    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-static {v1, v0}, Lcom/android/server/pm/UserManagerService;->hasPermissionGranted(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 3934
    return-void

    .line 3937
    :cond_1d
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "You need MANAGE_USERS and INTERACT_ACROSS_USERS_FULL permission to: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3928
    :goto_34
    return-void
.end method

.method private static final checkManageUsersPermission(Ljava/lang/String;)V
    .registers 4
    .param p0, "message"    # Ljava/lang/String;

    .line 3957
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasManageUsersPermission()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3960
    return-void

    .line 3958
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "You need MANAGE_USERS permission to: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final checkQueryOrCreateUsersPermission(Ljava/lang/String;)V
    .registers 4
    .param p0, "message"    # Ljava/lang/String;

    .line 4006
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasQueryOrCreateUsersPermission()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 4011
    return-void

    .line 4007
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "You either need MANAGE_USERS, CREATE_USERS, or QUERY_USERS permission to: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private checkQueryOrCreateUsersPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V
    .registers 5
    .param p1, "userId"    # I
    .param p2, "name"    # Ljava/lang/String;

    .line 2728
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 2729
    .local v0, "callingUserId":I
    if-eq v0, p1, :cond_c

    invoke-direct {p0, v0, p1}, Lcom/android/server/pm/UserManagerService;->isSameProfileGroupNoChecks(II)Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    goto :goto_11

    .line 2732
    :cond_d
    invoke-static {p2}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 2733
    return-void

    .line 2730
    :goto_11
    return-void
.end method

.method private checkQueryOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V
    .registers 7
    .param p1, "userId"    # I
    .param p2, "name"    # Ljava/lang/String;

    .line 2699
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 2700
    .local v0, "callingUserId":I
    if-eq v0, p1, :cond_c

    invoke-direct {p0, v0, p1}, Lcom/android/server/pm/UserManagerService;->isSameProfileGroupNoChecks(II)Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    goto :goto_39

    .line 2703
    :cond_d
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasQueryUsersPermission()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 2704
    return-void

    .line 2706
    :cond_14
    nop

    .line 2707
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 2706
    const-string v2, "android.permission.INTERACT_ACROSS_USERS"

    invoke-static {v2, v1}, Lcom/android/server/pm/UserManagerService;->hasPermissionGranted(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 2708
    return-void

    .line 2710
    :cond_22
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "You need INTERACT_ACROSS_USERS, MANAGE_USERS, or QUERY_USERS permission to: check "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2701
    :goto_39
    return-void
.end method

.method private static final checkQueryUsersPermission(Ljava/lang/String;)V
    .registers 4
    .param p0, "message"    # Ljava/lang/String;

    .line 3989
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasQueryUsersPermission()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3993
    return-void

    .line 3990
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "You either need MANAGE_USERS or QUERY_USERS permission to: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static checkSystemOrRoot(Ljava/lang/String;)V
    .registers 5
    .param p0, "message"    # Ljava/lang/String;

    .line 4097
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4098
    .local v0, "uid":I
    const/16 v1, 0x3e8

    invoke-static {v0, v1}, Landroid/os/UserHandle;->isSameApp(II)Z

    move-result v1

    if-nez v1, :cond_e

    if-nez v0, :cond_f

    :cond_e
    goto :goto_26

    .line 4099
    :cond_f
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Only system may: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4101
    :goto_26
    return-void
.end method

.method static checkUserTypeConsistency(I)Z
    .registers 3
    .param p0, "flags"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 5871
    const/16 v0, 0x120c

    .line 5873
    .local v0, "userTypeFlagMask":I
    and-int/lit16 v1, p0, 0x120c

    invoke-static {v1}, Lcom/android/server/pm/UserManagerService;->isAtMostOneFlag(I)Z

    move-result v1

    nop

    if-eqz v1, :cond_1e

    and-int/lit16 v1, p0, 0x1400

    .line 5874
    invoke-static {v1}, Lcom/android/server/pm/UserManagerService;->isAtMostOneFlag(I)Z

    move-result v1

    nop

    if-eqz v1, :cond_1e

    and-int/lit16 v1, p0, 0x1800

    .line 5875
    invoke-static {v1}, Lcom/android/server/pm/UserManagerService;->isAtMostOneFlag(I)Z

    move-result v1

    if-eqz v1, :cond_1e

    const/4 v1, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    .line 5873
    :goto_1f
    return v1
.end method

.method private static cleanAppRestrictionsForPackageLAr(Ljava/lang/String;I)Z
    .registers 5
    .param p0, "pkg"    # Ljava/lang/String;
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mAppRestrictionsLock"
        }
    .end annotation

    .line 5310
    invoke-static {p1}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object v0

    .line 5311
    .local v0, "dir":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/android/server/pm/UserManagerService;->packageToRestrictionsFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 5312
    .local v1, "resFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_18

    .line 5313
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 5314
    const/4 v2, 0x1

    return v2

    .line 5316
    :cond_18
    const/4 v2, 0x0

    return v2
.end method

.method private cleanupPartialUsers()V
    .registers 8

    .line 1175
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1176
    .local v0, "partials":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1177
    :try_start_8
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 1178
    .local v2, "userSize":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_f
    if-ge v3, v2, :cond_42

    .line 1179
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v4, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 1180
    .local v4, "ui":Landroid/content/pm/UserInfo;
    iget-boolean v5, v4, Landroid/content/pm/UserInfo;->partial:Z

    if-nez v5, :cond_23

    iget-boolean v5, v4, Landroid/content/pm/UserInfo;->guestToRemove:Z

    if-eqz v5, :cond_3f

    :cond_23
    goto :goto_26

    .line 1188
    .end local v2    # "userSize":I
    .end local v3    # "i":I
    .end local v4    # "ui":Landroid/content/pm/UserInfo;
    :catchall_24
    move-exception v2

    goto :goto_82

    .line 1180
    .restart local v2    # "userSize":I
    .restart local v3    # "i":I
    .restart local v4    # "ui":Landroid/content/pm/UserInfo;
    :goto_26
    iget v5, v4, Landroid/content/pm/UserInfo;->id:I

    if-eqz v5, :cond_3f

    .line 1181
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1182
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget v6, v4, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v5, v6}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v5

    if-nez v5, :cond_3c

    .line 1183
    iget v5, v4, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p0, v5}, Lcom/android/server/pm/UserManagerService;->addRemovingUserIdLocked(I)V

    .line 1185
    :cond_3c
    const/4 v5, 0x1

    iput-boolean v5, v4, Landroid/content/pm/UserInfo;->partial:Z

    .line 1178
    .end local v4    # "ui":Landroid/content/pm/UserInfo;
    :cond_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_42
    nop

    .line 1188
    .end local v2    # "userSize":I
    .end local v3    # "i":I
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_8 .. :try_end_44} :catchall_24

    .line 1189
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 1190
    .local v1, "partialsSize":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_49
    if-ge v2, v1, :cond_80

    .line 1191
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/UserInfo;

    .line 1192
    .local v3, "ui":Landroid/content/pm/UserInfo;
    const-string v4, "UserManagerService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Removing partially created user "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " (name="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v3, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1194
    iget v4, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->removeUserState(I)V

    .line 1190
    .end local v3    # "ui":Landroid/content/pm/UserInfo;
    add-int/lit8 v2, v2, 0x1

    goto :goto_49

    :cond_80
    nop

    .line 1196
    .end local v2    # "i":I
    return-void

    .line 1188
    .end local v1    # "partialsSize":I
    :goto_82
    :try_start_82
    monitor-exit v1
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_24

    throw v2
.end method

.method private cleanupPreCreatedUsers()V
    .registers 8

    .line 1204
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1205
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 1206
    .local v1, "userSize":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1207
    .local v2, "preCreatedUsers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_f
    if-ge v3, v1, :cond_36

    .line 1208
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v4, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 1209
    .local v4, "ui":Landroid/content/pm/UserInfo;
    iget-boolean v5, v4, Landroid/content/pm/UserInfo;->preCreated:Z

    if-eqz v5, :cond_33

    .line 1210
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1211
    iget v5, v4, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p0, v5}, Lcom/android/server/pm/UserManagerService;->addRemovingUserIdLocked(I)V

    .line 1212
    iget v5, v4, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit8 v5, v5, 0x40

    iput v5, v4, Landroid/content/pm/UserInfo;->flags:I

    .line 1213
    const/4 v5, 0x1

    iput-boolean v5, v4, Landroid/content/pm/UserInfo;->partial:Z

    goto :goto_33

    .line 1216
    .end local v1    # "userSize":I
    .end local v2    # "preCreatedUsers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    .end local v3    # "i":I
    .end local v4    # "ui":Landroid/content/pm/UserInfo;
    :catchall_31
    move-exception v1

    goto :goto_67

    .line 1207
    .restart local v1    # "userSize":I
    .restart local v2    # "preCreatedUsers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    .restart local v3    # "i":I
    :cond_33
    :goto_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_36
    nop

    .line 1216
    .end local v1    # "userSize":I
    .end local v3    # "i":I
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_31

    .line 1217
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1218
    .local v0, "preCreatedSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3d
    if-ge v1, v0, :cond_65

    .line 1219
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/UserInfo;

    .line 1220
    .local v3, "ui":Landroid/content/pm/UserInfo;
    const-string v4, "UserManagerService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Removing pre-created user "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1221
    iget v4, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->removeUserState(I)V

    .line 1218
    .end local v3    # "ui":Landroid/content/pm/UserInfo;
    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    :cond_65
    nop

    .line 1223
    .end local v1    # "i":I
    return-void

    .line 1216
    .end local v0    # "preCreatedSize":I
    .end local v2    # "preCreatedUsers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    :goto_67
    :try_start_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_31

    throw v1
.end method

.method private computeEffectiveUserRestrictionsLR(I)Landroid/os/Bundle;
    .registers 6
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRestrictionsLock"
        }
    .end annotation

    .line 3341
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/RestrictionsSet;->getRestrictionsNonNull(I)Landroid/os/Bundle;

    move-result-object v0

    .line 3343
    .local v0, "baseRestrictions":Landroid/os/Bundle;
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Lcom/android/server/pm/RestrictionsSet;->getRestrictionsNonNull(I)Landroid/os/Bundle;

    move-result-object v1

    .line 3345
    .local v1, "global":Landroid/os/Bundle;
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v2, p1}, Lcom/android/server/pm/RestrictionsSet;->getRestrictionsNonNull(I)Landroid/os/Bundle;

    move-result-object v2

    .line 3347
    .local v2, "local":Landroid/os/Bundle;
    invoke-virtual {v1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_20

    invoke-virtual {v2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_20

    .line 3349
    return-object v0

    .line 3351
    :cond_20
    invoke-static {v0}, Lcom/android/server/BundleUtils;->clone(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v3

    .line 3352
    .local v3, "effective":Landroid/os/Bundle;
    invoke-static {v3, v1}, Lcom/android/server/pm/UserRestrictionsUtils;->merge(Landroid/os/Bundle;Landroid/os/Bundle;)V

    .line 3353
    invoke-static {v3, v2}, Lcom/android/server/pm/UserRestrictionsUtils;->merge(Landroid/os/Bundle;Landroid/os/Bundle;)V

    .line 3355
    return-object v3
.end method

.method private convertPreCreatedUserIfPossible(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)Landroid/content/pm/UserInfo;
    .registers 12
    .param p1, "userType"    # Ljava/lang/String;
    .param p2, "flags"    # I
    .param p3, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "token"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 5820
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 5821
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getPreCreatedUserLU(Ljava/lang/String;)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v1

    .line 5822
    .local v1, "preCreatedUserData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_e3

    .line 5823
    const/4 v0, 0x0

    if-nez v1, :cond_c

    .line 5824
    return-object v0

    .line 5826
    :cond_c
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    monitor-enter v2

    .line 5827
    :try_start_f
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    iget-object v4, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v4, v4, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v3, v4}, Lcom/android/server/pm/UserManagerService$WatchedUserStates;->has(I)Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 5828
    const-string v3, "UserManagerService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot reuse pre-created user "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v5, v5, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " because it didn\'t stop yet"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5830
    monitor-exit v2

    return-object v0

    .line 5832
    :catchall_3c
    move-exception v0

    goto/16 :goto_e1

    :cond_3f
    monitor-exit v2
    :try_end_40
    .catchall {:try_start_f .. :try_end_40} :catchall_3c

    .line 5833
    iget-object v3, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 5834
    .local v3, "preCreatedUser":Landroid/content/pm/UserInfo;
    iget v2, v3, Landroid/content/pm/UserInfo;->flags:I

    or-int v4, v2, p2

    .line 5835
    .local v4, "newFlags":I
    invoke-static {v4}, Lcom/android/server/pm/UserManagerService;->checkUserTypeConsistency(I)Z

    move-result v2

    if-nez v2, :cond_8c

    .line 5836
    const-string v2, "UserManagerService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Cannot reuse pre-created user "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " of type "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " because flags are inconsistent. Flags ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5838
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "); preCreatedUserFlags ( "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Landroid/content/pm/UserInfo;->flags:I

    .line 5839
    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 5836
    invoke-static {v2, v5}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 5840
    return-object v0

    .line 5842
    :cond_8c
    const-string v0, "UserManagerService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Reusing pre-created user "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " of type "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " and bestowing on it flags "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5843
    invoke-static {p2}, Landroid/content/pm/UserInfo;->flagsToString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 5842
    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5844
    iput-object p3, v3, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    .line 5845
    iput v4, v3, Landroid/content/pm/UserInfo;->flags:I

    .line 5846
    const/4 v0, 0x0

    iput-boolean v0, v3, Landroid/content/pm/UserInfo;->preCreated:Z

    .line 5847
    const/4 v0, 0x1

    iput-boolean v0, v3, Landroid/content/pm/UserInfo;->convertedFromPreCreated:Z

    .line 5848
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getCreationTime()J

    move-result-wide v5

    iput-wide v5, v3, Landroid/content/pm/UserInfo;->creationTime:J

    .line 5850
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 5851
    :try_start_cb
    invoke-direct {p0, v1}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 5852
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->writeUserListLP()V

    .line 5853
    monitor-exit v0
    :try_end_d2
    .catchall {:try_start_cb .. :try_end_d2} :catchall_de

    .line 5854
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->updateUserIds()V

    .line 5855
    new-instance v0, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, v3, p4}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/pm/UserManagerService;Landroid/content/pm/UserInfo;Ljava/lang/Object;)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 5864
    return-object v3

    .line 5853
    :catchall_de
    move-exception v2

    :try_start_df
    monitor-exit v0
    :try_end_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_de

    throw v2

    .line 5832
    .end local v3    # "preCreatedUser":Landroid/content/pm/UserInfo;
    .end local v4    # "newFlags":I
    :goto_e1
    :try_start_e1
    monitor-exit v2
    :try_end_e2
    .catchall {:try_start_e1 .. :try_end_e2} :catchall_3c

    throw v0

    .line 5822
    .end local v1    # "preCreatedUserData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_e3
    move-exception v1

    :try_start_e4
    monitor-exit v0
    :try_end_e5
    .catchall {:try_start_e4 .. :try_end_e5} :catchall_e3

    throw v1
.end method

.method private createUserInternal(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Landroid/content/pm/UserInfo;
    .registers 18
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "parentId"    # I
    .param p5, "disallowedPackages"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/UserManager$CheckedUserOperationException;
        }
    .end annotation

    .line 5434
    const-string/jumbo v0, "no_add_user"

    .line 5435
    .local v0, "restriction":Ljava/lang/String;
    invoke-static {p2}, Landroid/os/UserManager;->isUserTypeCloneProfile(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 5436
    const-string/jumbo v0, "no_add_clone_profile"

    goto :goto_20

    .line 5437
    :cond_d
    invoke-static {p2}, Landroid/os/UserManager;->isUserTypeManagedProfile(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 5438
    const-string/jumbo v0, "no_add_managed_profile"

    goto :goto_20

    .line 5439
    :cond_17
    invoke-static {p2}, Landroid/os/UserManager;->isUserTypePrivateProfile(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 5440
    const-string/jumbo v0, "no_add_private_profile"

    .line 5443
    :cond_20
    :goto_20
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v1

    const-string v2, "Cannot add user"

    move-object v11, p0

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/pm/UserManagerService;->enforceUserRestriction(Ljava/lang/String;ILjava/lang/String;)V

    .line 5445
    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move/from16 v7, p4

    move-object/from16 v9, p5

    invoke-direct/range {v3 .. v10}, Lcom/android/server/pm/UserManagerService;->createUserInternalUnchecked(Ljava/lang/String;Ljava/lang/String;IIZ[Ljava/lang/String;Ljava/lang/Object;)Landroid/content/pm/UserInfo;

    move-result-object v1

    return-object v1
.end method

.method private createUserInternalUnchecked(Ljava/lang/String;Ljava/lang/String;IIZ[Ljava/lang/String;Ljava/lang/Object;)Landroid/content/pm/UserInfo;
    .registers 23
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "parentId"    # I
    .param p5, "preCreate"    # Z
    .param p6, "disallowedPackages"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "token"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/UserManager$CheckedUserOperationException;
        }
    .end annotation

    .line 5455
    move-object v10, p0

    const/4 v11, -0x1

    .line 5456
    .local v11, "noneUserId":I
    new-instance v0, Lcom/android/server/utils/TimingsTraceAndSlog;

    invoke-direct {v0}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>()V

    move-object v12, v0

    .line 5457
    .local v12, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createUser-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v13, p3

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 5458
    iget-object v0, v10, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    const/4 v1, -0x1

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/android/server/pm/UserJourneyLogger;->logUserJourneyBegin(II)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 5459
    const/4 v14, 0x0

    .line 5461
    .local v14, "newUser":Landroid/content/pm/UserInfo;
    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object v8, v12

    move-object/from16 v9, p7

    :try_start_36
    invoke-direct/range {v1 .. v9}, Lcom/android/server/pm/UserManagerService;->createUserInternalUncheckedNoTracing(Ljava/lang/String;Ljava/lang/String;IIZ[Ljava/lang/String;Lcom/android/server/utils/TimingsTraceAndSlog;Ljava/lang/Object;)Landroid/content/pm/UserInfo;

    move-result-object v0
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_5a

    .line 5463
    .end local v14    # "newUser":Landroid/content/pm/UserInfo;
    .local v0, "newUser":Landroid/content/pm/UserInfo;
    nop

    .line 5465
    if-eqz v0, :cond_47

    .line 5466
    iget-object v1, v10, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Lcom/android/server/pm/UserJourneyLogger;->logUserCreateJourneyFinish(ILandroid/content/pm/UserInfo;)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    goto :goto_56

    .line 5468
    :cond_47
    iget-object v2, v10, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    .line 5470
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v4

    .line 5468
    const/4 v3, 0x4

    const/4 v5, -0x1

    move-object/from16 v6, p2

    move/from16 v7, p3

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/pm/UserJourneyLogger;->logNullUserJourneyError(IIILjava/lang/String;I)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 5472
    :goto_56
    invoke-virtual {v12}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 5463
    return-object v0

    .line 5465
    .end local v0    # "newUser":Landroid/content/pm/UserInfo;
    .restart local v14    # "newUser":Landroid/content/pm/UserInfo;
    :catchall_5a
    move-exception v0

    move-object v1, v0

    if-eqz v14, :cond_68

    .line 5466
    iget-object v0, v10, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v2

    invoke-virtual {v0, v2, v14}, Lcom/android/server/pm/UserJourneyLogger;->logUserCreateJourneyFinish(ILandroid/content/pm/UserInfo;)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    goto :goto_77

    .line 5468
    :cond_68
    iget-object v2, v10, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    .line 5470
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v4

    .line 5468
    const/4 v3, 0x4

    const/4 v5, -0x1

    move-object/from16 v6, p2

    move/from16 v7, p3

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/pm/UserJourneyLogger;->logNullUserJourneyError(IIILjava/lang/String;I)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 5472
    :goto_77
    invoke-virtual {v12}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 5473
    throw v1
.end method

.method private createUserInternalUncheckedNoTracing(Ljava/lang/String;Ljava/lang/String;IIZ[Ljava/lang/String;Lcom/android/server/utils/TimingsTraceAndSlog;Ljava/lang/Object;)Landroid/content/pm/UserInfo;
    .registers 42
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "parentId"    # I
    .param p5, "preCreate"    # Z
    .param p6, "disallowedPackages"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "t"    # Lcom/android/server/utils/TimingsTraceAndSlog;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p8, "token"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/UserManager$CheckedUserOperationException;
        }
    .end annotation

    .line 5481
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move/from16 v2, p4

    move/from16 v3, p5

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    const/16 v6, 0x64

    move-object/from16 v7, p1

    invoke-direct {v1, v7, v6}, Lcom/android/server/pm/UserManagerService;->truncateString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 5482
    .local v6, "truncatedName":Ljava/lang/String;
    iget-object v8, v1, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v8, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v14, v8

    check-cast v14, Lcom/android/server/pm/UserTypeDetails;

    .line 5483
    .local v14, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    const/4 v15, 0x1

    if-nez v14, :cond_34

    .line 5484
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Cannot create user of invalid user type: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v1, v8, v15}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V

    .line 5488
    :cond_34
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v13

    .line 5489
    .end local p2    # "userType":Ljava/lang/String;
    .local v13, "userType":Ljava/lang/String;
    invoke-virtual {v14}, Lcom/android/server/pm/UserTypeDetails;->getDefaultUserInfoFlags()I

    move-result v0

    or-int v8, p3, v0

    .line 5490
    .end local p3    # "flags":I
    .local v8, "flags":I
    invoke-static {v8}, Lcom/android/server/pm/UserManagerService;->checkUserTypeConsistency(I)Z

    move-result v0

    if-nez v0, :cond_69

    .line 5491
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Cannot add user. Flags ("

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5492
    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ") and userTypeDetails ("

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ") are inconsistent."

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5491
    invoke-direct {v1, v0, v15}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V

    .line 5496
    :cond_69
    and-int/lit16 v0, v8, 0x800

    if-eqz v0, :cond_8a

    .line 5497
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Cannot add user. Flags ("

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5498
    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ") indicated SYSTEM user, which cannot be created."

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5497
    invoke-direct {v1, v0, v15}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V

    .line 5502
    :cond_8a
    invoke-direct {v1, v14}, Lcom/android/server/pm/UserManagerService;->isUserTypeEnabled(Lcom/android/server/pm/UserTypeDetails;)Z

    move-result v0

    if-nez v0, :cond_ab

    .line 5503
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Cannot add a user of disabled type "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "."

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v9, 0x8

    invoke-direct {v1, v0, v9}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V

    .line 5508
    :cond_ab
    iget-object v9, v1, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v9

    .line 5509
    :try_start_ae
    iget-boolean v0, v1, Lcom/android/server/pm/UserManagerService;->mForceEphemeralUsers:Z

    if-eqz v0, :cond_b4

    .line 5510
    or-int/lit16 v8, v8, 0x100

    .line 5512
    :cond_b4
    monitor-exit v9
    :try_end_b5
    .catchall {:try_start_ae .. :try_end_b5} :catchall_443

    .line 5515
    if-nez v3, :cond_c6

    if-gez v2, :cond_c6

    invoke-static {v14}, Lcom/android/server/pm/UserManagerService;->isUserTypeEligibleForPreCreation(Lcom/android/server/pm/UserTypeDetails;)Z

    move-result v0

    if-eqz v0, :cond_c6

    .line 5516
    invoke-direct {v1, v13, v8, v6, v5}, Lcom/android/server/pm/UserManagerService;->convertPreCreatedUserIfPossible(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 5518
    .local v0, "preCreatedUser":Landroid/content/pm/UserInfo;
    if-eqz v0, :cond_c6

    .line 5519
    return-object v0

    .line 5523
    .end local v0    # "preCreatedUser":Landroid/content/pm/UserInfo;
    :cond_c6
    const-class v0, Lcom/android/server/storage/DeviceStorageMonitorInternal;

    .line 5524
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lcom/android/server/storage/DeviceStorageMonitorInternal;

    .line 5525
    .local v16, "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    invoke-interface/range {v16 .. v16}, Lcom/android/server/storage/DeviceStorageMonitorInternal;->isMemoryLow()Z

    move-result v0

    if-eqz v0, :cond_dc

    .line 5526
    const-string v0, "Cannot add user. Not enough space on disk."

    const/4 v9, 0x5

    invoke-direct {v1, v0, v9}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V

    .line 5531
    :cond_dc
    and-int/lit16 v0, v8, 0x4000

    if-eqz v0, :cond_e2

    move v0, v15

    goto :goto_e3

    :cond_e2
    const/4 v0, 0x0

    :goto_e3
    move/from16 v17, v0

    .line 5532
    .local v17, "isMainUser":Z
    invoke-virtual {v14}, Lcom/android/server/pm/UserTypeDetails;->isProfile()Z

    move-result v18

    .line 5533
    .local v18, "isProfile":Z
    invoke-static {v13}, Landroid/os/UserManager;->isUserTypeGuest(Ljava/lang/String;)Z

    move-result v19

    .line 5534
    .local v19, "isGuest":Z
    invoke-static {v13}, Landroid/os/UserManager;->isUserTypeRestricted(Ljava/lang/String;)Z

    move-result v20

    .line 5535
    .local v20, "isRestricted":Z
    invoke-static {v13}, Landroid/os/UserManager;->isUserTypeDemo(Ljava/lang/String;)Z

    move-result v21

    .line 5536
    .local v21, "isDemo":Z
    invoke-static {v13}, Landroid/os/UserManager;->isUserTypeManagedProfile(Ljava/lang/String;)Z

    move-result v22

    .line 5537
    .local v22, "isManagedProfile":Z
    invoke-static {v13}, Landroid/os/UserManager;->isUserTypeVaultProfile(Ljava/lang/String;)Z

    move-result v23

    .line 5538
    .local v23, "isVaultProfile":Z
    invoke-static {v13}, Landroid/os/UserManager;->isUserTypeCommunalProfile(Ljava/lang/String;)Z

    move-result v24

    .line 5539
    .local v24, "isCommunalProfile":Z
    invoke-static {v13}, Landroid/os/UserManager;->isUserTypePrivateProfile(Ljava/lang/String;)Z

    move-result v25

    .line 5541
    .local v25, "isPrivateProfile":Z
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v26

    .line 5546
    .local v26, "ident":J
    :try_start_109
    iget-object v11, v1, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v11
    :try_end_10c
    .catchall {:try_start_109 .. :try_end_10c} :catchall_439

    .line 5547
    const/4 v9, 0x0

    .line 5548
    .local v9, "parent":Lcom/android/server/pm/UserManagerService$UserData;
    const/16 v0, -0x2710

    if-eq v2, v0, :cond_141

    .line 5549
    :try_start_111
    iget-object v10, v1, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v10
    :try_end_114
    .catchall {:try_start_111 .. :try_end_114} :catchall_132

    .line 5550
    :try_start_114
    invoke-direct {v1, v2}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v28

    move-object/from16 v9, v28

    .line 5551
    monitor-exit v10
    :try_end_11b
    .catchall {:try_start_114 .. :try_end_11b} :catchall_13e

    .line 5552
    if-nez v9, :cond_13c

    .line 5553
    :try_start_11d
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Cannot find user data for parent user "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10, v15}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V
    :try_end_131
    .catchall {:try_start_11d .. :try_end_131} :catchall_132

    goto :goto_13c

    .line 5652
    .end local v9    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_132
    move-exception v0

    move-object/from16 v28, v6

    move-object/from16 v31, v11

    move-object v10, v13

    move-object/from16 v13, p6

    goto/16 :goto_435

    .line 5558
    .restart local v9    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_13c
    :goto_13c
    move-object v12, v9

    goto :goto_142

    .line 5551
    :catchall_13e
    move-exception v0

    :try_start_13f
    monitor-exit v10
    :try_end_140
    .catchall {:try_start_13f .. :try_end_140} :catchall_13e

    .end local v6    # "truncatedName":Ljava/lang/String;
    .end local v8    # "flags":I
    .end local v13    # "userType":Ljava/lang/String;
    .end local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .end local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .end local v17    # "isMainUser":Z
    .end local v18    # "isProfile":Z
    .end local v19    # "isGuest":Z
    .end local v20    # "isRestricted":Z
    .end local v21    # "isDemo":Z
    .end local v22    # "isManagedProfile":Z
    .end local v23    # "isVaultProfile":Z
    .end local v24    # "isCommunalProfile":Z
    .end local v25    # "isPrivateProfile":Z
    .end local v26    # "ident":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "name":Ljava/lang/String;
    .end local p4    # "parentId":I
    .end local p5    # "preCreate":Z
    .end local p6    # "disallowedPackages":[Ljava/lang/String;
    .end local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p8    # "token":Ljava/lang/Object;
    :try_start_140
    throw v0

    .line 5548
    .restart local v6    # "truncatedName":Ljava/lang/String;
    .restart local v8    # "flags":I
    .restart local v13    # "userType":Ljava/lang/String;
    .restart local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .restart local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .restart local v17    # "isMainUser":Z
    .restart local v18    # "isProfile":Z
    .restart local v19    # "isGuest":Z
    .restart local v20    # "isRestricted":Z
    .restart local v21    # "isDemo":Z
    .restart local v22    # "isManagedProfile":Z
    .restart local v23    # "isVaultProfile":Z
    .restart local v24    # "isCommunalProfile":Z
    .restart local v25    # "isPrivateProfile":Z
    .restart local v26    # "ident":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p4    # "parentId":I
    .restart local p5    # "preCreate":Z
    .restart local p6    # "disallowedPackages":[Ljava/lang/String;
    .restart local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p8    # "token":Ljava/lang/Object;
    :cond_141
    move-object v12, v9

    .line 5558
    .end local v9    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .local v12, "parent":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_142
    const/4 v9, 0x6

    if-eqz v17, :cond_150

    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->getMainUserIdUnchecked()I

    move-result v10

    if-eq v10, v0, :cond_150

    .line 5559
    const-string v10, "Cannot add user with FLAG_MAIN as main user already exists."

    invoke-direct {v1, v10, v9}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V

    .line 5563
    :cond_150
    if-nez v3, :cond_171

    invoke-direct {v1, v14}, Lcom/android/server/pm/UserManagerService;->canAddMoreUsersOfType(Lcom/android/server/pm/UserTypeDetails;)Z

    move-result v10

    if-nez v10, :cond_171

    .line 5564
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot add more users of type "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". Maximum number of that type already exists."

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v9}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V

    .line 5570
    :cond_171
    if-nez v19, :cond_184

    if-nez v22, :cond_184

    if-nez v23, :cond_184

    if-nez v21, :cond_184

    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->isUserLimitReached()Z

    move-result v0

    if-eqz v0, :cond_184

    .line 5574
    const-string v0, "Cannot add user. Maximum user limit is reached."

    invoke-direct {v1, v0, v9}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V

    .line 5579
    :cond_184
    if-eqz v18, :cond_1ab

    if-nez v24, :cond_1ab

    .line 5580
    const/4 v0, 0x0

    invoke-virtual {v1, v13, v2, v0}, Lcom/android/server/pm/UserManagerService;->canAddMoreProfilesToUser(Ljava/lang/String;IZ)Z

    move-result v10

    if-nez v10, :cond_1ab

    .line 5581
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot add more profiles of type "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " for user "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v9}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V
    :try_end_1ab
    .catchall {:try_start_140 .. :try_end_1ab} :catchall_132

    .line 5586
    :cond_1ab
    :try_start_1ab
    invoke-static {}, Landroid/multiuser/Flags;->blockPrivateSpaceCreation()Z

    move-result v0
    :try_end_1af
    .catchall {:try_start_1ab .. :try_end_1af} :catchall_42d

    if-eqz v0, :cond_1d7

    if-eqz v25, :cond_1d7

    .line 5587
    :try_start_1b3
    invoke-virtual {v1, v2}, Lcom/android/server/pm/UserManagerService;->canAddPrivateProfile(I)Z

    move-result v0

    if-nez v0, :cond_1d7

    .line 5588
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Cannot add profile of type "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " for user "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v9, 0x9

    invoke-direct {v1, v0, v9}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V

    .line 5592
    :cond_1d7
    if-eqz v20, :cond_1e6

    if-eqz v2, :cond_1e6

    .line 5593
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->isCreationOverrideEnabled()Z

    move-result v0

    if-nez v0, :cond_1e6

    .line 5594
    const-string v0, "Cannot add restricted profile - parent user must be system"

    invoke-direct {v1, v0, v15}, Lcom/android/server/pm/UserManagerService;->throwCheckedUserOperationException(Ljava/lang/String;I)V
    :try_end_1e6
    .catchall {:try_start_1b3 .. :try_end_1e6} :catchall_132

    .line 5599
    :cond_1e6
    :try_start_1e6
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->getNextAvailableId()I

    move-result v0

    move v10, v0

    .line 5600
    .local v10, "userId":I
    const-string v0, "UserManagerService"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Creating user "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " of type "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5601
    invoke-static {v10}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 5603
    iget-object v15, v1, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v15
    :try_end_213
    .catchall {:try_start_1e6 .. :try_end_213} :catchall_42d

    .line 5605
    if-eqz v12, :cond_22c

    :try_start_215
    iget-object v0, v12, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v0}, Landroid/content/pm/UserInfo;->isEphemeral()Z

    move-result v0
    :try_end_21b
    .catchall {:try_start_215 .. :try_end_21b} :catchall_220

    if-eqz v0, :cond_22c

    .line 5606
    or-int/lit16 v8, v8, 0x100

    goto :goto_22c

    .line 5634
    :catchall_220
    move-exception v0

    move-object/from16 v28, v6

    move v7, v10

    move-object/from16 v31, v11

    move-object v11, v12

    move-object v10, v13

    move-object/from16 v13, p6

    goto/16 :goto_427

    .line 5612
    :cond_22c
    :goto_22c
    if-eqz v3, :cond_230

    .line 5613
    and-int/lit16 v8, v8, -0x101

    .line 5616
    :cond_230
    and-int/lit16 v0, v8, 0x100

    if-eqz v0, :cond_239

    .line 5617
    or-int/lit16 v0, v8, 0x2000

    move/from16 v29, v0

    .end local v8    # "flags":I
    .local v0, "flags":I
    goto :goto_23b

    .line 5616
    .end local v0    # "flags":I
    .restart local v8    # "flags":I
    :cond_239
    move/from16 v29, v8

    .line 5620
    .end local v8    # "flags":I
    .local v29, "flags":I
    :goto_23b
    :try_start_23b
    new-instance v0, Landroid/content/pm/UserInfo;
    :try_end_23d
    .catchall {:try_start_23b .. :try_end_23d} :catchall_41b

    const/16 v30, 0x0

    move-object v8, v0

    move v9, v10

    move v7, v10

    .end local v10    # "userId":I
    .local v7, "userId":I
    move-object v10, v6

    move-object/from16 v31, v11

    move-object/from16 v11, v30

    move-object/from16 v32, v12

    .end local v12    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .local v32, "parent":Lcom/android/server/pm/UserManagerService$UserData;
    move/from16 v12, v29

    move-object/from16 p2, v13

    .end local v13    # "userType":Ljava/lang/String;
    .restart local p2    # "userType":Ljava/lang/String;
    :try_start_24d
    invoke-direct/range {v8 .. v13}, Landroid/content/pm/UserInfo;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    move-object v8, v0

    .line 5621
    .local v8, "userInfo":Landroid/content/pm/UserInfo;
    iget v0, v1, Lcom/android/server/pm/UserManagerService;->mNextSerialNumber:I

    add-int/lit8 v9, v0, 0x1

    iput v9, v1, Lcom/android/server/pm/UserManagerService;->mNextSerialNumber:I

    iput v0, v8, Landroid/content/pm/UserInfo;->serialNumber:I

    .line 5622
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->getCreationTime()J

    move-result-wide v9

    iput-wide v9, v8, Landroid/content/pm/UserInfo;->creationTime:J

    .line 5623
    const/4 v0, 0x1

    iput-boolean v0, v8, Landroid/content/pm/UserInfo;->partial:Z

    .line 5624
    iput-boolean v3, v8, Landroid/content/pm/UserInfo;->preCreated:Z

    .line 5625
    sget-object v0, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    iput-object v0, v8, Landroid/content/pm/UserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    .line 5626
    invoke-virtual {v14}, Lcom/android/server/pm/UserTypeDetails;->hasBadge()Z

    move-result v0
    :try_end_26c
    .catchall {:try_start_24d .. :try_end_26c} :catchall_40f

    if-eqz v0, :cond_286

    const/16 v0, -0x2710

    if-eq v2, v0, :cond_286

    .line 5627
    move-object/from16 v10, p2

    .end local p2    # "userType":Ljava/lang/String;
    .local v10, "userType":Ljava/lang/String;
    :try_start_274
    invoke-virtual {v1, v2, v10}, Lcom/android/server/pm/UserManagerService;->getFreeProfileBadgeLU(ILjava/lang/String;)I

    move-result v0

    iput v0, v8, Landroid/content/pm/UserInfo;->profileBadge:I
    :try_end_27a
    .catchall {:try_start_274 .. :try_end_27a} :catchall_27b

    goto :goto_288

    .line 5634
    .end local v8    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_27b
    move-exception v0

    move-object/from16 v13, p6

    move-object/from16 v28, v6

    move/from16 v8, v29

    move-object/from16 v11, v32

    goto/16 :goto_427

    .line 5626
    .end local v10    # "userType":Ljava/lang/String;
    .restart local v8    # "userInfo":Landroid/content/pm/UserInfo;
    .restart local p2    # "userType":Ljava/lang/String;
    :cond_286
    move-object/from16 v10, p2

    .line 5629
    .end local p2    # "userType":Ljava/lang/String;
    .restart local v10    # "userType":Ljava/lang/String;
    :goto_288
    :try_start_288
    new-instance v0, Lcom/android/server/pm/UserManagerService$UserData;

    invoke-direct {v0}, Lcom/android/server/pm/UserManagerService$UserData;-><init>()V

    move-object v9, v0

    .line 5630
    .local v9, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iput-object v8, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 5631
    new-instance v0, Landroid/content/pm/UserProperties;

    .line 5632
    invoke-virtual {v14}, Lcom/android/server/pm/UserTypeDetails;->getDefaultUserPropertiesReference()Landroid/content/pm/UserProperties;

    move-result-object v11

    invoke-direct {v0, v11}, Landroid/content/pm/UserProperties;-><init>(Landroid/content/pm/UserProperties;)V

    iput-object v0, v9, Lcom/android/server/pm/UserManagerService$UserData;->userProperties:Landroid/content/pm/UserProperties;

    .line 5633
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v0, v7, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 5634
    monitor-exit v15
    :try_end_2a1
    .catchall {:try_start_288 .. :try_end_2a1} :catchall_405

    .line 5635
    :try_start_2a1
    invoke-direct {v1, v9}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 5636
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->writeUserListLP()V
    :try_end_2a7
    .catchall {:try_start_2a1 .. :try_end_2a7} :catchall_3fd

    .line 5637
    move-object/from16 v11, v32

    .end local v32    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .local v11, "parent":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v11, :cond_2ec

    .line 5638
    if-eqz v18, :cond_2d1

    .line 5639
    :try_start_2ad
    iget-object v0, v11, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v0, v0, Landroid/content/pm/UserInfo;->profileGroupId:I

    const/16 v12, -0x2710

    if-ne v0, v12, :cond_2ca

    .line 5640
    iget-object v0, v11, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v12, v11, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v12, v12, Landroid/content/pm/UserInfo;->id:I

    iput v12, v0, Landroid/content/pm/UserInfo;->profileGroupId:I

    .line 5641
    invoke-direct {v1, v11}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    goto :goto_2ca

    .line 5652
    .end local v7    # "userId":I
    .end local v8    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v9    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v11    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_2c1
    move-exception v0

    move-object/from16 v13, p6

    move-object/from16 v28, v6

    move/from16 v8, v29

    goto/16 :goto_435

    .line 5643
    .restart local v7    # "userId":I
    .restart local v8    # "userInfo":Landroid/content/pm/UserInfo;
    .restart local v9    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v11    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_2ca
    :goto_2ca
    iget-object v0, v11, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v0, v0, Landroid/content/pm/UserInfo;->profileGroupId:I

    iput v0, v8, Landroid/content/pm/UserInfo;->profileGroupId:I

    goto :goto_2ec

    .line 5644
    :cond_2d1
    if-eqz v20, :cond_2ec

    .line 5645
    iget-object v0, v11, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v0, v0, Landroid/content/pm/UserInfo;->restrictedProfileParentId:I

    const/16 v12, -0x2710

    if-ne v0, v12, :cond_2e6

    .line 5646
    iget-object v0, v11, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v12, v11, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v12, v12, Landroid/content/pm/UserInfo;->id:I

    iput v12, v0, Landroid/content/pm/UserInfo;->restrictedProfileParentId:I

    .line 5647
    invoke-direct {v1, v11}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 5649
    :cond_2e6
    iget-object v0, v11, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v0, v0, Landroid/content/pm/UserInfo;->restrictedProfileParentId:I

    iput v0, v8, Landroid/content/pm/UserInfo;->restrictedProfileParentId:I
    :try_end_2ec
    .catchall {:try_start_2ad .. :try_end_2ec} :catchall_2c1

    .line 5652
    .end local v11    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_2ec
    :goto_2ec
    :try_start_2ec
    monitor-exit v31
    :try_end_2ed
    .catchall {:try_start_2ec .. :try_end_2ed} :catchall_3fd

    .line 5654
    :try_start_2ed
    const-string v0, "createUserStorageKeys"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 5655
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-class v11, Landroid/os/storage/StorageManager;

    invoke-virtual {v0, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    move-object v11, v0

    .line 5656
    .local v11, "storage":Landroid/os/storage/StorageManager;
    invoke-virtual {v8}, Landroid/content/pm/UserInfo;->isEphemeral()Z

    move-result v0

    invoke-virtual {v11, v7, v0}, Landroid/os/storage/StorageManager;->createUserStorageKeys(IZ)V

    .line 5657
    invoke-virtual/range {p7 .. p7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 5662
    const-string/jumbo v0, "prepareUserData"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 5663
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mUserDataPreparer:Lcom/android/server/pm/UserDataPreparer;

    const/4 v12, 0x1

    invoke-virtual {v0, v8, v12}, Lcom/android/server/pm/UserDataPreparer;->prepareUserData(Landroid/content/pm/UserInfo;I)V

    .line 5664
    invoke-virtual/range {p7 .. p7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 5666
    const-string v0, "LSS.createNewUser"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 5667
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    iget v12, v8, Landroid/content/pm/UserInfo;->serialNumber:I

    invoke-virtual {v0, v7, v12}, Lcom/android/internal/widget/LockPatternUtils;->createNewUser(II)V

    .line 5668
    invoke-virtual/range {p7 .. p7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 5670
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mSystemPackageInstaller:Lcom/android/server/pm/UserSystemPackageInstaller;

    .line 5671
    invoke-virtual {v0, v10}, Lcom/android/server/pm/UserSystemPackageInstaller;->getInstallablePackagesForUserType(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    move-object v12, v0

    .line 5672
    .local v12, "userTypeInstallablePackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v0, "PM.createNewUser"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 5673
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;
    :try_end_333
    .catchall {:try_start_2ed .. :try_end_333} :catchall_3f9

    move-object/from16 v13, p6

    :try_start_335
    invoke-virtual {v0, v7, v12, v13}, Lcom/android/server/pm/PackageManagerService;->createNewUser(ILjava/util/Set;[Ljava/lang/String;)V

    .line 5674
    invoke-virtual/range {p7 .. p7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 5676
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
    :try_end_340
    .catchall {:try_start_335 .. :try_end_340} :catchall_3f3

    move-object v15, v0

    .line 5677
    .local v15, "restrictions":Landroid/os/Bundle;
    if-eqz v19, :cond_357

    .line 5679
    move-object/from16 v28, v6

    .end local v6    # "truncatedName":Ljava/lang/String;
    .local v28, "truncatedName":Ljava/lang/String;
    :try_start_345
    iget-object v6, v1, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    monitor-enter v6
    :try_end_348
    .catchall {:try_start_345 .. :try_end_348} :catchall_352

    .line 5680
    :try_start_348
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    invoke-virtual {v15, v0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 5681
    monitor-exit v6

    goto :goto_36a

    :catchall_34f
    move-exception v0

    monitor-exit v6
    :try_end_351
    .catchall {:try_start_348 .. :try_end_351} :catchall_34f

    .end local v10    # "userType":Ljava/lang/String;
    .end local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .end local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .end local v17    # "isMainUser":Z
    .end local v18    # "isProfile":Z
    .end local v19    # "isGuest":Z
    .end local v20    # "isRestricted":Z
    .end local v21    # "isDemo":Z
    .end local v22    # "isManagedProfile":Z
    .end local v23    # "isVaultProfile":Z
    .end local v24    # "isCommunalProfile":Z
    .end local v25    # "isPrivateProfile":Z
    .end local v26    # "ident":J
    .end local v28    # "truncatedName":Ljava/lang/String;
    .end local v29    # "flags":I
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "name":Ljava/lang/String;
    .end local p4    # "parentId":I
    .end local p5    # "preCreate":Z
    .end local p6    # "disallowedPackages":[Ljava/lang/String;
    .end local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p8    # "token":Ljava/lang/Object;
    :try_start_351
    throw v0

    .line 5722
    .end local v7    # "userId":I
    .end local v8    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v9    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v11    # "storage":Landroid/os/storage/StorageManager;
    .end local v12    # "userTypeInstallablePackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v15    # "restrictions":Landroid/os/Bundle;
    .restart local v10    # "userType":Ljava/lang/String;
    .restart local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .restart local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .restart local v17    # "isMainUser":Z
    .restart local v18    # "isProfile":Z
    .restart local v19    # "isGuest":Z
    .restart local v20    # "isRestricted":Z
    .restart local v21    # "isDemo":Z
    .restart local v22    # "isManagedProfile":Z
    .restart local v23    # "isVaultProfile":Z
    .restart local v24    # "isCommunalProfile":Z
    .restart local v25    # "isPrivateProfile":Z
    .restart local v26    # "ident":J
    .restart local v28    # "truncatedName":Ljava/lang/String;
    .restart local v29    # "flags":I
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p4    # "parentId":I
    .restart local p5    # "preCreate":Z
    .restart local p6    # "disallowedPackages":[Ljava/lang/String;
    .restart local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p8    # "token":Ljava/lang/Object;
    :catchall_352
    move-exception v0

    move/from16 v8, v29

    goto/16 :goto_43f

    .line 5683
    .end local v28    # "truncatedName":Ljava/lang/String;
    .restart local v6    # "truncatedName":Ljava/lang/String;
    .restart local v7    # "userId":I
    .restart local v8    # "userInfo":Landroid/content/pm/UserInfo;
    .restart local v9    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v11    # "storage":Landroid/os/storage/StorageManager;
    .restart local v12    # "userTypeInstallablePackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v15    # "restrictions":Landroid/os/Bundle;
    :cond_357
    move-object/from16 v28, v6

    .end local v6    # "truncatedName":Ljava/lang/String;
    .restart local v28    # "truncatedName":Ljava/lang/String;
    invoke-virtual {v14, v15}, Lcom/android/server/pm/UserTypeDetails;->addDefaultRestrictionsTo(Landroid/os/Bundle;)V

    .line 5684
    if-eqz v17, :cond_36a

    .line 5685
    const-string/jumbo v0, "no_outgoing_calls"

    invoke-virtual {v15, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 5686
    const-string/jumbo v0, "no_sms"

    invoke-virtual {v15, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 5689
    :cond_36a
    :goto_36a
    iget-object v6, v1, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_36d
    .catchall {:try_start_351 .. :try_end_36d} :catchall_352

    .line 5690
    :try_start_36d
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v0, v7, v15}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z

    .line 5691
    monitor-exit v6
    :try_end_373
    .catchall {:try_start_36d .. :try_end_373} :catchall_3f0

    .line 5693
    const/4 v0, 0x0

    :try_start_374
    iput-boolean v0, v8, Landroid/content/pm/UserInfo;->partial:Z

    .line 5694
    iget-object v6, v1, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_379
    .catchall {:try_start_374 .. :try_end_379} :catchall_352

    .line 5695
    :try_start_379
    invoke-direct {v1, v9}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 5696
    monitor-exit v6
    :try_end_37d
    .catchall {:try_start_379 .. :try_end_37d} :catchall_3ed

    .line 5697
    :try_start_37d
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->updateUserIds()V

    .line 5699
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PM.onNewUserCreated-"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 5700
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    const/4 v6, 0x0

    invoke-virtual {v0, v7, v6}, Lcom/android/server/pm/PackageManagerService;->onNewUserCreated(IZ)V

    .line 5701
    invoke-virtual/range {p7 .. p7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 5702
    invoke-direct {v1, v14, v7}, Lcom/android/server/pm/UserManagerService;->applyDefaultUserSettings(Lcom/android/server/pm/UserTypeDetails;I)V

    .line 5703
    invoke-direct {v1, v7, v14, v15, v2}, Lcom/android/server/pm/UserManagerService;->setDefaultCrossProfileIntentFilters(ILcom/android/server/pm/UserTypeDetails;Landroid/os/Bundle;I)V

    .line 5705
    if-eqz v3, :cond_3e5

    .line 5710
    const-string v0, "UserManagerService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "starting pre-created user "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Landroid/content/pm/UserInfo;->toFullString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5711
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v0
    :try_end_3c4
    .catchall {:try_start_37d .. :try_end_3c4} :catchall_352

    move-object v2, v0

    .line 5713
    .local v2, "am":Landroid/app/IActivityManager;
    :try_start_3c5
    invoke-interface {v2, v7}, Landroid/app/IActivityManager;->startUserInBackground(I)Z
    :try_end_3c8
    .catch Landroid/os/RemoteException; {:try_start_3c5 .. :try_end_3c8} :catch_3c9
    .catchall {:try_start_3c5 .. :try_end_3c8} :catchall_352

    .line 5716
    goto :goto_3e4

    .line 5714
    :catch_3c9
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 5715
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_3cc
    const-string v6, "UserManagerService"

    move-object/from16 p2, v2

    .end local v2    # "am":Landroid/app/IActivityManager;
    .local p2, "am":Landroid/app/IActivityManager;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "could not start pre-created user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 5717
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local p2    # "am":Landroid/app/IActivityManager;
    :goto_3e4
    goto :goto_3e8

    .line 5718
    :cond_3e5
    invoke-direct {v1, v8, v5}, Lcom/android/server/pm/UserManagerService;->dispatchUserAdded(Landroid/content/pm/UserInfo;Ljava/lang/Object;)V
    :try_end_3e8
    .catchall {:try_start_3cc .. :try_end_3e8} :catchall_352

    .line 5722
    .end local v11    # "storage":Landroid/os/storage/StorageManager;
    .end local v12    # "userTypeInstallablePackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v15    # "restrictions":Landroid/os/Bundle;
    :goto_3e8
    invoke-static/range {v26 .. v27}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 5723
    nop

    .line 5737
    return-object v8

    .line 5696
    .restart local v11    # "storage":Landroid/os/storage/StorageManager;
    .restart local v12    # "userTypeInstallablePackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v15    # "restrictions":Landroid/os/Bundle;
    :catchall_3ed
    move-exception v0

    :try_start_3ee
    monitor-exit v6
    :try_end_3ef
    .catchall {:try_start_3ee .. :try_end_3ef} :catchall_3ed

    .end local v10    # "userType":Ljava/lang/String;
    .end local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .end local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .end local v17    # "isMainUser":Z
    .end local v18    # "isProfile":Z
    .end local v19    # "isGuest":Z
    .end local v20    # "isRestricted":Z
    .end local v21    # "isDemo":Z
    .end local v22    # "isManagedProfile":Z
    .end local v23    # "isVaultProfile":Z
    .end local v24    # "isCommunalProfile":Z
    .end local v25    # "isPrivateProfile":Z
    .end local v26    # "ident":J
    .end local v28    # "truncatedName":Ljava/lang/String;
    .end local v29    # "flags":I
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "name":Ljava/lang/String;
    .end local p4    # "parentId":I
    .end local p5    # "preCreate":Z
    .end local p6    # "disallowedPackages":[Ljava/lang/String;
    .end local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p8    # "token":Ljava/lang/Object;
    :try_start_3ef
    throw v0
    :try_end_3f0
    .catchall {:try_start_3ef .. :try_end_3f0} :catchall_352

    .line 5691
    .restart local v10    # "userType":Ljava/lang/String;
    .restart local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .restart local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .restart local v17    # "isMainUser":Z
    .restart local v18    # "isProfile":Z
    .restart local v19    # "isGuest":Z
    .restart local v20    # "isRestricted":Z
    .restart local v21    # "isDemo":Z
    .restart local v22    # "isManagedProfile":Z
    .restart local v23    # "isVaultProfile":Z
    .restart local v24    # "isCommunalProfile":Z
    .restart local v25    # "isPrivateProfile":Z
    .restart local v26    # "ident":J
    .restart local v28    # "truncatedName":Ljava/lang/String;
    .restart local v29    # "flags":I
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p4    # "parentId":I
    .restart local p5    # "preCreate":Z
    .restart local p6    # "disallowedPackages":[Ljava/lang/String;
    .restart local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p8    # "token":Ljava/lang/Object;
    :catchall_3f0
    move-exception v0

    :try_start_3f1
    monitor-exit v6
    :try_end_3f2
    .catchall {:try_start_3f1 .. :try_end_3f2} :catchall_3f0

    .end local v10    # "userType":Ljava/lang/String;
    .end local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .end local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .end local v17    # "isMainUser":Z
    .end local v18    # "isProfile":Z
    .end local v19    # "isGuest":Z
    .end local v20    # "isRestricted":Z
    .end local v21    # "isDemo":Z
    .end local v22    # "isManagedProfile":Z
    .end local v23    # "isVaultProfile":Z
    .end local v24    # "isCommunalProfile":Z
    .end local v25    # "isPrivateProfile":Z
    .end local v26    # "ident":J
    .end local v28    # "truncatedName":Ljava/lang/String;
    .end local v29    # "flags":I
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "name":Ljava/lang/String;
    .end local p4    # "parentId":I
    .end local p5    # "preCreate":Z
    .end local p6    # "disallowedPackages":[Ljava/lang/String;
    .end local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p8    # "token":Ljava/lang/Object;
    :try_start_3f2
    throw v0
    :try_end_3f3
    .catchall {:try_start_3f2 .. :try_end_3f3} :catchall_352

    .line 5722
    .end local v7    # "userId":I
    .end local v8    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v9    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v11    # "storage":Landroid/os/storage/StorageManager;
    .end local v12    # "userTypeInstallablePackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v15    # "restrictions":Landroid/os/Bundle;
    .restart local v6    # "truncatedName":Ljava/lang/String;
    .restart local v10    # "userType":Ljava/lang/String;
    .restart local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .restart local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .restart local v17    # "isMainUser":Z
    .restart local v18    # "isProfile":Z
    .restart local v19    # "isGuest":Z
    .restart local v20    # "isRestricted":Z
    .restart local v21    # "isDemo":Z
    .restart local v22    # "isManagedProfile":Z
    .restart local v23    # "isVaultProfile":Z
    .restart local v24    # "isCommunalProfile":Z
    .restart local v25    # "isPrivateProfile":Z
    .restart local v26    # "ident":J
    .restart local v29    # "flags":I
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p4    # "parentId":I
    .restart local p5    # "preCreate":Z
    .restart local p6    # "disallowedPackages":[Ljava/lang/String;
    .restart local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p8    # "token":Ljava/lang/Object;
    :catchall_3f3
    move-exception v0

    :goto_3f4
    move-object/from16 v28, v6

    move/from16 v8, v29

    .end local v6    # "truncatedName":Ljava/lang/String;
    .restart local v28    # "truncatedName":Ljava/lang/String;
    goto :goto_43f

    .end local v28    # "truncatedName":Ljava/lang/String;
    .restart local v6    # "truncatedName":Ljava/lang/String;
    :catchall_3f9
    move-exception v0

    move-object/from16 v13, p6

    goto :goto_3f4

    .line 5652
    :catchall_3fd
    move-exception v0

    move-object/from16 v13, p6

    move-object/from16 v28, v6

    move/from16 v8, v29

    .end local v6    # "truncatedName":Ljava/lang/String;
    .restart local v28    # "truncatedName":Ljava/lang/String;
    goto :goto_435

    .line 5634
    .end local v28    # "truncatedName":Ljava/lang/String;
    .restart local v6    # "truncatedName":Ljava/lang/String;
    .restart local v7    # "userId":I
    .restart local v32    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_405
    move-exception v0

    move-object/from16 v13, p6

    move-object/from16 v28, v6

    move-object/from16 v11, v32

    move/from16 v8, v29

    .end local v6    # "truncatedName":Ljava/lang/String;
    .end local v32    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .local v11, "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v28    # "truncatedName":Ljava/lang/String;
    goto :goto_427

    .end local v10    # "userType":Ljava/lang/String;
    .end local v11    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v28    # "truncatedName":Ljava/lang/String;
    .restart local v6    # "truncatedName":Ljava/lang/String;
    .restart local v32    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .local p2, "userType":Ljava/lang/String;
    :catchall_40f
    move-exception v0

    move-object/from16 v10, p2

    move-object/from16 v13, p6

    move-object/from16 v28, v6

    move-object/from16 v11, v32

    move/from16 v8, v29

    .end local v6    # "truncatedName":Ljava/lang/String;
    .end local v32    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .end local p2    # "userType":Ljava/lang/String;
    .restart local v10    # "userType":Ljava/lang/String;
    .restart local v11    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v28    # "truncatedName":Ljava/lang/String;
    goto :goto_427

    .end local v7    # "userId":I
    .end local v11    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v28    # "truncatedName":Ljava/lang/String;
    .restart local v6    # "truncatedName":Ljava/lang/String;
    .local v10, "userId":I
    .local v12, "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v13    # "userType":Ljava/lang/String;
    :catchall_41b
    move-exception v0

    move-object/from16 v28, v6

    move v7, v10

    move-object/from16 v31, v11

    move-object v11, v12

    move-object v10, v13

    move-object/from16 v13, p6

    move/from16 v8, v29

    .end local v6    # "truncatedName":Ljava/lang/String;
    .end local v12    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v13    # "userType":Ljava/lang/String;
    .end local v29    # "flags":I
    .restart local v7    # "userId":I
    .local v8, "flags":I
    .local v10, "userType":Ljava/lang/String;
    .restart local v11    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v28    # "truncatedName":Ljava/lang/String;
    :goto_427
    :try_start_427
    monitor-exit v15
    :try_end_428
    .catchall {:try_start_427 .. :try_end_428} :catchall_42b

    .end local v8    # "flags":I
    .end local v10    # "userType":Ljava/lang/String;
    .end local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .end local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .end local v17    # "isMainUser":Z
    .end local v18    # "isProfile":Z
    .end local v19    # "isGuest":Z
    .end local v20    # "isRestricted":Z
    .end local v21    # "isDemo":Z
    .end local v22    # "isManagedProfile":Z
    .end local v23    # "isVaultProfile":Z
    .end local v24    # "isCommunalProfile":Z
    .end local v25    # "isPrivateProfile":Z
    .end local v26    # "ident":J
    .end local v28    # "truncatedName":Ljava/lang/String;
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "name":Ljava/lang/String;
    .end local p4    # "parentId":I
    .end local p5    # "preCreate":Z
    .end local p6    # "disallowedPackages":[Ljava/lang/String;
    .end local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p8    # "token":Ljava/lang/Object;
    :try_start_428
    throw v0

    .line 5652
    .end local v7    # "userId":I
    .end local v11    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v8    # "flags":I
    .restart local v10    # "userType":Ljava/lang/String;
    .restart local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .restart local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .restart local v17    # "isMainUser":Z
    .restart local v18    # "isProfile":Z
    .restart local v19    # "isGuest":Z
    .restart local v20    # "isRestricted":Z
    .restart local v21    # "isDemo":Z
    .restart local v22    # "isManagedProfile":Z
    .restart local v23    # "isVaultProfile":Z
    .restart local v24    # "isCommunalProfile":Z
    .restart local v25    # "isPrivateProfile":Z
    .restart local v26    # "ident":J
    .restart local v28    # "truncatedName":Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p4    # "parentId":I
    .restart local p5    # "preCreate":Z
    .restart local p6    # "disallowedPackages":[Ljava/lang/String;
    .restart local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p8    # "token":Ljava/lang/Object;
    :catchall_429
    move-exception v0

    goto :goto_435

    .line 5634
    .restart local v7    # "userId":I
    .restart local v11    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_42b
    move-exception v0

    goto :goto_427

    .line 5652
    .end local v7    # "userId":I
    .end local v10    # "userType":Ljava/lang/String;
    .end local v11    # "parent":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v28    # "truncatedName":Ljava/lang/String;
    .restart local v6    # "truncatedName":Ljava/lang/String;
    .restart local v13    # "userType":Ljava/lang/String;
    :catchall_42d
    move-exception v0

    move-object/from16 v28, v6

    move-object/from16 v31, v11

    move-object v10, v13

    move-object/from16 v13, p6

    .end local v6    # "truncatedName":Ljava/lang/String;
    .end local v13    # "userType":Ljava/lang/String;
    .restart local v10    # "userType":Ljava/lang/String;
    .restart local v28    # "truncatedName":Ljava/lang/String;
    :goto_435
    monitor-exit v31
    :try_end_436
    .catchall {:try_start_428 .. :try_end_436} :catchall_429

    .end local v8    # "flags":I
    .end local v10    # "userType":Ljava/lang/String;
    .end local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .end local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .end local v17    # "isMainUser":Z
    .end local v18    # "isProfile":Z
    .end local v19    # "isGuest":Z
    .end local v20    # "isRestricted":Z
    .end local v21    # "isDemo":Z
    .end local v22    # "isManagedProfile":Z
    .end local v23    # "isVaultProfile":Z
    .end local v24    # "isCommunalProfile":Z
    .end local v25    # "isPrivateProfile":Z
    .end local v26    # "ident":J
    .end local v28    # "truncatedName":Ljava/lang/String;
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "name":Ljava/lang/String;
    .end local p4    # "parentId":I
    .end local p5    # "preCreate":Z
    .end local p6    # "disallowedPackages":[Ljava/lang/String;
    .end local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p8    # "token":Ljava/lang/Object;
    :try_start_436
    throw v0
    :try_end_437
    .catchall {:try_start_436 .. :try_end_437} :catchall_437

    .line 5722
    .restart local v8    # "flags":I
    .restart local v10    # "userType":Ljava/lang/String;
    .restart local v14    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .restart local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .restart local v17    # "isMainUser":Z
    .restart local v18    # "isProfile":Z
    .restart local v19    # "isGuest":Z
    .restart local v20    # "isRestricted":Z
    .restart local v21    # "isDemo":Z
    .restart local v22    # "isManagedProfile":Z
    .restart local v23    # "isVaultProfile":Z
    .restart local v24    # "isCommunalProfile":Z
    .restart local v25    # "isPrivateProfile":Z
    .restart local v26    # "ident":J
    .restart local v28    # "truncatedName":Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p4    # "parentId":I
    .restart local p5    # "preCreate":Z
    .restart local p6    # "disallowedPackages":[Ljava/lang/String;
    .restart local p7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p8    # "token":Ljava/lang/Object;
    :catchall_437
    move-exception v0

    goto :goto_43f

    .end local v10    # "userType":Ljava/lang/String;
    .end local v28    # "truncatedName":Ljava/lang/String;
    .restart local v6    # "truncatedName":Ljava/lang/String;
    .restart local v13    # "userType":Ljava/lang/String;
    :catchall_439
    move-exception v0

    move-object/from16 v28, v6

    move-object v10, v13

    move-object/from16 v13, p6

    .end local v6    # "truncatedName":Ljava/lang/String;
    .end local v13    # "userType":Ljava/lang/String;
    .restart local v10    # "userType":Ljava/lang/String;
    .restart local v28    # "truncatedName":Ljava/lang/String;
    :goto_43f
    invoke-static/range {v26 .. v27}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 5723
    throw v0

    .line 5512
    .end local v10    # "userType":Ljava/lang/String;
    .end local v16    # "dsm":Lcom/android/server/storage/DeviceStorageMonitorInternal;
    .end local v17    # "isMainUser":Z
    .end local v18    # "isProfile":Z
    .end local v19    # "isGuest":Z
    .end local v20    # "isRestricted":Z
    .end local v21    # "isDemo":Z
    .end local v22    # "isManagedProfile":Z
    .end local v23    # "isVaultProfile":Z
    .end local v24    # "isCommunalProfile":Z
    .end local v25    # "isPrivateProfile":Z
    .end local v26    # "ident":J
    .end local v28    # "truncatedName":Ljava/lang/String;
    .restart local v6    # "truncatedName":Ljava/lang/String;
    .restart local v13    # "userType":Ljava/lang/String;
    :catchall_443
    move-exception v0

    move-object/from16 v28, v6

    move-object v10, v13

    move-object/from16 v13, p6

    .end local v6    # "truncatedName":Ljava/lang/String;
    .end local v13    # "userType":Ljava/lang/String;
    .restart local v10    # "userType":Ljava/lang/String;
    .restart local v28    # "truncatedName":Ljava/lang/String;
    :goto_449
    :try_start_449
    monitor-exit v9
    :try_end_44a
    .catchall {:try_start_449 .. :try_end_44a} :catchall_44b

    throw v0

    :catchall_44b
    move-exception v0

    goto :goto_449
.end method

.method private static debug(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 8068
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UserManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8070
    return-void
.end method

.method private dispatchUserAdded(Landroid/content/pm/UserInfo;Ljava/lang/Object;)V
    .registers 7
    .param p1, "userInfo"    # Landroid/content/pm/UserInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "token"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 5909
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserLifecycleListeners:Ljava/util/ArrayList;

    monitor-enter v0

    .line 5910
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4
    :try_start_4
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUserLifecycleListeners:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 5911
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUserLifecycleListeners:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/UserManagerInternal$UserLifecycleListener;

    invoke-interface {v2, p1, p2}, Lcom/android/server/pm/UserManagerInternal$UserLifecycleListener;->onUserCreated(Landroid/content/pm/UserInfo;Ljava/lang/Object;)V

    .line 5910
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 5913
    .end local v1    # "i":I
    :catchall_1a
    move-exception v1

    goto :goto_92

    .line 5910
    .restart local v1    # "i":I
    :cond_1c
    nop

    .line 5913
    .end local v1    # "i":I
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_1a

    .line 5916
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.USER_ADDED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 5917
    .local v0, "addedIntent":Landroid/content/Intent;
    const/high16 v1, 0x1000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 5919
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 5920
    const-string v1, "android.intent.extra.user_handle"

    iget v2, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 5923
    const-string v1, "android.intent.extra.USER"

    iget v2, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 5924
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const-string v3, "android.permission.MANAGE_USERS"

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 5926
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->isGuest()Z

    move-result v2

    if-eqz v2, :cond_56

    const-string/jumbo v2, "users_guest_created"

    goto :goto_63

    .line 5927
    :cond_56
    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->isDemo()Z

    move-result v2

    if-eqz v2, :cond_60

    const-string/jumbo v2, "users_demo_created"

    goto :goto_63

    :cond_60
    const-string/jumbo v2, "users_user_created"

    :goto_63
    nop

    .line 5926
    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lcom/android/internal/logging/MetricsLogger;->count(Landroid/content/Context;Ljava/lang/String;I)V

    .line 5929
    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->isProfile()Z

    move-result v1

    if-eqz v1, :cond_76

    .line 5930
    iget v1, p1, Landroid/content/pm/UserInfo;->profileGroupId:I

    iget v2, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v1, v2}, Lcom/android/server/pm/UserManagerService;->sendProfileAddedBroadcast(II)V

    goto :goto_91

    .line 5933
    :cond_76
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v2, "user_switcher_enabled"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_91

    .line 5935
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v2, "user_switcher_enabled"

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 5939
    :cond_91
    :goto_91
    return-void

    .line 5913
    .end local v0    # "addedIntent":Landroid/content/Intent;
    :goto_92
    :try_start_92
    monitor-exit v0
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_1a

    throw v1
.end method

.method private doesDeviceHardwareSupportPrivateSpace()Z
    .registers 4

    .line 1089
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v1, "android.hardware.type.embedded"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/pm/PackageManagerService;->hasSystemFeature(Ljava/lang/String;I)Z

    move-result v0

    nop

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 1090
    const-string v1, "android.hardware.type.watch"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/pm/PackageManagerService;->hasSystemFeature(Ljava/lang/String;I)Z

    move-result v0

    nop

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 1091
    const-string v1, "android.software.leanback"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/pm/PackageManagerService;->hasSystemFeature(Ljava/lang/String;I)Z

    move-result v0

    nop

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 1092
    const-string v1, "android.hardware.type.automotive"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/pm/PackageManagerService;->hasSystemFeature(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_2e

    const/4 v2, 0x1

    goto :goto_2f

    :cond_2e
    nop

    .line 1089
    :goto_2f
    return v2
.end method

.method private static dumpTimeAgo(Ljava/io/PrintWriter;Ljava/lang/StringBuilder;JJ)V
    .registers 8
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1, "sb"    # Ljava/lang/StringBuilder;
    .param p2, "nowTime"    # J
    .param p4, "time"    # J

    .line 7455
    const-wide/16 v0, 0x0

    cmp-long v0, p4, v0

    if-nez v0, :cond_c

    .line 7456
    const-string v0, "<unknown>"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1d

    .line 7458
    :cond_c
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 7459
    sub-long v0, p2, p4

    invoke-static {v0, v1, p1}, Landroid/util/TimeUtils;->formatDuration(JLjava/lang/StringBuilder;)V

    .line 7460
    const-string v0, " ago"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7461
    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 7463
    :goto_1d
    return-void
.end method

.method private dumpUser(Ljava/io/PrintWriter;ILjava/lang/StringBuilder;JJ)V
    .registers 21
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "userId"    # I
    .param p3, "sb"    # Ljava/lang/StringBuilder;
    .param p4, "now"    # J
    .param p6, "nowRealtime"    # J

    .line 7339
    move-object v9, p0

    move-object v10, p1

    const/4 v0, -0x2

    move v1, p2

    if-ne v1, v0, :cond_1c

    .line 7340
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v0

    .line 7341
    .local v0, "currentUserId":I
    const-string v2, "Current user: "

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7342
    const/16 v2, -0x2710

    if-ne v0, v2, :cond_19

    .line 7343
    const-string v2, "Cannot determine current user"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7344
    return-void

    .line 7346
    :cond_19
    move v1, v0

    move v11, v1

    .end local p2    # "userId":I
    .local v1, "userId":I
    goto :goto_1d

    .line 7339
    .end local v0    # "currentUserId":I
    .end local v1    # "userId":I
    .restart local p2    # "userId":I
    :cond_1c
    move v11, v1

    .line 7349
    .end local p2    # "userId":I
    .local v11, "userId":I
    :goto_1d
    iget-object v12, v9, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v12

    .line 7350
    :try_start_20
    iget-object v0, v9, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v0, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserManagerService$UserData;

    .line 7351
    .local v0, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v0, :cond_47

    .line 7352
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " not found"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7353
    monitor-exit v12

    return-void

    .line 7356
    .end local v0    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_45
    move-exception v0

    goto :goto_55

    .line 7355
    .restart local v0    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_47
    move-object v1, p0

    move-object v2, p1

    move-object v3, v0

    move-object/from16 v4, p3

    move-wide/from16 v5, p4

    move-wide/from16 v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/UserManagerService;->dumpUserLocked(Ljava/io/PrintWriter;Lcom/android/server/pm/UserManagerService$UserData;Ljava/lang/StringBuilder;JJ)V

    .line 7356
    .end local v0    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v12

    .line 7357
    return-void

    .line 7356
    :goto_55
    monitor-exit v12
    :try_end_56
    .catchall {:try_start_20 .. :try_end_56} :catchall_45

    throw v0
.end method

.method private dumpUserLocked(Ljava/io/PrintWriter;Lcom/android/server/pm/UserManagerService$UserData;Ljava/lang/StringBuilder;JJ)V
    .registers 21
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "userData"    # Lcom/android/server/pm/UserManagerService$UserData;
    .param p3, "tempStringBuilder"    # Ljava/lang/StringBuilder;
    .param p4, "now"    # J
    .param p6, "nowRealtime"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .line 7362
    move-object v1, p0

    move-object v8, p1

    move-object v9, p2

    iget-object v10, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 7363
    .local v10, "userInfo":Landroid/content/pm/UserInfo;
    iget v11, v10, Landroid/content/pm/UserInfo;->id:I

    .line 7364
    .local v11, "userId":I
    const-string v0, "  "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p1, v10}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 7365
    const-string v0, " serialNo="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, v10, Landroid/content/pm/UserInfo;->serialNumber:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 7366
    const-string v0, " isPrimary="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v10}, Landroid/content/pm/UserInfo;->isPrimary()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Z)V

    .line 7367
    iget v0, v10, Landroid/content/pm/UserInfo;->profileGroupId:I

    iget v2, v10, Landroid/content/pm/UserInfo;->id:I

    if-eq v0, v2, :cond_3b

    iget v0, v10, Landroid/content/pm/UserInfo;->profileGroupId:I

    const/16 v2, -0x2710

    if-eq v0, v2, :cond_3b

    .line 7369
    const-string v0, " parentId="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, v10, Landroid/content/pm/UserInfo;->profileGroupId:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 7372
    :cond_3b
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, v11}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 7373
    const-string v0, " <removing> "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7375
    :cond_48
    iget-boolean v0, v10, Landroid/content/pm/UserInfo;->partial:Z

    if-eqz v0, :cond_51

    .line 7376
    const-string v0, " <partial>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7378
    :cond_51
    iget-boolean v0, v10, Landroid/content/pm/UserInfo;->preCreated:Z

    if-eqz v0, :cond_5a

    .line 7379
    const-string v0, " <pre-created>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7381
    :cond_5a
    iget-boolean v0, v10, Landroid/content/pm/UserInfo;->convertedFromPreCreated:Z

    if-eqz v0, :cond_63

    .line 7382
    const-string v0, " <converted>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7384
    :cond_63
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 7385
    const-string v0, "    Type: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, v10, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7386
    const-string v0, "    Flags: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, v10, Landroid/content/pm/UserInfo;->flags:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(I)V

    const-string v0, " ("

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7387
    iget v0, v10, Landroid/content/pm/UserInfo;->flags:I

    invoke-static {v0}, Landroid/content/pm/UserInfo;->flagsToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7388
    const-string v0, "    State: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7390
    iget-object v2, v1, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    monitor-enter v2

    .line 7391
    :try_start_95
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    const/4 v3, -0x1

    invoke-virtual {v0, v11, v3}, Lcom/android/server/pm/UserManagerService$WatchedUserStates;->get(II)I

    move-result v0

    move v12, v0

    .line 7392
    .local v12, "state":I
    monitor-exit v2
    :try_end_9e
    .catchall {:try_start_95 .. :try_end_9e} :catchall_1bc

    .line 7393
    invoke-static {v12}, Lcom/android/server/am/UserState;->stateToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7394
    const-string v0, "    Created: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7395
    iget-wide v6, v10, Landroid/content/pm/UserInfo;->creationTime:J

    move-object v2, p1

    move-object/from16 v3, p3

    move-wide/from16 v4, p4

    invoke-static/range {v2 .. v7}, Lcom/android/server/pm/UserManagerService;->dumpTimeAgo(Ljava/io/PrintWriter;Ljava/lang/StringBuilder;JJ)V

    .line 7397
    const-string v0, "    Last logged in: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7398
    iget-wide v6, v10, Landroid/content/pm/UserInfo;->lastLoggedInTime:J

    invoke-static/range {v2 .. v7}, Lcom/android/server/pm/UserManagerService;->dumpTimeAgo(Ljava/io/PrintWriter;Ljava/lang/StringBuilder;JJ)V

    .line 7400
    const-string v0, "    Last logged in fingerprint: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7401
    iget-object v0, v10, Landroid/content/pm/UserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7403
    const-string v0, "    Start time: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7404
    iget-wide v6, v9, Lcom/android/server/pm/UserManagerService$UserData;->startRealtime:J

    move-wide/from16 v4, p6

    invoke-static/range {v2 .. v7}, Lcom/android/server/pm/UserManagerService;->dumpTimeAgo(Ljava/io/PrintWriter;Ljava/lang/StringBuilder;JJ)V

    .line 7406
    const-string v0, "    Unlock time: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7407
    iget-wide v6, v9, Lcom/android/server/pm/UserManagerService$UserData;->unlockRealtime:J

    invoke-static/range {v2 .. v7}, Lcom/android/server/pm/UserManagerService;->dumpTimeAgo(Ljava/io/PrintWriter;Ljava/lang/StringBuilder;JJ)V

    .line 7409
    const-string v0, "    Last entered foreground: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7410
    iget-wide v6, v9, Lcom/android/server/pm/UserManagerService$UserData;->mLastEnteredForegroundTimeMillis:J

    move-wide/from16 v4, p4

    invoke-static/range {v2 .. v7}, Lcom/android/server/pm/UserManagerService;->dumpTimeAgo(Ljava/io/PrintWriter;Ljava/lang/StringBuilder;JJ)V

    .line 7412
    const-string v0, "    Has profile owner: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7413
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mIsUserManaged:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, v11}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 7414
    const-string v0, "    Restrictions:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7415
    iget-object v3, v1, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v3

    .line 7416
    :try_start_100
    const-string v0, "      "

    iget-object v2, v1, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    iget v4, v10, Landroid/content/pm/UserInfo;->id:I

    .line 7417
    invoke-virtual {v2, v4}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v2

    .line 7416
    invoke-static {p1, v0, v2}, Lcom/android/server/pm/UserRestrictionsUtils;->dumpRestrictions(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 7418
    const-string v0, "    Device policy restrictions:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7419
    const-string v0, "      "

    iget-object v2, v1, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    iget v4, v10, Landroid/content/pm/UserInfo;->id:I

    .line 7421
    invoke-virtual {v2, v4}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v2

    .line 7419
    invoke-static {p1, v0, v2}, Lcom/android/server/pm/UserRestrictionsUtils;->dumpRestrictions(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 7422
    const-string v0, "    Effective restrictions:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7423
    const-string v0, "      "

    iget-object v2, v1, Lcom/android/server/pm/UserManagerService;->mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    iget v4, v10, Landroid/content/pm/UserInfo;->id:I

    .line 7425
    invoke-virtual {v2, v4}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v2

    .line 7423
    invoke-static {p1, v0, v2}, Lcom/android/server/pm/UserRestrictionsUtils;->dumpRestrictions(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 7426
    monitor-exit v3
    :try_end_132
    .catchall {:try_start_100 .. :try_end_132} :catchall_1b9

    .line 7428
    iget-object v0, v9, Lcom/android/server/pm/UserManagerService$UserData;->account:Ljava/lang/String;

    if-eqz v0, :cond_14f

    .line 7429
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "    Account name: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v9, Lcom/android/server/pm/UserManagerService$UserData;->account:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7430
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 7433
    :cond_14f
    iget-object v0, v9, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountName:Ljava/lang/String;

    if-eqz v0, :cond_195

    .line 7434
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "    Seed account name: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v9, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7435
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 7436
    iget-object v0, v9, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountType:Ljava/lang/String;

    if-eqz v0, :cond_189

    .line 7437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "         account type: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v9, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7438
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 7440
    :cond_189
    iget-object v0, v9, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountOptions:Landroid/os/PersistableBundle;

    if-eqz v0, :cond_195

    .line 7441
    const-string v0, "         account options exist"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7442
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 7446
    :cond_195
    iget-object v0, v9, Lcom/android/server/pm/UserManagerService$UserData;->userProperties:Landroid/content/pm/UserProperties;

    if-eqz v0, :cond_1a0

    .line 7447
    iget-object v0, v9, Lcom/android/server/pm/UserManagerService$UserData;->userProperties:Landroid/content/pm/UserProperties;

    const-string v2, "    "

    invoke-virtual {v0, p1, v2}, Landroid/content/pm/UserProperties;->println(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 7450
    :cond_1a0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "    Ignore errors preparing storage: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7451
    invoke-virtual {p2}, Lcom/android/server/pm/UserManagerService$UserData;->getIgnorePrepareStorageErrors()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7450
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7452
    return-void

    .line 7426
    :catchall_1b9
    move-exception v0

    :try_start_1ba
    monitor-exit v3
    :try_end_1bb
    .catchall {:try_start_1ba .. :try_end_1bb} :catchall_1b9

    throw v0

    .line 7392
    .end local v12    # "state":I
    :catchall_1bc
    move-exception v0

    :try_start_1bd
    monitor-exit v2
    :try_end_1be
    .catchall {:try_start_1bd .. :try_end_1be} :catchall_1bc

    throw v0
.end method

.method private emulateSystemUserModeIfNeeded()V
    .registers 16

    .line 4219
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 4220
    return-void

    .line 4222
    :cond_7
    const-string/jumbo v0, "persist.debug.user_mode_emulation"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 4223
    return-void

    .line 4226
    :cond_15
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->isDefaultHeadlessSystemUserMode()Z

    move-result v0

    .line 4229
    .local v0, "newHeadlessSystemUserMode":Z
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v1

    .line 4230
    :try_start_1c
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_34

    .line 4231
    :try_start_1f
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    .line 4232
    .local v3, "systemUserData":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v3, :cond_3a

    .line 4233
    const-string v4, "UserManagerService"

    const-string v5, "emulateSystemUserModeIfNeeded(): no system user data"

    invoke-static {v4, v5}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 4234
    monitor-exit v2
    :try_end_32
    .catchall {:try_start_1f .. :try_end_32} :catchall_37

    :try_start_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_34

    return-void

    .line 4291
    .end local v3    # "systemUserData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_34
    move-exception v2

    goto/16 :goto_117

    .line 4290
    :catchall_37
    move-exception v3

    goto/16 :goto_115

    .line 4236
    .restart local v3    # "systemUserData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_3a
    :try_start_3a
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getMainUserIdUnchecked()I

    move-result v5

    .line 4237
    .local v5, "oldMainUserId":I
    iget-object v6, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v6, v6, Landroid/content/pm/UserInfo;->flags:I

    .line 4240
    .local v6, "oldSysFlags":I
    if-eqz v0, :cond_4b

    .line 4241
    const-string v7, "android.os.usertype.system.HEADLESS"

    .line 4242
    .local v7, "newUserType":Ljava/lang/String;
    and-int/lit16 v8, v6, -0x401

    and-int/lit16 v8, v8, -0x4001

    .local v8, "newSysFlags":I
    goto :goto_51

    .line 4244
    .end local v7    # "newUserType":Ljava/lang/String;
    .end local v8    # "newSysFlags":I
    :cond_4b
    const-string v7, "android.os.usertype.full.SYSTEM"

    .line 4245
    .restart local v7    # "newUserType":Ljava/lang/String;
    or-int/lit16 v8, v6, 0x400

    or-int/lit16 v8, v8, 0x4000

    .line 4248
    .restart local v8    # "newSysFlags":I
    :goto_51
    iget-object v9, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v9, v9, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v9, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_69

    .line 4249
    const-string v4, "UserManagerService"

    const-string v9, "emulateSystemUserModeIfNeeded(): system user type is already %s, returning"

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v4, v9, v10}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 4251
    monitor-exit v2
    :try_end_67
    .catchall {:try_start_3a .. :try_end_67} :catchall_37

    :try_start_67
    monitor-exit v1
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_34

    return-void

    .line 4253
    :cond_69
    :try_start_69
    const-string v9, "UserManagerService"

    const-string v10, "Persisting emulated system user data: type changed from %s to %s, flags changed from %s to %s"

    iget-object v11, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v11, v11, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    .line 4256
    invoke-static {v6}, Landroid/content/pm/UserInfo;->flagsToString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v8}, Landroid/content/pm/UserInfo;->flagsToString(I)Ljava/lang/String;

    move-result-object v13

    filled-new-array {v11, v7, v12, v13}, [Ljava/lang/Object;

    move-result-object v11

    .line 4253
    invoke-static {v9, v10, v11}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 4258
    iget-object v9, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iput-object v7, v9, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    .line 4259
    iget-object v9, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iput v8, v9, Landroid/content/pm/UserInfo;->flags:I

    .line 4260
    invoke-direct {p0, v3}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 4263
    invoke-direct {p0, v5}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v9

    .line 4264
    .local v9, "oldMain":Lcom/android/server/pm/UserManagerService$UserData;
    const/4 v10, 0x1

    if-eqz v0, :cond_d9

    .line 4265
    if-eqz v9, :cond_9d

    iget-object v11, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v11, v11, Landroid/content/pm/UserInfo;->flags:I

    and-int/lit16 v11, v11, 0x800

    if-nez v11, :cond_9d

    move v4, v10

    :cond_9d
    nop

    .line 4267
    .local v4, "mainIsAlreadyNonSystem":Z
    if-nez v4, :cond_d8

    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->isMainUserPermanentAdmin()Z

    move-result v11

    if-eqz v11, :cond_d8

    .line 4270
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getEarliestCreatedFullUser()Landroid/content/pm/UserInfo;

    move-result-object v11

    .line 4271
    .local v11, "newMainUser":Landroid/content/pm/UserInfo;
    if-eqz v11, :cond_d8

    .line 4272
    const-string v12, "UserManagerService"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Designating user "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v11, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " to be Main"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4273
    iget v12, v11, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit16 v12, v12, 0x4000

    iput v12, v11, Landroid/content/pm/UserInfo;->flags:I

    .line 4274
    iget v12, v11, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v12}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v12

    invoke-direct {p0, v12}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 4277
    .end local v4    # "mainIsAlreadyNonSystem":Z
    .end local v11    # "newMainUser":Landroid/content/pm/UserInfo;
    :cond_d8
    goto :goto_110

    .line 4282
    :cond_d9
    if-eqz v9, :cond_109

    iget-object v4, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v4, v4, Landroid/content/pm/UserInfo;->flags:I

    and-int/lit16 v4, v4, 0x800

    if-nez v4, :cond_109

    .line 4283
    const-string v4, "UserManagerService"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Transferring Main to user 0 from "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v12, v12, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v4, v11}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4284
    iget-object v4, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v11, v4, Landroid/content/pm/UserInfo;->flags:I

    and-int/lit16 v11, v11, -0x4001

    iput v11, v4, Landroid/content/pm/UserInfo;->flags:I

    .line 4285
    invoke-direct {p0, v9}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    goto :goto_110

    .line 4287
    :cond_109
    const-string v4, "UserManagerService"

    const-string v11, "Designated user 0 to be Main"

    invoke-static {v4, v11}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4290
    .end local v3    # "systemUserData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v5    # "oldMainUserId":I
    .end local v6    # "oldSysFlags":I
    .end local v7    # "newUserType":Ljava/lang/String;
    .end local v8    # "newSysFlags":I
    .end local v9    # "oldMain":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_110
    monitor-exit v2
    :try_end_111
    .catchall {:try_start_69 .. :try_end_111} :catchall_37

    .line 4291
    :try_start_111
    monitor-exit v1
    :try_end_112
    .catchall {:try_start_111 .. :try_end_112} :catchall_34

    .line 4294
    iput-boolean v10, p0, Lcom/android/server/pm/UserManagerService;->mUpdatingSystemUserMode:Z

    .line 4295
    return-void

    .line 4290
    :goto_115
    :try_start_115
    monitor-exit v2
    :try_end_116
    .catchall {:try_start_115 .. :try_end_116} :catchall_37

    .end local v0    # "newHeadlessSystemUserMode":Z
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    :try_start_116
    throw v3

    .line 4291
    .restart local v0    # "newHeadlessSystemUserMode":Z
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    :goto_117
    monitor-exit v1
    :try_end_118
    .catchall {:try_start_116 .. :try_end_118} :catchall_34

    throw v2
.end method

.method private enforceUserRestriction(Ljava/lang/String;ILjava/lang/String;)V
    .registers 7
    .param p1, "restriction"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/UserManager$CheckedUserOperationException;
        }
    .end annotation

    .line 8028
    invoke-virtual {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 8029
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_1f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_21

    :cond_1f
    const-string v1, ""

    :goto_21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is enabled."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8031
    .local v0, "errorMessage":Ljava/lang/String;
    const-string v1, "UserManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8032
    new-instance v1, Landroid/os/UserManager$CheckedUserOperationException;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Landroid/os/UserManager$CheckedUserOperationException;-><init>(Ljava/lang/String;I)V

    throw v1

    .line 8035
    .end local v0    # "errorMessage":Ljava/lang/String;
    :cond_3c
    return-void
.end method

.method private ensureCanModifyQuietMode(Ljava/lang/String;IIZZ)V
    .registers 10
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "callingUid"    # I
    .param p3, "targetUserId"    # I
    .param p4, "startIntent"    # Z
    .param p5, "dontAskCredential"    # Z

    .line 1888
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->verifyCallingPackage(Ljava/lang/String;I)V

    .line 1890
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasManageUsersPermission()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1891
    return-void

    .line 1893
    :cond_a
    if-nez p4, :cond_4b

    .line 1897
    if-nez p5, :cond_43

    .line 1901
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    invoke-direct {p0, v0, p3}, Lcom/android/server/pm/UserManagerService;->isSameProfileGroupNoChecks(II)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 1905
    const-string v0, "android.permission.MODIFY_QUIET_MODE"

    invoke-static {v0, p2}, Lcom/android/server/pm/UserManagerService;->hasPermissionGranted(Ljava/lang/String;I)Z

    move-result v0

    .line 1907
    .local v0, "hasModifyQuietModePermission":Z
    if-eqz v0, :cond_21

    .line 1908
    return-void

    .line 1911
    :cond_21
    const-class v1, Landroid/content/pm/ShortcutServiceInternal;

    .line 1912
    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ShortcutServiceInternal;

    .line 1913
    .local v1, "shortcutInternal":Landroid/content/pm/ShortcutServiceInternal;
    if-eqz v1, :cond_33

    .line 1914
    nop

    .line 1915
    invoke-virtual {v1, p1, p2}, Landroid/content/pm/ShortcutServiceInternal;->isForegroundDefaultLauncher(Ljava/lang/String;I)Z

    move-result v2

    .line 1916
    .local v2, "isForegroundLauncher":Z
    if-eqz v2, :cond_33

    .line 1917
    return-void

    .line 1920
    .end local v2    # "isForegroundLauncher":Z
    :cond_33
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "Can\'t modify quiet mode, caller is neither foreground default launcher nor has MANAGE_USERS/MODIFY_QUIET_MODE permission"

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1902
    .end local v0    # "hasModifyQuietModePermission":Z
    .end local v1    # "shortcutInternal":Landroid/content/pm/ShortcutServiceInternal;
    :cond_3b
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "MANAGE_USERS permission is required to modify quiet mode for a different profile group."

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1898
    :cond_43
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "MANAGE_USERS permission is required to disable quiet mode without credentials."

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1894
    :cond_4b
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "MANAGE_USERS permission is required to start intent after disabling quiet mode."

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private fallbackToSingleUserLP()V
    .registers 12
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .line 4764
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->isDefaultHeadlessSystemUserMode()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 4765
    const-string v0, "android.os.usertype.system.HEADLESS"

    goto :goto_b

    .line 4766
    :cond_9
    const-string v0, "android.os.usertype.full.SYSTEM"

    :goto_b
    nop

    .line 4767
    .local v0, "systemUserType":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserTypeDetails;

    invoke-virtual {v1}, Lcom/android/server/pm/UserTypeDetails;->getDefaultUserInfoFlags()I

    move-result v1

    or-int/lit8 v7, v1, 0x10

    .line 4769
    .local v7, "flags":I
    new-instance v8, Landroid/content/pm/UserInfo;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v2, 0x0

    move-object v1, v8

    move v5, v7

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Landroid/content/pm/UserInfo;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 4771
    .local v1, "system":Landroid/content/pm/UserInfo;
    invoke-virtual {p0, v1}, Lcom/android/server/pm/UserManagerService;->putUserInfo(Landroid/content/pm/UserInfo;)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v2

    .line 4772
    .local v2, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    new-instance v3, Landroid/content/pm/UserProperties;

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    iget-object v5, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v5, v5, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    .line 4773
    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserTypeDetails;

    invoke-virtual {v4}, Lcom/android/server/pm/UserTypeDetails;->getDefaultUserPropertiesReference()Landroid/content/pm/UserProperties;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/pm/UserProperties;-><init>(Landroid/content/pm/UserProperties;)V

    iput-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->userProperties:Landroid/content/pm/UserProperties;

    .line 4774
    const/16 v3, 0xa

    iput v3, p0, Lcom/android/server/pm/UserManagerService;->mNextSerialNumber:I

    .line 4775
    const/16 v3, 0xb

    iput v3, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    .line 4776
    invoke-static {}, Lcom/android/server/pm/UserTypeFactory;->getUserTypeVersion()I

    move-result v3

    iput v3, p0, Lcom/android/server/pm/UserManagerService;->mUserTypeVersion:I

    .line 4778
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 4780
    .local v3, "restrictions":Landroid/os/Bundle;
    const/4 v4, 0x0

    :try_start_54
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x107003d

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    .line 4782
    .local v5, "defaultFirstUserRestrictions":[Ljava/lang/String;
    array-length v6, v5

    move v8, v4

    :goto_63
    if-ge v8, v6, :cond_77

    aget-object v9, v5, v8

    .line 4783
    .local v9, "userRestriction":Ljava/lang/String;
    invoke-static {v9}, Lcom/android/server/pm/UserRestrictionsUtils;->isValidRestriction(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_74

    .line 4784
    const/4 v10, 0x1

    invoke-virtual {v3, v9, v10}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    :try_end_71
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_54 .. :try_end_71} :catch_72

    goto :goto_74

    .line 4787
    .end local v5    # "defaultFirstUserRestrictions":[Ljava/lang/String;
    .end local v9    # "userRestriction":Ljava/lang/String;
    :catch_72
    move-exception v5

    goto :goto_79

    .line 4782
    .restart local v5    # "defaultFirstUserRestrictions":[Ljava/lang/String;
    :cond_74
    :goto_74
    add-int/lit8 v8, v8, 0x1

    goto :goto_63

    :cond_77
    nop

    .line 4789
    .end local v5    # "defaultFirstUserRestrictions":[Ljava/lang/String;
    goto :goto_81

    .line 4787
    :goto_79
    nop

    .line 4788
    .local v5, "e":Landroid/content/res/Resources$NotFoundException;
    const-string v6, "UserManagerService"

    const-string v8, "Couldn\'t find resource: config_defaultFirstUserRestrictions"

    invoke-static {v6, v8, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4791
    .end local v5    # "e":Landroid/content/res/Resources$NotFoundException;
    :goto_81
    invoke-virtual {v3}, Landroid/os/Bundle;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_94

    .line 4792
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v5

    .line 4793
    :try_start_8a
    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v6, v4, v3}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z

    .line 4795
    monitor-exit v5

    goto :goto_94

    :catchall_91
    move-exception v4

    monitor-exit v5
    :try_end_93
    .catchall {:try_start_8a .. :try_end_93} :catchall_91

    throw v4

    .line 4798
    :cond_94
    :goto_94
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->initDefaultGuestRestrictions()V

    .line 4800
    invoke-direct {p0, v2}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 4801
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->writeUserListLP()V

    .line 4802
    return-void
.end method

.method private finishRemoveUser(I)V
    .registers 15
    .param p1, "userId"    # I

    .line 6402
    const-string v0, "UserManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "finishRemoveUser "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6405
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6406
    :try_start_19
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 6407
    .local v1, "user":Landroid/content/pm/UserInfo;
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_a9

    .line 6408
    if-eqz v1, :cond_49

    iget-boolean v0, v1, Landroid/content/pm/UserInfo;->preCreated:Z

    if-eqz v0, :cond_49

    .line 6409
    const-string v0, "UserManagerService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Removing a pre-created user with user id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6411
    const-class v0, Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/ActivityTaskManagerInternal;->onUserStopped(I)V

    .line 6412
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->removeUserState(I)V

    .line 6413
    return-void

    .line 6416
    :cond_49
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUserLifecycleListeners:Ljava/util/ArrayList;

    monitor-enter v2

    .line 6417
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_4d
    :try_start_4d
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUserLifecycleListeners:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_65

    .line 6418
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUserLifecycleListeners:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerInternal$UserLifecycleListener;

    invoke-interface {v3, v1}, Lcom/android/server/pm/UserManagerInternal$UserLifecycleListener;->onUserRemoved(Landroid/content/pm/UserInfo;)V

    .line 6417
    add-int/lit8 v0, v0, 0x1

    goto :goto_4d

    .line 6420
    .end local v0    # "i":I
    :catchall_63
    move-exception v0

    goto :goto_a7

    .line 6417
    .restart local v0    # "i":I
    :cond_65
    nop

    .line 6420
    .end local v0    # "i":I
    monitor-exit v2
    :try_end_67
    .catchall {:try_start_4d .. :try_end_67} :catchall_63

    .line 6424
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 6426
    .local v2, "ident":J
    :try_start_6b
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.intent.action.USER_REMOVED"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6427
    .local v0, "removedIntent":Landroid/content/Intent;
    const/high16 v4, 0x1000000

    invoke-virtual {v0, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6428
    const-string v4, "android.intent.extra.user_handle"

    invoke-virtual {v0, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 6431
    const-string v4, "android.intent.extra.USER"

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 6432
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getActivityManagerInternal()Landroid/app/ActivityManagerInternal;

    move-result-object v5

    new-instance v7, Lcom/android/server/pm/UserManagerService$7;

    invoke-direct {v7, p0, p1}, Lcom/android/server/pm/UserManagerService$7;-><init>(Lcom/android/server/pm/UserManagerService;I)V

    const-string v4, "android.permission.MANAGE_USERS"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, -0x1

    const/4 v10, 0x0

    move-object v6, v0

    invoke-virtual/range {v5 .. v12}, Landroid/app/ActivityManagerInternal;->broadcastIntentWithCallback(Landroid/content/Intent;Landroid/content/IIntentReceiver;[Ljava/lang/String;I[ILjava/util/function/BiFunction;Landroid/os/Bundle;)I
    :try_end_9c
    .catchall {:try_start_6b .. :try_end_9c} :catchall_a2

    .line 6453
    nop

    .end local v0    # "removedIntent":Landroid/content/Intent;
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6454
    nop

    .line 6455
    return-void

    .line 6453
    :catchall_a2
    move-exception v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6454
    throw v0

    .line 6420
    .end local v2    # "ident":J
    :goto_a7
    :try_start_a7
    monitor-exit v2
    :try_end_a8
    .catchall {:try_start_a7 .. :try_end_a8} :catchall_63

    throw v0

    .line 6407
    .end local v1    # "user":Landroid/content/pm/UserInfo;
    :catchall_a9
    move-exception v1

    :try_start_aa
    monitor-exit v0
    :try_end_ab
    .catchall {:try_start_aa .. :try_end_ab} :catchall_a9

    throw v1
.end method

.method private getActivityManagerInternal()Landroid/app/ActivityManagerInternal;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 8180
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mAmInternal:Landroid/app/ActivityManagerInternal;

    if-nez v0, :cond_e

    .line 8181
    const-class v0, Landroid/app/ActivityManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManagerInternal;

    iput-object v0, p0, Lcom/android/server/pm/UserManagerService;->mAmInternal:Landroid/app/ActivityManagerInternal;

    .line 8183
    :cond_e
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mAmInternal:Landroid/app/ActivityManagerInternal;

    return-object v0
.end method

.method private getAliveUsersExcludingGuestsCountLU()I
    .registers 7
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .line 3899
    const/4 v0, 0x0

    .line 3900
    .local v0, "aliveUserCount":I
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 3902
    .local v1, "totalUserCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_8
    if-ge v2, v1, :cond_33

    .line 3903
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v3, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 3905
    .local v3, "user":Landroid/content/pm/UserInfo;
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget v5, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v4, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    if-nez v4, :cond_30

    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isGuest()Z

    move-result v4

    if-nez v4, :cond_30

    iget-boolean v4, v3, Landroid/content/pm/UserInfo;->preCreated:Z

    if-nez v4, :cond_30

    .line 3906
    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result v4

    if-nez v4, :cond_30

    .line 3908
    add-int/lit8 v0, v0, 0x1

    .line 3902
    .end local v3    # "user":Landroid/content/pm/UserInfo;
    :cond_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_33
    nop

    .line 3911
    .end local v2    # "i":I
    return v0
.end method

.method private getAvailabilityIntentAction(ZZ)Ljava/lang/String;
    .registers 4
    .param p1, "enableQuietMode"    # Z
    .param p2, "useManagedActions"    # Z

    .line 1720
    if-eqz p2, :cond_a

    .line 1721
    if-eqz p1, :cond_7

    .line 1722
    const-string v0, "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

    goto :goto_11

    .line 1723
    :cond_7
    const-string v0, "android.intent.action.MANAGED_PROFILE_AVAILABLE"

    goto :goto_11

    .line 1724
    :cond_a
    if-eqz p1, :cond_f

    .line 1725
    const-string v0, "android.intent.action.PROFILE_UNAVAILABLE"

    goto :goto_11

    .line 1726
    :cond_f
    const-string v0, "android.intent.action.PROFILE_AVAILABLE"

    .line 1720
    :goto_11
    return-object v0
.end method

.method private getBootUserUnchecked()I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/UserManager$CheckedUserOperationException;
        }
    .end annotation

    .line 1325
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1326
    :try_start_3
    iget v1, p0, Lcom/android/server/pm/UserManagerService;->mBootUser:I

    const/16 v2, -0x2710

    if-eq v1, v2, :cond_45

    .line 1327
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    iget v3, p0, Lcom/android/server/pm/UserManagerService;->mBootUser:I

    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserManagerService$UserData;

    .line 1328
    .local v1, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v1, :cond_34

    iget-object v3, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->supportsSwitchToByUser()Z

    move-result v3

    if-eqz v3, :cond_34

    .line 1329
    const-string v2, "UserManagerService"

    const-string v3, "Using provided boot user: %d"

    iget v4, p0, Lcom/android/server/pm/UserManagerService;->mBootUser:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1330
    iget v2, p0, Lcom/android/server/pm/UserManagerService;->mBootUser:I

    monitor-exit v0

    return v2

    .line 1336
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_32
    move-exception v1

    goto :goto_a8

    .line 1332
    .restart local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_34
    const-string v3, "UserManagerService"

    const-string v4, "Provided boot user cannot be switched to: %d"

    iget v5, p0, Lcom/android/server/pm/UserManagerService;->mBootUser:I

    .line 1333
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 1332
    invoke-static {v3, v4, v5}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1336
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_3 .. :try_end_46} :catchall_32

    .line 1338
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->isHeadlessSystemUserMode()Z

    move-result v0

    if-eqz v0, :cond_a6

    .line 1340
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getPreviousFullUserToEnterForeground()I

    move-result v0

    .line 1341
    .local v0, "previousUser":I
    if-eq v0, v2, :cond_62

    .line 1342
    const-string v1, "UserManagerService"

    const-string v2, "Boot user is previous user %d"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1343
    return v0

    .line 1346
    :cond_62
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1347
    :try_start_65
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 1348
    .local v2, "userSize":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_6c
    if-ge v3, v2, :cond_99

    .line 1349
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    .line 1350
    .local v4, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v5, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v5}, Landroid/content/pm/UserInfo;->supportsSwitchToByUser()Z

    move-result v5

    if-eqz v5, :cond_95

    .line 1351
    iget-object v5, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v5, v5, Landroid/content/pm/UserInfo;->id:I

    .line 1352
    .local v5, "firstSwitchable":I
    const-string v6, "UserManagerService"

    const-string v7, "Boot user is first switchable user %d"

    .line 1353
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    .line 1352
    invoke-static {v6, v7, v8}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1354
    monitor-exit v1

    return v5

    .line 1357
    .end local v2    # "userSize":I
    .end local v3    # "i":I
    .end local v4    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v5    # "firstSwitchable":I
    :catchall_93
    move-exception v2

    goto :goto_a4

    .line 1350
    .restart local v2    # "userSize":I
    .restart local v3    # "i":I
    .restart local v4    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_95
    nop

    .line 1348
    .end local v4    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    add-int/lit8 v3, v3, 0x1

    goto :goto_6c

    :cond_99
    nop

    .line 1357
    .end local v2    # "userSize":I
    .end local v3    # "i":I
    monitor-exit v1
    :try_end_9b
    .catchall {:try_start_65 .. :try_end_9b} :catchall_93

    .line 1359
    new-instance v1, Landroid/os/UserManager$CheckedUserOperationException;

    const-string v2, "No switchable users found"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/os/UserManager$CheckedUserOperationException;-><init>(Ljava/lang/String;I)V

    throw v1

    .line 1357
    :goto_a4
    :try_start_a4
    monitor-exit v1
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_93

    throw v2

    .line 1363
    .end local v0    # "previousUser":I
    :cond_a6
    const/4 v0, 0x0

    return v0

    .line 1336
    :goto_a8
    :try_start_a8
    monitor-exit v0
    :try_end_a9
    .catchall {:try_start_a8 .. :try_end_a9} :catchall_32

    throw v1
.end method

.method private getCommunalProfileIdUnchecked()I
    .registers 7

    .line 1399
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1400
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 1401
    .local v1, "userSize":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v1, :cond_2f

    .line 1402
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v3, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 1403
    .local v3, "user":Landroid/content/pm/UserInfo;
    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isCommunalProfile()Z

    move-result v4

    if-eqz v4, :cond_2c

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget v5, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v4, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    if-nez v4, :cond_2c

    .line 1404
    iget v4, v3, Landroid/content/pm/UserInfo;->id:I

    monitor-exit v0

    return v4

    .line 1407
    .end local v1    # "userSize":I
    .end local v2    # "i":I
    .end local v3    # "user":Landroid/content/pm/UserInfo;
    :catchall_2a
    move-exception v1

    goto :goto_34

    .line 1401
    .restart local v1    # "userSize":I
    .restart local v2    # "i":I
    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_2f
    nop

    .line 1407
    .end local v1    # "userSize":I
    .end local v2    # "i":I
    monitor-exit v0

    .line 1408
    const/16 v0, -0x2710

    return v0

    .line 1407
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_2a

    throw v1
.end method

.method private getCreationTime()J
    .registers 5

    .line 5903
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 5904
    .local v0, "now":J
    const-wide v2, 0xdc46c32800L

    cmp-long v2, v0, v2

    if-lez v2, :cond_f

    move-wide v2, v0

    goto :goto_11

    :cond_f
    const-wide/16 v2, 0x0

    :goto_11
    return-wide v2
.end method

.method private getCrossProfileIntentFilterAccessControl(I)I
    .registers 4
    .param p1, "userId"    # I

    .line 2990
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserPropertiesInternal(I)Landroid/content/pm/UserProperties;

    move-result-object v0

    .line 2991
    .local v0, "userProperties":Landroid/content/pm/UserProperties;
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/content/pm/UserProperties;->getCrossProfileIntentFilterAccessControl()I

    move-result v1

    goto :goto_c

    .line 2992
    :cond_b
    const/4 v1, 0x0

    .line 2991
    :goto_c
    return v1
.end method

.method private getDevicePolicyManagerInternal()Landroid/app/admin/DevicePolicyManagerInternal;
    .registers 2

    .line 8171
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyManagerInternal:Landroid/app/admin/DevicePolicyManagerInternal;

    if-nez v0, :cond_e

    .line 8172
    const-class v0, Landroid/app/admin/DevicePolicyManagerInternal;

    .line 8173
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManagerInternal;

    iput-object v0, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyManagerInternal:Landroid/app/admin/DevicePolicyManagerInternal;

    .line 8175
    :cond_e
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyManagerInternal:Landroid/app/admin/DevicePolicyManagerInternal;

    return-object v0
.end method

.method private getEarliestCreatedFullUser()Landroid/content/pm/UserInfo;
    .registers 11
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 4747
    const/4 v0, 0x1

    invoke-direct {p0, v0, v0, v0}, Lcom/android/server/pm/UserManagerService;->getUsersInternal(ZZZ)Ljava/util/List;

    move-result-object v0

    .line 4748
    .local v0, "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    const/4 v1, 0x0

    .line 4749
    .local v1, "earliestUser":Landroid/content/pm/UserInfo;
    const-wide v2, 0x7fffffffffffffffL

    .line 4750
    .local v2, "earliestCreationTime":J
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_38

    .line 4751
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/UserInfo;

    .line 4752
    .local v5, "info":Landroid/content/pm/UserInfo;
    invoke-virtual {v5}, Landroid/content/pm/UserInfo;->isFull()Z

    move-result v6

    if-eqz v6, :cond_35

    invoke-virtual {v5}, Landroid/content/pm/UserInfo;->isAdmin()Z

    move-result v6

    if-eqz v6, :cond_35

    iget-wide v6, v5, Landroid/content/pm/UserInfo;->creationTime:J

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-ltz v6, :cond_35

    iget-wide v6, v5, Landroid/content/pm/UserInfo;->creationTime:J

    cmp-long v6, v6, v2

    if-gez v6, :cond_35

    .line 4754
    iget-wide v2, v5, Landroid/content/pm/UserInfo;->creationTime:J

    .line 4755
    move-object v1, v5

    .line 4750
    .end local v5    # "info":Landroid/content/pm/UserInfo;
    :cond_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_38
    nop

    .line 4758
    .end local v4    # "i":I
    return-object v1
.end method

.method private getEffectiveUserRestrictions(I)Landroid/os/Bundle;
    .registers 5
    .param p1, "userId"    # I

    .line 3367
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3368
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v1

    .line 3369
    .local v1, "restrictions":Landroid/os/Bundle;
    if-nez v1, :cond_18

    .line 3370
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->computeEffectiveUserRestrictionsLR(I)Landroid/os/Bundle;

    move-result-object v2

    move-object v1, v2

    .line 3371
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v2, p1, v1}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z

    goto :goto_18

    .line 3374
    .end local v1    # "restrictions":Landroid/os/Bundle;
    :catchall_16
    move-exception v1

    goto :goto_1a

    .line 3373
    .restart local v1    # "restrictions":Landroid/os/Bundle;
    :cond_18
    :goto_18
    monitor-exit v0

    return-object v1

    .line 3374
    .end local v1    # "restrictions":Landroid/os/Bundle;
    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_16

    throw v1
.end method

.method private getGuestName()Ljava/lang/String;
    .registers 3

    .line 4809
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const v1, 0x104046e

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance()Lcom/android/server/pm/UserManagerService;
    .registers 2

    .line 946
    const-class v0, Lcom/android/server/pm/UserManagerService;

    monitor-enter v0

    .line 947
    :try_start_3
    sget-object v1, Lcom/android/server/pm/UserManagerService;->sInstance:Lcom/android/server/pm/UserManagerService;

    monitor-exit v0

    return-object v1

    .line 948
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private getMainUserIdUnchecked()I
    .registers 7

    .line 1279
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1280
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 1281
    .local v1, "userSize":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v1, :cond_2f

    .line 1282
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v3, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 1283
    .local v3, "user":Landroid/content/pm/UserInfo;
    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isMain()Z

    move-result v4

    if-eqz v4, :cond_2c

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget v5, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v4, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    if-nez v4, :cond_2c

    .line 1284
    iget v4, v3, Landroid/content/pm/UserInfo;->id:I

    monitor-exit v0

    return v4

    .line 1287
    .end local v1    # "userSize":I
    .end local v2    # "i":I
    .end local v3    # "user":Landroid/content/pm/UserInfo;
    :catchall_2a
    move-exception v1

    goto :goto_34

    .line 1281
    .restart local v1    # "userSize":I
    .restart local v2    # "i":I
    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_2f
    nop

    .line 1287
    .end local v1    # "userSize":I
    .end local v2    # "i":I
    monitor-exit v0

    .line 1288
    const/16 v0, -0x2710

    return v0

    .line 1287
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_2a

    throw v1
.end method

.method private static getMaxUsersOfTypePerParent(Lcom/android/server/pm/UserTypeDetails;)I
    .registers 3
    .param p0, "userTypeDetails"    # Lcom/android/server/pm/UserTypeDetails;

    .line 8091
    invoke-virtual {p0}, Lcom/android/server/pm/UserTypeDetails;->getMaxAllowedPerParent()I

    move-result v0

    .line 8092
    .local v0, "defaultMax":I
    sget-boolean v1, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-nez v1, :cond_9

    .line 8093
    return v0

    .line 8095
    :cond_9
    invoke-virtual {p0}, Lcom/android/server/pm/UserTypeDetails;->isManagedProfile()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 8096
    const-string/jumbo v1, "persist.sys.max_profiles"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    return v1

    .line 8099
    :cond_17
    return v0
.end method

.method private getNumberOfUsersOfType(Ljava/lang/String;)I
    .registers 9
    .param p1, "userType"    # Ljava/lang/String;

    .line 3755
    const/4 v0, 0x0

    .line 3756
    .local v0, "count":I
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3757
    :try_start_4
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 3758
    .local v2, "size":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_b
    if-ge v3, v2, :cond_39

    .line 3759
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v4, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 3760
    .local v4, "user":Landroid/content/pm/UserInfo;
    iget-object v5, v4, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_36

    iget-boolean v5, v4, Landroid/content/pm/UserInfo;->guestToRemove:Z

    if-nez v5, :cond_36

    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget v6, v4, Landroid/content/pm/UserInfo;->id:I

    .line 3762
    invoke-virtual {v5, v6}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v5

    if-nez v5, :cond_36

    iget-boolean v5, v4, Landroid/content/pm/UserInfo;->preCreated:Z

    if-nez v5, :cond_36

    .line 3764
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 3767
    .end local v2    # "size":I
    .end local v3    # "i":I
    .end local v4    # "user":Landroid/content/pm/UserInfo;
    :catchall_34
    move-exception v2

    goto :goto_3c

    .line 3758
    .restart local v2    # "size":I
    .restart local v3    # "i":I
    :cond_36
    :goto_36
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_39
    nop

    .line 3767
    .end local v2    # "size":I
    .end local v3    # "i":I
    monitor-exit v1

    .line 3768
    return v0

    .line 3767
    :goto_3c
    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_4 .. :try_end_3d} :catchall_34

    throw v2
.end method

.method private getOwnerName()Ljava/lang/String;
    .registers 2

    .line 4805
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mOwnerName:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;
    .registers 2

    .line 8163
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPmInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v0, :cond_e

    .line 8164
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    iput-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPmInternal:Landroid/content/pm/PackageManagerInternal;

    .line 8166
    :cond_e
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPmInternal:Landroid/content/pm/PackageManagerInternal;

    return-object v0
.end method

.method private getPreCreatedUserLU(Ljava/lang/String;)Lcom/android/server/pm/UserManagerService$UserData;
    .registers 7
    .param p1, "userType"    # Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .line 5951
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 5952
    .local v0, "userSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_58

    .line 5953
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/UserManagerService$UserData;

    .line 5955
    .local v2, "user":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-boolean v3, v3, Landroid/content/pm/UserInfo;->preCreated:Z

    if-eqz v3, :cond_55

    iget-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-boolean v3, v3, Landroid/content/pm/UserInfo;->partial:Z

    if-nez v3, :cond_55

    iget-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v3, v3, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_55

    .line 5956
    iget-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isInitialized()Z

    move-result v3

    if-nez v3, :cond_54

    .line 5957
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "found pre-created user of type "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", but it\'s not initialized yet: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 5958
    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->toFullString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5957
    const-string v4, "UserManagerService"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5959
    goto :goto_55

    .line 5961
    :cond_54
    return-object v2

    .line 5952
    .end local v2    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_55
    :goto_55
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_58
    nop

    .line 5964
    .end local v1    # "i":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private getPrivateProfileUserId()I
    .registers 8

    .line 1292
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1293
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_22

    aget v4, v1, v3

    .line 1294
    .local v4, "userId":I
    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v5

    .line 1295
    .local v5, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v5, :cond_1f

    invoke-virtual {v5}, Landroid/content/pm/UserInfo;->isPrivateProfile()Z

    move-result v6

    if-eqz v6, :cond_1f

    .line 1296
    iget v1, v5, Landroid/content/pm/UserInfo;->id:I

    monitor-exit v0

    return v1

    .line 1299
    .end local v4    # "userId":I
    .end local v5    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_1d
    move-exception v1

    goto :goto_26

    .line 1293
    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 1299
    :cond_22
    monitor-exit v0

    .line 1300
    const/16 v0, -0x2710

    return v0

    .line 1299
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_1d

    throw v1
.end method

.method private getProfileIdsLU(ILjava/lang/String;ZZ)Landroid/util/IntArray;
    .registers 11
    .param p1, "userId"    # I
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "enabledOnly"    # Z
    .param p4, "excludeHidden"    # Z

    .line 1537
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/UserManagerService;->getProfileIdsLU(ILjava/lang/String;ZZI)Landroid/util/IntArray;

    move-result-object v0

    return-object v0
.end method

.method private getProfileIdsLU(ILjava/lang/String;ZZI)Landroid/util/IntArray;
    .registers 13
    .param p1, "userId"    # I
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "enabledOnly"    # Z
    .param p4, "excludeHidden"    # Z
    .param p5, "vaultFilePickerAction"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .line 1550
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 1551
    .local v0, "user":Landroid/content/pm/UserInfo;
    new-instance v1, Landroid/util/IntArray;

    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/util/IntArray;-><init>(I)V

    .line 1552
    .local v1, "result":Landroid/util/IntArray;
    if-nez v0, :cond_12

    .line 1554
    return-object v1

    .line 1556
    :cond_12
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 1557
    .local v2, "userSize":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_19
    if-ge v3, v2, :cond_7c

    .line 1558
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v4, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 1559
    .local v4, "profile":Landroid/content/pm/UserInfo;
    invoke-static {v0, v4}, Lcom/android/server/pm/UserManagerService;->isProfileOf(Landroid/content/pm/UserInfo;Landroid/content/pm/UserInfo;)Z

    move-result v5

    if-nez v5, :cond_2c

    .line 1560
    goto :goto_79

    .line 1562
    :cond_2c
    if-eqz p3, :cond_35

    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isEnabled()Z

    move-result v5

    if-nez v5, :cond_35

    .line 1563
    goto :goto_79

    .line 1565
    :cond_35
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget v6, v4, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v5, v6}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v5

    if-eqz v5, :cond_40

    .line 1566
    goto :goto_79

    .line 1568
    :cond_40
    iget-boolean v5, v4, Landroid/content/pm/UserInfo;->partial:Z

    if-eqz v5, :cond_45

    .line 1569
    goto :goto_79

    .line 1571
    :cond_45
    if-eqz p2, :cond_50

    iget-object v5, v4, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_50

    .line 1572
    goto :goto_79

    .line 1574
    :cond_50
    if-eqz p4, :cond_5b

    iget v5, v4, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v5}, Lcom/android/server/pm/UserManagerService;->isProfileHidden(I)Z

    move-result v5

    if-eqz v5, :cond_5b

    .line 1575
    goto :goto_79

    .line 1577
    :cond_5b
    const/4 v5, 0x1

    if-ne p5, v5, :cond_65

    .line 1578
    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result v5

    if-eqz v5, :cond_65

    .line 1579
    goto :goto_79

    .line 1581
    :cond_65
    const/4 v5, 0x2

    if-ne p5, v5, :cond_74

    .line 1582
    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result v5

    if-eqz v5, :cond_79

    .line 1583
    iget v5, v4, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v1, v5}, Landroid/util/IntArray;->add(I)V

    .line 1584
    goto :goto_7c

    .line 1589
    :cond_74
    iget v5, v4, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v1, v5}, Landroid/util/IntArray;->add(I)V

    .line 1557
    .end local v4    # "profile":Landroid/content/pm/UserInfo;
    :cond_79
    :goto_79
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .line 1591
    .end local v3    # "i":I
    :cond_7c
    :goto_7c
    return-object v1
.end method

.method private getProfileParentIdUnchecked(I)I
    .registers 5
    .param p1, "userId"    # I

    .line 1689
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1690
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getProfileParentLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 1691
    .local v1, "profileParent":Landroid/content/pm/UserInfo;
    if-nez v1, :cond_d

    .line 1692
    monitor-exit v0

    return p1

    .line 1695
    .end local v1    # "profileParent":Landroid/content/pm/UserInfo;
    :catchall_b
    move-exception v1

    goto :goto_11

    .line 1694
    .restart local v1    # "profileParent":Landroid/content/pm/UserInfo;
    :cond_d
    iget v2, v1, Landroid/content/pm/UserInfo;->id:I

    monitor-exit v0

    return v2

    .line 1695
    .end local v1    # "profileParent":Landroid/content/pm/UserInfo;
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_b

    throw v1
.end method

.method private getProfileParentLU(I)Landroid/content/pm/UserInfo;
    .registers 6
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .line 1701
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 1702
    .local v0, "profile":Landroid/content/pm/UserInfo;
    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 1703
    return-object v1

    .line 1705
    :cond_8
    iget v2, v0, Landroid/content/pm/UserInfo;->profileGroupId:I

    .line 1706
    .local v2, "parentUserId":I
    if-eq v2, p1, :cond_10

    const/16 v3, -0x2710

    if-ne v2, v3, :cond_11

    :cond_10
    goto :goto_16

    .line 1709
    :cond_11
    invoke-direct {p0, v2}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    return-object v1

    .line 1707
    :goto_16
    return-object v1
.end method

.method private getProfilesLU(ILjava/lang/String;ZZI)Ljava/util/List;
    .registers 12
    .param p1, "userId"    # I
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "enabledOnly"    # Z
    .param p4, "fullInfo"    # Z
    .param p5, "vaultFilePickerAction"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "ZZI)",
            "Ljava/util/List<",
            "Landroid/content/pm/UserInfo;",
            ">;"
        }
    .end annotation

    .line 1501
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/pm/UserManagerService;->getProfileIdsLU(ILjava/lang/String;ZZ)Landroid/util/IntArray;

    move-result-object v0

    .line 1503
    .local v0, "profileIds":Landroid/util/IntArray;
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1504
    .local v1, "users":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_f
    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_54

    .line 1505
    invoke-virtual {v0, v2}, Landroid/util/IntArray;->get(I)I

    move-result v3

    .line 1506
    .local v3, "profileId":I
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v4, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 1508
    .local v4, "userInfo":Landroid/content/pm/UserInfo;
    if-nez p4, :cond_31

    .line 1509
    new-instance v5, Landroid/content/pm/UserInfo;

    invoke-direct {v5, v4}, Landroid/content/pm/UserInfo;-><init>(Landroid/content/pm/UserInfo;)V

    move-object v4, v5

    .line 1510
    const/4 v5, 0x0

    iput-object v5, v4, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    .line 1511
    iput-object v5, v4, Landroid/content/pm/UserInfo;->iconPath:Ljava/lang/String;

    goto :goto_35

    .line 1513
    :cond_31
    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->userWithName(Landroid/content/pm/UserInfo;)Landroid/content/pm/UserInfo;

    move-result-object v4

    .line 1515
    :goto_35
    if-eqz v4, :cond_4e

    .line 1516
    const/4 v5, 0x1

    if-ne p5, v5, :cond_41

    .line 1517
    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result v5

    if-eqz v5, :cond_41

    .line 1518
    goto :goto_51

    .line 1520
    :cond_41
    const/4 v5, 0x2

    if-ne p5, v5, :cond_4e

    .line 1521
    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result v5

    if-eqz v5, :cond_51

    .line 1522
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1523
    goto :goto_54

    .line 1529
    :cond_4e
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1504
    .end local v3    # "profileId":I
    .end local v4    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_51
    :goto_51
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 1531
    .end local v2    # "i":I
    :cond_54
    :goto_54
    return-object v1
.end method

.method private static getRedacted(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "string"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 7055
    if-nez p0, :cond_4

    const/4 v0, 0x0

    goto :goto_19

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_chars"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_19
    return-object v0
.end method

.method private getRemainingCreatableProfileCount(Ljava/lang/String;IZ)I
    .registers 16
    .param p1, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "allowedToRemoveOne"    # Z

    .line 3837
    const-string v0, "get the remaining number of profiles that can be added to the given user."

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 3839
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 3840
    .local v0, "type":Lcom/android/server/pm/UserTypeDetails;
    const/4 v1, 0x0

    if-eqz v0, :cond_16

    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->isUserTypeEnabled(Lcom/android/server/pm/UserTypeDetails;)Z

    move-result v2

    if-nez v2, :cond_18

    :cond_16
    goto/16 :goto_9a

    .line 3844
    :cond_18
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->isManagedProfile()Z

    move-result v2

    .line 3845
    .local v2, "isManagedProfile":Z
    if-eqz v2, :cond_2d

    .line 3846
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const-string v4, "android.software.managed_users"

    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2d

    .line 3848
    return v1

    .line 3851
    :cond_2d
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v3

    .line 3853
    :try_start_30
    invoke-direct {p0, p2}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v4

    .line 3854
    .local v4, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v4, :cond_3c

    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->canHaveProfile()Z

    move-result v5

    if-nez v5, :cond_3d

    :cond_3c
    goto :goto_96

    .line 3858
    :cond_3d
    invoke-virtual {p0, p2, p1, v1, v1}, Lcom/android/server/pm/UserManagerService;->getProfileIds(ILjava/lang/String;ZZ)[I

    move-result-object v5

    array-length v5, v5

    .line 3860
    .local v5, "userTypeCount":I
    const/4 v6, 0x1

    if-lez v5, :cond_49

    if-eqz p3, :cond_49

    move v7, v6

    goto :goto_4a

    :cond_49
    move v7, v1

    .line 3861
    .local v7, "profilesRemovedCount":I
    :goto_4a
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getAliveUsersExcludingGuestsCountLU()I

    move-result v8

    sub-int/2addr v8, v7

    .line 3865
    .local v8, "usersCountAfterRemoving":I
    invoke-static {}, Landroid/os/UserManager;->getMaxSupportedUsers()I

    move-result v9

    sub-int/2addr v9, v8

    .line 3868
    .local v9, "result":I
    if-gtz v9, :cond_5b

    if-eqz v2, :cond_5b

    if-ne v8, v6, :cond_5b

    .line 3869
    const/4 v9, 0x1

    .line 3873
    :cond_5b
    if-gtz v9, :cond_67

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->isVaultProfile()Z

    move-result v6

    if-eqz v6, :cond_67

    .line 3874
    const/4 v9, 0x1

    goto :goto_67

    .line 3894
    .end local v4    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v5    # "userTypeCount":I
    .end local v7    # "profilesRemovedCount":I
    .end local v8    # "usersCountAfterRemoving":I
    .end local v9    # "result":I
    :catchall_65
    move-exception v1

    goto :goto_98

    .line 3879
    .restart local v4    # "userInfo":Landroid/content/pm/UserInfo;
    .restart local v5    # "userTypeCount":I
    .restart local v7    # "profilesRemovedCount":I
    .restart local v8    # "usersCountAfterRemoving":I
    .restart local v9    # "result":I
    :cond_67
    :goto_67
    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->getMaxUsersOfTypePerParent(Lcom/android/server/pm/UserTypeDetails;)I

    move-result v6

    .line 3880
    .local v6, "maxUsersOfType":I
    const/4 v10, -0x1

    if-eq v6, v10, :cond_77

    .line 3881
    sub-int v11, v5, v7

    sub-int v11, v6, v11

    invoke-static {v9, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    move v9, v11

    .line 3883
    :cond_77
    if-gtz v9, :cond_7b

    .line 3884
    monitor-exit v3

    return v1

    .line 3888
    :cond_7b
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getMaxAllowed()I

    move-result v11

    if-eq v11, v10, :cond_90

    .line 3889
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getMaxAllowed()I

    move-result v10

    .line 3890
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getNumberOfUsersOfType(Ljava/lang/String;)I

    move-result v11

    sub-int/2addr v11, v7

    sub-int/2addr v10, v11

    .line 3889
    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    move v9, v10

    .line 3893
    :cond_90
    invoke-static {v1, v9}, Ljava/lang/Math;->max(II)I

    move-result v1

    monitor-exit v3

    return v1

    .line 3855
    .end local v5    # "userTypeCount":I
    .end local v6    # "maxUsersOfType":I
    .end local v7    # "profilesRemovedCount":I
    .end local v8    # "usersCountAfterRemoving":I
    .end local v9    # "result":I
    :goto_96
    monitor-exit v3

    return v1

    .line 3894
    .end local v4    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_98
    monitor-exit v3
    :try_end_99
    .catchall {:try_start_30 .. :try_end_99} :catchall_65

    throw v1

    .line 3841
    .end local v2    # "isManagedProfile":Z
    :goto_9a
    return v1
.end method

.method private getUidForPackage(Ljava/lang/String;)I
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;

    .line 6635
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 6637
    .local v0, "ident":J
    :try_start_4
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/high16 v3, 0x400000

    invoke-virtual {v2, p1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_12
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_12} :catch_18
    .catchall {:try_start_4 .. :try_end_12} :catchall_16

    .line 6642
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6637
    return v2

    .line 6642
    :catchall_16
    move-exception v2

    goto :goto_1a

    .line 6639
    :catch_18
    move-exception v2

    goto :goto_1e

    .line 6642
    :goto_1a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6643
    throw v2

    .line 6639
    :goto_1e
    nop

    .line 6640
    .local v2, "nnfe":Landroid/content/pm/PackageManager$NameNotFoundException;
    nop

    .line 6642
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6640
    const/4 v3, -0x1

    return v3
.end method

.method private getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;
    .registers 4
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .line 2949
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserManagerService$UserData;

    .line 2951
    .local v0, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v0, :cond_1a

    iget-object v1, v0, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-boolean v1, v1, Landroid/content/pm/UserInfo;->partial:Z

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v1

    if-nez v1, :cond_1a

    .line 2952
    const/4 v1, 0x0

    return-object v1

    .line 2954
    :cond_1a
    return-object v0
.end method

.method private getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;
    .registers 4
    .param p1, "userId"    # I

    .line 2973
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2974
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserManagerService$UserData;

    monitor-exit v0

    return-object v1

    .line 2975
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw v1
.end method

.method private getUserFile(I)Lcom/android/server/pm/ResilientAtomicFile;
    .registers 11
    .param p1, "userId"    # I

    .line 4846
    new-instance v1, Ljava/io/File;

    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersDir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ".xml"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 4847
    .local v1, "file":Ljava/io/File;
    new-instance v2, Ljava/io/File;

    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersDir:Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".backup"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 4848
    .local v2, "tempBackup":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsersDir:Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".reservecopy"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v0

    .line 4849
    .local v3, "reserveCopy":Ljava/io/File;
    const/16 v7, 0x1f9

    .line 4850
    .local v7, "fileMode":I
    new-instance v8, Lcom/android/server/pm/ResilientAtomicFile;

    new-instance v6, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0, p1}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/pm/UserManagerService;I)V

    const-string/jumbo v5, "user info"

    move-object v0, v8

    move v4, v7

    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/ResilientAtomicFile;-><init>(Ljava/io/File;Ljava/io/File;Ljava/io/File;ILjava/lang/String;Lcom/android/server/pm/ResilientAtomicFile$ReadEventLogger;)V

    return-object v8
.end method

.method private getUserInfoLU(I)Landroid/content/pm/UserInfo;
    .registers 6
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .line 2938
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserManagerService$UserData;

    .line 2940
    .local v0, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    const/4 v1, 0x0

    if-eqz v0, :cond_31

    iget-object v2, v0, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-boolean v2, v2, Landroid/content/pm/UserInfo;->partial:Z

    if-eqz v2, :cond_31

    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 2941
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "getUserInfo: unknown user #"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UserManagerService"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2942
    return-object v1

    .line 2944
    :cond_31
    if-eqz v0, :cond_35

    iget-object v1, v0, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    :cond_35
    return-object v1
.end method

.method private getUserInfoNoChecks(I)Landroid/content/pm/UserInfo;
    .registers 5
    .param p1, "userId"    # I

    .line 2962
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2963
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserManagerService$UserData;

    .line 2964
    .local v1, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v1, :cond_12

    iget-object v2, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    goto :goto_13

    .line 2965
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_10
    move-exception v1

    goto :goto_15

    .line 2964
    .restart local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_12
    const/4 v2, 0x0

    :goto_13
    monitor-exit v0

    return-object v2

    .line 2965
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_10

    throw v1
.end method

.method private getUserListFile()Lcom/android/server/pm/ResilientAtomicFile;
    .registers 10

    .line 4299
    new-instance v2, Ljava/io/File;

    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserListFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUserListFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".backup"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 4300
    .local v2, "tempBackup":Ljava/io/File;
    new-instance v3, Ljava/io/File;

    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserListFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUserListFile:Ljava/io/File;

    .line 4301
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".reservecopy"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 4302
    .local v3, "reserveCopy":Ljava/io/File;
    const/16 v7, 0x1f9

    .line 4303
    .local v7, "fileMode":I
    new-instance v8, Lcom/android/server/pm/ResilientAtomicFile;

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserListFile:Ljava/io/File;

    new-instance v6, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/pm/UserManagerService;)V

    const-string/jumbo v5, "user list"

    move-object v0, v8

    move v4, v7

    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/ResilientAtomicFile;-><init>(Ljava/io/File;Ljava/io/File;Ljava/io/File;ILjava/lang/String;Lcom/android/server/pm/ResilientAtomicFile$ReadEventLogger;)V

    return-object v8
.end method

.method private getUserPropertiesInternal(I)Landroid/content/pm/UserProperties;
    .registers 5
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2309
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2310
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v1

    .line 2311
    .local v1, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v1, :cond_f

    .line 2312
    iget-object v2, v1, Lcom/android/server/pm/UserManagerService$UserData;->userProperties:Landroid/content/pm/UserProperties;

    monitor-exit v0

    return-object v2

    .line 2314
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_d
    move-exception v1

    goto :goto_13

    .line 2311
    .restart local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_f
    nop

    .line 2314
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v0

    .line 2315
    const/4 v0, 0x0

    return-object v0

    .line 2314
    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method private getUserRemovabilityLocked(ILjava/lang/String;)I
    .registers 8
    .param p1, "userId"    # I
    .param p2, "msg"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .line 6378
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0, p2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "User %d can not be %s, "

    invoke-static {v1, v0}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 6379
    .local v0, "prefix":Ljava/lang/String;
    const-string v1, "UserManagerService"

    if-nez p1, :cond_29

    .line 6380
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "system user cannot be removed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6381
    const/4 v1, -0x4

    return v1

    .line 6383
    :cond_29
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/UserManagerService$UserData;

    .line 6384
    .local v2, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v2, :cond_4a

    .line 6385
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "invalid user id provided."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6386
    const/4 v1, -0x3

    return v1

    .line 6388
    :cond_4a
    iget-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-direct {p0, v3}, Lcom/android/server/pm/UserManagerService;->isNonRemovableMainUser(Landroid/content/pm/UserInfo;)Z

    move-result v3

    if-eqz v3, :cond_69

    .line 6389
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "main user cannot be removed when it\'s a permanent admin user."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6391
    const/4 v1, -0x5

    return v1

    .line 6393
    :cond_69
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v3

    if-eqz v3, :cond_88

    .line 6394
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "it is already scheduled for removal."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6395
    const/4 v1, 0x2

    return v1

    .line 6397
    :cond_88
    const/4 v1, 0x3

    return v1
.end method

.method private getUserRemovalRestriction(I)Ljava/lang/String;
    .registers 5
    .param p1, "userId"    # I

    .line 6240
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6241
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 6242
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_1d

    .line 6243
    if-eqz v1, :cond_12

    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 6244
    .local v0, "isManagedProfile":Z
    :goto_13
    if-eqz v0, :cond_19

    .line 6245
    const-string/jumbo v2, "no_remove_managed_profile"

    goto :goto_1c

    :cond_19
    const-string/jumbo v2, "no_remove_user"

    .line 6244
    :goto_1c
    return-object v2

    .line 6242
    .end local v0    # "isManagedProfile":Z
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_1d
    move-exception v1

    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw v1
.end method

.method private getUserTypeDetails(Landroid/content/pm/UserInfo;)Lcom/android/server/pm/UserTypeDetails;
    .registers 4
    .param p1, "userInfo"    # Landroid/content/pm/UserInfo;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2230
    const/4 v0, 0x0

    if-eqz p1, :cond_6

    iget-object v1, p1, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    goto :goto_7

    :cond_6
    move-object v1, v0

    .line 2231
    .local v1, "typeStr":Ljava/lang/String;
    :goto_7
    if-eqz v1, :cond_11

    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    :cond_11
    return-object v0
.end method

.method private getUserTypeDetailsNoChecks(I)Lcom/android/server/pm/UserTypeDetails;
    .registers 4
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2222
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserTypeNoChecks(I)Ljava/lang/String;

    move-result-object v0

    .line 2223
    .local v0, "typeStr":Ljava/lang/String;
    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserTypeDetails;

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    return-object v1
.end method

.method private getUserTypeNoChecks(I)Ljava/lang/String;
    .registers 5
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2211
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2212
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 2213
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v1, :cond_e

    iget-object v2, v1, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    goto :goto_f

    .line 2214
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_c
    move-exception v1

    goto :goto_11

    .line 2213
    .restart local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_e
    const/4 v2, 0x0

    :goto_f
    monitor-exit v0

    return-object v2

    .line 2214
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_c

    throw v1
.end method

.method private getUsersInternal(ZZZ)Ljava/util/List;
    .registers 11
    .param p1, "excludePartial"    # Z
    .param p2, "excludeDying"    # Z
    .param p3, "excludePreCreated"    # Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZ)",
            "Ljava/util/List<",
            "Landroid/content/pm/UserInfo;",
            ">;"
        }
    .end annotation

    .line 1425
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1426
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1427
    .local v1, "users":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 1428
    .local v2, "userSize":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_15
    if-ge v3, v2, :cond_47

    .line 1429
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v4, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 1430
    .local v4, "ui":Landroid/content/pm/UserInfo;
    if-eqz p1, :cond_27

    iget-boolean v5, v4, Landroid/content/pm/UserInfo;->partial:Z

    if-nez v5, :cond_44

    :cond_27
    goto :goto_2a

    .line 1438
    .end local v1    # "users":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    .end local v2    # "userSize":I
    .end local v3    # "i":I
    .end local v4    # "ui":Landroid/content/pm/UserInfo;
    :catchall_28
    move-exception v1

    goto :goto_4a

    .line 1430
    .restart local v1    # "users":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    .restart local v2    # "userSize":I
    .restart local v3    # "i":I
    .restart local v4    # "ui":Landroid/content/pm/UserInfo;
    :goto_2a
    if-eqz p2, :cond_36

    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget v6, v4, Landroid/content/pm/UserInfo;->id:I

    .line 1431
    invoke-virtual {v5, v6}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v5

    if-nez v5, :cond_44

    :cond_36
    if-eqz p3, :cond_3d

    iget-boolean v5, v4, Landroid/content/pm/UserInfo;->preCreated:Z

    if-eqz v5, :cond_3d

    .line 1433
    goto :goto_44

    .line 1435
    :cond_3d
    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->userWithName(Landroid/content/pm/UserInfo;)Landroid/content/pm/UserInfo;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1428
    .end local v4    # "ui":Landroid/content/pm/UserInfo;
    :cond_44
    :goto_44
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_47
    nop

    .line 1437
    .end local v3    # "i":I
    monitor-exit v0

    return-object v1

    .line 1438
    .end local v1    # "users":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    .end local v2    # "userSize":I
    :goto_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_3 .. :try_end_4b} :catchall_28

    throw v1
.end method

.method private static final hasCreateUsersPermission()Z
    .registers 1

    .line 4066
    const-string v0, "android.permission.CREATE_USERS"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->hasManageUsersOrPermission(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static final hasManageUsersOrPermission(Ljava/lang/String;)Z
    .registers 3
    .param p0, "alternativePermission"    # Ljava/lang/String;

    .line 4055
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4056
    .local v0, "callingUid":I
    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->hasManageUsersPermission(I)Z

    move-result v1

    if-nez v1, :cond_13

    .line 4057
    invoke-static {p0, v0}, Lcom/android/server/pm/UserManagerService;->hasPermissionGranted(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_13

    :cond_11
    const/4 v1, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v1, 0x1

    .line 4056
    :goto_14
    return v1
.end method

.method private static final hasManageUsersPermission()Z
    .registers 2

    .line 4036
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4037
    .local v0, "callingUid":I
    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->hasManageUsersPermission(I)Z

    move-result v1

    return v1
.end method

.method private static hasManageUsersPermission(I)Z
    .registers 2
    .param p0, "callingUid"    # I

    .line 4045
    const/16 v0, 0x3e8

    invoke-static {p0, v0}, Landroid/os/UserHandle;->isSameApp(II)Z

    move-result v0

    if-nez v0, :cond_15

    if-eqz p0, :cond_15

    .line 4047
    const-string v0, "android.permission.MANAGE_USERS"

    invoke-static {v0, p0}, Lcom/android/server/pm/UserManagerService;->hasPermissionGranted(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    .line 4045
    :goto_16
    return v0
.end method

.method private static hasPermissionGranted(Ljava/lang/String;I)Z
    .registers 4
    .param p0, "permission"    # Ljava/lang/String;
    .param p1, "uid"    # I

    .line 3942
    const/4 v0, -0x1

    const/4 v1, 0x1

    invoke-static {p0, p1, v0, v1}, Landroid/app/ActivityManager;->checkComponentPermission(Ljava/lang/String;IIZ)I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    return v1
.end method

.method private static final hasQueryOrCreateUsersPermission()Z
    .registers 2

    .line 4085
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasCreateUsersPermission()Z

    move-result v0

    nop

    if-nez v0, :cond_16

    .line 4086
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const-string v1, "android.permission.QUERY_USERS"

    invoke-static {v1, v0}, Lcom/android/server/pm/UserManagerService;->hasPermissionGranted(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_16

    :cond_14
    const/4 v0, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 v0, 0x1

    .line 4085
    :goto_17
    return v0
.end method

.method private static final hasQueryUsersPermission()Z
    .registers 1

    .line 4075
    const-string v0, "android.permission.QUERY_USERS"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->hasManageUsersOrPermission(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private initDefaultGuestRestrictions()V
    .registers 5

    .line 3248
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    monitor-enter v0

    .line 3249
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    invoke-virtual {v1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 3250
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    const-string v2, "android.os.usertype.full.GUEST"

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserTypeDetails;

    .line 3251
    .local v1, "guestType":Lcom/android/server/pm/UserTypeDetails;
    if-nez v1, :cond_22

    .line 3252
    const-string v2, "UserManagerService"

    const-string v3, "Can\'t set default guest restrictions: type doesn\'t exist."

    invoke-static {v2, v3}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 3253
    monitor-exit v0

    return-void

    .line 3257
    .end local v1    # "guestType":Lcom/android/server/pm/UserTypeDetails;
    :catchall_20
    move-exception v1

    goto :goto_29

    .line 3255
    .restart local v1    # "guestType":Lcom/android/server/pm/UserTypeDetails;
    :cond_22
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    invoke-virtual {v1, v2}, Lcom/android/server/pm/UserTypeDetails;->addDefaultRestrictionsTo(Landroid/os/Bundle;)V

    .line 3257
    .end local v1    # "guestType":Lcom/android/server/pm/UserTypeDetails;
    :cond_27
    monitor-exit v0

    .line 3258
    return-void

    .line 3257
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_20

    throw v1
.end method

.method private initPrivateSpaceAutoLockTimer(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 688
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->cancelPendingAutoLockAlarms()V

    .line 689
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPrivateSpaceAutoLockTimer:Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;

    nop

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPrivateSpaceAutoLockTimer:Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;

    .line 690
    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;->getUserId()I

    move-result v0

    if-eq v0, p1, :cond_17

    .line 691
    :cond_10
    new-instance v0, Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;

    invoke-direct {v0, p0, p1}, Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;-><init>(Lcom/android/server/pm/UserManagerService;I)V

    iput-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPrivateSpaceAutoLockTimer:Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;

    .line 693
    :cond_17
    return-void
.end method

.method private initializeAndRegisterKeyguardLockedStateListener()V
    .registers 5
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.SUBSCRIBE_TO_KEYGUARD_LOCKED_STATE"
    .end annotation

    .line 723
    const-string v0, "UserManagerService"

    new-instance v1, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/pm/UserManagerService;)V

    iput-object v1, p0, Lcom/android/server/pm/UserManagerService;->mKeyguardLockedStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    .line 726
    :try_start_9
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-class v2, Landroid/app/KeyguardManager;

    .line 727
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    .line 728
    .local v1, "keyguardManager":Landroid/app/KeyguardManager;
    const-string v2, "Adding keyguard locked state listener"

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    new-instance v2, Landroid/os/HandlerExecutor;

    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    invoke-direct {v2, v3}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mKeyguardLockedStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    invoke-virtual {v1, v2, v3}, Landroid/app/KeyguardManager;->addKeyguardLockedStateListener(Ljava/util/concurrent/Executor;Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_24} :catch_25

    .line 733
    .end local v1    # "keyguardManager":Landroid/app/KeyguardManager;
    goto :goto_2b

    .line 731
    :catch_25
    move-exception v1

    .line 732
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "Error adding keyguard locked listener "

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 734
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2b
    return-void
.end method

.method private invalidateEffectiveUserRestrictionsLR(I)V
    .registers 3
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRestrictionsLock"
        }
    .end annotation

    .line 3363
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/RestrictionsSet;->remove(I)Z

    .line 3364
    return-void
.end method

.method private invalidateOwnerNameIfNecessary(Landroid/content/res/Resources;Z)V
    .registers 7
    .param p1, "res"    # Landroid/content/res/Resources;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "forceUpdate"    # Z

    .line 4813
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLastConfiguration:Landroid/content/res/Configuration;

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/Configuration;->updateFrom(Landroid/content/res/Configuration;)I

    move-result v0

    .line 4814
    .local v0, "configChanges":I
    if-nez p2, :cond_13

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mOwnerNameTypedValue:Landroid/util/TypedValue;

    iget v1, v1, Landroid/util/TypedValue;->changingConfigurations:I

    and-int/2addr v1, v0

    if-eqz v1, :cond_2f

    .line 4815
    :cond_13
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mOwnerNameTypedValue:Landroid/util/TypedValue;

    const/4 v2, 0x1

    const v3, 0x10406c9

    invoke-virtual {p1, v3, v1, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 4816
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mOwnerNameTypedValue:Landroid/util/TypedValue;

    invoke-virtual {v1}, Landroid/util/TypedValue;->coerceToString()Ljava/lang/CharSequence;

    move-result-object v1

    .line 4817
    .local v1, "ownerName":Ljava/lang/CharSequence;
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mOwnerName:Ljava/util/concurrent/atomic/AtomicReference;

    if-eqz v1, :cond_2b

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2c

    :cond_2b
    const/4 v3, 0x0

    :goto_2c
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 4819
    .end local v1    # "ownerName":Ljava/lang/CharSequence;
    :cond_2f
    return-void
.end method

.method private static isAtMostOneFlag(I)Z
    .registers 2
    .param p0, "flags"    # I

    .line 5880
    add-int/lit8 v0, p0, -0x1

    and-int/2addr v0, p0

    if-nez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method private static isAutoLockForPrivateSpaceEnabled()Z
    .registers 1

    .line 1096
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->allowPrivateProfile()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1097
    invoke-static {}, Landroid/multiuser/Flags;->supportAutolockForPrivateSpace()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1098
    invoke-static {}, Landroid/multiuser/Flags;->enablePrivateSpaceFeatures()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 1096
    :goto_15
    return v0
.end method

.method private isAutoLockingPrivateSpaceOnRestartsEnabled()Z
    .registers 2

    .line 1140
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->allowPrivateProfile()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1141
    invoke-static {}, Landroid/multiuser/Flags;->enablePrivateSpaceAutolockOnRestarts()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1142
    invoke-static {}, Landroid/multiuser/Flags;->enablePrivateSpaceFeatures()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 1140
    :goto_15
    return v0
.end method

.method private isCreationOverrideEnabled()Z
    .registers 3

    .line 3807
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v0

    const/4 v1, 0x0

    nop

    if-eqz v0, :cond_12

    .line 3808
    const-string v0, "debug.user.creation_override"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    nop

    .line 3807
    :goto_13
    return v1
.end method

.method private isDefaultHeadlessSystemUserMode()Z
    .registers 5

    .line 4196
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v0

    if-nez v0, :cond_9

    .line 4197
    sget-boolean v0, Lcom/android/internal/os/RoSystemProperties;->MULTIUSER_HEADLESS_SYSTEM_USER:Z

    return v0

    .line 4200
    :cond_9
    const-string/jumbo v0, "persist.debug.user_mode_emulation"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4201
    .local v1, "emulatedValue":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3f

    .line 4202
    const-string/jumbo v2, "headless"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    const/4 v0, 0x1

    return v0

    .line 4203
    :cond_21
    const-string v2, "full"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    const/4 v0, 0x0

    return v0

    .line 4204
    :cond_2b
    const-string v2, "default"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3f

    .line 4205
    const-string/jumbo v2, "isDefaultHeadlessSystemUserMode(): ignoring invalid valued of property %s: %s"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "UserManagerService"

    invoke-static {v3, v2, v0}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 4211
    :cond_3f
    sget-boolean v0, Lcom/android/internal/os/RoSystemProperties;->MULTIUSER_HEADLESS_SYSTEM_USER:Z

    return v0
.end method

.method private isNonRemovableMainUser(Landroid/content/pm/UserInfo;)Z
    .registers 3
    .param p1, "userInfo"    # Landroid/content/pm/UserInfo;

    .line 8191
    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->isMain()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->isMainUserPermanentAdmin()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private isProfileHidden(I)Z
    .registers 6
    .param p1, "userId"    # I

    .line 1607
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserPropertiesCopy(I)Landroid/content/pm/UserProperties;

    move-result-object v0

    .line 1608
    .local v0, "userProperties":Landroid/content/pm/UserProperties;
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->allowPrivateProfile()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    .line 1609
    invoke-static {}, Landroid/multiuser/Flags;->enableHidingProfiles()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 1610
    invoke-static {}, Landroid/multiuser/Flags;->enablePrivateSpaceFeatures()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 1611
    invoke-virtual {v0}, Landroid/content/pm/UserProperties;->getProfileApiVisibility()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1f

    move v2, v3

    :cond_1f
    return v2

    .line 1614
    :cond_20
    return v2
.end method

.method private static isProfileOf(Landroid/content/pm/UserInfo;Landroid/content/pm/UserInfo;)Z
    .registers 4
    .param p0, "user"    # Landroid/content/pm/UserInfo;
    .param p1, "profile"    # Landroid/content/pm/UserInfo;

    .line 1714
    iget v0, p0, Landroid/content/pm/UserInfo;->id:I

    iget v1, p1, Landroid/content/pm/UserInfo;->id:I

    if-eq v0, v1, :cond_12

    iget v0, p0, Landroid/content/pm/UserInfo;->profileGroupId:I

    const/16 v1, -0x2710

    if-eq v0, v1, :cond_13

    iget v0, p0, Landroid/content/pm/UserInfo;->profileGroupId:I

    iget v1, p1, Landroid/content/pm/UserInfo;->profileGroupId:I

    if-ne v0, v1, :cond_13

    :cond_12
    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :goto_15
    const/4 v0, 0x1

    :goto_16
    return v0
.end method

.method private isProfileUnchecked(I)Z
    .registers 5
    .param p1, "userId"    # I

    .line 2448
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2449
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 2450
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isProfile()Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 v2, 0x1

    goto :goto_14

    .line 2451
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_11
    move-exception v1

    goto :goto_16

    .line 2450
    .restart local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_13
    const/4 v2, 0x0

    :goto_14
    monitor-exit v0

    return v2

    .line 2451
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_11

    throw v1
.end method

.method private isSameProfileGroupNoChecks(II)Z
    .registers 9
    .param p1, "userId"    # I
    .param p2, "otherUserId"    # I

    .line 1644
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1645
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 1646
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    const/4 v2, 0x0

    if-eqz v1, :cond_10

    iget v3, v1, Landroid/content/pm/UserInfo;->profileGroupId:I

    const/16 v4, -0x2710

    if-ne v3, v4, :cond_11

    :cond_10
    goto :goto_29

    .line 1649
    :cond_11
    invoke-direct {p0, p2}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v3

    .line 1650
    .local v3, "otherUserInfo":Landroid/content/pm/UserInfo;
    if-eqz v3, :cond_1b

    iget v5, v3, Landroid/content/pm/UserInfo;->profileGroupId:I

    if-ne v5, v4, :cond_1c

    :cond_1b
    goto :goto_27

    .line 1654
    :cond_1c
    iget v4, v1, Landroid/content/pm/UserInfo;->profileGroupId:I

    iget v5, v3, Landroid/content/pm/UserInfo;->profileGroupId:I

    if-ne v4, v5, :cond_23

    const/4 v2, 0x1

    :cond_23
    monitor-exit v0

    return v2

    .line 1655
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v3    # "otherUserInfo":Landroid/content/pm/UserInfo;
    :catchall_25
    move-exception v1

    goto :goto_2b

    .line 1652
    .restart local v1    # "userInfo":Landroid/content/pm/UserInfo;
    .restart local v3    # "otherUserInfo":Landroid/content/pm/UserInfo;
    :goto_27
    monitor-exit v0

    return v2

    .line 1647
    .end local v3    # "otherUserInfo":Landroid/content/pm/UserInfo;
    :goto_29
    monitor-exit v0

    return v2

    .line 1655
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_25

    throw v1
.end method

.method private isSameUserOrProfileGroupOrTargetIsCommunal(Landroid/content/pm/UserInfo;Landroid/content/pm/UserInfo;)Z
    .registers 6
    .param p1, "asker"    # Landroid/content/pm/UserInfo;
    .param p2, "target"    # Landroid/content/pm/UserInfo;

    .line 1662
    iget v0, p1, Landroid/content/pm/UserInfo;->id:I

    iget v1, p2, Landroid/content/pm/UserInfo;->id:I

    const/4 v2, 0x1

    if-ne v0, v1, :cond_8

    return v2

    .line 1663
    :cond_8
    invoke-static {}, Landroid/multiuser/Flags;->supportCommunalProfile()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1664
    invoke-virtual {p2}, Landroid/content/pm/UserInfo;->isCommunalProfile()Z

    move-result v0

    if-eqz v0, :cond_15

    return v2

    .line 1666
    :cond_15
    iget v0, p1, Landroid/content/pm/UserInfo;->profileGroupId:I

    const/16 v1, -0x2710

    if-eq v0, v1, :cond_22

    iget v0, p1, Landroid/content/pm/UserInfo;->profileGroupId:I

    iget v1, p2, Landroid/content/pm/UserInfo;->profileGroupId:I

    if-ne v0, v1, :cond_22

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    :goto_23
    return v2
.end method

.method private isUserLimitReached()Z
    .registers 3

    .line 3672
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3673
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getAliveUsersExcludingGuestsCountLU()I

    move-result v1

    .line 3674
    .local v1, "count":I
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_18

    .line 3675
    invoke-static {}, Landroid/os/UserManager;->getMaxSupportedUsers()I

    move-result v0

    if-lt v1, v0, :cond_16

    .line 3676
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->isCreationOverrideEnabled()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 3675
    :goto_17
    return v0

    .line 3674
    .end local v1    # "count":I
    :catchall_18
    move-exception v1

    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw v1
.end method

.method private static isUserTypeEligibleForPreCreation(Lcom/android/server/pm/UserTypeDetails;)Z
    .registers 4
    .param p0, "userTypeDetails"    # Lcom/android/server/pm/UserTypeDetails;

    .line 5972
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 5973
    return v0

    .line 5975
    :cond_4
    invoke-virtual {p0}, Lcom/android/server/pm/UserTypeDetails;->isProfile()Z

    move-result v1

    if-nez v1, :cond_18

    .line 5976
    invoke-virtual {p0}, Lcom/android/server/pm/UserTypeDetails;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.os.usertype.full.RESTRICTED"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    nop

    .line 5975
    :goto_19
    return v0
.end method

.method private isUserTypeEnabled(Lcom/android/server/pm/UserTypeDetails;)Z
    .registers 5
    .param p1, "userTypeDetails"    # Lcom/android/server/pm/UserTypeDetails;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3793
    invoke-virtual {p1}, Lcom/android/server/pm/UserTypeDetails;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.os.usertype.profile.PRIVATE"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    nop

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 3794
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x11102b2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 3796
    return v1

    .line 3799
    :cond_1e
    invoke-virtual {p1}, Lcom/android/server/pm/UserTypeDetails;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->isCreationOverrideEnabled()Z

    move-result v0

    if-eqz v0, :cond_2b

    :cond_2a
    const/4 v1, 0x1

    :cond_2b
    return v1
.end method

.method private static synthetic lambda$addUserRestrictionsListener$2(Landroid/os/IUserRestrictionsListener;ILandroid/os/Bundle;Landroid/os/Bundle;)V
    .registers 7
    .param p0, "listener"    # Landroid/os/IUserRestrictionsListener;
    .param p1, "userId"    # I
    .param p2, "newRestrict"    # Landroid/os/Bundle;
    .param p3, "prevRestrict"    # Landroid/os/Bundle;

    .line 3426
    :try_start_0
    invoke-interface {p0, p1, p2, p3}, Landroid/os/IUserRestrictionsListener;->onUserRestrictionsChanged(ILandroid/os/Bundle;Landroid/os/Bundle;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    .line 3430
    goto :goto_1f

    .line 3427
    :catch_4
    move-exception v0

    .line 3428
    .local v0, "re":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to invoke listener: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3429
    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3428
    const-string v2, "IUserRestrictionsListener"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3431
    .end local v0    # "re":Landroid/os/RemoteException;
    :goto_1f
    return-void
.end method

.method private synthetic lambda$convertPreCreatedUserIfPossible$6(Landroid/content/pm/UserInfo;Ljava/lang/Object;)V
    .registers 6
    .param p1, "preCreatedUser"    # Landroid/content/pm/UserInfo;
    .param p2, "token"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 5856
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v1, p1, Landroid/content/pm/UserInfo;->id:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/pm/PackageManagerService;->onNewUserCreated(IZ)V

    .line 5857
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->dispatchUserAdded(Landroid/content/pm/UserInfo;Ljava/lang/Object;)V

    .line 5858
    const-class v0, Landroid/service/voice/VoiceInteractionManagerInternal;

    .line 5859
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/voice/VoiceInteractionManagerInternal;

    .line 5860
    .local v0, "vimi":Landroid/service/voice/VoiceInteractionManagerInternal;
    if-eqz v0, :cond_1a

    .line 5861
    iget v1, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v0, v1}, Landroid/service/voice/VoiceInteractionManagerInternal;->onPreCreatedUserConversion(I)V

    .line 5863
    :cond_1a
    return-void
.end method

.method private synthetic lambda$getUserFile$5(IILjava/lang/String;)V
    .registers 5
    .param p1, "userId"    # I
    .param p2, "priority"    # I
    .param p3, "msg"    # Ljava/lang/String;

    .line 4852
    const-string v0, "UserManagerService"

    invoke-static {v0, p3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4854
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v0

    .line 4855
    .local v0, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v0, :cond_e

    .line 4856
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->scheduleWriteUser(I)V

    .line 4858
    :cond_e
    return-void
.end method

.method private synthetic lambda$getUserListFile$4(ILjava/lang/String;)V
    .registers 4
    .param p1, "priority"    # I
    .param p2, "msg"    # Ljava/lang/String;

    .line 4305
    const-string v0, "UserManagerService"

    invoke-static {v0, p2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4307
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->scheduleWriteUserList()V

    .line 4308
    return-void
.end method

.method private synthetic lambda$setQuietModeEnabledAsync$0(IZLandroid/content/IntentSender;Ljava/lang/String;)V
    .registers 5
    .param p1, "userId"    # I
    .param p2, "enableQuietMode"    # Z
    .param p3, "target"    # Landroid/content/IntentSender;
    .param p4, "callingPackage"    # Ljava/lang/String;

    .line 821
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/UserManagerService;->setQuietModeEnabled(IZLandroid/content/IntentSender;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$setQuietModeEnabledAsync$1(IZLandroid/content/IntentSender;Ljava/lang/String;)V
    .registers 5
    .param p1, "userId"    # I
    .param p2, "enableQuietMode"    # Z
    .param p3, "target"    # Landroid/content/IntentSender;
    .param p4, "callingPackage"    # Ljava/lang/String;

    .line 826
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/UserManagerService;->setQuietModeEnabled(IZLandroid/content/IntentSender;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$someUserHasAccountNoChecks$7(Landroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 5
    .param p1, "account"    # Landroid/accounts/Account;
    .param p2, "accountName"    # Ljava/lang/String;
    .param p3, "accountType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 7174
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/accounts/AccountManager;->someUserHasAccount(Landroid/accounts/Account;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 7175
    invoke-direct {p0, p2, p3}, Lcom/android/server/pm/UserManagerService;->someUserHasSeedAccountNoChecks(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    .line 7174
    :goto_16
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$updateUserRestrictionsInternalLR$3(Landroid/os/Bundle;I)V
    .registers 6
    .param p1, "effective"    # Landroid/os/Bundle;
    .param p2, "userId"    # I

    .line 3569
    :try_start_0
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mAppOpsService:Lcom/android/internal/app/IAppOpsService;

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserRestrictionToken:Landroid/os/IBinder;

    invoke-interface {v0, p1, v1, p2}, Lcom/android/internal/app/IAppOpsService;->setUserRestrictions(Landroid/os/Bundle;Landroid/os/IBinder;I)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    .line 3572
    goto :goto_10

    .line 3570
    :catch_8
    move-exception v0

    .line 3571
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "UserManagerService"

    const-string v2, "Unable to notify AppOpsService of UserRestrictions"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3573
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_10
    return-void
.end method

.method private logQuietModeEnabled(IZLjava/lang/String;)V
    .registers 12
    .param p1, "userId"    # I
    .param p2, "enableQuietMode"    # Z
    .param p3, "callingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1994
    const-string v0, "UserManagerService"

    const-string/jumbo v1, "requestQuietModeEnabled called by package %s, with enableQuietMode %b."

    .line 1997
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p3, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 1994
    invoke-static {v0, v1, v2}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1999
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2000
    :try_start_13
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v1

    .line 2001
    .local v1, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_61

    .line 2002
    if-nez v1, :cond_1b

    .line 2003
    return-void

    .line 2005
    :cond_1b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 2006
    .local v2, "now":J
    invoke-virtual {v1}, Lcom/android/server/pm/UserManagerService$UserData;->getLastRequestQuietModeEnabledMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_30

    .line 2007
    invoke-virtual {v1}, Lcom/android/server/pm/UserManagerService$UserData;->getLastRequestQuietModeEnabledMillis()J

    move-result-wide v4

    sub-long v4, v2, v4

    goto :goto_36

    .line 2008
    :cond_30
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-wide v4, v0, Landroid/content/pm/UserInfo;->creationTime:J

    sub-long v4, v2, v4

    :goto_36
    nop

    .line 2009
    .local v4, "period":J
    nop

    .line 2010
    const/16 v0, 0x37

    invoke-static {v0}, Landroid/app/admin/DevicePolicyEventLogger;->createEvent(I)Landroid/app/admin/DevicePolicyEventLogger;

    move-result-object v0

    iget-object v6, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v6, v6, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    .line 2011
    invoke-static {v6}, Lcom/android/server/pm/UserJourneyLogger;->getUserTypeForStatsd(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/app/admin/DevicePolicyEventLogger;->setInt(I)Landroid/app/admin/DevicePolicyEventLogger;

    move-result-object v0

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object v6

    .line 2012
    invoke-virtual {v0, v6}, Landroid/app/admin/DevicePolicyEventLogger;->setStrings([Ljava/lang/String;)Landroid/app/admin/DevicePolicyEventLogger;

    move-result-object v0

    .line 2013
    invoke-virtual {v0, p2}, Landroid/app/admin/DevicePolicyEventLogger;->setBoolean(Z)Landroid/app/admin/DevicePolicyEventLogger;

    move-result-object v0

    .line 2014
    invoke-virtual {v0, v4, v5}, Landroid/app/admin/DevicePolicyEventLogger;->setTimePeriod(J)Landroid/app/admin/DevicePolicyEventLogger;

    move-result-object v0

    .line 2015
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyEventLogger;->write()V

    .line 2016
    invoke-virtual {v1, v2, v3}, Lcom/android/server/pm/UserManagerService$UserData;->setLastRequestQuietModeEnabledMillis(J)V

    .line 2017
    return-void

    .line 2001
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v2    # "now":J
    .end local v4    # "period":J
    :catchall_61
    move-exception v1

    :try_start_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_61

    throw v1
.end method

.method private onPullAtom(ILjava/util/List;)I
    .registers 25
    .param p1, "atomTag"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/util/StatsEvent;",
            ">;)I"
        }
    .end annotation

    .line 5996
    .local p2, "data":Ljava/util/List;, "Ljava/util/List<Landroid/util/StatsEvent;>;"
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    const/16 v0, 0x27a8

    const/4 v5, -0x1

    const/4 v6, 0x1

    if-ne v2, v0, :cond_66

    .line 5997
    invoke-direct {v1, v6, v6, v6}, Lcom/android/server/pm/UserManagerService;->getUsersInternal(ZZZ)Ljava/util/List;

    move-result-object v7

    .line 5998
    .local v7, "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    .line 5999
    .local v8, "size":I
    if-le v8, v6, :cond_63

    .line 6000
    const/4 v0, 0x0

    move v9, v0

    .local v9, "idx":I
    :goto_18
    if-ge v9, v8, :cond_63

    .line 6001
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/content/pm/UserInfo;

    .line 6002
    .local v10, "user":Landroid/content/pm/UserInfo;
    iget-object v0, v10, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    .line 6003
    invoke-static {v0}, Lcom/android/server/pm/UserJourneyLogger;->getUserTypeForStatsd(Ljava/lang/String;)I

    move-result v21

    .line 6004
    .local v21, "userTypeStandard":I
    if-nez v21, :cond_2d

    .line 6007
    iget-object v0, v10, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    :goto_2b
    move-object v14, v0

    goto :goto_2f

    :cond_2d
    const/4 v0, 0x0

    goto :goto_2b

    .line 6010
    .local v14, "userTypeCustom":Ljava/lang/String;
    :goto_2f
    iget-object v11, v1, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    monitor-enter v11

    .line 6011
    :try_start_32
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    iget v12, v10, Landroid/content/pm/UserInfo;->id:I

    .line 6012
    invoke-virtual {v0, v12, v5}, Lcom/android/server/pm/UserManagerService$WatchedUserStates;->get(II)I

    move-result v0

    const/4 v12, 0x3

    if-ne v0, v12, :cond_40

    move/from16 v20, v6

    goto :goto_42

    :cond_40
    const/16 v20, 0x0

    .line 6013
    .local v20, "isUserRunningUnlocked":Z
    :goto_42
    monitor-exit v11
    :try_end_43
    .catchall {:try_start_32 .. :try_end_43} :catchall_60

    .line 6015
    iget v12, v10, Landroid/content/pm/UserInfo;->id:I

    iget v15, v10, Landroid/content/pm/UserInfo;->flags:I

    iget-wide v4, v10, Landroid/content/pm/UserInfo;->creationTime:J

    iget-wide v0, v10, Landroid/content/pm/UserInfo;->lastLoggedInTime:J

    const/16 v11, 0x27a8

    move/from16 v13, v21

    move-wide/from16 v16, v4

    move-wide/from16 v18, v0

    invoke-static/range {v11 .. v20}, Lcom/android/internal/util/FrameworkStatsLog;->buildStatsEvent(IIILjava/lang/String;IJJZ)Landroid/util/StatsEvent;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6000
    .end local v10    # "user":Landroid/content/pm/UserInfo;
    .end local v14    # "userTypeCustom":Ljava/lang/String;
    .end local v20    # "isUserRunningUnlocked":Z
    .end local v21    # "userTypeStandard":I
    add-int/lit8 v9, v9, 0x1

    const/4 v5, -0x1

    move-object/from16 v1, p0

    goto :goto_18

    .line 6013
    .restart local v10    # "user":Landroid/content/pm/UserInfo;
    .restart local v14    # "userTypeCustom":Ljava/lang/String;
    .restart local v21    # "userTypeStandard":I
    :catchall_60
    move-exception v0

    :try_start_61
    monitor-exit v11
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_60

    throw v0

    .line 6026
    .end local v7    # "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    .end local v8    # "size":I
    .end local v9    # "idx":I
    .end local v10    # "user":Landroid/content/pm/UserInfo;
    .end local v14    # "userTypeCustom":Ljava/lang/String;
    .end local v21    # "userTypeStandard":I
    :cond_63
    move-object/from16 v4, p0

    goto :goto_98

    :cond_66
    const/16 v0, 0x27b0

    if-ne v2, v0, :cond_9a

    .line 6027
    invoke-static {}, Landroid/os/UserManager;->getMaxSupportedUsers()I

    move-result v1

    if-le v1, v6, :cond_96

    .line 6028
    nop

    .line 6029
    invoke-static {}, Landroid/os/UserManager;->getMaxSupportedUsers()I

    move-result v1

    .line 6030
    const/4 v5, -0x1

    move-object/from16 v4, p0

    invoke-virtual {v4, v5}, Lcom/android/server/pm/UserManagerService;->isUserSwitcherEnabled(I)Z

    move-result v7

    .line 6031
    invoke-static {}, Landroid/os/UserManager;->supportsMultipleUsers()Z

    move-result v8

    nop

    if-eqz v8, :cond_8d

    const-string/jumbo v8, "no_add_user"

    .line 6032
    invoke-virtual {v4, v8, v5}, Lcom/android/server/pm/UserManagerService;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v5

    if-nez v5, :cond_8d

    goto :goto_8e

    :cond_8d
    const/4 v6, 0x0

    .line 6028
    :goto_8e
    invoke-static {v0, v1, v7, v6}, Lcom/android/internal/util/FrameworkStatsLog;->buildStatsEvent(IIZZ)Landroid/util/StatsEvent;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_98

    .line 6027
    :cond_96
    move-object/from16 v4, p0

    .line 6039
    :goto_98
    const/4 v0, 0x0

    return v0

    .line 6036
    :cond_9a
    move-object/from16 v4, p0

    const-string v0, "UserManagerService"

    const-string v1, "Unexpected atom tag: %d"

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v1, v5}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 6037
    return v6
.end method

.method private static packageToRestrictionsFileName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "packageName"    # Ljava/lang/String;

    .line 7050
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "res_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".xml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private propagateUserRestrictionsLR(ILandroid/os/Bundle;Landroid/os/Bundle;)V
    .registers 8
    .param p1, "userId"    # I
    .param p2, "newRestrictions"    # Landroid/os/Bundle;
    .param p3, "prevRestrictions"    # Landroid/os/Bundle;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRestrictionsLock"
        }
    .end annotation

    .line 3588
    invoke-static {p2, p3}, Lcom/android/server/pm/UserRestrictionsUtils;->areEqual(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3589
    return-void

    .line 3592
    :cond_7
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0, p2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 3593
    .local v0, "newRestrictionsFinal":Landroid/os/Bundle;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1, p3}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 3595
    .local v1, "prevRestrictionsFinal":Landroid/os/Bundle;
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/pm/UserManagerService$4;

    invoke-direct {v3, p0, p1, v0, v1}, Lcom/android/server/pm/UserManagerService$4;-><init>(Lcom/android/server/pm/UserManagerService;ILandroid/os/Bundle;Landroid/os/Bundle;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3622
    return-void
.end method

.method static readApplicationRestrictionsLAr(Landroid/util/AtomicFile;)Landroid/os/Bundle;
    .registers 8
    .param p0, "restrictionsFile"    # Landroid/util/AtomicFile;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mAppRestrictionsLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 6658
    const-string v0, "UserManagerService"

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 6659
    .local v1, "restrictions":Landroid/os/Bundle;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 6660
    .local v2, "values":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {p0}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_17

    .line 6661
    return-object v1

    .line 6664
    :cond_17
    const/4 v3, 0x0

    .line 6666
    .local v3, "fis":Ljava/io/FileInputStream;
    :try_start_18
    invoke-virtual {p0}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v4

    move-object v3, v4

    .line 6667
    invoke-static {v3}, Landroid/util/Xml;->resolvePullParser(Ljava/io/InputStream;)Lcom/android/modules/utils/TypedXmlPullParser;

    move-result-object v4

    .line 6668
    .local v4, "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    invoke-static {v4}, Lcom/android/internal/util/XmlUtils;->nextElement(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 6669
    invoke-interface {v4}, Lcom/android/modules/utils/TypedXmlPullParser;->getEventType()I

    move-result v5

    const/4 v6, 0x2

    if-eq v5, v6, :cond_4c

    .line 6670
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to read restrictions file "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6671
    invoke-virtual {p0}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 6670
    invoke-static {v0, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_43} :catch_4a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_18 .. :try_end_43} :catch_4a
    .catchall {:try_start_18 .. :try_end_43} :catchall_48

    .line 6672
    nop

    .line 6680
    invoke-static {v3}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 6672
    return-object v1

    .line 6680
    .end local v4    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    :catchall_48
    move-exception v0

    goto :goto_79

    .line 6677
    :catch_4a
    move-exception v4

    goto :goto_5d

    .line 6674
    .restart local v4    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    :cond_4c
    :goto_4c
    :try_start_4c
    invoke-interface {v4}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_57

    .line 6675
    invoke-static {v1, v2, v4}, Lcom/android/server/pm/UserManagerService;->readEntry(Landroid/os/Bundle;Ljava/util/ArrayList;Lcom/android/modules/utils/TypedXmlPullParser;)V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_56} :catch_4a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4c .. :try_end_56} :catch_4a
    .catchall {:try_start_4c .. :try_end_56} :catchall_48

    goto :goto_4c

    .line 6674
    :cond_57
    nop

    .line 6680
    .end local v4    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    nop

    :goto_59
    invoke-static {v3}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 6681
    goto :goto_78

    .line 6677
    :goto_5d
    nop

    .line 6678
    .local v4, "e":Ljava/lang/Exception;
    :try_start_5e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error parsing "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_76
    .catchall {:try_start_5e .. :try_end_76} :catchall_48

    .line 6680
    nop

    .end local v4    # "e":Ljava/lang/Exception;
    goto :goto_59

    .line 6682
    :goto_78
    return-object v1

    .line 6680
    :goto_79
    invoke-static {v3}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 6681
    throw v0
.end method

.method private static readApplicationRestrictionsLAr(Ljava/lang/String;I)Landroid/os/Bundle;
    .registers 6
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mAppRestrictionsLock"
        }
    .end annotation

    .line 6649
    new-instance v0, Landroid/util/AtomicFile;

    new-instance v1, Ljava/io/File;

    .line 6650
    invoke-static {p1}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object v2

    .line 6651
    invoke-static {p0}, Lcom/android/server/pm/UserManagerService;->packageToRestrictionsFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 6652
    .local v0, "restrictionsFile":Landroid/util/AtomicFile;
    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->readApplicationRestrictionsLAr(Landroid/util/AtomicFile;)Landroid/os/Bundle;

    move-result-object v1

    return-object v1
.end method

.method private static readBundleEntry(Lcom/android/modules/utils/TypedXmlPullParser;Ljava/util/ArrayList;)Landroid/os/Bundle;
    .registers 5
    .param p0, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/modules/utils/TypedXmlPullParser;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/os/Bundle;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 6730
    .local p1, "values":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6731
    .local v0, "childBundle":Landroid/os/Bundle;
    invoke-interface {p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v1

    .line 6732
    .local v1, "outerDepth":I
    :goto_9
    invoke-static {p0, v1}, Lcom/android/internal/util/XmlUtils;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 6733
    invoke-static {v0, p1, p0}, Lcom/android/server/pm/UserManagerService;->readEntry(Landroid/os/Bundle;Ljava/util/ArrayList;Lcom/android/modules/utils/TypedXmlPullParser;)V

    goto :goto_9

    .line 6735
    :cond_13
    return-object v0
.end method

.method private static readEntry(Landroid/os/Bundle;Ljava/util/ArrayList;Lcom/android/modules/utils/TypedXmlPullParser;)V
    .registers 10
    .param p0, "restrictions"    # Landroid/os/Bundle;
    .param p2, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/android/modules/utils/TypedXmlPullParser;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 6687
    .local p1, "values":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-interface {p2}, Lcom/android/modules/utils/TypedXmlPullParser;->getEventType()I

    move-result v0

    .line 6688
    .local v0, "type":I
    const/4 v1, 0x2

    if-ne v0, v1, :cond_cf

    invoke-interface {p2}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "entry"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cf

    .line 6689
    const-string/jumbo v2, "key"

    const/4 v3, 0x0

    invoke-interface {p2, v3, v2}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 6690
    .local v2, "key":Ljava/lang/String;
    const-string/jumbo v4, "type"

    invoke-interface {p2, v3, v4}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 6691
    .local v4, "valType":Ljava/lang/String;
    const-string/jumbo v5, "m"

    const/4 v6, -0x1

    invoke-interface {p2, v3, v5, v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    .line 6692
    .local v3, "count":I
    if-eq v3, v6, :cond_63

    .line 6693
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 6694
    :cond_2f
    :goto_2f
    if-lez v3, :cond_56

    invoke-interface {p2}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v5

    move v0, v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_56

    .line 6695
    if-ne v0, v1, :cond_2f

    .line 6696
    invoke-interface {p2}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "value"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2f

    .line 6697
    invoke-interface {p2}, Lcom/android/modules/utils/TypedXmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6698
    add-int/lit8 v3, v3, -0x1

    goto :goto_2f

    .line 6701
    :cond_56
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 6702
    .local v1, "valueStrings":[Ljava/lang/String;
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 6703
    invoke-virtual {p0, v2, v1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 6704
    .end local v1    # "valueStrings":[Ljava/lang/String;
    goto :goto_cf

    :cond_63
    const-string v1, "B"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_73

    .line 6705
    invoke-static {p2, p1}, Lcom/android/server/pm/UserManagerService;->readBundleEntry(Lcom/android/modules/utils/TypedXmlPullParser;Ljava/util/ArrayList;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_cf

    .line 6706
    :cond_73
    const-string v1, "BA"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a3

    .line 6707
    invoke-interface {p2}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v1

    .line 6708
    .local v1, "outerDepth":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 6709
    .local v5, "bundleList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/Bundle;>;"
    :goto_84
    invoke-static {p2, v1}, Lcom/android/internal/util/XmlUtils;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v6

    if-eqz v6, :cond_92

    .line 6710
    invoke-static {p2, p1}, Lcom/android/server/pm/UserManagerService;->readBundleEntry(Lcom/android/modules/utils/TypedXmlPullParser;Ljava/util/ArrayList;)Landroid/os/Bundle;

    move-result-object v6

    .line 6711
    .local v6, "childBundle":Landroid/os/Bundle;
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6712
    .end local v6    # "childBundle":Landroid/os/Bundle;
    goto :goto_84

    .line 6713
    :cond_92
    nop

    .line 6714
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v6, v6, [Landroid/os/Bundle;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Landroid/os/Parcelable;

    .line 6713
    invoke-virtual {p0, v2, v6}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    .line 6715
    .end local v1    # "outerDepth":I
    .end local v5    # "bundleList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/Bundle;>;"
    goto :goto_cf

    .line 6716
    :cond_a3
    invoke-interface {p2}, Lcom/android/modules/utils/TypedXmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 6717
    .local v1, "value":Ljava/lang/String;
    const-string v5, "b"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_bb

    .line 6718
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {p0, v2, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_cf

    .line 6719
    :cond_bb
    const-string/jumbo v5, "i"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_cc

    .line 6720
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p0, v2, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_cf

    .line 6722
    :cond_cc
    invoke-virtual {p0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 6726
    .end local v1    # "value":Ljava/lang/String;
    .end local v2    # "key":Ljava/lang/String;
    .end local v3    # "count":I
    .end local v4    # "valType":Ljava/lang/String;
    :cond_cf
    :goto_cf
    return-void
.end method

.method private readUserLP(II)Lcom/android/server/pm/UserManagerService$UserData;
    .registers 9
    .param p1, "id"    # I
    .param p2, "userVersion"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .line 5082
    const-string v0, "UserManagerService"

    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserFile(I)Lcom/android/server/pm/ResilientAtomicFile;

    move-result-object v1

    .line 5083
    .local v1, "file":Lcom/android/server/pm/ResilientAtomicFile;
    const/4 v2, 0x0

    .line 5085
    .local v2, "fis":Ljava/io/FileInputStream;
    :try_start_7
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v3

    move-object v2, v3

    .line 5086
    if-nez v2, :cond_2c

    .line 5087
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "User info not found, returning null, user id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_22} :catch_2a
    .catchall {:try_start_7 .. :try_end_22} :catchall_28

    .line 5088
    nop

    .line 5097
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->close()V

    .line 5088
    const/4 v0, 0x0

    return-object v0

    .line 5082
    .end local v2    # "fis":Ljava/io/FileInputStream;
    :catchall_28
    move-exception v0

    goto :goto_54

    .line 5091
    .restart local v2    # "fis":Ljava/io/FileInputStream;
    :catch_2a
    move-exception v3

    goto :goto_34

    .line 5090
    :cond_2c
    :try_start_2c
    invoke-virtual {p0, p1, v2, p2}, Lcom/android/server/pm/UserManagerService;->readUserLP(ILjava/io/InputStream;I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v0
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_30} :catch_2a
    .catchall {:try_start_2c .. :try_end_30} :catchall_28

    .line 5097
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->close()V

    .line 5090
    return-object v0

    .line 5091
    :goto_34
    nop

    .line 5093
    .local v3, "e":Ljava/lang/Exception;
    :try_start_35
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error reading user info, user id: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5094
    invoke-virtual {v1, v2, v3}, Lcom/android/server/pm/ResilientAtomicFile;->failRead(Ljava/io/FileInputStream;Ljava/lang/Exception;)V

    .line 5095
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->readUserLP(II)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v0
    :try_end_50
    .catchall {:try_start_35 .. :try_end_50} :catchall_28

    .line 5097
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->close()V

    .line 5095
    return-object v0

    .line 5082
    .end local v2    # "fis":Ljava/io/FileInputStream;
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_54
    if-eqz v1, :cond_5e

    :try_start_56
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->close()V
    :try_end_59
    .catchall {:try_start_56 .. :try_end_59} :catchall_5a

    goto :goto_5e

    :catchall_5a
    move-exception v2

    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5e
    :goto_5e
    throw v0
.end method

.method private readUserListLP()V
    .registers 14
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .line 4314
    const/4 v0, 0x0

    .line 4315
    .local v0, "guestRestrictionsArePresentOnUserListXml":Z
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getUserListFile()Lcom/android/server/pm/ResilientAtomicFile;

    move-result-object v1

    .line 4316
    .local v1, "file":Lcom/android/server/pm/ResilientAtomicFile;
    const/4 v2, 0x0

    .line 4318
    .local v2, "fin":Ljava/io/FileInputStream;
    :try_start_6
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v3

    move-object v2, v3

    .line 4319
    if-nez v2, :cond_22

    .line 4320
    const-string v3, "UserManagerService"

    const-string/jumbo v4, "userlist.xml not found, fallback to single user"

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4321
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->fallbackToSingleUserLP()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_18} :catch_1f
    .catchall {:try_start_6 .. :try_end_18} :catchall_1c

    .line 4398
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->close()V

    .line 4322
    return-void

    .line 4315
    .end local v2    # "fin":Ljava/io/FileInputStream;
    :catchall_1c
    move-exception v2

    goto/16 :goto_14e

    .line 4392
    .restart local v2    # "fin":Ljava/io/FileInputStream;
    :catch_1f
    move-exception v3

    goto/16 :goto_143

    .line 4325
    :cond_22
    :try_start_22
    invoke-static {v2}, Landroid/util/Xml;->resolvePullParser(Ljava/io/InputStream;)Lcom/android/modules/utils/TypedXmlPullParser;

    move-result-object v3

    .line 4327
    .local v3, "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    :goto_26
    invoke-interface {v3}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v4

    move v5, v4

    .local v5, "type":I
    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v4, v6, :cond_32

    if-eq v5, v7, :cond_32

    goto :goto_26

    .line 4332
    :cond_32
    if-eq v5, v6, :cond_42

    .line 4333
    const-string v4, "UserManagerService"

    const-string v6, "Unable to read user list"

    invoke-static {v4, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4334
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->fallbackToSingleUserLP()V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_3e} :catch_1f
    .catchall {:try_start_22 .. :try_end_3e} :catchall_1c

    .line 4398
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->close()V

    .line 4335
    return-void

    .line 4338
    :cond_42
    const/4 v4, -0x1

    :try_start_43
    iput v4, p0, Lcom/android/server/pm/UserManagerService;->mNextSerialNumber:I

    .line 4339
    invoke-interface {v3}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v8, "users"

    invoke-virtual {v4, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v8, 0x0

    if-eqz v4, :cond_74

    .line 4340
    const-string/jumbo v4, "nextSerialNumber"

    iget v9, p0, Lcom/android/server/pm/UserManagerService;->mNextSerialNumber:I

    .line 4341
    invoke-interface {v3, v8, v4, v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Lcom/android/server/pm/UserManagerService;->mNextSerialNumber:I

    .line 4342
    const-string/jumbo v4, "version"

    iget v9, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    .line 4343
    invoke-interface {v3, v8, v4, v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    .line 4344
    const-string/jumbo v4, "userTypeConfigVersion"

    iget v9, p0, Lcom/android/server/pm/UserManagerService;->mUserTypeVersion:I

    .line 4345
    invoke-interface {v3, v8, v4, v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Lcom/android/server/pm/UserManagerService;->mUserTypeVersion:I

    .line 4348
    :cond_74
    :goto_74
    invoke-interface {v3}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v4

    move v5, v4

    if-eq v4, v7, :cond_119

    .line 4349
    if-ne v5, v6, :cond_74

    .line 4350
    invoke-interface {v3}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    .line 4351
    .local v4, "name":Ljava/lang/String;
    const-string/jumbo v9, "user"

    invoke-virtual {v4, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e7

    .line 4352
    const-string/jumbo v9, "id"

    invoke-interface {v3, v8, v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    iget v10, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    invoke-direct {p0, v9, v10}, Lcom/android/server/pm/UserManagerService;->readUserLP(II)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v9

    .line 4355
    .local v9, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v9, :cond_e6

    .line 4356
    iget-object v10, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v10
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_9c} :catch_1f
    .catchall {:try_start_43 .. :try_end_9c} :catchall_1c

    .line 4357
    :try_start_9c
    iget-object v11, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    iget-object v12, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v12, v12, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v11, v12, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 4358
    iget v11, p0, Lcom/android/server/pm/UserManagerService;->mNextSerialNumber:I

    if-ltz v11, :cond_b1

    iget v11, p0, Lcom/android/server/pm/UserManagerService;->mNextSerialNumber:I

    iget-object v12, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v12, v12, Landroid/content/pm/UserInfo;->id:I

    if-gt v11, v12, :cond_bb

    :cond_b1
    goto :goto_b4

    .line 4369
    :catchall_b2
    move-exception v6

    goto :goto_e4

    .line 4360
    :goto_b4
    iget-object v11, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v11, v11, Landroid/content/pm/UserInfo;->id:I

    add-int/2addr v11, v7

    iput v11, p0, Lcom/android/server/pm/UserManagerService;->mNextSerialNumber:I

    .line 4362
    :cond_bb
    iget-object v11, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v11}, Landroid/content/pm/UserInfo;->isEphemeral()Z

    move-result v11

    if-eqz v11, :cond_e2

    iget-object v11, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-boolean v11, v11, Landroid/content/pm/UserInfo;->preCreated:Z

    if-nez v11, :cond_e2

    iget-object v11, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v11, v11, Landroid/content/pm/UserInfo;->id:I

    if-eqz v11, :cond_e2

    .line 4365
    iget-object v11, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v11, v11, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p0, v11}, Lcom/android/server/pm/UserManagerService;->addRemovingUserIdLocked(I)V

    .line 4366
    iget-object v11, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iput-boolean v7, v11, Landroid/content/pm/UserInfo;->partial:Z

    .line 4367
    iget-object v11, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v12, v11, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit8 v12, v12, 0x40

    iput v12, v11, Landroid/content/pm/UserInfo;->flags:I

    .line 4369
    :cond_e2
    monitor-exit v10

    goto :goto_e6

    :goto_e4
    monitor-exit v10
    :try_end_e5
    .catchall {:try_start_9c .. :try_end_e5} :catchall_b2

    .end local v0    # "guestRestrictionsArePresentOnUserListXml":Z
    .end local v1    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    .end local v2    # "fin":Ljava/io/FileInputStream;
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    :try_start_e5
    throw v6

    .line 4371
    .end local v9    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v0    # "guestRestrictionsArePresentOnUserListXml":Z
    .restart local v1    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    .restart local v2    # "fin":Ljava/io/FileInputStream;
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    :cond_e6
    :goto_e6
    goto :goto_117

    :cond_e7
    const-string/jumbo v9, "guestRestrictions"

    invoke-virtual {v4, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e6

    .line 4372
    const/4 v0, 0x1

    .line 4373
    :cond_f1
    invoke-interface {v3}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v9

    move v5, v9

    if-eq v9, v7, :cond_117

    const/4 v9, 0x3

    if-eq v5, v9, :cond_117

    .line 4375
    if-ne v5, v6, :cond_f1

    .line 4376
    invoke-interface {v3}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v10, "restrictions"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_117

    .line 4377
    iget-object v9, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    monitor-enter v9
    :try_end_10d
    .catch Ljava/lang/Exception; {:try_start_e5 .. :try_end_10d} :catch_1f
    .catchall {:try_start_e5 .. :try_end_10d} :catchall_1c

    .line 4378
    :try_start_10d
    iget-object v10, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    .line 4379
    invoke-static {v3, v10}, Lcom/android/server/pm/UserRestrictionsUtils;->readRestrictions(Lcom/android/modules/utils/TypedXmlPullParser;Landroid/os/Bundle;)V

    .line 4380
    monitor-exit v9

    goto :goto_117

    :catchall_114
    move-exception v6

    monitor-exit v9
    :try_end_116
    .catchall {:try_start_10d .. :try_end_116} :catchall_114

    .end local v0    # "guestRestrictionsArePresentOnUserListXml":Z
    .end local v1    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    .end local v2    # "fin":Ljava/io/FileInputStream;
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    :try_start_116
    throw v6

    .line 4386
    .end local v4    # "name":Ljava/lang/String;
    .restart local v0    # "guestRestrictionsArePresentOnUserListXml":Z
    .restart local v1    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    .restart local v2    # "fin":Ljava/io/FileInputStream;
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    :cond_117
    :goto_117
    goto/16 :goto_74

    .line 4389
    :cond_119
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->updateUserIds()V

    .line 4390
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->upgradeIfNecessaryLP()V

    .line 4391
    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->updateUsersWithFeatureFlags(Z)V
    :try_end_122
    .catch Ljava/lang/Exception; {:try_start_116 .. :try_end_122} :catch_1f
    .catchall {:try_start_116 .. :try_end_122} :catchall_1c

    .line 4397
    .end local v3    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v5    # "type":I
    nop

    .line 4398
    .end local v2    # "fin":Ljava/io/FileInputStream;
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->close()V

    .line 4400
    .end local v1    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2

    .line 4401
    :try_start_129
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-nez v1, :cond_13f

    .line 4402
    const-string v1, "UserManagerService"

    const-string/jumbo v3, "mUsers is empty, fallback to single user"

    invoke-static {v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4403
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->fallbackToSingleUserLP()V

    goto :goto_13f

    .line 4405
    :catchall_13d
    move-exception v1

    goto :goto_141

    :cond_13f
    :goto_13f
    monitor-exit v2

    .line 4406
    return-void

    .line 4405
    :goto_141
    monitor-exit v2
    :try_end_142
    .catchall {:try_start_129 .. :try_end_142} :catchall_13d

    throw v1

    .line 4392
    .restart local v1    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    .restart local v2    # "fin":Ljava/io/FileInputStream;
    :goto_143
    nop

    .line 4394
    .local v3, "e":Ljava/lang/Exception;
    :try_start_144
    invoke-virtual {v1, v2, v3}, Lcom/android/server/pm/ResilientAtomicFile;->failRead(Ljava/io/FileInputStream;Ljava/lang/Exception;)V

    .line 4395
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->readUserListLP()V
    :try_end_14a
    .catchall {:try_start_144 .. :try_end_14a} :catchall_1c

    .line 4398
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->close()V

    .line 4396
    return-void

    .line 4315
    .end local v2    # "fin":Ljava/io/FileInputStream;
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_14e
    if-eqz v1, :cond_158

    :try_start_150
    invoke-virtual {v1}, Lcom/android/server/pm/ResilientAtomicFile;->close()V
    :try_end_153
    .catchall {:try_start_150 .. :try_end_153} :catchall_154

    goto :goto_158

    :catchall_154
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_158
    :goto_158
    throw v2
.end method

.method private registerStatsCallbacks()V
    .registers 6

    .line 5981
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/StatsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/StatsManager;

    .line 5982
    .local v0, "statsManager":Landroid/app/StatsManager;
    sget-object v1, Lcom/android/internal/util/ConcurrentUtils;->DIRECT_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/pm/UserManagerService;)V

    const/16 v3, 0x27a8

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/app/StatsManager;->setPullAtomCallback(ILandroid/app/StatsManager$PullAtomMetadata;Ljava/util/concurrent/Executor;Landroid/app/StatsManager$StatsPullAtomCallback;)V

    .line 5987
    sget-object v1, Lcom/android/internal/util/ConcurrentUtils;->DIRECT_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/pm/UserManagerService;)V

    const/16 v3, 0x27b0

    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/app/StatsManager;->setPullAtomCallback(ILandroid/app/StatsManager$PullAtomMetadata;Ljava/util/concurrent/Executor;Landroid/app/StatsManager$StatsPullAtomCallback;)V

    .line 5992
    return-void
.end method

.method private removeAllUsersExceptSystemAndPermanentAdminMain()V
    .registers 7

    .line 8052
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8053
    .local v0, "usersToRemove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1

    .line 8054
    :try_start_8
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 8055
    .local v2, "userSize":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_f
    if-ge v3, v2, :cond_2e

    .line 8056
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v4, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 8057
    .local v4, "ui":Landroid/content/pm/UserInfo;
    iget v5, v4, Landroid/content/pm/UserInfo;->id:I

    if-eqz v5, :cond_2b

    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->isNonRemovableMainUser(Landroid/content/pm/UserInfo;)Z

    move-result v5

    if-nez v5, :cond_2b

    .line 8058
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    .line 8061
    .end local v2    # "userSize":I
    .end local v3    # "i":I
    .end local v4    # "ui":Landroid/content/pm/UserInfo;
    :catchall_29
    move-exception v2

    goto :goto_47

    .line 8055
    .restart local v2    # "userSize":I
    .restart local v3    # "i":I
    :cond_2b
    :goto_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_2e
    nop

    .line 8061
    .end local v2    # "userSize":I
    .end local v3    # "i":I
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_8 .. :try_end_30} :catchall_29

    .line 8062
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_34
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/UserInfo;

    .line 8063
    .local v2, "ui":Landroid/content/pm/UserInfo;
    iget v3, v2, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p0, v3}, Lcom/android/server/pm/UserManagerService;->removeUser(I)Z

    .line 8064
    .end local v2    # "ui":Landroid/content/pm/UserInfo;
    goto :goto_34

    .line 8065
    :cond_46
    return-void

    .line 8061
    :goto_47
    :try_start_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_29

    throw v2
.end method

.method private removeUserState(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 6458
    const-string v0, "UserManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Removing user state of user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6462
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/LockPatternUtils;->removeUser(I)V

    .line 6467
    :try_start_1b
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/storage/StorageManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    invoke-virtual {v0, p1}, Landroid/os/storage/StorageManager;->destroyUserStorageKeys(I)V
    :try_end_28
    .catch Ljava/lang/IllegalStateException; {:try_start_1b .. :try_end_28} :catch_29

    .line 6472
    goto :goto_45

    .line 6468
    :catch_29
    move-exception v0

    .line 6470
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "UserManagerService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Destroying storage keys for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " failed, continuing anyway"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6475
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_45
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/pm/PackageManagerService;->cleanUpUser(Lcom/android/server/pm/UserManagerService;I)V

    .line 6478
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserDataPreparer:Lcom/android/server/pm/UserDataPreparer;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/android/server/pm/UserDataPreparer;->destroyUserData(II)V

    .line 6482
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6483
    :try_start_53
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 6484
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mIsUserManaged:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 6485
    monitor-exit v0
    :try_end_5e
    .catchall {:try_start_53 .. :try_end_5e} :catchall_a2

    .line 6486
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    monitor-enter v1

    .line 6487
    :try_start_61
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/UserManagerService$WatchedUserStates;->delete(I)V

    .line 6488
    monitor-exit v1
    :try_end_67
    .catchall {:try_start_61 .. :try_end_67} :catchall_9f

    .line 6489
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6490
    :try_start_6a
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/RestrictionsSet;->remove(I)Z

    .line 6491
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mAppliedUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/RestrictionsSet;->remove(I)Z

    .line 6492
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/RestrictionsSet;->remove(I)Z

    .line 6494
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/RestrictionsSet;->remove(I)Z

    move-result v1

    if-eqz v1, :cond_87

    .line 6495
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->applyUserRestrictionsForAllUsersLR()V

    goto :goto_87

    .line 6497
    :catchall_85
    move-exception v1

    goto :goto_9d

    :cond_87
    :goto_87
    monitor-exit v0
    :try_end_88
    .catchall {:try_start_6a .. :try_end_88} :catchall_85

    .line 6499
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v1

    .line 6500
    :try_start_8b
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->writeUserListLP()V

    .line 6501
    monitor-exit v1
    :try_end_8f
    .catchall {:try_start_8b .. :try_end_8f} :catchall_9a

    .line 6503
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserFile(I)Lcom/android/server/pm/ResilientAtomicFile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/pm/ResilientAtomicFile;->delete()V

    .line 6504
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->updateUserIds()V

    .line 6510
    return-void

    .line 6501
    :catchall_9a
    move-exception v0

    :try_start_9b
    monitor-exit v1
    :try_end_9c
    .catchall {:try_start_9b .. :try_end_9c} :catchall_9a

    throw v0

    .line 6497
    :goto_9d
    :try_start_9d
    monitor-exit v0
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_85

    throw v1

    .line 6488
    :catchall_9f
    move-exception v0

    :try_start_a0
    monitor-exit v1
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_9f

    throw v0

    .line 6485
    :catchall_a2
    move-exception v1

    :try_start_a3
    monitor-exit v0
    :try_end_a4
    .catchall {:try_start_a3 .. :try_end_a4} :catchall_a2

    throw v1
.end method

.method private removeUserUnchecked(I)Z
    .registers 11
    .param p1, "userId"    # I

    .line 6249
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 6252
    .local v0, "ident":J
    :try_start_4
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_6e

    .line 6253
    :try_start_7
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_1e

    .line 6254
    :try_start_a
    const-string/jumbo v4, "removed"

    invoke-direct {p0, p1, v4}, Lcom/android/server/pm/UserManagerService;->getUserRemovabilityLocked(ILjava/lang/String;)I

    move-result v4

    .line 6255
    .local v4, "userRemovability":I
    const/4 v5, 0x3

    if-eq v4, v5, :cond_24

    .line 6256
    invoke-static {v4}, Landroid/os/UserManager;->isRemoveResultSuccessful(I)Z

    move-result v5

    monitor-exit v3
    :try_end_19
    .catchall {:try_start_a .. :try_end_19} :catchall_21

    :try_start_19
    monitor-exit v2
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_1e

    .line 6323
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6256
    return v5

    .line 6270
    .end local v4    # "userRemovability":I
    :catchall_1e
    move-exception v3

    goto/16 :goto_bf

    .line 6261
    :catchall_21
    move-exception v4

    goto/16 :goto_bd

    .line 6258
    .restart local v4    # "userRemovability":I
    :cond_24
    :try_start_24
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v5, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/UserManagerService$UserData;

    .line 6259
    .local v5, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    const-string v6, "UserManagerService"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Removing user "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6260
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserManagerService;->addRemovingUserIdLocked(I)V

    .line 6261
    .end local v4    # "userRemovability":I
    monitor-exit v3
    :try_end_46
    .catchall {:try_start_24 .. :try_end_46} :catchall_21

    .line 6265
    :try_start_46
    iget-object v3, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    const/4 v4, 0x1

    iput-boolean v4, v3, Landroid/content/pm/UserInfo;->partial:Z

    .line 6268
    iget-object v3, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v6, v3, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit8 v6, v6, 0x40

    iput v6, v3, Landroid/content/pm/UserInfo;->flags:I

    .line 6269
    invoke-direct {p0, v5}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 6270
    monitor-exit v2
    :try_end_57
    .catchall {:try_start_46 .. :try_end_57} :catchall_1e

    .line 6272
    :try_start_57
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    const/4 v3, 0x6

    invoke-virtual {v2, p1, v3}, Lcom/android/server/pm/UserJourneyLogger;->logUserJourneyBegin(II)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 6273
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    iget-object v3, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-wide v6, v3, Landroid/content/pm/UserInfo;->creationTime:J

    const/16 v3, 0x9

    invoke-virtual {v2, p1, v3, v6, v7}, Lcom/android/server/pm/UserJourneyLogger;->startSessionForDelayedJourney(IIJ)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;
    :try_end_68
    .catchall {:try_start_57 .. :try_end_68} :catchall_6e

    .line 6277
    :try_start_68
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mAppOpsService:Lcom/android/internal/app/IAppOpsService;

    invoke-interface {v2, p1}, Lcom/android/internal/app/IAppOpsService;->removeUser(I)V
    :try_end_6d
    .catch Landroid/os/RemoteException; {:try_start_68 .. :try_end_6d} :catch_70
    .catchall {:try_start_68 .. :try_end_6d} :catchall_6e

    .line 6280
    goto :goto_79

    .line 6323
    .end local v5    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_6e
    move-exception v2

    goto :goto_c1

    .line 6278
    .restart local v5    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catch_70
    move-exception v2

    nop

    .line 6279
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_72
    const-string v3, "UserManagerService"

    const-string v6, "Unable to notify AppOpsService of removing user."

    invoke-static {v3, v6, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6282
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_79
    iget-object v2, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v2, v2, Landroid/content/pm/UserInfo;->profileGroupId:I

    const/16 v3, -0x2710

    if-eq v2, v3, :cond_98

    iget-object v2, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 6283
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->isProfile()Z

    move-result v2

    if-eqz v2, :cond_98

    .line 6284
    iget-object v2, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v2, v2, Landroid/content/pm/UserInfo;->profileGroupId:I

    iget-object v3, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v3, v3, Landroid/content/pm/UserInfo;->id:I

    iget-object v6, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v6, v6, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v6}, Lcom/android/server/pm/UserManagerService;->sendProfileRemovedBroadcast(IILjava/lang/String;)V
    :try_end_98
    .catchall {:try_start_72 .. :try_end_98} :catchall_6e

    .line 6291
    :cond_98
    const/4 v2, 0x0

    :try_start_99
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v3

    new-instance v6, Lcom/android/server/pm/UserManagerService$6;

    invoke-direct {v6, p0, v5}, Lcom/android/server/pm/UserManagerService$6;-><init>(Lcom/android/server/pm/UserManagerService;Lcom/android/server/pm/UserManagerService$UserData;)V

    invoke-interface {v3, p1, v6}, Landroid/app/IActivityManager;->stopUserWithCallback(ILandroid/app/IStopUserCallback;)I

    move-result v3
    :try_end_a6
    .catch Landroid/os/RemoteException; {:try_start_99 .. :try_end_a6} :catch_af
    .catchall {:try_start_99 .. :try_end_a6} :catchall_6e

    .line 6320
    .local v3, "res":I
    nop

    .line 6321
    if-nez v3, :cond_aa

    goto :goto_ab

    :cond_aa
    move v4, v2

    .line 6323
    :goto_ab
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6321
    return v4

    .line 6317
    .end local v3    # "res":I
    :catch_af
    move-exception v3

    nop

    .line 6318
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_b1
    const-string v4, "UserManagerService"

    const-string v6, "Failed to stop user during removal."

    invoke-static {v4, v6, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b8
    .catchall {:try_start_b1 .. :try_end_b8} :catchall_6e

    .line 6319
    nop

    .line 6323
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6319
    return v2

    .line 6261
    .end local v3    # "e":Landroid/os/RemoteException;
    .end local v5    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_bd
    :try_start_bd
    monitor-exit v3
    :try_end_be
    .catchall {:try_start_bd .. :try_end_be} :catchall_21

    .end local v0    # "ident":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_be
    throw v4

    .line 6270
    .restart local v0    # "ident":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_bf
    monitor-exit v2
    :try_end_c0
    .catchall {:try_start_be .. :try_end_c0} :catchall_1e

    .end local v0    # "ident":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_c0
    throw v3
    :try_end_c1
    .catchall {:try_start_c0 .. :try_end_c1} :catchall_6e

    .line 6323
    .restart local v0    # "ident":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_c1
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6324
    throw v2
.end method

.method private removeUserWithProfilesUnchecked(I)Z
    .registers 12
    .param p1, "userId"    # I

    .line 6177
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6178
    :try_start_3
    const-string/jumbo v1, "removed"

    invoke-direct {p0, p1, v1}, Lcom/android/server/pm/UserManagerService;->getUserRemovabilityLocked(ILjava/lang/String;)I

    move-result v1

    .line 6179
    .local v1, "userRemovability":I
    const/4 v2, 0x3

    if-eq v1, v2, :cond_16

    .line 6180
    invoke-static {v1}, Landroid/os/UserManager;->isRemoveResultSuccessful(I)Z

    move-result v2

    monitor-exit v0

    return v2

    .line 6186
    .end local v1    # "userRemovability":I
    :catchall_13
    move-exception v1

    goto/16 :goto_d0

    .line 6182
    .restart local v1    # "userRemovability":I
    :cond_16
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/UserManagerService$UserData;

    .line 6183
    .local v2, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isProfile()Z

    move-result v3

    .line 6184
    .local v3, "isProfile":Z
    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_29

    :goto_28
    goto :goto_2e

    :cond_29
    invoke-direct {p0, p1, v4, v5, v5}, Lcom/android/server/pm/UserManagerService;->getProfileIdsLU(ILjava/lang/String;ZZ)Landroid/util/IntArray;

    move-result-object v4

    goto :goto_28

    :goto_2e
    move-object v1, v4

    .line 6186
    .local v1, "profileIds":Landroid/util/IntArray;
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_13

    .line 6188
    if-nez v3, :cond_cb

    .line 6189
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentAndTargetUserIds()Landroid/util/Pair;

    move-result-object v0

    .line 6190
    .local v0, "currentAndTargetUserIds":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    iget-object v4, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne p1, v4, :cond_48

    .line 6191
    const-string v4, "UserManagerService"

    const-string v6, "Current user cannot be removed."

    invoke-static {v4, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6192
    return v5

    .line 6194
    :cond_48
    iget-object v4, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne p1, v4, :cond_5a

    .line 6195
    const-string v4, "UserManagerService"

    const-string v6, "Target user of an ongoing user switch cannot be removed."

    invoke-static {v4, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6196
    return v5

    .line 6198
    :cond_5a
    invoke-virtual {v1}, Landroid/util/IntArray;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .local v4, "i":I
    :goto_60
    if-ltz v4, :cond_cb

    .line 6199
    invoke-virtual {v1, v4}, Landroid/util/IntArray;->get(I)I

    move-result v5

    .line 6200
    .local v5, "profileId":I
    if-ne v5, p1, :cond_69

    .line 6202
    goto :goto_c8

    .line 6204
    :cond_69
    const-string v6, "UserManagerService"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "removing profile:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " associated with user:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6206
    invoke-direct {p0, v5}, Lcom/android/server/pm/UserManagerService;->removeUserUnchecked(I)Z

    move-result v6

    if-nez v6, :cond_c8

    .line 6211
    const-string v6, "UserManagerService"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unable to immediately remove profile "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "associated with user "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ". User is set as ephemeral and will be removed on user switch or reboot."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6214
    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v6

    .line 6215
    :try_start_b4
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v7

    .line 6216
    .local v7, "profileData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v8, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v9, v8, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit16 v9, v9, 0x100

    iput v9, v8, Landroid/content/pm/UserInfo;->flags:I

    .line 6218
    invoke-direct {p0, v7}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 6219
    .end local v7    # "profileData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v6

    goto :goto_c8

    :catchall_c5
    move-exception v7

    monitor-exit v6
    :try_end_c7
    .catchall {:try_start_b4 .. :try_end_c7} :catchall_c5

    throw v7

    .line 6198
    .end local v5    # "profileId":I
    :cond_c8
    :goto_c8
    add-int/lit8 v4, v4, -0x1

    goto :goto_60

    .line 6224
    .end local v0    # "currentAndTargetUserIds":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .end local v4    # "i":I
    :cond_cb
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->removeUserUnchecked(I)Z

    move-result v0

    return v0

    .line 6186
    .end local v1    # "profileIds":Landroid/util/IntArray;
    .end local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v3    # "isProfile":Z
    :goto_d0
    :try_start_d0
    monitor-exit v0
    :try_end_d1
    .catchall {:try_start_d0 .. :try_end_d1} :catchall_13

    throw v1
.end method

.method private scanNextAvailableIdLocked()I
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .line 7041
    const/16 v0, 0xa

    .local v0, "i":I
    :goto_2
    const/16 v1, 0x53e1

    if-ge v0, v1, :cond_1a

    .line 7042
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v1

    if-gez v1, :cond_17

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v1

    if-nez v1, :cond_17

    .line 7043
    return v0

    .line 7041
    :cond_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1a
    nop

    .line 7046
    .end local v0    # "i":I
    const/4 v0, -0x1

    return v0
.end method

.method private scheduleWriteUser(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 4839
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 4840
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 4841
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 4843
    .end local v0    # "msg":Landroid/os/Message;
    :cond_1e
    return-void
.end method

.method private scheduleWriteUserList()V
    .registers 5

    .line 4827
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_16

    .line 4828
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 4829
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 4831
    .end local v0    # "msg":Landroid/os/Message;
    :cond_16
    return-void
.end method

.method private sendManagedProfileRemovedBroadcast(II)V
    .registers 7
    .param p1, "parentUserId"    # I
    .param p2, "removedUserId"    # I

    .line 6556
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MANAGED_PROFILE_REMOVED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6557
    .local v0, "managedProfileIntent":Landroid/content/Intent;
    const-string v1, "android.intent.extra.USER"

    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 6558
    const-string v1, "android.intent.extra.user_handle"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 6559
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 6560
    .local v1, "parentHandle":Landroid/os/UserHandle;
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getDevicePolicyManagerInternal()Landroid/app/admin/DevicePolicyManagerInternal;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v1, v3}, Landroid/app/admin/DevicePolicyManagerInternal;->broadcastIntentToManifestReceivers(Landroid/content/Intent;Landroid/os/UserHandle;Z)V

    .line 6562
    const/high16 v2, 0x50000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6564
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v1, v3}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 6566
    return-void
.end method

.method private sendProfileAddedBroadcast(II)V
    .registers 5
    .param p1, "parentUserId"    # I
    .param p2, "addedUserId"    # I

    .line 6518
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.PROFILE_ADDED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/pm/UserManagerService;->sendProfileBroadcast(Landroid/content/Intent;II)V

    .line 6521
    return-void
.end method

.method private sendProfileBroadcast(Landroid/content/Intent;II)V
    .registers 7
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "parentUserId"    # I
    .param p3, "userId"    # I

    .line 6548
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 6549
    .local v0, "parentHandle":Landroid/os/UserHandle;
    const-string v1, "android.intent.extra.USER"

    invoke-static {p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 6550
    const/high16 v1, 0x50000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6552
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 6553
    return-void
.end method

.method private sendProfileRemovedBroadcast(IILjava/lang/String;)V
    .registers 6
    .param p1, "parentUserId"    # I
    .param p2, "removedUserId"    # I
    .param p3, "userType"    # Ljava/lang/String;

    .line 6538
    const-string v0, "android.os.usertype.profile.MANAGED"

    invoke-static {p3, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 6539
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->sendManagedProfileRemovedBroadcast(II)V

    .line 6541
    :cond_b
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.PROFILE_REMOVED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/pm/UserManagerService;->sendProfileBroadcast(Landroid/content/Intent;II)V

    .line 6544
    return-void
.end method

.method private sendUserInfoChangedBroadcast(I)V
    .registers 5
    .param p1, "userId"    # I

    .line 3181
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.USER_INFO_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3182
    .local v0, "changedIntent":Landroid/content/Intent;
    const-string v1, "android.intent.extra.user_handle"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3183
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3184
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 3185
    return-void
.end method

.method private setDefaultCrossProfileIntentFilters(ILcom/android/server/pm/UserTypeDetails;Landroid/os/Bundle;I)V
    .registers 27
    .param p1, "profileUserId"    # I
    .param p2, "profileDetails"    # Lcom/android/server/pm/UserTypeDetails;
    .param p3, "profileRestrictions"    # Landroid/os/Bundle;
    .param p4, "parentUserId"    # I

    .line 5779
    move-object/from16 v0, p0

    if-eqz p2, :cond_82

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/UserTypeDetails;->isProfile()Z

    move-result v1

    if-nez v1, :cond_e

    move-object/from16 v4, p3

    goto/16 :goto_84

    .line 5782
    :cond_e
    nop

    .line 5783
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/UserTypeDetails;->getDefaultCrossProfileIntentFilters()Ljava/util/List;

    move-result-object v1

    .line 5784
    .local v1, "filters":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/DefaultCrossProfileIntentFilter;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 5785
    return-void

    .line 5789
    :cond_1a
    nop

    .line 5790
    const-string/jumbo v2, "no_sharing_into_profile"

    const/4 v3, 0x0

    move-object/from16 v4, p3

    invoke-virtual {v4, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 5793
    .local v2, "disallowSharingIntoProfile":Z
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/UserTypeDetails;->getDefaultCrossProfileIntentFilters()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 5794
    .local v3, "size":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2e
    if-ge v5, v3, :cond_80

    .line 5795
    nop

    .line 5796
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/UserTypeDetails;->getDefaultCrossProfileIntentFilters()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/pm/DefaultCrossProfileIntentFilter;

    .line 5797
    .local v6, "filter":Lcom/android/server/pm/DefaultCrossProfileIntentFilter;
    if-eqz v2, :cond_42

    iget-boolean v7, v6, Lcom/android/server/pm/DefaultCrossProfileIntentFilter;->letsPersonalDataIntoProfile:Z

    if-eqz v7, :cond_42

    .line 5798
    goto :goto_7d

    .line 5800
    :cond_42
    iget v7, v6, Lcom/android/server/pm/DefaultCrossProfileIntentFilter;->direction:I

    if-nez v7, :cond_60

    .line 5801
    iget-object v8, v0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v7}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v9

    iget-object v10, v6, Lcom/android/server/pm/DefaultCrossProfileIntentFilter;->filter:Lcom/android/server/pm/WatchedIntentFilter;

    iget-object v7, v0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 5802
    invoke-virtual {v7}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v11

    iget v14, v6, Lcom/android/server/pm/DefaultCrossProfileIntentFilter;->flags:I

    .line 5801
    move/from16 v12, p1

    move/from16 v13, p4

    invoke-virtual/range {v8 .. v14}, Lcom/android/server/pm/PackageManagerService;->addCrossProfileIntentFilter(Lcom/android/server/pm/Computer;Lcom/android/server/pm/WatchedIntentFilter;Ljava/lang/String;III)V

    goto :goto_7d

    .line 5805
    :cond_60
    iget-object v15, v0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v7}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v16

    iget-object v7, v6, Lcom/android/server/pm/DefaultCrossProfileIntentFilter;->filter:Lcom/android/server/pm/WatchedIntentFilter;

    iget-object v8, v0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 5806
    invoke-virtual {v8}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v18

    iget v8, v6, Lcom/android/server/pm/DefaultCrossProfileIntentFilter;->flags:I

    .line 5805
    move-object/from16 v17, v7

    move/from16 v19, p4

    move/from16 v20, p1

    move/from16 v21, v8

    invoke-virtual/range {v15 .. v21}, Lcom/android/server/pm/PackageManagerService;->addCrossProfileIntentFilter(Lcom/android/server/pm/Computer;Lcom/android/server/pm/WatchedIntentFilter;Ljava/lang/String;III)V

    .line 5794
    .end local v6    # "filter":Lcom/android/server/pm/DefaultCrossProfileIntentFilter;
    :goto_7d
    add-int/lit8 v5, v5, 0x1

    goto :goto_2e

    :cond_80
    nop

    .line 5810
    .end local v5    # "i":I
    return-void

    .line 5779
    .end local v1    # "filters":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/DefaultCrossProfileIntentFilter;>;"
    .end local v2    # "disallowSharingIntoProfile":Z
    .end local v3    # "size":I
    :cond_82
    move-object/from16 v4, p3

    .line 5780
    :goto_84
    return-void
.end method

.method private setDevicePolicyUserRestrictionsInner(ILandroid/os/Bundle;Lcom/android/server/pm/RestrictionsSet;Z)V
    .registers 13
    .param p1, "originatingUserId"    # I
    .param p2, "global"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "local"    # Lcom/android/server/pm/RestrictionsSet;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "isDeviceOwner"    # Z

    .line 3313
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3314
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v1}, Lcom/android/server/pm/RestrictionsSet;->getUserIds()Landroid/util/IntArray;

    move-result-object v1

    .line 3316
    .local v1, "updatedUserIds":Landroid/util/IntArray;
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v2}, Lcom/android/server/pm/RestrictionsSet;->removeAllRestrictions()V

    .line 3317
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v2}, Lcom/android/server/pm/RestrictionsSet;->removeAllRestrictions()V

    .line 3319
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    const/4 v3, -0x1

    invoke-virtual {v2, v3, p2}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z

    .line 3321
    invoke-virtual {p3}, Lcom/android/server/pm/RestrictionsSet;->getUserIds()Landroid/util/IntArray;

    move-result-object v2

    .line 3322
    .local v2, "localUserIds":Landroid/util/IntArray;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1e
    invoke-virtual {v2}, Landroid/util/IntArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_39

    .line 3323
    invoke-virtual {v2, v4}, Landroid/util/IntArray;->get(I)I

    move-result v5

    .line 3324
    .local v5, "userId":I
    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 3325
    invoke-virtual {p3, v5}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v7

    .line 3324
    invoke-virtual {v6, v5, v7}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z

    .line 3326
    invoke-virtual {v1, v5}, Landroid/util/IntArray;->add(I)V

    .line 3322
    .end local v5    # "userId":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 3336
    .end local v1    # "updatedUserIds":Landroid/util/IntArray;
    .end local v2    # "localUserIds":Landroid/util/IntArray;
    .end local v4    # "i":I
    :catchall_37
    move-exception v1

    goto :goto_58

    .line 3322
    .restart local v1    # "updatedUserIds":Landroid/util/IntArray;
    .restart local v2    # "localUserIds":Landroid/util/IntArray;
    .restart local v4    # "i":I
    :cond_39
    nop

    .line 3329
    .end local v4    # "i":I
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->applyUserRestrictionsForAllUsersLR()V

    .line 3330
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_3e
    invoke-virtual {v1}, Landroid/util/IntArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_55

    .line 3331
    invoke-virtual {v1, v4}, Landroid/util/IntArray;->get(I)I

    move-result v5

    if-ne v5, v3, :cond_4b

    .line 3332
    goto :goto_52

    .line 3334
    :cond_4b
    invoke-virtual {v1, v4}, Landroid/util/IntArray;->get(I)I

    move-result v5

    invoke-direct {p0, v5}, Lcom/android/server/pm/UserManagerService;->applyUserRestrictionsLR(I)V

    .line 3330
    :goto_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_3e

    :cond_55
    nop

    .line 3336
    .end local v1    # "updatedUserIds":Landroid/util/IntArray;
    .end local v2    # "localUserIds":Landroid/util/IntArray;
    .end local v4    # "i":I
    monitor-exit v0

    .line 3337
    return-void

    .line 3336
    :goto_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_3 .. :try_end_59} :catchall_37

    throw v1
.end method

.method private setLastEnteredForegroundTimeToNow(Lcom/android/server/pm/UserManagerService$UserData;)V
    .registers 4
    .param p1, "userData"    # Lcom/android/server/pm/UserManagerService$UserData;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 7179
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/server/pm/UserManagerService$UserData;->mLastEnteredForegroundTimeMillis:J

    .line 7180
    iget-object v0, p1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v0, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->scheduleWriteUser(I)V

    .line 7181
    return-void
.end method

.method private setQuietModeEnabled(IZLandroid/content/IntentSender;Ljava/lang/String;)V
    .registers 11
    .param p1, "userId"    # I
    .param p2, "enableQuietMode"    # Z
    .param p3, "target"    # Landroid/content/IntentSender;
    .param p4, "callingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1928
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1929
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 1930
    .local v1, "profile":Landroid/content/pm/UserInfo;
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getProfileParentLU(I)Landroid/content/pm/UserInfo;

    move-result-object v2

    .line 1932
    .local v2, "parent":Landroid/content/pm/UserInfo;
    if-eqz v1, :cond_c5

    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isProfile()Z

    move-result v3

    if-eqz v3, :cond_c5

    .line 1935
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result v3

    if-eqz v3, :cond_1b

    if-nez p2, :cond_1c

    :cond_1b
    goto :goto_3b

    .line 1936
    :cond_1c
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "User "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " cannot be set to quiet mode"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    .end local p2    # "enableQuietMode":Z
    .end local p3    # "target":Landroid/content/IntentSender;
    .end local p4    # "callingPackage":Ljava/lang/String;
    throw v3

    .line 1944
    .end local v1    # "profile":Landroid/content/pm/UserInfo;
    .end local v2    # "parent":Landroid/content/pm/UserInfo;
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    .restart local p2    # "enableQuietMode":Z
    .restart local p3    # "target":Landroid/content/IntentSender;
    .restart local p4    # "callingPackage":Ljava/lang/String;
    :catchall_38
    move-exception v1

    goto/16 :goto_e1

    .line 1938
    .restart local v1    # "profile":Landroid/content/pm/UserInfo;
    .restart local v2    # "parent":Landroid/content/pm/UserInfo;
    :goto_3b
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isQuietModeEnabled()Z

    move-result v3

    if-ne v3, p2, :cond_59

    .line 1939
    const-string v3, "UserManagerService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Quiet mode is already "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1940
    monitor-exit v0

    return-void

    .line 1942
    :cond_59
    iget v3, v1, Landroid/content/pm/UserInfo;->flags:I

    xor-int/lit16 v3, v3, 0x80

    iput v3, v1, Landroid/content/pm/UserInfo;->flags:I

    .line 1943
    iget v3, v1, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v3}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v3

    .line 1944
    .local v3, "profileUserData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v0
    :try_end_66
    .catchall {:try_start_3 .. :try_end_66} :catchall_38

    .line 1945
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v4

    .line 1946
    :try_start_69
    invoke-direct {p0, v3}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 1947
    monitor-exit v4
    :try_end_6d
    .catchall {:try_start_69 .. :try_end_6d} :catchall_c2

    .line 1950
    if-eqz p2, :cond_80

    .line 1951
    :try_start_6f
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->stopUserForQuietMode(I)V

    .line 1952
    const-class v0, Landroid/app/ActivityManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManagerInternal;

    .line 1953
    invoke-virtual {v0, p1}, Landroid/app/ActivityManagerInternal;->killForegroundAppsForUser(I)V

    goto :goto_91

    .line 1960
    :catch_7e
    move-exception v0

    goto :goto_92

    .line 1955
    :cond_80
    if-eqz p3, :cond_88

    .line 1956
    new-instance v0, Lcom/android/server/pm/UserManagerService$DisableQuietModeUserUnlockedCallback;

    invoke-direct {v0, p0, p3}, Lcom/android/server/pm/UserManagerService$DisableQuietModeUserUnlockedCallback;-><init>(Lcom/android/server/pm/UserManagerService;Landroid/content/IntentSender;)V

    goto :goto_89

    .line 1957
    :cond_88
    const/4 v0, 0x0

    :goto_89
    nop

    .line 1958
    .local v0, "callback":Landroid/os/IProgressListener;
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v4

    invoke-interface {v4, p1, v0}, Landroid/app/IActivityManager;->startProfileWithListener(ILandroid/os/IProgressListener;)Z
    :try_end_91
    .catch Landroid/os/RemoteException; {:try_start_6f .. :try_end_91} :catch_7e

    .line 1963
    .end local v0    # "callback":Landroid/os/IProgressListener;
    :goto_91
    goto :goto_96

    .line 1960
    :goto_92
    nop

    .line 1962
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    .line 1965
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_96
    invoke-direct {p0, p1, p2, p4}, Lcom/android/server/pm/UserManagerService;->logQuietModeEnabled(IZLjava/lang/String;)V

    .line 1968
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->allowPrivateProfile()Z

    move-result v0

    if-eqz v0, :cond_ad

    .line 1969
    invoke-static {}, Landroid/multiuser/Flags;->enablePrivateSpaceFeatures()Z

    move-result v0

    if-eqz v0, :cond_ad

    .line 1970
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    const/4 v4, 0x0

    invoke-direct {p0, v1, v0, p2, v4}, Lcom/android/server/pm/UserManagerService;->broadcastProfileAvailabilityChanges(Landroid/content/pm/UserInfo;Landroid/os/UserHandle;ZZ)V

    .line 1974
    :cond_ad
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v0

    if-nez v0, :cond_b9

    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result v0

    if-eqz v0, :cond_c1

    .line 1975
    :cond_b9
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    const/4 v4, 0x1

    invoke-direct {p0, v1, v0, p2, v4}, Lcom/android/server/pm/UserManagerService;->broadcastProfileAvailabilityChanges(Landroid/content/pm/UserInfo;Landroid/os/UserHandle;ZZ)V

    .line 1978
    :cond_c1
    return-void

    .line 1947
    :catchall_c2
    move-exception v0

    :try_start_c3
    monitor-exit v4
    :try_end_c4
    .catchall {:try_start_c3 .. :try_end_c4} :catchall_c2

    throw v0

    .line 1933
    .end local v3    # "profileUserData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_c5
    :try_start_c5
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "User "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " is not a profile"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    .end local p2    # "enableQuietMode":Z
    .end local p3    # "target":Landroid/content/IntentSender;
    .end local p4    # "callingPackage":Ljava/lang/String;
    throw v3

    .line 1944
    .end local v1    # "profile":Landroid/content/pm/UserInfo;
    .end local v2    # "parent":Landroid/content/pm/UserInfo;
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    .restart local p2    # "enableQuietMode":Z
    .restart local p3    # "target":Landroid/content/IntentSender;
    .restart local p4    # "callingPackage":Ljava/lang/String;
    :goto_e1
    monitor-exit v0
    :try_end_e2
    .catchall {:try_start_c5 .. :try_end_e2} :catchall_38

    throw v1
.end method

.method private setSeedAccountDataNoChecks(ILjava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;Z)V
    .registers 12
    .param p1, "userId"    # I
    .param p2, "accountName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "accountType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "accountOptions"    # Landroid/os/PersistableBundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "persist"    # Z

    .line 7069
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 7071
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_25

    .line 7072
    :try_start_6
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v2

    .line 7073
    .local v2, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v2, :cond_29

    .line 7074
    const-string v3, "UserManagerService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No such user for settings seed data u="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 7075
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_6 .. :try_end_23} :catchall_27

    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_25

    return-void

    .line 7090
    .end local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_25
    move-exception v1

    goto :goto_4f

    .line 7086
    :catchall_27
    move-exception v2

    goto :goto_4d

    .line 7077
    .restart local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_29
    const/16 v3, 0x1f4

    :try_start_2b
    invoke-direct {p0, p2, v3}, Lcom/android/server/pm/UserManagerService;->truncateString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountName:Ljava/lang/String;

    .line 7079
    invoke-direct {p0, p3, v3}, Lcom/android/server/pm/UserManagerService;->truncateString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountType:Ljava/lang/String;

    .line 7081
    if-eqz p4, :cond_43

    const/16 v3, 0x3e8

    invoke-virtual {p4, v3}, Landroid/os/PersistableBundle;->isBundleContentsWithinLengthLimit(I)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 7083
    iput-object p4, v2, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountOptions:Landroid/os/PersistableBundle;

    .line 7085
    :cond_43
    iput-boolean p5, v2, Lcom/android/server/pm/UserManagerService$UserData;->persistSeedData:Z

    .line 7086
    monitor-exit v1
    :try_end_46
    .catchall {:try_start_2b .. :try_end_46} :catchall_27

    .line 7087
    if-eqz p5, :cond_4b

    .line 7088
    :try_start_48
    invoke-direct {p0, v2}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 7090
    .end local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_25

    .line 7091
    return-void

    .line 7086
    :goto_4d
    :try_start_4d
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_27

    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    .end local p2    # "accountName":Ljava/lang/String;
    .end local p3    # "accountType":Ljava/lang/String;
    .end local p4    # "accountOptions":Landroid/os/PersistableBundle;
    .end local p5    # "persist":Z
    :try_start_4e
    throw v2

    .line 7090
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    .restart local p2    # "accountName":Ljava/lang/String;
    .restart local p3    # "accountType":Ljava/lang/String;
    .restart local p4    # "accountOptions":Landroid/os/PersistableBundle;
    .restart local p5    # "persist":Z
    :goto_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4e .. :try_end_50} :catchall_25

    throw v1
.end method

.method private setUserEphemeralUnchecked(I)I
    .registers 6
    .param p1, "userId"    # I

    .line 3149
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3151
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_13

    .line 3152
    :try_start_6
    const-string/jumbo v2, "set as ephemeral"

    invoke-direct {p0, p1, v2}, Lcom/android/server/pm/UserManagerService;->getUserRemovabilityLocked(ILjava/lang/String;)I

    move-result v2

    .line 3153
    .local v2, "userRemovability":I
    const/4 v3, 0x3

    if-eq v2, v3, :cond_17

    .line 3154
    monitor-exit v1
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_15

    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_13

    return v2

    .line 3160
    .end local v2    # "userRemovability":I
    :catchall_13
    move-exception v1

    goto :goto_44

    .line 3157
    :catchall_15
    move-exception v2

    goto :goto_42

    .line 3156
    .restart local v2    # "userRemovability":I
    :cond_17
    :try_start_17
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    move-object v2, v3

    .line 3157
    .local v2, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v1
    :try_end_21
    .catchall {:try_start_17 .. :try_end_21} :catchall_15

    .line 3158
    :try_start_21
    iget-object v1, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v3, v1, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit16 v3, v3, 0x100

    iput v3, v1, Landroid/content/pm/UserInfo;->flags:I

    .line 3159
    invoke-direct {p0, v2}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 3160
    .end local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_21 .. :try_end_2d} :catchall_13

    .line 3161
    const-string v0, "UserManagerService"

    const-string v1, "User %d is set ephemeral and will be removed on user switch or reboot."

    .line 3162
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 3161
    invoke-static {v1, v2}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3163
    const/4 v0, 0x1

    return v0

    .line 3157
    :goto_42
    :try_start_42
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_15

    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_43
    throw v2

    .line 3160
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_43 .. :try_end_45} :catchall_13

    throw v1
.end method

.method private setUserNonEphemeralUnchecked(I)Z
    .registers 9
    .param p1, "userId"    # I

    .line 3120
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3122
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_27

    .line 3123
    :try_start_6
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/UserManagerService$UserData;

    .line 3124
    .local v2, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    const/4 v3, 0x0

    if-nez v2, :cond_2b

    .line 3125
    const-string v4, "UserManagerService"

    const-string v5, "Cannot set user %d non-ephemeral, invalid user id provided."

    .line 3126
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 3125
    invoke-static {v5, v6}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3127
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_6 .. :try_end_25} :catchall_29

    :try_start_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_27

    return v3

    .line 3144
    .end local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_27
    move-exception v1

    goto :goto_65

    .line 3141
    :catchall_29
    move-exception v2

    goto :goto_63

    .line 3129
    .restart local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_2b
    :try_start_2b
    iget-object v4, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isEphemeral()Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_37

    .line 3130
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_29

    :try_start_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_27

    return v5

    .line 3133
    :cond_37
    :try_start_37
    iget-object v4, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v4, v4, Landroid/content/pm/UserInfo;->flags:I

    and-int/lit16 v4, v4, 0x2000

    if-eqz v4, :cond_55

    .line 3137
    const-string v4, "UserManagerService"

    const-string v5, "User %d can not be changed to non-ephemeral because it was set ephemeral on create."

    .line 3138
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 3137
    invoke-static {v5, v6}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3139
    monitor-exit v1
    :try_end_53
    .catchall {:try_start_37 .. :try_end_53} :catchall_29

    :try_start_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_27

    return v3

    .line 3141
    :cond_55
    :try_start_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_29

    .line 3142
    :try_start_56
    iget-object v1, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v3, v1, Landroid/content/pm/UserInfo;->flags:I

    and-int/lit16 v3, v3, -0x101

    iput v3, v1, Landroid/content/pm/UserInfo;->flags:I

    .line 3143
    invoke-direct {p0, v2}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 3144
    .end local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v0
    :try_end_62
    .catchall {:try_start_56 .. :try_end_62} :catchall_27

    .line 3145
    return v5

    .line 3141
    :goto_63
    :try_start_63
    monitor-exit v1
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_29

    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_64
    throw v2

    .line 3144
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_65
    monitor-exit v0
    :try_end_66
    .catchall {:try_start_64 .. :try_end_66} :catchall_27

    throw v1
.end method

.method private showConfirmCredentialToDisableQuietMode(ILandroid/content/IntentSender;Ljava/lang/String;)V
    .registers 11
    .param p1, "userId"    # I
    .param p2, "target"    # Landroid/content/IntentSender;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "callingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 2038
    invoke-static {}, Landroid/app/admin/flags/Flags;->quietModeCredentialBugFix()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 2039
    invoke-static {}, Landroid/multiuser/Flags;->restrictQuietModeCredentialBugFixToManagedProfiles()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 2040
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 2044
    :cond_16
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    monitor-enter v0

    .line 2045
    :try_start_19
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    const/4 v2, -0x1

    invoke-virtual {v1, p1, v2}, Lcom/android/server/pm/UserManagerService$WatchedUserStates;->get(II)I

    move-result v1

    .line 2046
    .local v1, "state":I
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_19 .. :try_end_21} :catchall_40

    .line 2047
    if-eq v1, v2, :cond_43

    .line 2048
    const-string v0, "UserManagerService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "showConfirmCredentialToDisableQuietMode() called too early, managed user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " is still alive."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2051
    return-void

    .line 2046
    .end local v1    # "state":I
    :catchall_40
    move-exception v1

    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    throw v1

    .line 2056
    :cond_43
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "keyguard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 2061
    .local v0, "km":Landroid/app/KeyguardManager;
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p1}, Landroid/app/KeyguardManager;->createConfirmDeviceCredentialIntent(Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)Landroid/content/Intent;

    move-result-object v1

    .line 2062
    .local v1, "unlockIntent":Landroid/content/Intent;
    if-nez v1, :cond_56

    .line 2063
    return-void

    .line 2065
    :cond_56
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.android.server.pm.DISABLE_QUIET_MODE_AFTER_UNLOCK"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2067
    .local v2, "callBackIntent":Landroid/content/Intent;
    if-eqz p2, :cond_64

    .line 2068
    const-string v3, "android.intent.extra.INTENT"

    invoke-virtual {v2, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 2070
    :cond_64
    const-string v3, "android.intent.extra.USER_ID"

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2071
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 2072
    const-string v3, "android.intent.extra.PACKAGE_NAME"

    invoke-virtual {v2, v3, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2073
    const/high16 v3, 0x10000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2074
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    const/high16 v5, 0x54000000

    invoke-static {v3, v4, v2, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 2083
    .local v3, "pendingIntent":Landroid/app/PendingIntent;
    const-string v4, "android.intent.extra.INTENT"

    invoke-virtual {v3}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 2084
    const/high16 v4, 0x10800000

    invoke-virtual {v1, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 2086
    invoke-static {}, Landroid/multiuser/Flags;->enablePrivateSpaceFeatures()Z

    move-result v4

    if-eqz v4, :cond_bf

    invoke-static {}, Landroid/multiuser/Flags;->usePrivateSpaceIconInBiometricPrompt()Z

    move-result v4

    if-eqz v4, :cond_bf

    .line 2087
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isPrivateProfile()Z

    move-result v4

    if-eqz v4, :cond_bf

    .line 2088
    const-string v4, "custom_logo_res_id"

    const v5, 0x108096c

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2090
    const-string v4, "custom_logo_description"

    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 2091
    const v6, 0x104088f

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 2090
    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2093
    :cond_bf
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 2094
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getProfileParentIdUnchecked(I)I

    move-result v5

    invoke-static {v5}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v5

    .line 2093
    invoke-virtual {v4, v1, v5}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 2095
    return-void
.end method

.method private someUserHasAccountNoChecks(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .param p1, "accountName"    # Ljava/lang/String;
    .param p2, "accountType"    # Ljava/lang/String;

    .line 7167
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_22

    .line 7171
    :cond_d
    new-instance v0, Landroid/accounts/Account;

    invoke-direct {v0, p1, p2}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 7173
    .local v0, "account":Landroid/accounts/Account;
    new-instance v1, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, v0, p1, p2}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/pm/UserManagerService;Landroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 7168
    .end local v0    # "account":Landroid/accounts/Account;
    :goto_22
    const/4 v0, 0x0

    return v0
.end method

.method private someUserHasSeedAccountNoChecks(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9
    .param p1, "accountName"    # Ljava/lang/String;
    .param p2, "accountType"    # Ljava/lang/String;

    .line 7141
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 7142
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 7143
    .local v1, "userSize":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v1, :cond_4c

    .line 7144
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    .line 7145
    .local v3, "data":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isInitialized()Z

    move-result v4

    if-eqz v4, :cond_1d

    goto :goto_49

    .line 7146
    :cond_1d
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget-object v5, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v5, v5, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v4, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    if-eqz v4, :cond_2a

    goto :goto_49

    .line 7147
    :cond_2a
    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountName:Ljava/lang/String;

    if-eqz v4, :cond_49

    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountName:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_37

    .line 7148
    goto :goto_49

    .line 7150
    :cond_37
    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountType:Ljava/lang/String;

    if-eqz v4, :cond_49

    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountType:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_44

    .line 7151
    goto :goto_49

    .line 7153
    :cond_44
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 7155
    .end local v1    # "userSize":I
    .end local v2    # "i":I
    .end local v3    # "data":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_47
    move-exception v1

    goto :goto_50

    .line 7143
    .restart local v1    # "userSize":I
    .restart local v2    # "i":I
    :cond_49
    :goto_49
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_4c
    nop

    .line 7155
    .end local v1    # "userSize":I
    .end local v2    # "i":I
    monitor-exit v0

    .line 7156
    const/4 v0, 0x0

    return v0

    .line 7155
    :goto_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_3 .. :try_end_51} :catchall_47

    throw v1
.end method

.method private startCommunalProfile()V
    .registers 6

    .line 1154
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getCommunalProfileIdUnchecked()I

    move-result v0

    .line 1155
    .local v0, "communalProfileId":I
    const/16 v1, -0x2710

    const-string v2, "UserManagerService"

    if-eq v0, v1, :cond_2f

    .line 1156
    const-string v1, "Starting the Communal Profile"

    invoke-static {v2, v1}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1157
    const/4 v1, 0x0

    .line 1159
    .local v1, "started":Z
    :try_start_10
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v3

    invoke-interface {v3, v0}, Landroid/app/IActivityManager;->startProfile(I)Z

    move-result v3
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1a

    move v1, v3

    .line 1163
    goto :goto_1e

    .line 1160
    :catch_1a
    move-exception v3

    .line 1162
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    .line 1164
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1e
    if-nez v1, :cond_2e

    .line 1165
    nop

    .line 1166
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 1165
    const-string v4, "Failed to start communal profile userId=%d"

    invoke-static {v2, v4, v3}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1168
    .end local v1    # "started":Z
    :cond_2e
    goto :goto_34

    .line 1169
    :cond_2f
    const-string v1, "Cannot start Communal Profile because there isn\'t one"

    invoke-static {v2, v1}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1171
    :goto_34
    return-void
.end method

.method private stopUserForQuietMode(I)V
    .registers 4
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1981
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->allowPrivateProfile()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    .line 1982
    invoke-static {}, Landroid/multiuser/Flags;->enableBiometricsToUnlockPrivateSpace()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1983
    invoke-static {}, Landroid/multiuser/Flags;->enablePrivateSpaceFeatures()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1986
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v0

    invoke-interface {v0, p1, v1}, Landroid/app/IActivityManager;->stopUserWithDelayedLocking(ILandroid/app/IStopUserCallback;)I

    .line 1987
    return-void

    .line 1989
    :cond_1b
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v0

    invoke-interface {v0, p1, v1}, Landroid/app/IActivityManager;->stopUserWithCallback(ILandroid/app/IStopUserCallback;)I

    .line 1990
    return-void
.end method

.method private throwCheckedUserOperationException(Ljava/lang/String;I)V
    .registers 4
    .param p1, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userOperationResult"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/UserManager$CheckedUserOperationException;
        }
    .end annotation

    .line 8046
    const-string v0, "UserManagerService"

    invoke-static {v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8047
    new-instance v0, Landroid/os/UserManager$CheckedUserOperationException;

    invoke-direct {v0, p1, p2}, Landroid/os/UserManager$CheckedUserOperationException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method private truncateString(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4
    .param p1, "original"    # Ljava/lang/String;
    .param p2, "limit"    # I

    .line 5011
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p2, :cond_9

    :cond_8
    goto :goto_f

    .line 5014
    :cond_9
    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 5012
    :goto_f
    return-object p1
.end method

.method private updateUserIds()V
    .registers 13

    .line 6875
    const/4 v0, 0x0

    .line 6876
    .local v0, "num":I
    const/4 v1, 0x0

    .line 6877
    .local v1, "numIncludingPreCreated":I
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2

    .line 6878
    :try_start_5
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    .line 6879
    .local v3, "userSize":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_c
    if-ge v4, v3, :cond_2a

    .line 6880
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v5, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 6881
    .local v5, "userInfo":Landroid/content/pm/UserInfo;
    iget-boolean v6, v5, Landroid/content/pm/UserInfo;->partial:Z

    if-nez v6, :cond_27

    .line 6882
    add-int/lit8 v1, v1, 0x1

    .line 6883
    iget-boolean v6, v5, Landroid/content/pm/UserInfo;->preCreated:Z

    if-nez v6, :cond_27

    .line 6884
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    .line 6914
    .end local v3    # "userSize":I
    .end local v4    # "i":I
    .end local v5    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_25
    move-exception v3

    goto :goto_67

    .line 6879
    .restart local v3    # "userSize":I
    .restart local v4    # "i":I
    :cond_27
    :goto_27
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_2a
    nop

    .line 6892
    .end local v4    # "i":I
    new-array v4, v0, [I

    .line 6893
    .local v4, "newUsers":[I
    new-array v5, v1, [I

    .line 6895
    .local v5, "newUsersIncludingPreCreated":[I
    const/4 v6, 0x0

    .line 6896
    .local v6, "n":I
    const/4 v7, 0x0

    .line 6897
    .local v7, "nIncludingPreCreated":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_32
    if-ge v8, v3, :cond_5b

    .line 6898
    iget-object v9, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v9, v8}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v9, v9, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 6899
    .local v9, "userInfo":Landroid/content/pm/UserInfo;
    iget-boolean v10, v9, Landroid/content/pm/UserInfo;->partial:Z

    if-nez v10, :cond_58

    .line 6900
    iget-object v10, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v10, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v10

    .line 6901
    .local v10, "userId":I
    add-int/lit8 v11, v7, 0x1

    .end local v7    # "nIncludingPreCreated":I
    .local v11, "nIncludingPreCreated":I
    aput v10, v5, v7

    .line 6902
    iget-boolean v7, v9, Landroid/content/pm/UserInfo;->preCreated:Z

    if-nez v7, :cond_57

    .line 6903
    add-int/lit8 v7, v6, 0x1

    .end local v6    # "n":I
    .local v7, "n":I
    aput v10, v4, v6

    move v6, v7

    move v7, v11

    goto :goto_58

    .line 6902
    .end local v7    # "n":I
    .restart local v6    # "n":I
    :cond_57
    move v7, v11

    .line 6897
    .end local v9    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v10    # "userId":I
    .end local v11    # "nIncludingPreCreated":I
    .local v7, "nIncludingPreCreated":I
    :cond_58
    :goto_58
    add-int/lit8 v8, v8, 0x1

    goto :goto_32

    :cond_5b
    nop

    .line 6907
    .end local v8    # "i":I
    iput-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUserIds:[I

    .line 6908
    iput-object v5, p0, Lcom/android/server/pm/UserManagerService;->mUserIdsIncludingPreCreated:[I

    .line 6913
    iget-object v8, p0, Lcom/android/server/pm/UserManagerService;->mUserIds:[I

    invoke-static {v8}, Landroid/content/pm/UserPackage;->setValidUserIds([I)V

    .line 6914
    .end local v3    # "userSize":I
    .end local v4    # "newUsers":[I
    .end local v5    # "newUsersIncludingPreCreated":[I
    .end local v6    # "n":I
    .end local v7    # "nIncludingPreCreated":I
    monitor-exit v2

    .line 6915
    return-void

    .line 6914
    :goto_67
    monitor-exit v2
    :try_end_68
    .catchall {:try_start_5 .. :try_end_68} :catchall_25

    throw v3
.end method

.method private updateUserRestrictionsInternalLR(Landroid/os/Bundle;I)V
    .registers 8
    .param p1, "newBaseRestrictions"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRestrictionsLock"
        }
    .end annotation

    .line 3539
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mAppliedUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 3540
    invoke-virtual {v0, p2}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v0

    .line 3539
    invoke-static {v0}, Lcom/android/server/pm/UserRestrictionsUtils;->nonNull(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 3543
    .local v0, "prevAppliedRestrictions":Landroid/os/Bundle;
    if-eqz p1, :cond_38

    .line 3545
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v1, p2}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v1

    .line 3547
    .local v1, "prevBaseRestrictions":Landroid/os/Bundle;
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, p1, :cond_18

    move v4, v3

    goto :goto_19

    :cond_18
    move v4, v2

    :goto_19
    invoke-static {v4}, Lcom/android/internal/util/Preconditions;->checkState(Z)V

    .line 3548
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v4, p2}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v4

    if-eq v4, p1, :cond_25

    move v2, v3

    :cond_25
    invoke-static {v2}, Lcom/android/internal/util/Preconditions;->checkState(Z)V

    .line 3551
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3, p1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v2, p2, v3}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 3552
    invoke-direct {p0, p2}, Lcom/android/server/pm/UserManagerService;->scheduleWriteUser(I)V

    .line 3556
    .end local v1    # "prevBaseRestrictions":Landroid/os/Bundle;
    :cond_38
    invoke-direct {p0, p2}, Lcom/android/server/pm/UserManagerService;->computeEffectiveUserRestrictionsLR(I)Landroid/os/Bundle;

    move-result-object v1

    .line 3558
    .local v1, "effective":Landroid/os/Bundle;
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mCachedEffectiveUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3, v1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v2, p2, v3}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z

    .line 3566
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mAppOpsService:Lcom/android/internal/app/IAppOpsService;

    if-eqz v2, :cond_54

    .line 3567
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1, p2}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/UserManagerService;Landroid/os/Bundle;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3576
    :cond_54
    invoke-direct {p0, p2, v1, v0}, Lcom/android/server/pm/UserManagerService;->propagateUserRestrictionsLR(ILandroid/os/Bundle;Landroid/os/Bundle;)V

    .line 3578
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mAppliedUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3, v1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v2, p2, v3}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z

    .line 3579
    return-void
.end method

.method private updateUsersWithFeatureFlags(Z)V
    .registers 7
    .param p1, "guestRestrictionsArePresentOnUserListXml"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .line 4425
    nop

    .line 4426
    invoke-static {}, Landroid/multiuser/Flags;->saveGlobalAndGuestRestrictionsOnSystemUserXmlReadOnly()Z

    move-result v0

    if-ne p1, v0, :cond_1e

    .line 4427
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1b

    aget v3, v0, v2

    .line 4428
    .local v3, "userId":I
    invoke-direct {p0, v3}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 4427
    .end local v3    # "userId":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 4430
    :cond_1b
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->writeUserListLP()V

    .line 4432
    :cond_1e
    return-void
.end method

.method private upgradeIfNecessaryLP()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .line 4413
    iget v0, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    iget v1, p0, Lcom/android/server/pm/UserManagerService;->mUserTypeVersion:I

    invoke-virtual {p0, v0, v1}, Lcom/android/server/pm/UserManagerService;->upgradeIfNecessaryLP(II)V

    .line 4414
    return-void
.end method

.method private upgradeUserTypesLU(Ljava/util/List;Landroid/util/ArrayMap;ILjava/util/Set;)V
    .registers 12
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/ArrayMap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "formerUserTypeVersion"    # I
    .param p4    # Ljava/util/Set;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/pm/UserTypeFactory$UserTypeUpgrade;",
            ">;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/UserTypeDetails;",
            ">;I",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 4657
    .local p1, "upgradeOps":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/UserTypeFactory$UserTypeUpgrade;>;"
    .local p2, "userTypes":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/pm/UserTypeDetails;>;"
    .local p4, "userIdsToWrite":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_72

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserTypeFactory$UserTypeUpgrade;

    .line 4665
    .local v1, "userTypeUpgrade":Lcom/android/server/pm/UserTypeFactory$UserTypeUpgrade;
    invoke-virtual {v1}, Lcom/android/server/pm/UserTypeFactory$UserTypeUpgrade;->getUpToVersion()I

    move-result v2

    if-gt p3, v2, :cond_71

    .line 4666
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_17
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_71

    .line 4667
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    .line 4668
    .local v3, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    invoke-virtual {v1}, Lcom/android/server/pm/UserTypeFactory$UserTypeUpgrade;->getFromType()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v5, v5, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6e

    .line 4669
    nop

    .line 4670
    invoke-virtual {v1}, Lcom/android/server/pm/UserTypeFactory$UserTypeUpgrade;->getToType()Ljava/lang/String;

    move-result-object v4

    .line 4669
    invoke-virtual {p2, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserTypeDetails;

    .line 4672
    .local v4, "newUserType":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v4, :cond_53

    .line 4678
    iget-object v5, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {p0, v5, v4}, Lcom/android/server/pm/UserManagerService;->upgradeProfileToTypeLU(Landroid/content/pm/UserInfo;Lcom/android/server/pm/UserTypeDetails;)V

    .line 4679
    iget-object v5, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v5, v5, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6e

    .line 4673
    :cond_53
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Upgrade destination user type not defined: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4675
    invoke-virtual {v1}, Lcom/android/server/pm/UserTypeFactory$UserTypeUpgrade;->getToType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4666
    .end local v3    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v4    # "newUserType":Lcom/android/server/pm/UserTypeDetails;
    :cond_6e
    :goto_6e
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 4683
    .end local v1    # "userTypeUpgrade":Lcom/android/server/pm/UserTypeFactory$UserTypeUpgrade;
    .end local v2    # "i":I
    :cond_71
    goto :goto_4

    .line 4684
    :cond_72
    return-void
.end method

.method private userWithName(Landroid/content/pm/UserInfo;)Landroid/content/pm/UserInfo;
    .registers 4
    .param p1, "orig"    # Landroid/content/pm/UserInfo;

    .line 2249
    if-eqz p1, :cond_2f

    iget-object v0, p1, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    if-nez v0, :cond_2f

    .line 2250
    const/4 v0, 0x0

    .line 2251
    .local v0, "name":Ljava/lang/String;
    iget v1, p1, Landroid/content/pm/UserInfo;->id:I

    if-nez v1, :cond_10

    .line 2256
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getOwnerName()Ljava/lang/String;

    move-result-object v0

    goto :goto_25

    .line 2257
    :cond_10
    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->isMain()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 2258
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getOwnerName()Ljava/lang/String;

    move-result-object v0

    goto :goto_25

    .line 2259
    :cond_1b
    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->isGuest()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 2260
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getGuestName()Ljava/lang/String;

    move-result-object v0

    .line 2262
    :cond_25
    :goto_25
    if-eqz v0, :cond_2f

    .line 2263
    new-instance v1, Landroid/content/pm/UserInfo;

    invoke-direct {v1, p1}, Landroid/content/pm/UserInfo;-><init>(Landroid/content/pm/UserInfo;)V

    .line 2264
    .local v1, "withName":Landroid/content/pm/UserInfo;
    iput-object v0, v1, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    .line 2265
    return-object v1

    .line 2268
    .end local v0    # "name":Ljava/lang/String;
    .end local v1    # "withName":Landroid/content/pm/UserInfo;
    :cond_2f
    return-object p1
.end method

.method private verifyCallingPackage(Ljava/lang/String;I)V
    .registers 7
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "callingUid"    # I

    .line 8152
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    .line 8153
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    const-wide/16 v2, 0x0

    invoke-interface {v0, p1, v2, v3, v1}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v0

    .line 8154
    .local v0, "packageUid":I
    if-ne v0, p2, :cond_13

    .line 8158
    return-void

    .line 8155
    :cond_13
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Specified package "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " does not match the calling uid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static writeApplicationRestrictionsLAr(Landroid/os/Bundle;Landroid/util/AtomicFile;)V
    .registers 8
    .param p0, "restrictions"    # Landroid/os/Bundle;
    .param p1, "restrictionsFile"    # Landroid/util/AtomicFile;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mAppRestrictionsLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 6750
    const-string/jumbo v0, "restrictions"

    const/4 v1, 0x0

    .line 6752
    .local v1, "fos":Ljava/io/FileOutputStream;
    :try_start_4
    invoke-virtual {p1}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v2

    move-object v1, v2

    .line 6753
    invoke-static {v1}, Landroid/util/Xml;->resolveSerializer(Ljava/io/OutputStream;)Lcom/android/modules/utils/TypedXmlSerializer;

    move-result-object v2

    .line 6754
    .local v2, "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v2, v5, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 6755
    const-string/jumbo v4, "http://xmlpull.org/v1/doc/features.html#indent-output"

    invoke-interface {v2, v4, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->setFeature(Ljava/lang/String;Z)V

    .line 6757
    invoke-interface {v2, v5, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6758
    invoke-static {p0, v2}, Lcom/android/server/pm/UserManagerService;->writeBundle(Landroid/os/Bundle;Lcom/android/modules/utils/TypedXmlSerializer;)V

    .line 6759
    invoke-interface {v2, v5, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6761
    invoke-interface {v2}, Lcom/android/modules/utils/TypedXmlSerializer;->endDocument()V

    .line 6762
    invoke-virtual {p1, v1}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_2b} :catch_2c

    .line 6766
    .end local v2    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    goto :goto_37

    .line 6763
    :catch_2c
    move-exception v0

    .line 6764
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {p1, v1}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 6765
    const-string v2, "UserManagerService"

    const-string v3, "Error writing application restrictions list"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6767
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_37
    return-void
.end method

.method private static writeApplicationRestrictionsLAr(Ljava/lang/String;Landroid/os/Bundle;I)V
    .registers 7
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "restrictions"    # Landroid/os/Bundle;
    .param p2, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mAppRestrictionsLock"
        }
    .end annotation

    .line 6741
    new-instance v0, Landroid/util/AtomicFile;

    new-instance v1, Ljava/io/File;

    .line 6742
    invoke-static {p2}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object v2

    .line 6743
    invoke-static {p0}, Lcom/android/server/pm/UserManagerService;->packageToRestrictionsFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 6744
    .local v0, "restrictionsFile":Landroid/util/AtomicFile;
    invoke-static {p1, v0}, Lcom/android/server/pm/UserManagerService;->writeApplicationRestrictionsLAr(Landroid/os/Bundle;Landroid/util/AtomicFile;)V

    .line 6745
    return-void
.end method

.method private writeBitmapLP(Landroid/content/pm/UserInfo;Landroid/graphics/Bitmap;)V
    .registers 10
    .param p1, "info"    # Landroid/content/pm/UserInfo;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .line 4106
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersDir:Ljava/io/File;

    iget v2, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 4107
    .local v0, "dir":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    const-string/jumbo v2, "photo.png"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 4108
    .local v1, "file":Ljava/io/File;
    new-instance v2, Ljava/io/File;

    const-string/jumbo v3, "photo.png.tmp"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 4109
    .local v2, "tmp":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_34

    .line 4110
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 4111
    nop

    .line 4112
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 4111
    const/4 v4, -0x1

    const/16 v5, 0x1f9

    invoke-static {v3, v5, v4, v4}, Landroid/os/FileUtils;->setPermissions(Ljava/lang/String;III)I

    goto :goto_34

    .line 4127
    .end local v0    # "dir":Ljava/io/File;
    .end local v1    # "file":Ljava/io/File;
    .end local v2    # "tmp":Ljava/io/File;
    :catch_32
    move-exception v0

    goto :goto_60

    .line 4117
    .restart local v0    # "dir":Ljava/io/File;
    .restart local v1    # "file":Ljava/io/File;
    .restart local v2    # "tmp":Ljava/io/File;
    :cond_34
    :goto_34
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v5, v4

    .local v5, "os":Ljava/io/FileOutputStream;
    const/16 v6, 0x64

    invoke-virtual {p2, v3, v6, v4}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v3

    if-eqz v3, :cond_56

    .line 4118
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_56

    invoke-static {v1}, Landroid/os/SELinux;->restorecon(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_56

    .line 4119
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p1, Landroid/content/pm/UserInfo;->iconPath:Ljava/lang/String;
    :try_end_56
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_56} :catch_32

    .line 4122
    :cond_56
    :try_start_56
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_59
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_59} :catch_5a

    .line 4125
    goto :goto_5b

    .line 4123
    :catch_5a
    move-exception v3

    .line 4126
    :goto_5b
    :try_start_5b
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_5e
    .catch Ljava/io/FileNotFoundException; {:try_start_5b .. :try_end_5e} :catch_32

    .line 4129
    nop

    .end local v0    # "dir":Ljava/io/File;
    .end local v1    # "file":Ljava/io/File;
    .end local v2    # "tmp":Ljava/io/File;
    .end local v5    # "os":Ljava/io/FileOutputStream;
    goto :goto_68

    .line 4127
    :goto_60
    nop

    .line 4128
    .local v0, "e":Ljava/io/FileNotFoundException;
    const-string v1, "UserManagerService"

    const-string v2, "Error setting photo for user "

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4130
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    :goto_68
    return-void
.end method

.method private static writeBundle(Landroid/os/Bundle;Lcom/android/modules/utils/TypedXmlSerializer;)V
    .registers 14
    .param p0, "restrictions"    # Landroid/os/Bundle;
    .param p1, "serializer"    # Lcom/android/modules/utils/TypedXmlSerializer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6771
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 6772
    .local v1, "key":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 6773
    .local v2, "value":Ljava/lang/Object;
    const/4 v3, 0x0

    const-string v4, "entry"

    invoke-interface {p1, v3, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6774
    const-string/jumbo v5, "key"

    invoke-interface {p1, v3, v5, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6776
    instance-of v5, v2, Ljava/lang/Boolean;

    const-string/jumbo v6, "type"

    if-eqz v5, :cond_39

    .line 6777
    const-string v5, "b"

    invoke-interface {p1, v3, v6, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6778
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto/16 :goto_d0

    .line 6779
    :cond_39
    instance-of v5, v2, Ljava/lang/Integer;

    if-eqz v5, :cond_4c

    .line 6780
    const-string/jumbo v5, "i"

    invoke-interface {p1, v3, v6, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6781
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto/16 :goto_d0

    .line 6782
    :cond_4c
    const-string v5, ""

    if-eqz v2, :cond_54

    instance-of v7, v2, Ljava/lang/String;

    if-eqz v7, :cond_56

    :cond_54
    goto/16 :goto_c2

    .line 6785
    :cond_56
    instance-of v7, v2, Landroid/os/Bundle;

    const-string v8, "B"

    if-eqz v7, :cond_66

    .line 6786
    invoke-interface {p1, v3, v6, v8}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6787
    move-object v5, v2

    check-cast v5, Landroid/os/Bundle;

    invoke-static {v5, p1}, Lcom/android/server/pm/UserManagerService;->writeBundle(Landroid/os/Bundle;Lcom/android/modules/utils/TypedXmlSerializer;)V

    goto :goto_d0

    .line 6788
    :cond_66
    instance-of v7, v2, [Landroid/os/Parcelable;

    const/4 v9, 0x0

    if-eqz v7, :cond_98

    .line 6789
    const-string v5, "BA"

    invoke-interface {p1, v3, v6, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6790
    move-object v5, v2

    check-cast v5, [Landroid/os/Parcelable;

    .line 6791
    .local v5, "array":[Landroid/os/Parcelable;
    array-length v7, v5

    :goto_74
    nop

    if-ge v9, v7, :cond_97

    aget-object v10, v5, v9

    .line 6792
    .local v10, "parcelable":Landroid/os/Parcelable;
    instance-of v11, v10, Landroid/os/Bundle;

    if-eqz v11, :cond_8f

    .line 6795
    invoke-interface {p1, v3, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6796
    invoke-interface {p1, v3, v6, v8}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6797
    move-object v11, v10

    check-cast v11, Landroid/os/Bundle;

    invoke-static {v11, p1}, Lcom/android/server/pm/UserManagerService;->writeBundle(Landroid/os/Bundle;Lcom/android/modules/utils/TypedXmlSerializer;)V

    .line 6798
    invoke-interface {p1, v3, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6791
    .end local v10    # "parcelable":Landroid/os/Parcelable;
    add-int/lit8 v9, v9, 0x1

    goto :goto_74

    .line 6793
    .restart local v10    # "parcelable":Landroid/os/Parcelable;
    :cond_8f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "bundle-array can only hold Bundles"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6800
    .end local v5    # "array":[Landroid/os/Parcelable;
    .end local v10    # "parcelable":Landroid/os/Parcelable;
    :cond_97
    goto :goto_d0

    .line 6801
    :cond_98
    const-string/jumbo v7, "sa"

    invoke-interface {p1, v3, v6, v7}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6802
    move-object v6, v2

    check-cast v6, [Ljava/lang/String;

    .line 6803
    .local v6, "values":[Ljava/lang/String;
    const-string/jumbo v7, "m"

    array-length v8, v6

    invoke-interface {p1, v3, v7, v8}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 6804
    array-length v7, v6

    :goto_a9
    nop

    if-ge v9, v7, :cond_d0

    aget-object v8, v6, v9

    .line 6805
    .local v8, "choice":Ljava/lang/String;
    const-string/jumbo v10, "value"

    invoke-interface {p1, v3, v10}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6806
    if-eqz v8, :cond_b8

    move-object v11, v8

    goto :goto_b9

    :cond_b8
    move-object v11, v5

    :goto_b9
    invoke-interface {p1, v11}, Lcom/android/modules/utils/TypedXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6807
    invoke-interface {p1, v3, v10}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6804
    .end local v8    # "choice":Ljava/lang/String;
    add-int/lit8 v9, v9, 0x1

    goto :goto_a9

    .line 6783
    .end local v6    # "values":[Ljava/lang/String;
    :goto_c2
    const-string/jumbo v7, "s"

    invoke-interface {p1, v3, v6, v7}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6784
    if-eqz v2, :cond_cd

    move-object v5, v2

    check-cast v5, Ljava/lang/String;

    :cond_cd
    invoke-interface {p1, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6810
    :cond_d0
    :goto_d0
    invoke-interface {p1, v3, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 6811
    .end local v1    # "key":Ljava/lang/String;
    .end local v2    # "value":Ljava/lang/Object;
    goto/16 :goto_8

    .line 6812
    :cond_d5
    return-void
.end method

.method private writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V
    .registers 8
    .param p1, "userData"    # Lcom/android/server/pm/UserManagerService$UserData;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .line 4866
    iget-object v0, p1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v0, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->getUserFile(I)Lcom/android/server/pm/ResilientAtomicFile;

    move-result-object v0

    .line 4867
    .local v0, "userFile":Lcom/android/server/pm/ResilientAtomicFile;
    const/4 v1, 0x0

    .line 4869
    .local v1, "fos":Ljava/io/FileOutputStream;
    :try_start_9
    invoke-virtual {v0}, Lcom/android/server/pm/ResilientAtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v2

    move-object v1, v2

    .line 4870
    invoke-virtual {p0, p1, v1}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;Ljava/io/OutputStream;)V

    .line 4871
    invoke-virtual {v0, v1}, Lcom/android/server/pm/ResilientAtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_14} :catch_17
    .catchall {:try_start_9 .. :try_end_14} :catchall_15

    .line 4875
    goto :goto_36

    .line 4866
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    :catchall_15
    move-exception v1

    goto :goto_3c

    .line 4872
    .restart local v1    # "fos":Ljava/io/FileOutputStream;
    :catch_17
    move-exception v2

    nop

    .line 4873
    .local v2, "ioe":Ljava/lang/Exception;
    :try_start_19
    const-string v3, "UserManagerService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error writing user info "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v5, v5, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4874
    invoke-virtual {v0, v1}, Lcom/android/server/pm/ResilientAtomicFile;->failWrite(Ljava/io/FileOutputStream;)V
    :try_end_36
    .catchall {:try_start_19 .. :try_end_36} :catchall_15

    .line 4876
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .end local v2    # "ioe":Ljava/lang/Exception;
    :goto_36
    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Lcom/android/server/pm/ResilientAtomicFile;->close()V

    .line 4877
    .end local v0    # "userFile":Lcom/android/server/pm/ResilientAtomicFile;
    :cond_3b
    return-void

    .line 4866
    .restart local v0    # "userFile":Lcom/android/server/pm/ResilientAtomicFile;
    :goto_3c
    if-eqz v0, :cond_46

    :try_start_3e
    invoke-virtual {v0}, Lcom/android/server/pm/ResilientAtomicFile;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    :goto_46
    throw v1
.end method

.method private writeUserListLP()V
    .registers 10
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .line 5031
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getUserListFile()Lcom/android/server/pm/ResilientAtomicFile;

    move-result-object v0

    .line 5032
    .local v0, "file":Lcom/android/server/pm/ResilientAtomicFile;
    const/4 v1, 0x0

    .line 5034
    .local v1, "fos":Ljava/io/FileOutputStream;
    :try_start_5
    invoke-virtual {v0}, Lcom/android/server/pm/ResilientAtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v2

    move-object v1, v2

    .line 5036
    invoke-static {v1}, Landroid/util/Xml;->resolveSerializer(Ljava/io/OutputStream;)Lcom/android/modules/utils/TypedXmlSerializer;

    move-result-object v2

    .line 5037
    .local v2, "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v2, v5, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 5038
    const-string/jumbo v4, "http://xmlpull.org/v1/doc/features.html#indent-output"

    invoke-interface {v2, v4, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->setFeature(Ljava/lang/String;Z)V

    .line 5041
    const-string/jumbo v3, "users"

    invoke-interface {v2, v5, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 5042
    const-string/jumbo v3, "nextSerialNumber"

    iget v4, p0, Lcom/android/server/pm/UserManagerService;->mNextSerialNumber:I

    invoke-interface {v2, v5, v3, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 5043
    const-string/jumbo v3, "version"

    iget v4, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    invoke-interface {v2, v5, v3, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 5044
    const-string/jumbo v3, "userTypeConfigVersion"

    iget v4, p0, Lcom/android/server/pm/UserManagerService;->mUserTypeVersion:I

    invoke-interface {v2, v5, v3, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 5046
    invoke-static {}, Landroid/multiuser/Flags;->saveGlobalAndGuestRestrictionsOnSystemUserXmlReadOnly()Z

    move-result v3

    if-nez v3, :cond_61

    .line 5047
    const-string/jumbo v3, "guestRestrictions"

    invoke-interface {v2, v5, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 5048
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    monitor-enter v3
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_4a} :catch_5c
    .catchall {:try_start_5 .. :try_end_4a} :catchall_5a

    .line 5049
    :try_start_4a
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    const-string/jumbo v6, "restrictions"

    .line 5050
    invoke-static {v2, v4, v6}, Lcom/android/server/pm/UserRestrictionsUtils;->writeRestrictions(Lcom/android/modules/utils/TypedXmlSerializer;Landroid/os/Bundle;Ljava/lang/String;)V

    .line 5052
    monitor-exit v3
    :try_end_53
    .catchall {:try_start_4a .. :try_end_53} :catchall_5e

    .line 5053
    :try_start_53
    const-string/jumbo v3, "guestRestrictions"

    invoke-interface {v2, v5, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_59} :catch_5c
    .catchall {:try_start_53 .. :try_end_59} :catchall_5a

    goto :goto_61

    .line 5031
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .end local v2    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    :catchall_5a
    move-exception v1

    goto :goto_c1

    .line 5073
    .restart local v1    # "fos":Ljava/io/FileOutputStream;
    :catch_5c
    move-exception v2

    goto :goto_b0

    .line 5052
    .restart local v2    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    :catchall_5e
    move-exception v4

    :try_start_5f
    monitor-exit v3
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_5e

    .end local v0    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    :try_start_60
    throw v4

    .line 5056
    .restart local v0    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    .restart local v1    # "fos":Ljava/io/FileOutputStream;
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    :cond_61
    :goto_61
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_64} :catch_5c
    .catchall {:try_start_60 .. :try_end_64} :catchall_5a

    .line 5057
    :try_start_64
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    new-array v4, v4, [I

    .line 5058
    .local v4, "userIdsToWrite":[I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_6d
    array-length v7, v4

    if-ge v6, v7, :cond_83

    .line 5059
    iget-object v7, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v7, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 5060
    .local v7, "user":Landroid/content/pm/UserInfo;
    iget v8, v7, Landroid/content/pm/UserInfo;->id:I

    aput v8, v4, v6

    .line 5058
    .end local v7    # "user":Landroid/content/pm/UserInfo;
    add-int/lit8 v6, v6, 0x1

    goto :goto_6d

    .line 5062
    .end local v4    # "userIdsToWrite":[I
    .end local v6    # "i":I
    :catchall_81
    move-exception v4

    goto :goto_ae

    .line 5058
    .restart local v4    # "userIdsToWrite":[I
    .restart local v6    # "i":I
    :cond_83
    nop

    .line 5062
    .end local v6    # "i":I
    monitor-exit v3
    :try_end_85
    .catchall {:try_start_64 .. :try_end_85} :catchall_81

    .line 5063
    :try_start_85
    array-length v3, v4

    const/4 v6, 0x0

    :goto_87
    if-ge v6, v3, :cond_a1

    aget v7, v4, v6

    .line 5064
    .local v7, "id":I
    const-string/jumbo v8, "user"

    invoke-interface {v2, v5, v8}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 5065
    const-string/jumbo v8, "id"

    invoke-interface {v2, v5, v8, v7}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 5066
    const-string/jumbo v8, "user"

    invoke-interface {v2, v5, v8}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 5063
    nop

    .end local v7    # "id":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_87

    .line 5069
    :cond_a1
    const-string/jumbo v3, "users"

    invoke-interface {v2, v5, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 5071
    invoke-interface {v2}, Lcom/android/modules/utils/TypedXmlSerializer;->endDocument()V

    .line 5072
    invoke-virtual {v0, v1}, Lcom/android/server/pm/ResilientAtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_ad
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_ad} :catch_5c
    .catchall {:try_start_85 .. :try_end_ad} :catchall_5a

    .line 5076
    .end local v2    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    .end local v4    # "userIdsToWrite":[I
    goto :goto_bb

    .line 5062
    .restart local v2    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    :goto_ae
    :try_start_ae
    monitor-exit v3
    :try_end_af
    .catchall {:try_start_ae .. :try_end_af} :catchall_81

    .end local v0    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    :try_start_af
    throw v4
    :try_end_b0
    .catch Ljava/lang/Exception; {:try_start_af .. :try_end_b0} :catch_5c
    .catchall {:try_start_af .. :try_end_b0} :catchall_5a

    .line 5073
    .end local v2    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    .restart local v0    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    .restart local v1    # "fos":Ljava/io/FileOutputStream;
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    :goto_b0
    nop

    .line 5074
    .local v2, "e":Ljava/lang/Exception;
    :try_start_b1
    const-string v3, "UserManagerService"

    const-string v4, "Error writing user list"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 5075
    invoke-virtual {v0, v1}, Lcom/android/server/pm/ResilientAtomicFile;->failWrite(Ljava/io/FileOutputStream;)V
    :try_end_bb
    .catchall {:try_start_b1 .. :try_end_bb} :catchall_5a

    .line 5077
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_bb
    if-eqz v0, :cond_c0

    invoke-virtual {v0}, Lcom/android/server/pm/ResilientAtomicFile;->close()V

    .line 5078
    .end local v0    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    :cond_c0
    return-void

    .line 5031
    .restart local v0    # "file":Lcom/android/server/pm/ResilientAtomicFile;
    :goto_c1
    if-eqz v0, :cond_cb

    :try_start_c3
    invoke-virtual {v0}, Lcom/android/server/pm/ResilientAtomicFile;->close()V
    :try_end_c6
    .catchall {:try_start_c3 .. :try_end_c6} :catchall_c7

    goto :goto_cb

    :catchall_c7
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_cb
    :goto_cb
    throw v1
.end method


# virtual methods
.method addRemovingUserId(I)V
    .registers 4
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 6329
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6330
    :try_start_3
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserManagerService;->addRemovingUserIdLocked(I)V

    .line 6331
    monitor-exit v0

    .line 6332
    return-void

    .line 6331
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method addRemovingUserIdLocked(I)V
    .registers 4
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .line 6339
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 6340
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRecentlyRemovedIds:Ljava/util/LinkedList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 6342
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRecentlyRemovedIds:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/16 v1, 0x64

    if-le v0, v1, :cond_1e

    .line 6343
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRecentlyRemovedIds:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 6345
    :cond_1e
    return-void
.end method

.method public addUserRestrictionsListener(Landroid/os/IUserRestrictionsListener;)V
    .registers 4
    .param p1, "listener"    # Landroid/os/IUserRestrictionsListener;

    .line 3416
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_13

    .line 3423
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    new-instance v1, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda9;-><init>(Landroid/os/IUserRestrictionsListener;)V

    invoke-virtual {v0, v1}, Lcom/android/server/pm/UserManagerService$LocalService;->addUserRestrictionsListener(Lcom/android/server/pm/UserManagerInternal$UserRestrictionsListener;)V

    .line 3432
    return-void

    .line 3417
    :cond_13
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Non-system caller"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method autoLockPrivateSpace()V
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 803
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getPrivateProfileUserId()I

    move-result v0

    .line 804
    .local v0, "privateProfileUserId":I
    const/16 v1, -0x2710

    if-eq v0, v1, :cond_29

    .line 805
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Auto-locking private space with user-id "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 807
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 809
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 807
    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3, v1}, Lcom/android/server/pm/UserManagerService;->setQuietModeEnabledAsync(IZLandroid/content/IntentSender;Ljava/lang/String;)V

    .line 811
    :cond_29
    return-void
.end method

.method public canAddMoreManagedProfiles(IZ)Z
    .registers 4
    .param p1, "userId"    # I
    .param p2, "allowedToRemoveOne"    # Z

    .line 3813
    const-string v0, "android.os.usertype.profile.MANAGED"

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/pm/UserManagerService;->canAddMoreProfilesToUser(Ljava/lang/String;IZ)Z

    move-result v0

    return v0
.end method

.method public canAddMoreProfilesToUser(Ljava/lang/String;IZ)Z
    .registers 5
    .param p1, "userType"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "allowedToRemoveOne"    # Z

    .line 3821
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/UserManagerService;->getRemainingCreatableProfileCount(Ljava/lang/String;IZ)I

    move-result v0

    if-gtz v0, :cond_f

    .line 3822
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->isCreationOverrideEnabled()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    .line 3821
    :goto_10
    return v0
.end method

.method public canAddMoreUsersOfType(Ljava/lang/String;)Z
    .registers 4
    .param p1, "userType"    # Ljava/lang/String;

    .line 3777
    const-string v0, "check if more users can be added."

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 3778
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 3779
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_17

    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->canAddMoreUsersOfType(Lcom/android/server/pm/UserTypeDetails;)Z

    move-result v1

    if-eqz v1, :cond_17

    const/4 v1, 0x1

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :goto_18
    return v1
.end method

.method public canAddPrivateProfile(I)Z
    .registers 6
    .param p1, "userId"    # I

    .line 2907
    const-string v0, "canHaveRestrictedProfile"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 2908
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 2909
    .local v0, "parentUserInfo":Landroid/content/pm/UserInfo;
    const-string v1, "android.os.usertype.profile.PRIVATE"

    invoke-virtual {p0, v1}, Lcom/android/server/pm/UserManagerService;->isUserTypeEnabled(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    nop

    if-eqz v2, :cond_33

    .line 2910
    invoke-virtual {p0, v1, p1, v3}, Lcom/android/server/pm/UserManagerService;->canAddMoreProfilesToUser(Ljava/lang/String;IZ)Z

    move-result v1

    if-eqz v1, :cond_33

    if-eqz v0, :cond_33

    .line 2912
    invoke-virtual {v0}, Landroid/content/pm/UserInfo;->isMain()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 2913
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->doesDeviceHardwareSupportPrivateSpace()Z

    move-result v1

    nop

    if-eqz v1, :cond_33

    .line 2914
    const-string/jumbo v1, "no_add_private_profile"

    invoke-virtual {p0, v1, p1}, Lcom/android/server/pm/UserManagerService;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_33

    const/4 v3, 0x1

    goto :goto_34

    :cond_33
    nop

    .line 2909
    :goto_34
    return v3
.end method

.method public canHaveRestrictedProfile(I)Z
    .registers 6
    .param p1, "userId"    # I

    .line 2891
    const-string v0, "canHaveRestrictedProfile"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 2892
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2893
    :try_start_8
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 2894
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    const/4 v2, 0x0

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->canHaveProfile()Z

    move-result v3

    if-nez v3, :cond_16

    :cond_15
    goto :goto_2f

    .line 2897
    :cond_16
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isAdmin()Z

    move-result v3

    if-nez v3, :cond_20

    .line 2898
    monitor-exit v0

    return v2

    .line 2902
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_1e
    move-exception v1

    goto :goto_31

    .line 2901
    .restart local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_20
    iget-boolean v3, p0, Lcom/android/server/pm/UserManagerService;->mIsDeviceManaged:Z

    if-nez v3, :cond_2d

    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mIsUserManaged:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v3

    if-nez v3, :cond_2d

    const/4 v2, 0x1

    :cond_2d
    monitor-exit v0

    return v2

    .line 2895
    :goto_2f
    monitor-exit v0

    return v2

    .line 2902
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_1e

    throw v1
.end method

.method public canSwitchToHeadlessSystemUser()Z
    .registers 3

    .line 8210
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 8211
    const v1, 0x111006d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 8210
    return v0
.end method

.method public clearSeedAccountData(I)V
    .registers 5
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 7122
    const-string v0, "Cannot clear seed account information"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 7123
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 7125
    :try_start_8
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_14

    .line 7126
    :try_start_b
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v2

    .line 7127
    .local v2, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v2, :cond_18

    monitor-exit v1
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_16

    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_14

    return-void

    .line 7131
    .end local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_14
    move-exception v1

    goto :goto_23

    .line 7129
    :catchall_16
    move-exception v2

    goto :goto_21

    .line 7128
    .restart local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_18
    :try_start_18
    invoke-virtual {v2}, Lcom/android/server/pm/UserManagerService$UserData;->clearSeedAccountData()V

    .line 7129
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_16

    .line 7130
    :try_start_1c
    invoke-direct {p0, v2}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 7131
    .end local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_14

    .line 7132
    return-void

    .line 7129
    :goto_21
    :try_start_21
    monitor-exit v1
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_16

    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_22
    throw v2

    .line 7131
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_22 .. :try_end_24} :catchall_14

    throw v1
.end method

.method public createProfileForUserEvenWhenDisallowedWithThrow(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Landroid/content/pm/UserInfo;
    .registers 14
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "userId"    # I
    .param p5, "disallowedPackages"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceSpecificException;
        }
    .end annotation

    .line 5347
    invoke-static {p3}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(I)V

    .line 5349
    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    :try_start_b
    invoke-direct/range {v0 .. v7}, Lcom/android/server/pm/UserManagerService;->createUserInternalUnchecked(Ljava/lang/String;Ljava/lang/String;IIZ[Ljava/lang/String;Ljava/lang/Object;)Landroid/content/pm/UserInfo;

    move-result-object v0
    :try_end_f
    .catch Landroid/os/UserManager$CheckedUserOperationException; {:try_start_b .. :try_end_f} :catch_10

    return-object v0

    .line 5351
    :catch_10
    move-exception v0

    .line 5352
    .local v0, "e":Landroid/os/UserManager$CheckedUserOperationException;
    invoke-virtual {v0}, Landroid/os/UserManager$CheckedUserOperationException;->toServiceSpecificException()Landroid/os/ServiceSpecificException;

    move-result-object v1

    throw v1
.end method

.method public createProfileForUserWithThrow(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Landroid/content/pm/UserInfo;
    .registers 8
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "userId"    # I
    .param p5, "disallowedPackages"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceSpecificException;
        }
    .end annotation

    .line 5330
    invoke-static {p3}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(I)V

    .line 5332
    :try_start_3
    invoke-direct/range {p0 .. p5}, Lcom/android/server/pm/UserManagerService;->createUserInternal(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Landroid/content/pm/UserInfo;

    move-result-object v0
    :try_end_7
    .catch Landroid/os/UserManager$CheckedUserOperationException; {:try_start_3 .. :try_end_7} :catch_8

    return-object v0

    .line 5333
    :catch_8
    move-exception v0

    .line 5334
    .local v0, "e":Landroid/os/UserManager$CheckedUserOperationException;
    invoke-virtual {v0}, Landroid/os/UserManager$CheckedUserOperationException;->toServiceSpecificException()Landroid/os/ServiceSpecificException;

    move-result-object v1

    throw v1
.end method

.method public createRestrictedProfileWithThrow(Ljava/lang/String;I)Landroid/content/pm/UserInfo;
    .registers 11
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "parentUserId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceSpecificException;
        }
    .end annotation

    .line 6068
    const-string/jumbo v0, "setupRestrictedProfile"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 6069
    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v3, "android.os.usertype.full.RESTRICTED"

    move-object v1, p0

    move-object v2, p1

    move v5, p2

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/UserManagerService;->createProfileForUserWithThrow(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 6071
    .local v0, "user":Landroid/content/pm/UserInfo;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 6073
    .local v1, "identity":J
    :try_start_15
    const-string/jumbo v3, "no_modify_accounts"

    iget v4, v0, Landroid/content/pm/UserInfo;->id:I

    const/4 v5, 0x1

    invoke-virtual {p0, v3, v5, v4}, Lcom/android/server/pm/UserManagerService;->setUserRestriction(Ljava/lang/String;ZI)V

    .line 6076
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string/jumbo v4, "location_mode"

    iget v6, v0, Landroid/content/pm/UserInfo;->id:I

    const/4 v7, 0x0

    invoke-static {v3, v4, v7, v6}, Landroid/provider/Settings$Secure;->putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    .line 6079
    const-string/jumbo v3, "no_share_location"

    iget v4, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p0, v3, v5, v4}, Lcom/android/server/pm/UserManagerService;->setUserRestriction(Ljava/lang/String;ZI)V
    :try_end_35
    .catchall {:try_start_15 .. :try_end_35} :catchall_3a

    .line 6081
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6082
    nop

    .line 6083
    return-object v0

    .line 6081
    :catchall_3a
    move-exception v3

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6082
    throw v3
.end method

.method public createUserWithAttributes(Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;)Landroid/os/UserHandle;
    .registers 19
    .param p1, "userName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "userIcon"    # Landroid/graphics/Bitmap;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "accountName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "accountType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "accountOptions"    # Landroid/os/PersistableBundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceSpecificException;
        }
    .end annotation

    .line 5400
    move-object v7, p0

    move-object v8, p4

    invoke-static {p3}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(I)V

    .line 5402
    move-object/from16 v9, p5

    move-object/from16 v10, p6

    invoke-direct {p0, v9, v10}, Lcom/android/server/pm/UserManagerService;->someUserHasAccountNoChecks(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3e

    .line 5409
    const/16 v5, -0x2710

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    :try_start_16
    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/UserManagerService;->createUserInternal(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Landroid/content/pm/UserInfo;

    move-result-object v0
    :try_end_1a
    .catch Landroid/os/UserManager$CheckedUserOperationException; {:try_start_16 .. :try_end_1a} :catch_36

    .line 5412
    .local v0, "userInfo":Landroid/content/pm/UserInfo;
    nop

    .line 5414
    if-eqz v8, :cond_24

    .line 5415
    iget-object v1, v7, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    iget v2, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v1, v2, p4}, Lcom/android/server/pm/UserManagerService$LocalService;->setUserIcon(ILandroid/graphics/Bitmap;)V

    .line 5418
    :cond_24
    iget v2, v0, Landroid/content/pm/UserInfo;->id:I

    const/4 v6, 0x1

    move-object v1, p0

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/UserManagerService;->setSeedAccountDataNoChecks(ILjava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;Z)V

    .line 5420
    invoke-virtual {v0}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    return-object v1

    .line 5410
    .end local v0    # "userInfo":Landroid/content/pm/UserInfo;
    :catch_36
    move-exception v0

    move-object v1, v0

    move-object v0, v1

    .line 5411
    .local v0, "e":Landroid/os/UserManager$CheckedUserOperationException;
    invoke-virtual {v0}, Landroid/os/UserManager$CheckedUserOperationException;->toServiceSpecificException()Landroid/os/ServiceSpecificException;

    move-result-object v1

    throw v1

    .line 5403
    .end local v0    # "e":Landroid/os/UserManager$CheckedUserOperationException;
    :cond_3e
    new-instance v0, Landroid/os/ServiceSpecificException;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Landroid/os/ServiceSpecificException;-><init>(I)V

    throw v0
.end method

.method public createUserWithThrow(Ljava/lang/String;Ljava/lang/String;I)Landroid/content/pm/UserInfo;
    .registers 10
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceSpecificException;
        }
    .end annotation

    .line 5361
    invoke-static {p3}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(I)V

    .line 5363
    const/16 v4, -0x2710

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    :try_start_a
    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/UserManagerService;->createUserInternal(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Landroid/content/pm/UserInfo;

    move-result-object v0
    :try_end_e
    .catch Landroid/os/UserManager$CheckedUserOperationException; {:try_start_a .. :try_end_e} :catch_f

    return-object v0

    .line 5365
    :catch_f
    move-exception v0

    .line 5366
    .local v0, "e":Landroid/os/UserManager$CheckedUserOperationException;
    invoke-virtual {v0}, Landroid/os/UserManager$CheckedUserOperationException;->toServiceSpecificException()Landroid/os/ServiceSpecificException;

    move-result-object v1

    throw v1
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 26
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 7194
    move-object/from16 v13, p0

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    iget-object v0, v13, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-string v1, "UserManagerService"

    invoke-static {v0, v1, v14}, Lcom/android/internal/util/DumpUtils;->checkDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v0

    if-nez v0, :cond_11

    return-void

    .line 7196
    :cond_11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 7197
    .local v16, "now":J
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    .line 7198
    .local v18, "nowRealtime":J
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 7200
    .local v4, "sb":Ljava/lang/StringBuilder;
    const/4 v0, -0x1

    if-eqz v15, :cond_60

    array-length v1, v15

    if-lez v1, :cond_60

    .line 7201
    const/4 v1, 0x0

    aget-object v2, v15, v1

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    const/4 v5, 0x1

    sparse-switch v3, :sswitch_data_3ac

    :cond_2f
    goto :goto_43

    :sswitch_30
    const-string v3, "--user"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    goto :goto_44

    :sswitch_39
    const-string v1, "--visibility-mediator"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    move v1, v5

    goto :goto_44

    :goto_43
    move v1, v0

    :goto_44
    packed-switch v1, :pswitch_data_3b6

    goto :goto_60

    .line 7206
    :pswitch_48
    iget-object v0, v13, Lcom/android/server/pm/UserManagerService;->mUserVisibilityMediator:Lcom/android/server/pm/UserVisibilityMediator;

    invoke-virtual {v0, v14, v15}, Lcom/android/server/pm/UserVisibilityMediator;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 7207
    return-void

    .line 7203
    :pswitch_4e
    aget-object v0, v15, v5

    invoke-static {v0}, Landroid/os/UserHandle;->parseUserArg(Ljava/lang/String;)I

    move-result v3

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-wide/from16 v5, v16

    move-wide/from16 v7, v18

    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/UserManagerService;->dumpUser(Ljava/io/PrintWriter;ILjava/lang/StringBuilder;JJ)V

    .line 7204
    return-void

    .line 7211
    :cond_60
    :goto_60
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v1

    .line 7212
    .local v1, "currentUserId":I
    const-string v2, "Current user: "

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7213
    const/16 v2, -0x2710

    if-eq v1, v2, :cond_71

    .line 7214
    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(I)V

    goto :goto_76

    .line 7216
    :cond_71
    const-string v2, "N/A"

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7219
    :goto_76
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 7220
    iget-object v2, v13, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v2

    .line 7221
    :try_start_7c
    iget-object v3, v13, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_7f
    .catchall {:try_start_7c .. :try_end_7f} :catchall_398

    .line 7222
    :try_start_7f
    const-string v5, "Users:"

    invoke-virtual {v14, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7223
    const/4 v5, 0x0

    move v11, v5

    .local v11, "i":I
    :goto_86
    iget-object v5, v13, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v11, v5, :cond_b3

    .line 7224
    iget-object v5, v13, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v5, v11}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/UserManagerService$UserData;

    move-object/from16 v20, v5

    .line 7225
    .local v20, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v20, :cond_9d

    .line 7226
    move/from16 v21, v11

    goto :goto_ad

    .line 7228
    :cond_9d
    move-object/from16 v5, p0

    move-object/from16 v6, p2

    move-object/from16 v7, v20

    move-object v8, v4

    move-wide/from16 v9, v16

    move/from16 v21, v11

    .end local v11    # "i":I
    .local v21, "i":I
    move-wide/from16 v11, v18

    invoke-direct/range {v5 .. v12}, Lcom/android/server/pm/UserManagerService;->dumpUserLocked(Ljava/io/PrintWriter;Lcom/android/server/pm/UserManagerService$UserData;Ljava/lang/StringBuilder;JJ)V

    .line 7223
    .end local v20    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_ad
    add-int/lit8 v11, v21, 0x1

    .end local v21    # "i":I
    .restart local v11    # "i":I
    goto :goto_86

    .line 7230
    .end local v11    # "i":I
    :catchall_b0
    move-exception v0

    goto/16 :goto_3a7

    .line 7223
    .restart local v11    # "i":I
    :cond_b3
    move/from16 v21, v11

    .line 7230
    .end local v11    # "i":I
    monitor-exit v3
    :try_end_b6
    .catchall {:try_start_7f .. :try_end_b6} :catchall_b0

    .line 7232
    :try_start_b6
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 7233
    const-string v3, "Device properties:"

    invoke-virtual {v14, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7234
    const-string v3, "  Device policy global restrictions:"

    invoke-virtual {v14, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7235
    iget-object v3, v13, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_c6
    .catchall {:try_start_b6 .. :try_end_c6} :catchall_398

    .line 7236
    :try_start_c6
    const-string v5, "    "

    iget-object v6, v13, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 7238
    invoke-virtual {v6, v0}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v0

    .line 7236
    invoke-static {v14, v5, v0}, Lcom/android/server/pm/UserRestrictionsUtils;->dumpRestrictions(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 7239
    monitor-exit v3
    :try_end_d2
    .catchall {:try_start_c6 .. :try_end_d2} :catchall_3a4

    .line 7240
    :try_start_d2
    const-string v0, "  Guest restrictions:"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7241
    iget-object v3, v13, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    monitor-enter v3
    :try_end_da
    .catchall {:try_start_d2 .. :try_end_da} :catchall_398

    .line 7242
    :try_start_da
    const-string v0, "    "

    iget-object v5, v13, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    invoke-static {v14, v0, v5}, Lcom/android/server/pm/UserRestrictionsUtils;->dumpRestrictions(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 7243
    monitor-exit v3
    :try_end_e2
    .catchall {:try_start_da .. :try_end_e2} :catchall_3a1

    .line 7244
    :try_start_e2
    iget-object v3, v13, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_e5
    .catchall {:try_start_e2 .. :try_end_e5} :catchall_398

    .line 7245
    :try_start_e5
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 7246
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  Device managed: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v13, Lcom/android/server/pm/UserManagerService;->mIsDeviceManaged:Z

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7247
    iget-object v0, v13, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->size()I

    move-result v0

    if-lez v0, :cond_123

    .line 7248
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 7249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  Recently removed userIds: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v13, Lcom/android/server/pm/UserManagerService;->mRecentlyRemovedIds:Ljava/util/LinkedList;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_123

    .line 7251
    :catchall_120
    move-exception v0

    goto/16 :goto_39f

    :cond_123
    :goto_123
    monitor-exit v3
    :try_end_124
    .catchall {:try_start_e5 .. :try_end_124} :catchall_120

    .line 7252
    :try_start_124
    iget-object v3, v13, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    monitor-enter v3
    :try_end_127
    .catchall {:try_start_124 .. :try_end_127} :catchall_398

    .line 7253
    :try_start_127
    const-string v0, "  Started users state: ["

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7254
    iget-object v0, v13, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    iget-object v0, v0, Lcom/android/server/pm/UserManagerService$WatchedUserStates;->states:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    .line 7255
    .local v0, "size":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_135
    if-ge v5, v0, :cond_166

    .line 7256
    iget-object v6, v13, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    iget-object v6, v6, Lcom/android/server/pm/UserManagerService$WatchedUserStates;->states:Landroid/util/SparseIntArray;

    invoke-virtual {v6, v5}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v6

    .line 7257
    .local v6, "userId":I
    iget-object v7, v13, Lcom/android/server/pm/UserManagerService;->mUserStates:Lcom/android/server/pm/UserManagerService$WatchedUserStates;

    iget-object v7, v7, Lcom/android/server/pm/UserManagerService$WatchedUserStates;->states:Landroid/util/SparseIntArray;

    invoke-virtual {v7, v5}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v7

    .line 7258
    .local v7, "state":I
    invoke-virtual {v14, v6}, Ljava/io/PrintWriter;->print(I)V

    .line 7259
    const/16 v8, 0x3d

    invoke-virtual {v14, v8}, Ljava/io/PrintWriter;->print(C)V

    .line 7260
    invoke-static {v7}, Lcom/android/server/am/UserState;->stateToString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7261
    add-int/lit8 v8, v0, -0x1

    if-eq v5, v8, :cond_163

    const-string v8, ", "

    invoke-virtual {v14, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_163

    .line 7264
    .end local v0    # "size":I
    .end local v5    # "i":I
    .end local v6    # "userId":I
    .end local v7    # "state":I
    :catchall_160
    move-exception v0

    goto/16 :goto_39d

    .line 7255
    .restart local v0    # "size":I
    .restart local v5    # "i":I
    :cond_163
    :goto_163
    add-int/lit8 v5, v5, 0x1

    goto :goto_135

    :cond_166
    nop

    .line 7263
    .end local v5    # "i":I
    const/16 v5, 0x5d

    invoke-virtual {v14, v5}, Ljava/io/PrintWriter;->println(C)V

    .line 7264
    .end local v0    # "size":I
    monitor-exit v3
    :try_end_16d
    .catchall {:try_start_127 .. :try_end_16d} :catchall_160

    .line 7265
    :try_start_16d
    iget-object v3, v13, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_170
    .catchall {:try_start_16d .. :try_end_170} :catchall_398

    .line 7266
    :try_start_170
    const-string v0, "  Cached user IDs: "

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7267
    iget-object v0, v13, Lcom/android/server/pm/UserManagerService;->mUserIds:[I

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7268
    const-string v0, "  Cached user IDs (including pre-created): "

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7269
    iget-object v0, v13, Lcom/android/server/pm/UserManagerService;->mUserIdsIncludingPreCreated:[I

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7270
    monitor-exit v3
    :try_end_18d
    .catchall {:try_start_170 .. :try_end_18d} :catchall_39a

    .line 7271
    :try_start_18d
    monitor-exit v2
    :try_end_18e
    .catchall {:try_start_18d .. :try_end_18e} :catchall_398

    .line 7273
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 7274
    iget-object v0, v13, Lcom/android/server/pm/UserManagerService;->mUserVisibilityMediator:Lcom/android/server/pm/UserVisibilityMediator;

    invoke-virtual {v0, v14, v15}, Lcom/android/server/pm/UserVisibilityMediator;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 7275
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 7278
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 7279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Max users: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/UserManager;->getMaxSupportedUsers()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 7280
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " (limit reached: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->isUserLimitReached()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Supports switchable users: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/UserManager;->supportsMultipleUsers()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  All guests ephemeral: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x11101a4

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Force ephemeral users: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v13, Lcom/android/server/pm/UserManagerService;->mForceEphemeralUsers:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7285
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->isHeadlessSystemUserMode()Z

    move-result v3

    .line 7286
    .local v3, "isHeadlessSystemUserMode":Z
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Is headless-system mode: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7287
    sget-boolean v0, Lcom/android/internal/os/RoSystemProperties;->MULTIUSER_HEADLESS_SYSTEM_USER:Z

    if-eq v3, v0, :cond_23f

    .line 7288
    const-string v0, "  (differs from the current default build value)"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7290
    :cond_23f
    const-string/jumbo v0, "persist.debug.user_mode_emulation"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_25a

    .line 7291
    const-string v0, "  (emulated by \'cmd user set-system-user-mode-emulation\')"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7292
    iget-boolean v0, v13, Lcom/android/server/pm/UserManagerService;->mUpdatingSystemUserMode:Z

    if-eqz v0, :cond_25a

    .line 7293
    const-string v0, "  (and being updated after boot)"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7296
    :cond_25a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  User version: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v13, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Owner name: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->getOwnerName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7301
    iget-object v5, v13, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v5

    .line 7302
    :try_start_28b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Boot user: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v13, Lcom/android/server/pm/UserManagerService;->mBootUser:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7303
    monitor-exit v5
    :try_end_2a2
    .catchall {:try_start_28b .. :try_end_2a2} :catchall_395

    .line 7304
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can add private profile: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Lcom/android/server/pm/UserManagerService;->canAddPrivateProfile(I)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7306
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 7307
    const-string v0, "Number of listeners for"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7308
    iget-object v2, v13, Lcom/android/server/pm/UserManagerService;->mUserRestrictionsListeners:Ljava/util/ArrayList;

    monitor-enter v2

    .line 7309
    :try_start_2c5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  restrictions: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v13, Lcom/android/server/pm/UserManagerService;->mUserRestrictionsListeners:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7310
    monitor-exit v2
    :try_end_2e0
    .catchall {:try_start_2c5 .. :try_end_2e0} :catchall_392

    .line 7311
    iget-object v5, v13, Lcom/android/server/pm/UserManagerService;->mUserLifecycleListeners:Ljava/util/ArrayList;

    monitor-enter v5

    .line 7312
    :try_start_2e3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  user lifecycle events: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v13, Lcom/android/server/pm/UserManagerService;->mUserLifecycleListeners:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7313
    monitor-exit v5
    :try_end_2fe
    .catchall {:try_start_2e3 .. :try_end_2fe} :catchall_38f

    .line 7316
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 7317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User types version: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v13, Lcom/android/server/pm/UserManagerService;->mUserTypeVersion:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User types ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v13, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " types):"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7319
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_337
    iget-object v2, v13, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v0, v2, :cond_370

    .line 7320
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v13, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v5, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 7321
    iget-object v2, v13, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/UserTypeDetails;

    const-string v5, "        "

    invoke-virtual {v2, v14, v5}, Lcom/android/server/pm/UserTypeDetails;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 7319
    add-int/lit8 v0, v0, 0x1

    goto :goto_337

    :cond_370
    nop

    .line 7326
    .end local v0    # "i":I
    new-instance v0, Landroid/util/IndentingPrintWriter;

    invoke-direct {v0, v14}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;)V

    move-object v2, v0

    .line 7329
    .local v2, "ipw":Landroid/util/IndentingPrintWriter;
    :try_start_377
    invoke-virtual {v2}, Landroid/util/IndentingPrintWriter;->println()V

    .line 7330
    iget-object v0, v13, Lcom/android/server/pm/UserManagerService;->mSystemPackageInstaller:Lcom/android/server/pm/UserSystemPackageInstaller;

    invoke-virtual {v0, v2}, Lcom/android/server/pm/UserSystemPackageInstaller;->dump(Landroid/util/IndentingPrintWriter;)V
    :try_end_37f
    .catchall {:try_start_377 .. :try_end_37f} :catchall_383

    .line 7334
    invoke-virtual {v2}, Landroid/util/IndentingPrintWriter;->close()V

    .line 7335
    .end local v2    # "ipw":Landroid/util/IndentingPrintWriter;
    return-void

    .line 7326
    .restart local v2    # "ipw":Landroid/util/IndentingPrintWriter;
    :catchall_383
    move-exception v0

    move-object v5, v0

    :try_start_385
    invoke-virtual {v2}, Landroid/util/IndentingPrintWriter;->close()V
    :try_end_388
    .catchall {:try_start_385 .. :try_end_388} :catchall_389

    goto :goto_38e

    :catchall_389
    move-exception v0

    move-object v6, v0

    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_38e
    throw v5

    .line 7313
    .end local v2    # "ipw":Landroid/util/IndentingPrintWriter;
    :catchall_38f
    move-exception v0

    :try_start_390
    monitor-exit v5
    :try_end_391
    .catchall {:try_start_390 .. :try_end_391} :catchall_38f

    throw v0

    .line 7310
    :catchall_392
    move-exception v0

    :try_start_393
    monitor-exit v2
    :try_end_394
    .catchall {:try_start_393 .. :try_end_394} :catchall_392

    throw v0

    .line 7303
    :catchall_395
    move-exception v0

    :try_start_396
    monitor-exit v5
    :try_end_397
    .catchall {:try_start_396 .. :try_end_397} :catchall_395

    throw v0

    .line 7271
    .end local v3    # "isHeadlessSystemUserMode":Z
    :catchall_398
    move-exception v0

    goto :goto_3a9

    .line 7270
    :catchall_39a
    move-exception v0

    :try_start_39b
    monitor-exit v3
    :try_end_39c
    .catchall {:try_start_39b .. :try_end_39c} :catchall_39a

    .end local v1    # "currentUserId":I
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    .end local v16    # "now":J
    .end local v18    # "nowRealtime":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    .end local p2    # "pw":Ljava/io/PrintWriter;
    .end local p3    # "args":[Ljava/lang/String;
    :try_start_39c
    throw v0
    :try_end_39d
    .catchall {:try_start_39c .. :try_end_39d} :catchall_398

    .line 7264
    .restart local v1    # "currentUserId":I
    .restart local v4    # "sb":Ljava/lang/StringBuilder;
    .restart local v16    # "now":J
    .restart local v18    # "nowRealtime":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    .restart local p2    # "pw":Ljava/io/PrintWriter;
    .restart local p3    # "args":[Ljava/lang/String;
    :goto_39d
    :try_start_39d
    monitor-exit v3
    :try_end_39e
    .catchall {:try_start_39d .. :try_end_39e} :catchall_160

    .end local v1    # "currentUserId":I
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    .end local v16    # "now":J
    .end local v18    # "nowRealtime":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    .end local p2    # "pw":Ljava/io/PrintWriter;
    .end local p3    # "args":[Ljava/lang/String;
    :try_start_39e
    throw v0
    :try_end_39f
    .catchall {:try_start_39e .. :try_end_39f} :catchall_398

    .line 7251
    .restart local v1    # "currentUserId":I
    .restart local v4    # "sb":Ljava/lang/StringBuilder;
    .restart local v16    # "now":J
    .restart local v18    # "nowRealtime":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    .restart local p2    # "pw":Ljava/io/PrintWriter;
    .restart local p3    # "args":[Ljava/lang/String;
    :goto_39f
    :try_start_39f
    monitor-exit v3
    :try_end_3a0
    .catchall {:try_start_39f .. :try_end_3a0} :catchall_120

    .end local v1    # "currentUserId":I
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    .end local v16    # "now":J
    .end local v18    # "nowRealtime":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    .end local p2    # "pw":Ljava/io/PrintWriter;
    .end local p3    # "args":[Ljava/lang/String;
    :try_start_3a0
    throw v0
    :try_end_3a1
    .catchall {:try_start_3a0 .. :try_end_3a1} :catchall_398

    .line 7243
    .restart local v1    # "currentUserId":I
    .restart local v4    # "sb":Ljava/lang/StringBuilder;
    .restart local v16    # "now":J
    .restart local v18    # "nowRealtime":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    .restart local p2    # "pw":Ljava/io/PrintWriter;
    .restart local p3    # "args":[Ljava/lang/String;
    :catchall_3a1
    move-exception v0

    :try_start_3a2
    monitor-exit v3
    :try_end_3a3
    .catchall {:try_start_3a2 .. :try_end_3a3} :catchall_3a1

    .end local v1    # "currentUserId":I
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    .end local v16    # "now":J
    .end local v18    # "nowRealtime":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    .end local p2    # "pw":Ljava/io/PrintWriter;
    .end local p3    # "args":[Ljava/lang/String;
    :try_start_3a3
    throw v0
    :try_end_3a4
    .catchall {:try_start_3a3 .. :try_end_3a4} :catchall_398

    .line 7239
    .restart local v1    # "currentUserId":I
    .restart local v4    # "sb":Ljava/lang/StringBuilder;
    .restart local v16    # "now":J
    .restart local v18    # "nowRealtime":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    .restart local p2    # "pw":Ljava/io/PrintWriter;
    .restart local p3    # "args":[Ljava/lang/String;
    :catchall_3a4
    move-exception v0

    :try_start_3a5
    monitor-exit v3
    :try_end_3a6
    .catchall {:try_start_3a5 .. :try_end_3a6} :catchall_3a4

    .end local v1    # "currentUserId":I
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    .end local v16    # "now":J
    .end local v18    # "nowRealtime":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    .end local p2    # "pw":Ljava/io/PrintWriter;
    .end local p3    # "args":[Ljava/lang/String;
    :try_start_3a6
    throw v0
    :try_end_3a7
    .catchall {:try_start_3a6 .. :try_end_3a7} :catchall_398

    .line 7230
    .restart local v1    # "currentUserId":I
    .restart local v4    # "sb":Ljava/lang/StringBuilder;
    .restart local v16    # "now":J
    .restart local v18    # "nowRealtime":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    .restart local p2    # "pw":Ljava/io/PrintWriter;
    .restart local p3    # "args":[Ljava/lang/String;
    :goto_3a7
    :try_start_3a7
    monitor-exit v3
    :try_end_3a8
    .catchall {:try_start_3a7 .. :try_end_3a8} :catchall_b0

    .end local v1    # "currentUserId":I
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    .end local v16    # "now":J
    .end local v18    # "nowRealtime":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    .end local p2    # "pw":Ljava/io/PrintWriter;
    .end local p3    # "args":[Ljava/lang/String;
    :try_start_3a8
    throw v0

    .line 7271
    .restart local v1    # "currentUserId":I
    .restart local v4    # "sb":Ljava/lang/StringBuilder;
    .restart local v16    # "now":J
    .restart local v18    # "nowRealtime":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    .restart local p2    # "pw":Ljava/io/PrintWriter;
    .restart local p3    # "args":[Ljava/lang/String;
    :goto_3a9
    monitor-exit v2
    :try_end_3aa
    .catchall {:try_start_3a8 .. :try_end_3aa} :catchall_398

    throw v0

    nop

    :sswitch_data_3ac
    .sparse-switch
        -0x4a601e52 -> :sswitch_39
        0x4f7b216b -> :sswitch_30
    .end sparse-switch

    :pswitch_data_3b6
    .packed-switch 0x0
        :pswitch_4e
        :pswitch_48
    .end packed-switch
.end method

.method public enforceCrossProfileIntentFilterAccess(IIIZ)V
    .registers 8
    .param p1, "sourceUserId"    # I
    .param p2, "targetUserId"    # I
    .param p3, "callingUid"    # I
    .param p4, "addCrossProfileIntentFilter"    # Z

    .line 3007
    invoke-virtual {p0, p1, p2, p4}, Lcom/android/server/pm/UserManagerService;->isCrossProfileIntentFilterAccessible(IIZ)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3012
    return-void

    .line 3009
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CrossProfileIntentFilter cannot be accessed by user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public evictCredentialEncryptionKey(I)V
    .registers 8
    .param p1, "userId"    # I

    .line 2180
    const-string v0, "evict CE key"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 2181
    invoke-static {}, Landroid/app/ActivityManagerNative;->getDefault()Landroid/app/IActivityManager;

    move-result-object v0

    .line 2182
    .local v0, "am":Landroid/app/IActivityManager;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 2184
    .local v1, "identity":J
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->isProfileUnchecked(I)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 2185
    const/4 v3, 0x3

    goto :goto_16

    .line 2186
    :cond_15
    const/4 v3, 0x2

    :goto_16
    nop

    .line 2188
    .local v3, "userStartMode":I
    :try_start_17
    invoke-interface {v0, p1, v3}, Landroid/app/IActivityManager;->restartUserInBackground(II)I
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_1a} :catch_21
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1f

    .line 2192
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2193
    nop

    .line 2194
    return-void

    .line 2192
    :catchall_1f
    move-exception v4

    goto :goto_27

    .line 2189
    :catch_21
    move-exception v4

    .line 2190
    .local v4, "re":Landroid/os/RemoteException;
    :try_start_22
    invoke-virtual {v4}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v5

    .end local v0    # "am":Landroid/app/IActivityManager;
    .end local v1    # "identity":J
    .end local v3    # "userStartMode":I
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    throw v5
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_1f

    .line 2192
    .end local v4    # "re":Landroid/os/RemoteException;
    .restart local v0    # "am":Landroid/app/IActivityManager;
    .restart local v1    # "identity":J
    .restart local v3    # "userStartMode":I
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_27
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2193
    throw v4
.end method

.method public exists(I)Z
    .registers 3
    .param p1, "userId"    # I

    .line 2980
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/UserManagerService$LocalService;->exists(I)Z

    move-result v0

    return v0
.end method

.method public getApplicationRestrictions(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 6577
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->getApplicationRestrictionsForUser(Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method public getApplicationRestrictionsForUser(Ljava/lang/String;I)Landroid/os/Bundle;
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 6589
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-ne v0, p2, :cond_14

    .line 6590
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUidForPackage(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroid/os/UserHandle;->isSameApp(II)Z

    move-result v0

    if-nez v0, :cond_28

    .line 6591
    :cond_14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "get application restrictions for other user/app "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkSystemOrRoot(Ljava/lang/String;)V

    .line 6593
    :cond_28
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mAppRestrictionsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6595
    :try_start_2b
    invoke-static {p1, p2}, Lcom/android/server/pm/UserManagerService;->readApplicationRestrictionsLAr(Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 6596
    :catchall_31
    move-exception v1

    monitor-exit v0
    :try_end_33
    .catchall {:try_start_2b .. :try_end_33} :catchall_31

    throw v1
.end method

.method public getBootUser()I
    .registers 3

    .line 1316
    const-string v0, "Get boot user"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 1318
    :try_start_5
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getBootUserUnchecked()I

    move-result v0
    :try_end_9
    .catch Landroid/os/UserManager$CheckedUserOperationException; {:try_start_5 .. :try_end_9} :catch_a

    return v0

    .line 1319
    :catch_a
    move-exception v0

    .line 1320
    .local v0, "e":Landroid/os/UserManager$CheckedUserOperationException;
    invoke-virtual {v0}, Landroid/os/UserManager$CheckedUserOperationException;->toServiceSpecificException()Landroid/os/ServiceSpecificException;

    move-result-object v1

    throw v1
.end method

.method public getCommunalProfileId()I
    .registers 2

    .line 1393
    const-string v0, "get communal profile user id"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 1394
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getCommunalProfileIdUnchecked()I

    move-result v0

    return v0
.end method

.method public getCredentialOwnerProfile(I)I
    .registers 5
    .param p1, "userId"    # I

    .line 1619
    const-string v0, "get the credential owner"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 1620
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/LockPatternUtils;->isSeparateProfileChallengeEnabled(I)Z

    move-result v0

    if-nez v0, :cond_21

    .line 1621
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1622
    :try_start_10
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getProfileParentLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 1623
    .local v1, "profileParent":Landroid/content/pm/UserInfo;
    if-eqz v1, :cond_1c

    .line 1624
    iget v2, v1, Landroid/content/pm/UserInfo;->id:I

    monitor-exit v0

    return v2

    .line 1626
    .end local v1    # "profileParent":Landroid/content/pm/UserInfo;
    :catchall_1a
    move-exception v1

    goto :goto_1f

    .line 1623
    .restart local v1    # "profileParent":Landroid/content/pm/UserInfo;
    :cond_1c
    nop

    .line 1626
    .end local v1    # "profileParent":Landroid/content/pm/UserInfo;
    monitor-exit v0

    goto :goto_21

    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_10 .. :try_end_20} :catchall_1a

    throw v1

    .line 1629
    :cond_21
    :goto_21
    return p1
.end method

.method public getCrossProfileIntentFilterAccessControl(II)I
    .registers 6
    .param p1, "sourceUserId"    # I
    .param p2, "targetUserId"    # I

    .line 3074
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getCrossProfileIntentFilterAccessControl(I)I

    move-result v0

    .line 3075
    .local v0, "sourceAccessControlLevel":I
    invoke-direct {p0, p2}, Lcom/android/server/pm/UserManagerService;->getCrossProfileIntentFilterAccessControl(I)I

    move-result v1

    .line 3076
    .local v1, "targetAccessControlLevel":I
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 3077
    .local v2, "effectiveAccessControl":I
    return v2
.end method

.method getCurrentAndTargetUserIds()Landroid/util/Pair;
    .registers 5
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2527
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getActivityManagerInternal()Landroid/app/ActivityManagerInternal;

    move-result-object v0

    .line 2528
    .local v0, "activityManagerInternal":Landroid/app/ActivityManagerInternal;
    if-nez v0, :cond_1d

    .line 2529
    const-string v1, "UserManagerService"

    const-string v2, "getCurrentAndTargetUserId() called too early, ActivityManagerInternal is not set yet"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2531
    new-instance v1, Landroid/util/Pair;

    const/16 v2, -0x2710

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    .line 2533
    :cond_1d
    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->getCurrentAndTargetUserIds()Landroid/util/Pair;

    move-result-object v1

    return-object v1
.end method

.method getCurrentUserId()I
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2545
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getActivityManagerInternal()Landroid/app/ActivityManagerInternal;

    move-result-object v0

    .line 2546
    .local v0, "activityManagerInternal":Landroid/app/ActivityManagerInternal;
    if-nez v0, :cond_10

    .line 2547
    const-string v1, "UserManagerService"

    const-string v2, "getCurrentUserId() called too early, ActivityManagerInternal is not set yet"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2549
    const/16 v1, -0x2710

    return v1

    .line 2551
    :cond_10
    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->getCurrentUserId()I

    move-result v1

    return v1
.end method

.method public getDefaultGuestRestrictions()Landroid/os/Bundle;
    .registers 4

    .line 3262
    const-string v0, "getDefaultGuestRestrictions"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 3263
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    monitor-enter v0

    .line 3264
    :try_start_8
    new-instance v1, Landroid/os/Bundle;

    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    invoke-direct {v1, v2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    monitor-exit v0

    return-object v1

    .line 3265
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_11

    throw v1
.end method

.method getFreeProfileBadgeLU(ILjava/lang/String;)I
    .registers 9
    .param p1, "parentUserId"    # I
    .param p2, "userType"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 8105
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 8106
    .local v0, "usedBadges":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 8107
    .local v1, "userSize":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    if-ge v2, v1, :cond_3a

    .line 8108
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v3, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 8110
    .local v3, "ui":Landroid/content/pm/UserInfo;
    iget-object v4, v3, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_37

    iget v4, v3, Landroid/content/pm/UserInfo;->profileGroupId:I

    if-ne v4, p1, :cond_37

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget v5, v3, Landroid/content/pm/UserInfo;->id:I

    .line 8112
    invoke-virtual {v4, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    if-nez v4, :cond_37

    .line 8113
    iget v4, v3, Landroid/content/pm/UserInfo;->profileBadge:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 8107
    .end local v3    # "ui":Landroid/content/pm/UserInfo;
    :cond_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_3a
    nop

    .line 8116
    .end local v2    # "i":I
    invoke-virtual {p0, p2}, Lcom/android/server/pm/UserManagerService;->getMaxUsersOfTypePerParent(Ljava/lang/String;)I

    move-result v2

    .line 8117
    .local v2, "maxUsersOfType":I
    const/4 v3, -0x1

    if-ne v2, v3, :cond_45

    .line 8118
    const v2, 0x7fffffff

    .line 8120
    :cond_45
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_46
    if-ge v3, v2, :cond_56

    .line 8121
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_53

    .line 8122
    return v3

    .line 8120
    :cond_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_46

    :cond_56
    nop

    .line 8125
    .end local v3    # "i":I
    const/4 v3, 0x0

    return v3
.end method

.method public getGuestUsers()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/UserInfo;",
            ">;"
        }
    .end annotation

    .line 6094
    const-string v0, "getGuestUsers"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 6095
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6096
    .local v0, "guestUsers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/UserInfo;>;"
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1

    .line 6097
    :try_start_d
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 6098
    .local v2, "size":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_14
    if-ge v3, v2, :cond_41

    .line 6099
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v4, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 6100
    .local v4, "user":Landroid/content/pm/UserInfo;
    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isGuest()Z

    move-result v5

    if-eqz v5, :cond_3e

    iget-boolean v5, v4, Landroid/content/pm/UserInfo;->guestToRemove:Z

    if-nez v5, :cond_3e

    iget-boolean v5, v4, Landroid/content/pm/UserInfo;->preCreated:Z

    if-nez v5, :cond_3e

    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget v6, v4, Landroid/content/pm/UserInfo;->id:I

    .line 6101
    invoke-virtual {v5, v6}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v5

    if-nez v5, :cond_3e

    .line 6102
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 6105
    .end local v2    # "size":I
    .end local v3    # "i":I
    .end local v4    # "user":Landroid/content/pm/UserInfo;
    :catchall_3c
    move-exception v2

    goto :goto_44

    .line 6098
    .restart local v2    # "size":I
    .restart local v3    # "i":I
    :cond_3e
    :goto_3e
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_41
    nop

    .line 6105
    .end local v2    # "size":I
    .end local v3    # "i":I
    monitor-exit v1

    .line 6106
    return-object v0

    .line 6105
    :goto_44
    monitor-exit v1
    :try_end_45
    .catchall {:try_start_d .. :try_end_45} :catchall_3c

    throw v2
.end method

.method getInternalForInjectorOnly()Lcom/android/server/pm/UserManagerInternal;
    .registers 2

    .line 1150
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    return-object v0
.end method

.method public getMainDisplayIdAssignedToUser()I
    .registers 3

    .line 2599
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 2600
    .local v0, "userId":I
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserVisibilityMediator:Lcom/android/server/pm/UserVisibilityMediator;

    invoke-virtual {v1, v0}, Lcom/android/server/pm/UserVisibilityMediator;->getMainDisplayAssignedToUser(I)I

    move-result v1

    .line 2601
    .local v1, "displayId":I
    return v1
.end method

.method public getMainUserId()I
    .registers 2

    .line 1274
    const-string v0, "get main user id"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 1275
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getMainUserIdUnchecked()I

    move-result v0

    return v0
.end method

.method getMaxUsersOfTypePerParent(Ljava/lang/String;)I
    .registers 4
    .param p1, "userType"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 8075
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 8076
    .local v0, "type":Lcom/android/server/pm/UserTypeDetails;
    if-nez v0, :cond_c

    .line 8077
    const/4 v1, 0x0

    return v1

    .line 8079
    :cond_c
    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->getMaxUsersOfTypePerParent(Lcom/android/server/pm/UserTypeDetails;)I

    move-result v1

    return v1
.end method

.method getNextAvailableId()I
    .registers 8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 7014
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 7015
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->scanNextAvailableIdLocked()I

    move-result v1

    .line 7016
    .local v1, "nextId":I
    if-ltz v1, :cond_d

    .line 7017
    monitor-exit v0

    return v1

    .line 7029
    .end local v1    # "nextId":I
    :catchall_b
    move-exception v1

    goto :goto_55

    .line 7021
    .restart local v1    # "nextId":I
    :cond_d
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v2

    if-lez v2, :cond_43

    .line 7022
    const-string v2, "UserManagerService"

    const-string v3, "All available IDs are used. Recycling LRU ids."

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7023
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->clear()V

    .line 7024
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mRecentlyRemovedIds:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_27
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 7025
    .local v3, "recentlyRemovedId":Ljava/lang/Integer;
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 7026
    .end local v3    # "recentlyRemovedId":Ljava/lang/Integer;
    goto :goto_27

    .line 7027
    :cond_3e
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->scanNextAvailableIdLocked()I

    move-result v2

    move v1, v2

    .line 7029
    :cond_43
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_3 .. :try_end_44} :catchall_b

    .line 7031
    invoke-static {}, Landroid/os/UserManager;->invalidateStaticUserProperties()V

    .line 7032
    invoke-static {}, Landroid/os/UserManager;->invalidateUserPropertiesCache()V

    .line 7033
    if-ltz v1, :cond_4d

    .line 7036
    return v1

    .line 7034
    :cond_4d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "No user id available!"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 7029
    .end local v1    # "nextId":I
    :goto_55
    :try_start_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_b

    throw v1
.end method

.method public getPreInstallableSystemPackages(Ljava/lang/String;)[Ljava/lang/String;
    .registers 4
    .param p1, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 5893
    const-string v0, "getPreInstallableSystemPackages"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 5894
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mSystemPackageInstaller:Lcom/android/server/pm/UserSystemPackageInstaller;

    .line 5895
    invoke-virtual {v0, p1}, Lcom/android/server/pm/UserSystemPackageInstaller;->getInstallablePackagesForUserType(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 5896
    .local v0, "installableSystemPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez v0, :cond_f

    .line 5897
    const/4 v1, 0x0

    return-object v1

    .line 5899
    :cond_f
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1
.end method

.method public getPreviousFullUserToEnterForeground()I
    .registers 13

    .line 1369
    const-string v0, "get previous user"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 1370
    const/16 v0, -0x2710

    .line 1371
    .local v0, "previousUser":I
    const-wide/16 v1, 0x0

    .line 1372
    .local v1, "latestEnteredTime":J
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v3

    .line 1373
    .local v3, "currentUser":I
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v4

    .line 1374
    :try_start_10
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v5

    .line 1375
    .local v5, "userSize":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_17
    if-ge v6, v5, :cond_53

    .line 1376
    iget-object v7, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/UserManagerService$UserData;

    .line 1377
    .local v7, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v8, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v8, v8, Landroid/content/pm/UserInfo;->id:I

    .line 1378
    .local v8, "userId":I
    if-eq v8, v3, :cond_50

    iget-object v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v9}, Landroid/content/pm/UserInfo;->isFull()Z

    move-result v9

    if-eqz v9, :cond_50

    iget-object v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-boolean v9, v9, Landroid/content/pm/UserInfo;->partial:Z

    if-nez v9, :cond_50

    iget-object v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 1379
    invoke-virtual {v9}, Landroid/content/pm/UserInfo;->isEnabled()Z

    move-result v9

    if-eqz v9, :cond_50

    iget-object v9, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v9, v8}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v9

    if-nez v9, :cond_50

    .line 1380
    iget-wide v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->mLastEnteredForegroundTimeMillis:J

    .line 1381
    .local v9, "userEnteredTime":J
    cmp-long v11, v9, v1

    if-lez v11, :cond_50

    .line 1382
    move-wide v1, v9

    .line 1383
    move v0, v8

    goto :goto_50

    .line 1387
    .end local v5    # "userSize":I
    .end local v6    # "i":I
    .end local v7    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v8    # "userId":I
    .end local v9    # "userEnteredTime":J
    :catchall_4e
    move-exception v5

    goto :goto_56

    .line 1375
    .restart local v5    # "userSize":I
    .restart local v6    # "i":I
    :cond_50
    :goto_50
    add-int/lit8 v6, v6, 0x1

    goto :goto_17

    :cond_53
    nop

    .line 1387
    .end local v5    # "userSize":I
    .end local v6    # "i":I
    monitor-exit v4

    .line 1388
    return v0

    .line 1387
    :goto_56
    monitor-exit v4
    :try_end_57
    .catchall {:try_start_10 .. :try_end_57} :catchall_4e

    throw v5
.end method

.method public getPrimaryUser()Landroid/content/pm/UserInfo;
    .registers 7

    .line 1259
    const-string/jumbo v0, "query users"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 1260
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1261
    :try_start_9
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 1262
    .local v1, "userSize":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_10
    if-ge v2, v1, :cond_33

    .line 1263
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v3, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 1264
    .local v3, "ui":Landroid/content/pm/UserInfo;
    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isPrimary()Z

    move-result v4

    if-eqz v4, :cond_30

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    iget v5, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v4, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    if-nez v4, :cond_30

    .line 1265
    monitor-exit v0

    return-object v3

    .line 1268
    .end local v1    # "userSize":I
    .end local v2    # "i":I
    .end local v3    # "ui":Landroid/content/pm/UserInfo;
    :catchall_2e
    move-exception v1

    goto :goto_37

    .line 1262
    .restart local v1    # "userSize":I
    .restart local v2    # "i":I
    :cond_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_33
    nop

    .line 1268
    .end local v1    # "userSize":I
    .end local v2    # "i":I
    monitor-exit v0

    .line 1269
    const/4 v0, 0x0

    return-object v0

    .line 1268
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_9 .. :try_end_38} :catchall_2e

    throw v1
.end method

.method public getProfileAccessibilityLabelResId(I)I
    .registers 5
    .param p1, "userId"    # I

    .line 2432
    const-string v0, "getProfileAccessibilityLabelResId"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2434
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoNoChecks(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 2435
    .local v0, "userInfo":Landroid/content/pm/UserInfo;
    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetails(Landroid/content/pm/UserInfo;)Lcom/android/server/pm/UserTypeDetails;

    move-result-object v1

    .line 2436
    .local v1, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_11

    if-nez v1, :cond_12

    :cond_11
    goto :goto_17

    .line 2439
    :cond_12
    invoke-virtual {v1}, Lcom/android/server/pm/UserTypeDetails;->getAccessibilityString()I

    move-result v2

    return v2

    .line 2437
    :goto_17
    const/4 v2, 0x0

    return v2
.end method

.method public getProfileIds(ILjava/lang/String;ZZ)[I
    .registers 15
    .param p1, "userId"    # I
    .param p2, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "enabledOnly"    # Z
    .param p4, "excludeHidden"    # Z

    .line 1480
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq p1, v0, :cond_1b

    .line 1481
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "getting profiles related to user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 1483
    :cond_1b
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 1484
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1483
    invoke-static {v0, v1}, Lcom/motorola/internal/security/MotoSecurityUtils;->getVaultProfileFilePickerAction(Landroid/content/Context;I)I

    move-result v0

    .line 1485
    .local v0, "vaultFilePickerAction":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v8

    .line 1487
    .local v8, "ident":J
    :try_start_29
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_42

    .line 1488
    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, v0

    :try_start_32
    invoke-direct/range {v2 .. v7}, Lcom/android/server/pm/UserManagerService;->getProfileIdsLU(ILjava/lang/String;ZZI)Landroid/util/IntArray;

    move-result-object v2

    .line 1489
    invoke-virtual {v2}, Landroid/util/IntArray;->toArray()[I

    move-result-object v2

    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_32 .. :try_end_3b} :catchall_3f

    .line 1492
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1488
    return-object v2

    .line 1490
    :catchall_3f
    move-exception v2

    :try_start_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    .end local v0    # "vaultFilePickerAction":I
    .end local v8    # "ident":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    .end local p2    # "userType":Ljava/lang/String;
    .end local p3    # "enabledOnly":Z
    .end local p4    # "excludeHidden":Z
    :try_start_41
    throw v2
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_42

    .line 1492
    .restart local v0    # "vaultFilePickerAction":I
    .restart local v8    # "ident":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    .restart local p2    # "userType":Ljava/lang/String;
    .restart local p3    # "enabledOnly":Z
    .restart local p4    # "excludeHidden":Z
    :catchall_42
    move-exception v1

    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1493
    throw v1
.end method

.method public getProfileIds(IZ)[I
    .registers 5
    .param p1, "userId"    # I
    .param p2, "enabledOnly"    # Z

    .line 1467
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/android/server/pm/UserManagerService;->getProfileIds(ILjava/lang/String;ZZ)[I

    move-result-object v0

    return-object v0
.end method

.method public getProfileIdsExcludingHidden(IZ)[I
    .registers 5
    .param p1, "userId"    # I
    .param p2, "enabledOnly"    # Z

    .line 1603
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/android/server/pm/UserManagerService;->getProfileIds(ILjava/lang/String;ZZ)[I

    move-result-object v0

    return-object v0
.end method

.method public getProfileLabelResId(I)I
    .registers 6
    .param p1, "userId"    # I

    .line 2419
    const-string v0, "getProfileLabelResId"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2421
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoNoChecks(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 2422
    .local v0, "userInfo":Landroid/content/pm/UserInfo;
    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetails(Landroid/content/pm/UserInfo;)Lcom/android/server/pm/UserTypeDetails;

    move-result-object v1

    .line 2423
    .local v1, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_11

    if-nez v1, :cond_12

    :cond_11
    goto :goto_19

    .line 2426
    :cond_12
    iget v2, v0, Landroid/content/pm/UserInfo;->profileBadge:I

    .line 2427
    .local v2, "userIndex":I
    invoke-virtual {v1, v2}, Lcom/android/server/pm/UserTypeDetails;->getLabel(I)I

    move-result v3

    return v3

    .line 2424
    .end local v2    # "userIndex":I
    :goto_19
    const/4 v2, 0x0

    return v2
.end method

.method public getProfileParent(I)Landroid/content/pm/UserInfo;
    .registers 4
    .param p1, "userId"    # I

    .line 1672
    const-string v0, "android.permission.INTERACT_ACROSS_USERS"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->hasManageUsersOrPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1677
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1678
    :try_start_b
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getProfileParentLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 1679
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_11

    throw v1

    .line 1673
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You need MANAGE_USERS or INTERACT_ACROSS_USERS permission to get the profile parent"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getProfileParentId(I)I
    .registers 3
    .param p1, "userId"    # I

    .line 1684
    const-string v0, "get the profile parent"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 1685
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getProfileParentIdUnchecked(I)I

    move-result v0

    return v0
.end method

.method public getProfileType(I)Ljava/lang/String;
    .registers 5
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2460
    const-string v0, "getProfileType"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2461
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2462
    :try_start_8
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 2463
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v1, :cond_1e

    .line 2464
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isProfile()Z

    move-result v2

    nop

    if-eqz v2, :cond_1a

    iget-object v2, v1, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    goto :goto_1c

    .line 2467
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_18
    move-exception v1

    goto :goto_21

    .line 2464
    .restart local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_1a
    const-string v2, ""

    :goto_1c
    monitor-exit v0

    return-object v2

    .line 2466
    :cond_1e
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 2467
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_18

    throw v1
.end method

.method public getProfiles(IZ)Ljava/util/List;
    .registers 14
    .param p1, "userId"    # I
    .param p2, "enabledOnly"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/List<",
            "Landroid/content/pm/UserInfo;",
            ">;"
        }
    .end annotation

    .line 1444
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq p1, v0, :cond_1d

    .line 1445
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "getting profiles related to user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 1446
    const/4 v0, 0x1

    .local v0, "returnFullInfo":Z
    goto :goto_21

    .line 1448
    .end local v0    # "returnFullInfo":Z
    :cond_1d
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasCreateUsersPermission()Z

    move-result v0

    .line 1450
    .restart local v0    # "returnFullInfo":Z
    :goto_21
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 1451
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 1450
    invoke-static {v1, v2}, Lcom/motorola/internal/security/MotoSecurityUtils;->getVaultProfileFilePickerAction(Landroid/content/Context;I)I

    move-result v7

    .line 1452
    .local v7, "vaultFilePickerAction":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v8

    .line 1454
    .local v8, "ident":J
    :try_start_2f
    iget-object v10, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v10
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_44

    .line 1455
    const/4 v3, 0x0

    move-object v1, p0

    move v2, p1

    move v4, p2

    move v5, v0

    move v6, v7

    :try_start_38
    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/UserManagerService;->getProfilesLU(ILjava/lang/String;ZZI)Ljava/util/List;

    move-result-object v1

    monitor-exit v10
    :try_end_3d
    .catchall {:try_start_38 .. :try_end_3d} :catchall_41

    .line 1459
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1455
    return-object v1

    .line 1457
    :catchall_41
    move-exception v1

    :try_start_42
    monitor-exit v10
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_41

    .end local v0    # "returnFullInfo":Z
    .end local v7    # "vaultFilePickerAction":I
    .end local v8    # "ident":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    .end local p2    # "enabledOnly":Z
    :try_start_43
    throw v1
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_44

    .line 1459
    .restart local v0    # "returnFullInfo":Z
    .restart local v7    # "vaultFilePickerAction":I
    .restart local v8    # "ident":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    .restart local p2    # "enabledOnly":Z
    :catchall_44
    move-exception v1

    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1460
    throw v1
.end method

.method public getRemainingCreatableProfileCount(Ljava/lang/String;I)I
    .registers 4
    .param p1, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 3827
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/pm/UserManagerService;->getRemainingCreatableProfileCount(Ljava/lang/String;IZ)I

    move-result v0

    return v0
.end method

.method public getRemainingCreatableUserCount(Ljava/lang/String;)I
    .registers 10
    .param p1, "userType"    # Ljava/lang/String;

    .line 3704
    const-string v0, "get the remaining number of users that can be added."

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 3705
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 3706
    .local v0, "type":Lcom/android/server/pm/UserTypeDetails;
    const/4 v1, 0x0

    if-eqz v0, :cond_16

    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->isUserTypeEnabled(Lcom/android/server/pm/UserTypeDetails;)Z

    move-result v2

    if-nez v2, :cond_18

    :cond_16
    goto/16 :goto_89

    .line 3709
    :cond_18
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2

    .line 3710
    :try_start_1b
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getAliveUsersExcludingGuestsCountLU()I

    move-result v3

    .line 3714
    .local v3, "userCount":I
    invoke-static {p1}, Landroid/os/UserManager;->isUserTypeGuest(Ljava/lang/String;)Z

    move-result v4

    const v5, 0x7fffffff

    if-nez v4, :cond_2e

    invoke-static {p1}, Landroid/os/UserManager;->isUserTypeDemo(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2f

    :cond_2e
    goto :goto_37

    .line 3716
    :cond_2f
    invoke-static {}, Landroid/os/UserManager;->getMaxSupportedUsers()I

    move-result v4

    sub-int/2addr v4, v3

    goto :goto_38

    .line 3747
    .end local v3    # "userCount":I
    :catchall_35
    move-exception v1

    goto :goto_87

    .line 3715
    .restart local v3    # "userCount":I
    :goto_37
    move v4, v5

    .line 3716
    :goto_38
    nop

    .line 3719
    .local v4, "result":I
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->isManagedProfile()Z

    move-result v6

    if-eqz v6, :cond_5d

    .line 3720
    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const-string v7, "android.software.managed_users"

    invoke-virtual {v6, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4f

    .line 3722
    monitor-exit v2

    return v1

    .line 3725
    :cond_4f
    const/4 v6, 0x1

    if-gtz v4, :cond_54

    move v7, v6

    goto :goto_55

    :cond_54
    move v7, v1

    :goto_55
    if-ne v3, v6, :cond_58

    goto :goto_59

    :cond_58
    move v6, v1

    :goto_59
    and-int/2addr v6, v7

    if-eqz v6, :cond_5d

    .line 3726
    const/4 v4, 0x1

    .line 3731
    :cond_5d
    if-gtz v4, :cond_66

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->isVaultProfile()Z

    move-result v6

    if-eqz v6, :cond_66

    .line 3732
    const/4 v4, 0x1

    .line 3736
    :cond_66
    if-gtz v4, :cond_6a

    .line 3737
    monitor-exit v2

    return v1

    .line 3741
    :cond_6a
    nop

    .line 3742
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getMaxAllowed()I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :cond_73

    .line 3743
    goto :goto_7c

    .line 3744
    :cond_73
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getMaxAllowed()I

    move-result v5

    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getNumberOfUsersOfType(Ljava/lang/String;)I

    move-result v6

    sub-int/2addr v5, v6

    .line 3741
    :goto_7c
    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    move v4, v5

    .line 3746
    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    monitor-exit v2

    return v1

    .line 3747
    .end local v3    # "userCount":I
    .end local v4    # "result":I
    :goto_87
    monitor-exit v2
    :try_end_88
    .catchall {:try_start_1b .. :try_end_88} :catchall_35

    throw v1

    .line 3707
    :goto_89
    return v1
.end method

.method public getSeedAccountName(I)Ljava/lang/String;
    .registers 5
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 7095
    const-string v0, "Cannot get seed account information"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 7096
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 7097
    :try_start_8
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v1

    .line 7098
    .local v1, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v1, :cond_10

    const/4 v2, 0x0

    goto :goto_12

    :cond_10
    iget-object v2, v1, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountName:Ljava/lang/String;

    :goto_12
    monitor-exit v0

    return-object v2

    .line 7099
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_8 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public getSeedAccountOptions(I)Landroid/os/PersistableBundle;
    .registers 5
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 7113
    const-string v0, "Cannot get seed account information"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 7114
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 7115
    :try_start_8
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v1

    .line 7116
    .local v1, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v1, :cond_10

    const/4 v2, 0x0

    goto :goto_12

    :cond_10
    iget-object v2, v1, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountOptions:Landroid/os/PersistableBundle;

    :goto_12
    monitor-exit v0

    return-object v2

    .line 7117
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_8 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public getSeedAccountType(I)Ljava/lang/String;
    .registers 5
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 7104
    const-string v0, "Cannot get seed account information"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 7105
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 7106
    :try_start_8
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v1

    .line 7107
    .local v1, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v1, :cond_10

    const/4 v2, 0x0

    goto :goto_12

    :cond_10
    iget-object v2, v1, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountType:Ljava/lang/String;

    :goto_12
    monitor-exit v0

    return-object v2

    .line 7108
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_8 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public getUserAccount(I)Ljava/lang/String;
    .registers 4
    .param p1, "userId"    # I

    .line 1227
    const-string v0, "get user account"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUserAndAcrossUsersFullPermission(Ljava/lang/String;)V

    .line 1228
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1229
    :try_start_8
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v1, v1, Lcom/android/server/pm/UserManagerService$UserData;->account:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    .line 1230
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_8 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public getUserBadgeColorResId(I)I
    .registers 6
    .param p1, "userId"    # I

    .line 2344
    const-string/jumbo v0, "getUserBadgeColorResId"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2346
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoNoChecks(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 2347
    .local v0, "userInfo":Landroid/content/pm/UserInfo;
    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetails(Landroid/content/pm/UserInfo;)Lcom/android/server/pm/UserTypeDetails;

    move-result-object v1

    .line 2348
    .local v1, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_18

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lcom/android/server/pm/UserTypeDetails;->hasBadge()Z

    move-result v2

    if-nez v2, :cond_19

    :cond_18
    goto :goto_20

    .line 2352
    :cond_19
    iget v2, v0, Landroid/content/pm/UserInfo;->profileBadge:I

    invoke-virtual {v1, v2}, Lcom/android/server/pm/UserTypeDetails;->getBadgeColor(I)I

    move-result v2

    return v2

    .line 2349
    :goto_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Requested badge dark color for non-badged user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UserManagerService"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2350
    const/4 v2, 0x0

    return v2
.end method

.method public getUserBadgeDarkColorResId(I)I
    .registers 6
    .param p1, "userId"    # I

    .line 2360
    const-string/jumbo v0, "getUserBadgeDarkColorResId"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2362
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoNoChecks(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 2363
    .local v0, "userInfo":Landroid/content/pm/UserInfo;
    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetails(Landroid/content/pm/UserInfo;)Lcom/android/server/pm/UserTypeDetails;

    move-result-object v1

    .line 2364
    .local v1, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_18

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lcom/android/server/pm/UserTypeDetails;->hasBadge()Z

    move-result v2

    if-nez v2, :cond_19

    :cond_18
    goto :goto_20

    .line 2368
    :cond_19
    iget v2, v0, Landroid/content/pm/UserInfo;->profileBadge:I

    invoke-virtual {v1, v2}, Lcom/android/server/pm/UserTypeDetails;->getDarkThemeBadgeColor(I)I

    move-result v2

    return v2

    .line 2365
    :goto_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Requested badge color for non-badged user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UserManagerService"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2366
    const/4 v2, 0x0

    return v2
.end method

.method public getUserBadgeLabelResId(I)I
    .registers 6
    .param p1, "userId"    # I

    .line 2327
    const-string/jumbo v0, "getUserBadgeLabelResId"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2329
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoNoChecks(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 2330
    .local v0, "userInfo":Landroid/content/pm/UserInfo;
    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetails(Landroid/content/pm/UserInfo;)Lcom/android/server/pm/UserTypeDetails;

    move-result-object v1

    .line 2331
    .local v1, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_18

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lcom/android/server/pm/UserTypeDetails;->hasBadge()Z

    move-result v2

    if-nez v2, :cond_19

    :cond_18
    goto :goto_20

    .line 2335
    :cond_19
    iget v2, v0, Landroid/content/pm/UserInfo;->profileBadge:I

    .line 2336
    .local v2, "badgeIndex":I
    invoke-virtual {v1, v2}, Lcom/android/server/pm/UserTypeDetails;->getBadgeLabel(I)I

    move-result v3

    return v3

    .line 2332
    .end local v2    # "badgeIndex":I
    :goto_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Requested badge label for non-badged user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UserManagerService"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2333
    const/4 v2, 0x0

    return v2
.end method

.method public getUserBadgeNoBackgroundResId(I)I
    .registers 5
    .param p1, "userId"    # I

    .line 2395
    const-string/jumbo v0, "getUserBadgeNoBackgroundResId"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2397
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetailsNoChecks(I)Lcom/android/server/pm/UserTypeDetails;

    move-result-object v0

    .line 2398
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->hasBadge()Z

    move-result v1

    if-nez v1, :cond_13

    :cond_12
    goto :goto_18

    .line 2402
    :cond_13
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getBadgeNoBackground()I

    move-result v1

    return v1

    .line 2399
    :goto_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Requested badge (no background) for non-badged user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2400
    const/4 v1, 0x0

    return v1
.end method

.method public getUserBadgeResId(I)I
    .registers 5
    .param p1, "userId"    # I

    .line 2384
    const-string/jumbo v0, "getUserBadgeResId"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2385
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetailsNoChecks(I)Lcom/android/server/pm/UserTypeDetails;

    move-result-object v0

    .line 2386
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->hasBadge()Z

    move-result v1

    if-nez v1, :cond_13

    :cond_12
    goto :goto_18

    .line 2390
    :cond_13
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getBadgePlain()I

    move-result v1

    return v1

    .line 2387
    :goto_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Requested badge for non-badged user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2388
    const/4 v1, 0x0

    return v1
.end method

.method public getUserCreationTime(I)J
    .registers 7
    .param p1, "userId"    # I

    .line 6852
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 6853
    .local v0, "callingUserId":I
    const/4 v1, 0x0

    .line 6854
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2

    .line 6855
    if-ne v0, p1, :cond_12

    .line 6856
    :try_start_a
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v3

    move-object v1, v3

    goto :goto_21

    .line 6863
    :catchall_10
    move-exception v3

    goto :goto_30

    .line 6858
    :cond_12
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getProfileParentLU(I)Landroid/content/pm/UserInfo;

    move-result-object v3

    .line 6859
    .local v3, "parent":Landroid/content/pm/UserInfo;
    if-eqz v3, :cond_21

    iget v4, v3, Landroid/content/pm/UserInfo;->id:I

    if-ne v4, v0, :cond_21

    .line 6860
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v4

    move-object v1, v4

    .line 6863
    .end local v3    # "parent":Landroid/content/pm/UserInfo;
    :cond_21
    :goto_21
    monitor-exit v2
    :try_end_22
    .catchall {:try_start_a .. :try_end_22} :catchall_10

    .line 6864
    if-eqz v1, :cond_27

    .line 6868
    iget-wide v2, v1, Landroid/content/pm/UserInfo;->creationTime:J

    return-wide v2

    .line 6865
    :cond_27
    new-instance v2, Ljava/lang/SecurityException;

    const-string/jumbo v3, "userId can only be the calling user or a profile associated with this user"

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 6863
    :goto_30
    :try_start_30
    monitor-exit v2
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_10

    throw v3
.end method

.method public getUserHandle(I)I
    .registers 9
    .param p1, "userSerialNumber"    # I

    .line 6840
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6841
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserIds:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v2, :cond_1c

    aget v4, v1, v3

    .line 6842
    .local v4, "userId":I
    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v5

    .line 6843
    .local v5, "info":Landroid/content/pm/UserInfo;
    if-eqz v5, :cond_19

    iget v6, v5, Landroid/content/pm/UserInfo;->serialNumber:I

    if-ne v6, p1, :cond_19

    monitor-exit v0

    return v4

    .line 6847
    .end local v4    # "userId":I
    .end local v5    # "info":Landroid/content/pm/UserInfo;
    :catchall_17
    move-exception v1

    goto :goto_1f

    .line 6841
    :cond_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 6846
    :cond_1c
    monitor-exit v0

    const/4 v0, -0x1

    return v0

    .line 6847
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_17

    throw v1
.end method

.method public getUserIcon(I)Landroid/os/ParcelFileDescriptor;
    .registers 8
    .param p1, "targetUserId"    # I

    .line 3189
    const-string v0, "android.permission.GET_ACCOUNTS_PRIVILEGED"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->hasManageUsersOrPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 3194
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3195
    :try_start_b
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoNoChecks(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 3196
    .local v1, "targetUserInfo":Landroid/content/pm/UserInfo;
    const/4 v2, 0x0

    if-eqz v1, :cond_16

    iget-boolean v3, v1, Landroid/content/pm/UserInfo;->partial:Z

    if-eqz v3, :cond_17

    :cond_16
    goto :goto_4c

    .line 3201
    :cond_17
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v3

    .line 3202
    .local v3, "callingUserId":I
    invoke-direct {p0, v3}, Lcom/android/server/pm/UserManagerService;->getUserInfoNoChecks(I)Landroid/content/pm/UserInfo;

    move-result-object v4

    .line 3203
    .local v4, "callingUserInfo":Landroid/content/pm/UserInfo;
    invoke-direct {p0, v4, v1}, Lcom/android/server/pm/UserManagerService;->isSameUserOrProfileGroupOrTargetIsCommunal(Landroid/content/pm/UserInfo;Landroid/content/pm/UserInfo;)Z

    move-result v5

    if-nez v5, :cond_2d

    .line 3204
    const-string v5, "get the icon of a user who is not related"

    invoke-static {v5}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    goto :goto_2d

    .line 3211
    .end local v1    # "targetUserInfo":Landroid/content/pm/UserInfo;
    .end local v3    # "callingUserId":I
    .end local v4    # "callingUserInfo":Landroid/content/pm/UserInfo;
    :catchall_2b
    move-exception v1

    goto :goto_65

    .line 3207
    .restart local v1    # "targetUserInfo":Landroid/content/pm/UserInfo;
    .restart local v3    # "callingUserId":I
    .restart local v4    # "callingUserInfo":Landroid/content/pm/UserInfo;
    :cond_2d
    :goto_2d
    iget-object v5, v1, Landroid/content/pm/UserInfo;->iconPath:Ljava/lang/String;

    if-nez v5, :cond_33

    .line 3208
    monitor-exit v0

    return-object v2

    .line 3210
    :cond_33
    iget-object v5, v1, Landroid/content/pm/UserInfo;->iconPath:Ljava/lang/String;

    move-object v1, v5

    .line 3211
    .end local v3    # "callingUserId":I
    .end local v4    # "callingUserInfo":Landroid/content/pm/UserInfo;
    .local v1, "iconPath":Ljava/lang/String;
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_b .. :try_end_37} :catchall_2b

    .line 3214
    :try_start_37
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0x10000000

    invoke-static {v0, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_42
    .catch Ljava/io/FileNotFoundException; {:try_start_37 .. :try_end_42} :catch_43

    return-object v0

    .line 3216
    :catch_43
    move-exception v0

    .line 3217
    .local v0, "e":Ljava/io/FileNotFoundException;
    const-string v3, "UserManagerService"

    const-string v4, "Couldn\'t find icon file"

    invoke-static {v3, v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3219
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    return-object v2

    .line 3197
    .local v1, "targetUserInfo":Landroid/content/pm/UserInfo;
    :goto_4c
    :try_start_4c
    const-string v3, "UserManagerService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "getUserIcon: unknown user #"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3198
    monitor-exit v0

    return-object v2

    .line 3211
    .end local v1    # "targetUserInfo":Landroid/content/pm/UserInfo;
    :goto_65
    monitor-exit v0
    :try_end_66
    .catchall {:try_start_4c .. :try_end_66} :catchall_2b

    throw v1

    .line 3190
    :cond_67
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "You need MANAGE_USERS or GET_ACCOUNTS_PRIVILEGED permissions to: get user icon"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getUserIconBadgeResId(I)I
    .registers 5
    .param p1, "userId"    # I

    .line 2373
    const-string/jumbo v0, "getUserIconBadgeResId"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2374
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetailsNoChecks(I)Lcom/android/server/pm/UserTypeDetails;

    move-result-object v0

    .line 2375
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->hasBadge()Z

    move-result v1

    if-nez v1, :cond_13

    :cond_12
    goto :goto_18

    .line 2379
    :cond_13
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getIconBadge()I

    move-result v1

    return v1

    .line 2376
    :goto_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Requested icon badge for non-badged user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2377
    const/4 v1, 0x0

    return v1
.end method

.method public getUserIds()[I
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4140
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4141
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserIds:[I

    monitor-exit v0

    return-object v1

    .line 4142
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public getUserIdsIncludingPreCreated()[I
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4173
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4174
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserIdsIncludingPreCreated:[I

    monitor-exit v0

    return-object v1

    .line 4175
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public getUserInfo(I)Landroid/content/pm/UserInfo;
    .registers 4
    .param p1, "userId"    # I

    .line 2236
    const-string/jumbo v0, "query user"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 2237
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2238
    :try_start_9
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/pm/UserManagerService;->userWithName(Landroid/content/pm/UserInfo;)Landroid/content/pm/UserInfo;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 2239
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public getUserJourneyLogger()Lcom/android/server/pm/UserJourneyLogger;
    .registers 2

    .line 8218
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    return-object v0
.end method

.method public getUserName()Ljava/lang/String;
    .registers 6
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2619
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 2620
    .local v0, "callingUid":I
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasQueryOrCreateUsersPermission()Z

    move-result v1

    nop

    if-nez v1, :cond_1c

    const-string v1, "android.permission.GET_ACCOUNTS_PRIVILEGED"

    .line 2621
    invoke-static {v1, v0}, Lcom/android/server/pm/UserManagerService;->hasPermissionGranted(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_1c

    .line 2623
    :cond_14
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "You need MANAGE_USERS, CREATE_USERS, QUERY_USERS, or GET_ACCOUNTS_PRIVILEGED permissions to: get user name"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2626
    :cond_1c
    :goto_1c
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 2627
    .local v1, "userId":I
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2628
    :try_start_23
    invoke-direct {p0, v1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/server/pm/UserManagerService;->userWithName(Landroid/content/pm/UserInfo;)Landroid/content/pm/UserInfo;

    move-result-object v3

    .line 2629
    .local v3, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v3, :cond_37

    iget-object v4, v3, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    if-eqz v4, :cond_37

    .line 2630
    iget-object v4, v3, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    monitor-exit v2

    return-object v4

    .line 2633
    .end local v3    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_35
    move-exception v3

    goto :goto_3b

    .line 2632
    .restart local v3    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_37
    const-string v4, ""

    monitor-exit v2

    return-object v4

    .line 2633
    .end local v3    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_3b
    monitor-exit v2
    :try_end_3c
    .catchall {:try_start_23 .. :try_end_3c} :catchall_35

    throw v3
.end method

.method public getUserPropertiesCopy(I)Landroid/content/pm/UserProperties;
    .registers 7
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2295
    const-string/jumbo v0, "getUserProperties"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2296
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserPropertiesInternal(I)Landroid/content/pm/UserProperties;

    move-result-object v0

    .line 2297
    .local v0, "origProperties":Landroid/content/pm/UserProperties;
    if-eqz v0, :cond_25

    .line 2298
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const/16 v2, 0x3e8

    if-ne v1, v2, :cond_16

    const/4 v1, 0x1

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    .line 2299
    .local v1, "exposeAllFields":Z
    :goto_17
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasManageUsersPermission()Z

    move-result v2

    .line 2300
    .local v2, "hasManage":Z
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasQueryUsersPermission()Z

    move-result v3

    .line 2301
    .local v3, "hasQuery":Z
    new-instance v4, Landroid/content/pm/UserProperties;

    invoke-direct {v4, v0, v1, v2, v3}, Landroid/content/pm/UserProperties;-><init>(Landroid/content/pm/UserProperties;ZZZ)V

    return-object v4

    .line 2304
    .end local v1    # "exposeAllFields":Z
    .end local v2    # "hasManage":Z
    .end local v3    # "hasQuery":Z
    :cond_25
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot access properties for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getUserRestrictionSource(Ljava/lang/String;I)I
    .registers 7
    .param p1, "restrictionKey"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 3449
    invoke-virtual {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->getUserRestrictionSources(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 3451
    .local v0, "enforcingUsers":Ljava/util/List;, "Ljava/util/List<Landroid/os/UserManager$EnforcingUser;>;"
    const/4 v1, 0x0

    .line 3452
    .local v1, "result":I
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_b
    if-ltz v2, :cond_1b

    .line 3453
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserManager$EnforcingUser;

    invoke-virtual {v3}, Landroid/os/UserManager$EnforcingUser;->getUserRestrictionSource()I

    move-result v3

    or-int/2addr v1, v3

    .line 3452
    add-int/lit8 v2, v2, -0x1

    goto :goto_b

    :cond_1b
    nop

    .line 3455
    .end local v2    # "i":I
    return v1
.end method

.method public getUserRestrictionSources(Ljava/lang/String;I)Ljava/util/List;
    .registers 7
    .param p1, "restrictionKey"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Landroid/os/UserManager$EnforcingUser;",
            ">;"
        }
    .end annotation

    .line 3461
    const-string v0, "call getUserRestrictionSources."

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryUsersPermission(Ljava/lang/String;)V

    .line 3464
    invoke-virtual {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_10

    .line 3465
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 3468
    :cond_10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3471
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Landroid/os/UserManager$EnforcingUser;>;"
    invoke-virtual {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->hasBaseUserRestriction(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 3472
    new-instance v1, Landroid/os/UserManager$EnforcingUser;

    const/16 v2, -0x2710

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/os/UserManager$EnforcingUser;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3476
    :cond_26
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getDevicePolicyManagerInternal()Landroid/app/admin/DevicePolicyManagerInternal;

    move-result-object v1

    .line 3477
    .local v1, "dpmi":Landroid/app/admin/DevicePolicyManagerInternal;
    if-eqz v1, :cond_33

    .line 3478
    invoke-virtual {v1, p1, p2}, Landroid/app/admin/DevicePolicyManagerInternal;->getUserRestrictionSources(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 3480
    :cond_33
    return-object v0
.end method

.method public getUserRestrictions(I)Landroid/os/Bundle;
    .registers 3
    .param p1, "userId"    # I

    .line 3489
    const-string/jumbo v0, "getUserRestrictions"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 3490
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getEffectiveUserRestrictions(I)Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/BundleUtils;->clone(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method public getUserSerialNumber(I)I
    .registers 5
    .param p1, "userId"    # I

    .line 6816
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6817
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 6818
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v1, :cond_e

    iget v2, v1, Landroid/content/pm/UserInfo;->serialNumber:I

    goto :goto_f

    .line 6819
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_c
    move-exception v1

    goto :goto_11

    .line 6818
    .restart local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_e
    const/4 v2, -0x1

    :goto_f
    monitor-exit v0

    return v2

    .line 6819
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_c

    throw v1
.end method

.method public getUserStartRealtime()J
    .registers 6

    .line 2638
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 2639
    .local v0, "userId":I
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2640
    :try_start_b
    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v2

    .line 2641
    .local v2, "user":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v2, :cond_17

    .line 2642
    iget-wide v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->startRealtime:J

    monitor-exit v1

    return-wide v3

    .line 2645
    .end local v2    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_15
    move-exception v2

    goto :goto_1b

    .line 2644
    .restart local v2    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_17
    monitor-exit v1

    const-wide/16 v3, 0x0

    return-wide v3

    .line 2645
    .end local v2    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_1b
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_b .. :try_end_1c} :catchall_15

    throw v2
.end method

.method public getUserStatusBarIconResId(I)I
    .registers 5
    .param p1, "userId"    # I

    .line 2407
    const-string/jumbo v0, "getUserStatusBarIconResId"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2409
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetailsNoChecks(I)Lcom/android/server/pm/UserTypeDetails;

    move-result-object v0

    .line 2410
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->hasBadge()Z

    move-result v1

    if-nez v1, :cond_13

    :cond_12
    goto :goto_18

    .line 2414
    :cond_13
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getStatusBarIcon()I

    move-result v1

    return v1

    .line 2411
    :goto_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Requested status bar icon for non-badged user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2412
    const/4 v1, 0x0

    return v1
.end method

.method public getUserSwitchability(I)I
    .registers 9
    .param p1, "userId"    # I

    .line 2783
    const-string/jumbo v0, "getUserSwitchability"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2785
    new-instance v0, Lcom/android/server/utils/TimingsTraceAndSlog;

    invoke-direct {v0}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>()V

    .line 2786
    .local v0, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "getUserSwitchability-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2788
    const/4 v1, 0x0

    .line 2790
    .local v1, "flags":I
    const-string v2, "TM.isInCall"

    invoke-virtual {v0, v2}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2791
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 2793
    .local v2, "identity":J
    :try_start_2a
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-class v5, Landroid/telecom/TelecomManager;

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telecom/TelecomManager;

    .line 2795
    .local v4, "telecomManager":Landroid/telecom/TelecomManager;
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->enforceTelephonyFeatureMappingForPublicApis()Z

    move-result v5

    if-eqz v5, :cond_55

    .line 2796
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    const-string v6, "android.software.telecom"

    invoke-virtual {v5, v6}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5f

    .line 2798
    if-eqz v4, :cond_5f

    invoke-virtual {v4}, Landroid/telecom/TelecomManager;->isInCall()Z

    move-result v5

    if-eqz v5, :cond_5f

    .line 2799
    or-int/lit8 v1, v1, 0x1

    goto :goto_5f

    .line 2808
    .end local v4    # "telecomManager":Landroid/telecom/TelecomManager;
    :catchall_53
    move-exception v4

    goto :goto_b5

    .line 2803
    .restart local v4    # "telecomManager":Landroid/telecom/TelecomManager;
    :cond_55
    if-eqz v4, :cond_5f

    invoke-virtual {v4}, Landroid/telecom/TelecomManager;->isInCall()Z

    move-result v5
    :try_end_5b
    .catchall {:try_start_2a .. :try_end_5b} :catchall_53

    if-eqz v5, :cond_5f

    .line 2804
    or-int/lit8 v1, v1, 0x1

    .line 2808
    .end local v4    # "telecomManager":Landroid/telecom/TelecomManager;
    :cond_5f
    :goto_5f
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2809
    nop

    .line 2810
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2812
    const-string/jumbo v4, "hasUserRestriction-DISALLOW_USER_SWITCH"

    invoke-virtual {v0, v4}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2813
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    const-string/jumbo v5, "no_user_switch"

    invoke-virtual {v4, v5, p1}, Lcom/android/server/pm/UserManagerService$LocalService;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_79

    .line 2814
    or-int/lit8 v1, v1, 0x2

    .line 2816
    :cond_79
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2819
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->isHeadlessSystemUserMode()Z

    move-result v4

    if-nez v4, :cond_b1

    .line 2820
    const-string v4, "getInt-ALLOW_USER_SWITCHING_WHEN_SYSTEM_USER_LOCKED"

    invoke-virtual {v0, v4}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2821
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 2822
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 2821
    const-string v5, "allow_user_switching_when_system_user_locked"

    const/4 v6, 0x0

    invoke-static {v4, v5, v6}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    if-eqz v4, :cond_98

    const/4 v4, 0x1

    goto :goto_99

    :cond_98
    move v4, v6

    .line 2824
    .local v4, "allowUserSwitchingWhenSystemUserLocked":Z
    :goto_99
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2825
    const-string/jumbo v5, "isUserUnlocked-USER_SYSTEM"

    invoke-virtual {v0, v5}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2826
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    invoke-virtual {v5, v6}, Lcom/android/server/pm/UserManagerService$LocalService;->isUserUnlocked(I)Z

    move-result v5

    .line 2827
    .local v5, "systemUserUnlocked":Z
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2829
    if-nez v4, :cond_b1

    if-nez v5, :cond_b1

    .line 2830
    or-int/lit8 v1, v1, 0x4

    .line 2833
    .end local v4    # "allowUserSwitchingWhenSystemUserLocked":Z
    .end local v5    # "systemUserUnlocked":Z
    :cond_b1
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 2835
    return v1

    .line 2808
    :goto_b5
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2809
    throw v4
.end method

.method public getUserUnlockRealtime()J
    .registers 5

    .line 2650
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2651
    :try_start_3
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-static {v1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v1

    .line 2652
    .local v1, "user":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v1, :cond_17

    .line 2653
    iget-wide v2, v1, Lcom/android/server/pm/UserManagerService$UserData;->unlockRealtime:J

    monitor-exit v0

    return-wide v2

    .line 2656
    .end local v1    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_15
    move-exception v1

    goto :goto_1b

    .line 2655
    .restart local v1    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_17
    monitor-exit v0

    const-wide/16 v2, 0x0

    return-wide v2

    .line 2656
    .end local v1    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_15

    throw v1
.end method

.method public getUsers(Z)Ljava/util/List;
    .registers 3
    .param p1, "excludeDying"    # Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Landroid/content/pm/UserInfo;",
            ">;"
        }
    .end annotation

    .line 1412
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1, v0}, Lcom/android/server/pm/UserManagerService;->getUsers(ZZZ)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getUsers(ZZZ)Ljava/util/List;
    .registers 5
    .param p1, "excludePartial"    # Z
    .param p2, "excludeDying"    # Z
    .param p3, "excludePreCreated"    # Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZ)",
            "Ljava/util/List<",
            "Landroid/content/pm/UserInfo;",
            ">;"
        }
    .end annotation

    .line 1419
    const-string/jumbo v0, "query users"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 1420
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/UserManagerService;->getUsersInternal(ZZZ)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getVisibleUsers()[I
    .registers 4

    .line 2584
    const-string v0, "android.permission.INTERACT_ACROSS_USERS"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->hasManageUsersOrPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 2588
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2590
    .local v0, "ident":J
    :try_start_c
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUserVisibilityMediator:Lcom/android/server/pm/UserVisibilityMediator;

    invoke-virtual {v2}, Lcom/android/server/pm/UserVisibilityMediator;->getVisibleUsers()Landroid/util/IntArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/IntArray;->toArray()[I

    move-result-object v2
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_1a

    .line 2592
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2590
    return-object v2

    .line 2592
    :catchall_1a
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2593
    throw v2

    .line 2585
    .end local v0    # "ident":J
    :cond_1f
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Caller needs MANAGE_USERS or INTERACT_ACROSS_USERS permission to get list of visible users"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hasBadge(I)Z
    .registers 4
    .param p1, "userId"    # I

    .line 2320
    const-string/jumbo v0, "hasBadge"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2321
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserTypeDetailsNoChecks(I)Lcom/android/server/pm/UserTypeDetails;

    move-result-object v0

    .line 2322
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->hasBadge()Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x1

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    return v1
.end method

.method public hasBaseUserRestriction(Ljava/lang/String;I)Z
    .registers 7
    .param p1, "restrictionKey"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 3495
    const-string/jumbo v0, "hasBaseUserRestriction"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 3496
    invoke-static {p1}, Lcom/android/server/pm/UserRestrictionsUtils;->isValidRestriction(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    .line 3497
    return v1

    .line 3499
    :cond_e
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3500
    :try_start_11
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v2, p2}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v2

    .line 3501
    .local v2, "bundle":Landroid/os/Bundle;
    if-eqz v2, :cond_23

    invoke-virtual {v2, p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_23

    const/4 v1, 0x1

    goto :goto_23

    .line 3502
    .end local v2    # "bundle":Landroid/os/Bundle;
    :catchall_21
    move-exception v1

    goto :goto_25

    .line 3501
    .restart local v2    # "bundle":Landroid/os/Bundle;
    :cond_23
    :goto_23
    monitor-exit v0

    return v1

    .line 3502
    .end local v2    # "bundle":Landroid/os/Bundle;
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_11 .. :try_end_26} :catchall_21

    throw v1
.end method

.method hasProfile(I)Z
    .registers 8
    .param p1, "userId"    # I

    .line 8134
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 8135
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 8136
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 8137
    .local v2, "userSize":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_e
    if-ge v3, v2, :cond_2c

    .line 8138
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v4, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 8139
    .local v4, "profile":Landroid/content/pm/UserInfo;
    iget v5, v4, Landroid/content/pm/UserInfo;->id:I

    if-eq p1, v5, :cond_29

    invoke-static {v1, v4}, Lcom/android/server/pm/UserManagerService;->isProfileOf(Landroid/content/pm/UserInfo;Landroid/content/pm/UserInfo;)Z

    move-result v5

    if-eqz v5, :cond_29

    .line 8140
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 8144
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v2    # "userSize":I
    .end local v3    # "i":I
    .end local v4    # "profile":Landroid/content/pm/UserInfo;
    :catchall_27
    move-exception v1

    goto :goto_30

    .line 8137
    .restart local v1    # "userInfo":Landroid/content/pm/UserInfo;
    .restart local v2    # "userSize":I
    .restart local v3    # "i":I
    :cond_29
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_2c
    nop

    .line 8143
    .end local v3    # "i":I
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 8144
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v2    # "userSize":I
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_27

    throw v1
.end method

.method public hasRestrictedProfiles(I)Z
    .registers 7
    .param p1, "userId"    # I

    .line 2919
    const-string/jumbo v0, "hasRestrictedProfiles"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 2920
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2921
    :try_start_9
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 2922
    .local v1, "userSize":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_10
    if-ge v2, v1, :cond_2c

    .line 2923
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    iget-object v3, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 2924
    .local v3, "profile":Landroid/content/pm/UserInfo;
    iget v4, v3, Landroid/content/pm/UserInfo;->id:I

    if-eq p1, v4, :cond_29

    iget v4, v3, Landroid/content/pm/UserInfo;->restrictedProfileParentId:I

    if-ne v4, p1, :cond_29

    .line 2926
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 2930
    .end local v1    # "userSize":I
    .end local v2    # "i":I
    .end local v3    # "profile":Landroid/content/pm/UserInfo;
    :catchall_27
    move-exception v1

    goto :goto_30

    .line 2922
    .restart local v1    # "userSize":I
    .restart local v2    # "i":I
    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_2c
    nop

    .line 2929
    .end local v2    # "i":I
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 2930
    .end local v1    # "userSize":I
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_9 .. :try_end_31} :catchall_27

    throw v1
.end method

.method public hasUserRestriction(Ljava/lang/String;I)Z
    .registers 4
    .param p1, "restrictionKey"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 3380
    invoke-virtual {p0, p2}, Lcom/android/server/pm/UserManagerService;->userExists(I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 3381
    const/4 v0, 0x0

    return v0

    .line 3383
    :cond_8
    const-string/jumbo v0, "hasUserRestriction"

    invoke-direct {p0, p2, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 3384
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/UserManagerService$LocalService;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public hasUserRestrictionOnAnyUser(Ljava/lang/String;)Z
    .registers 9
    .param p1, "restrictionKey"    # Ljava/lang/String;

    .line 3390
    invoke-static {p1}, Lcom/android/server/pm/UserRestrictionsUtils;->isValidRestriction(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 3391
    return v1

    .line 3393
    :cond_8
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/pm/UserManagerService;->getUsers(Z)Ljava/util/List;

    move-result-object v2

    .line 3394
    .local v2, "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_e
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2c

    .line 3395
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/UserInfo;

    iget v4, v4, Landroid/content/pm/UserInfo;->id:I

    .line 3396
    .local v4, "userId":I
    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->getEffectiveUserRestrictions(I)Landroid/os/Bundle;

    move-result-object v5

    .line 3397
    .local v5, "restrictions":Landroid/os/Bundle;
    if-eqz v5, :cond_29

    invoke-virtual {v5, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_29

    .line 3398
    return v0

    .line 3394
    .end local v4    # "userId":I
    .end local v5    # "restrictions":Landroid/os/Bundle;
    :cond_29
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_2c
    nop

    .line 3401
    .end local v3    # "i":I
    return v1
.end method

.method installWhitelistedSystemPackages(ZZLandroid/util/ArraySet;)Z
    .registers 6
    .param p1, "isFirstBoot"    # Z
    .param p2, "isUpgrade"    # Z
    .param p3    # Landroid/util/ArraySet;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 5887
    .local p3, "existingPackages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mSystemPackageInstaller:Lcom/android/server/pm/UserSystemPackageInstaller;

    if-nez p1, :cond_8

    iget-boolean v1, p0, Lcom/android/server/pm/UserManagerService;->mUpdatingSystemUserMode:Z

    if-eqz v1, :cond_9

    :cond_8
    goto :goto_b

    :cond_9
    const/4 v1, 0x0

    goto :goto_c

    :goto_b
    const/4 v1, 0x1

    :goto_c
    invoke-virtual {v0, v1, p2, p3}, Lcom/android/server/pm/UserSystemPackageInstaller;->installWhitelistedSystemPackages(ZZLandroid/util/ArraySet;)Z

    move-result v0

    return v0
.end method

.method public isAdminUser(I)Z
    .registers 5
    .param p1, "userId"    # I

    .line 2755
    const-string/jumbo v0, "isAdminUser"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2756
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2757
    :try_start_9
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 2758
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v1, :cond_19

    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isAdmin()Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v2, 0x1

    goto :goto_1a

    .line 2759
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_17
    move-exception v1

    goto :goto_1c

    .line 2758
    .restart local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_19
    const/4 v2, 0x0

    :goto_1a
    monitor-exit v0

    return v2

    .line 2759
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_9 .. :try_end_1d} :catchall_17

    throw v1
.end method

.method public isCrossProfileIntentFilterAccessible(IIZ)Z
    .registers 7
    .param p1, "sourceUserId"    # I
    .param p2, "targetUserId"    # I
    .param p3, "addCrossProfileIntentFilter"    # Z

    .line 3031
    nop

    .line 3032
    invoke-virtual {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->getCrossProfileIntentFilterAccessControl(II)I

    move-result v0

    .line 3038
    .local v0, "effectiveAccessControl":I
    const/16 v1, 0xa

    const/4 v2, 0x0

    if-ne v1, v0, :cond_11

    .line 3039
    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceUtils;->isSystemOrRoot()Z

    move-result v1

    if-nez v1, :cond_11

    .line 3040
    return v2

    .line 3048
    :cond_11
    const/16 v1, 0x14

    nop

    if-ne v1, v0, :cond_1f

    if-eqz p3, :cond_1e

    .line 3049
    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceUtils;->isSystemOrRoot()Z

    move-result v1

    if-nez v1, :cond_1f

    .line 3050
    :cond_1e
    return v2

    .line 3052
    :cond_1f
    const/4 v1, 0x1

    return v1
.end method

.method isCurrentUserOrRunningProfileOfCurrentUser(I)Z
    .registers 5
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2561
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v0

    .line 2563
    .local v0, "currentUserId":I
    if-ne v0, p1, :cond_8

    .line 2564
    const/4 v1, 0x1

    return v1

    .line 2567
    :cond_8
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->isProfileUnchecked(I)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 2568
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getProfileParentIdUnchecked(I)I

    move-result v1

    .line 2569
    .local v1, "parentId":I
    if-ne v1, v0, :cond_19

    .line 2570
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserManagerService;->isUserRunning(I)Z

    move-result v2

    return v2

    .line 2574
    .end local v1    # "parentId":I
    :cond_19
    const/4 v1, 0x0

    return v1
.end method

.method public isDemoUser(I)Z
    .registers 8
    .param p1, "userId"    # I

    .line 2737
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 2738
    .local v0, "callingUserId":I
    if-eq v0, p1, :cond_c

    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasManageUsersPermission()Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    goto :goto_29

    .line 2739
    :cond_d
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "You need MANAGE_USERS permission to query if u="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " is a demo user"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2743
    :goto_29
    const-string/jumbo v1, "ro.boot.arc_demo_mode"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_35

    .line 2744
    return v3

    .line 2747
    :cond_35
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2748
    :try_start_38
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v4

    .line 2749
    .local v4, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v4, :cond_48

    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isDemo()Z

    move-result v5

    if-eqz v5, :cond_48

    move v2, v3

    goto :goto_48

    .line 2750
    .end local v4    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_46
    move-exception v2

    goto :goto_4a

    .line 2749
    .restart local v4    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_48
    :goto_48
    monitor-exit v1

    return v2

    .line 2750
    .end local v4    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_4a
    monitor-exit v1
    :try_end_4b
    .catchall {:try_start_38 .. :try_end_4b} :catchall_46

    throw v2
.end method

.method public isForegroundUserAdmin()Z
    .registers 6

    .line 2607
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2608
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v1

    .line 2609
    .local v1, "currentUserId":I
    const/16 v2, -0x2710

    const/4 v3, 0x0

    if-eq v1, v2, :cond_1e

    .line 2610
    invoke-direct {p0, v1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v2

    .line 2611
    .local v2, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v2, :cond_1c

    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->isAdmin()Z

    move-result v4

    if-eqz v4, :cond_1c

    const/4 v3, 0x1

    goto :goto_1c

    .line 2613
    .end local v1    # "currentUserId":I
    .end local v2    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_1a
    move-exception v1

    goto :goto_21

    .line 2611
    .restart local v1    # "currentUserId":I
    .restart local v2    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_1c
    :goto_1c
    monitor-exit v0

    return v3

    .line 2609
    .end local v2    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_1e
    nop

    .line 2613
    .end local v1    # "currentUserId":I
    monitor-exit v0

    .line 2614
    return v3

    .line 2613
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_1a

    throw v1
.end method

.method public isHeadlessSystemUserMode()Z
    .registers 5

    .line 4181
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4182
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserManagerService$UserData;

    .line 4183
    .local v1, "systemUserData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v3, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isFull()Z

    move-result v3

    if-nez v3, :cond_15

    const/4 v2, 0x1

    :cond_15
    monitor-exit v0

    return v2

    .line 4184
    .end local v1    # "systemUserData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw v1
.end method

.method public isMainUserPermanentAdmin()Z
    .registers 3

    .line 8200
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 8201
    const v1, 0x11101b7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 8200
    return v0
.end method

.method public isPreCreated(I)Z
    .registers 5
    .param p1, "userId"    # I

    .line 2764
    const-string/jumbo v0, "isPreCreated"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2765
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2766
    :try_start_9
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 2767
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v1, :cond_17

    iget-boolean v2, v1, Landroid/content/pm/UserInfo;->preCreated:Z

    if-eqz v2, :cond_17

    const/4 v2, 0x1

    goto :goto_18

    .line 2768
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_15
    move-exception v1

    goto :goto_1a

    .line 2767
    .restart local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_17
    const/4 v2, 0x0

    :goto_18
    monitor-exit v0

    return v2

    .line 2768
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_9 .. :try_end_1b} :catchall_15

    throw v1
.end method

.method public isProfile(I)Z
    .registers 3
    .param p1, "userId"    # I

    .line 2443
    const-string/jumbo v0, "isProfile"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2444
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->isProfileUnchecked(I)Z

    move-result v0

    return v0
.end method

.method public isQuietModeEnabled(I)Z
    .registers 5
    .param p1, "userId"    # I

    .line 2021
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2023
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_1a

    .line 2024
    :try_start_6
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v2

    .line 2025
    .local v2, "info":Landroid/content/pm/UserInfo;
    monitor-exit v1
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_1f

    .line 2026
    if-eqz v2, :cond_13

    :try_start_d
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->isProfile()Z

    move-result v1

    if-nez v1, :cond_14

    :cond_13
    goto :goto_1c

    .line 2029
    :cond_14
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->isQuietModeEnabled()Z

    move-result v1

    monitor-exit v0

    return v1

    .line 2030
    .end local v2    # "info":Landroid/content/pm/UserInfo;
    :catchall_1a
    move-exception v1

    goto :goto_22

    .line 2027
    .restart local v2    # "info":Landroid/content/pm/UserInfo;
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_1a

    const/4 v0, 0x0

    return v0

    .line 2025
    .end local v2    # "info":Landroid/content/pm/UserInfo;
    :catchall_1f
    move-exception v2

    :try_start_20
    monitor-exit v1
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_21
    throw v2

    .line 2030
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_21 .. :try_end_23} :catchall_1a

    throw v1
.end method

.method public isRestricted(I)Z
    .registers 5
    .param p1, "userId"    # I

    .line 2880
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq p1, v0, :cond_1b

    .line 2881
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "query isRestricted for user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 2883
    :cond_1b
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2884
    :try_start_1e
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 2885
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    if-nez v1, :cond_26

    const/4 v2, 0x0

    goto :goto_2a

    :cond_26
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isRestricted()Z

    move-result v2

    :goto_2a
    monitor-exit v0

    return v2

    .line 2886
    .end local v1    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_2c
    move-exception v1

    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1e .. :try_end_2e} :catchall_2c

    throw v1
.end method

.method public isSameProfileGroup(II)Z
    .registers 4
    .param p1, "userId"    # I
    .param p2, "otherUserId"    # I

    .line 1634
    if-ne p1, p2, :cond_4

    const/4 v0, 0x1

    return v0

    .line 1635
    :cond_4
    const-string v0, "check if in the same profile group"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryUsersPermission(Ljava/lang/String;)V

    .line 1636
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->isSameProfileGroupNoChecks(II)Z

    move-result v0

    return v0
.end method

.method public isSettingRestrictedForUser(Ljava/lang/String;ILjava/lang/String;I)Z
    .registers 7
    .param p1, "setting"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "value"    # Ljava/lang/String;
    .param p4, "callingUid"    # I

    .line 3407
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_f

    .line 3410
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/android/server/pm/UserRestrictionsUtils;->isSettingRestrictedForUser(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;I)Z

    move-result v0

    return v0

    .line 3408
    :cond_f
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Non-system caller"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isUserForeground(I)Z
    .registers 6
    .param p1, "userId"    # I

    .line 2491
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 2492
    .local v0, "callingUserId":I
    nop

    nop

    if-eq v0, p1, :cond_35

    .line 2493
    const-string v1, "android.permission.INTERACT_ACROSS_USERS"

    invoke-static {v1}, Lcom/android/server/pm/UserManagerService;->hasManageUsersOrPermission(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_35

    .line 2494
    :cond_11
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Caller from user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " needs MANAGE_USERS or INTERACT_ACROSS_USERS permission to check if another user ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") is running in the foreground"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2499
    :cond_35
    :goto_35
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v1

    if-ne p1, v1, :cond_3d

    const/4 v1, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v1, 0x0

    :goto_3e
    return v1
.end method

.method isUserInitialized(I)Z
    .registers 3
    .param p1, "userId"    # I

    .line 7499
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/UserManagerService$LocalService;->isUserInitialized(I)Z

    move-result v0

    return v0
.end method

.method public isUserNameSet(I)Z
    .registers 7
    .param p1, "userId"    # I

    .line 6824
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 6825
    .local v0, "callingUid":I
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 6826
    .local v1, "callingUserId":I
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->hasQueryOrCreateUsersPermission()Z

    move-result v2

    nop

    if-nez v2, :cond_23

    nop

    if-ne v1, p1, :cond_1b

    const-string v2, "android.permission.GET_ACCOUNTS_PRIVILEGED"

    .line 6827
    invoke-static {v2, v0}, Lcom/android/server/pm/UserManagerService;->hasPermissionGranted(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1b

    goto :goto_23

    .line 6829
    :cond_1b
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "You need MANAGE_USERS, CREATE_USERS, QUERY_USERS, or GET_ACCOUNTS_PRIVILEGED permissions to: get whether user name is set"

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 6832
    :cond_23
    :goto_23
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2

    .line 6833
    :try_start_26
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v3

    .line 6834
    .local v3, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v3, :cond_34

    iget-object v4, v3, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    if-eqz v4, :cond_34

    const/4 v4, 0x1

    goto :goto_35

    .line 6835
    .end local v3    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_32
    move-exception v3

    goto :goto_37

    .line 6834
    .restart local v3    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_34
    const/4 v4, 0x0

    :goto_35
    monitor-exit v2

    return v4

    .line 6835
    .end local v3    # "userInfo":Landroid/content/pm/UserInfo;
    :goto_37
    monitor-exit v2
    :try_end_38
    .catchall {:try_start_26 .. :try_end_38} :catchall_32

    throw v3
.end method

.method public isUserOfType(ILjava/lang/String;)Z
    .registers 4
    .param p1, "userId"    # I
    .param p2, "userType"    # Ljava/lang/String;

    .line 2202
    const-string v0, "check user type"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkQueryOrCreateUsersPermission(Ljava/lang/String;)V

    .line 2203
    if-eqz p2, :cond_13

    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserTypeNoChecks(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return v0
.end method

.method public isUserRunning(I)Z
    .registers 3
    .param p1, "userId"    # I

    .line 2485
    const-string/jumbo v0, "isUserRunning"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2486
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/UserManagerService$LocalService;->isUserRunning(I)Z

    move-result v0

    return v0
.end method

.method isUserSwitcherEnabled(I)Z
    .registers 7
    .param p1, "mUserId"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2840
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 2842
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x1110225

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_17

    .line 2843
    move v1, v3

    goto :goto_18

    :cond_17
    move v1, v2

    .line 2840
    :goto_18
    const-string/jumbo v4, "user_switcher_enabled"

    invoke-static {v0, v4, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_23

    move v0, v3

    goto :goto_24

    :cond_23
    move v0, v2

    .line 2845
    .local v0, "multiUserSettingOn":Z
    :goto_24
    invoke-static {}, Landroid/os/UserManager;->supportsMultipleUsers()Z

    move-result v1

    nop

    if-eqz v1, :cond_41

    .line 2846
    const-string/jumbo v1, "no_user_switch"

    invoke-virtual {p0, v1, p1}, Lcom/android/server/pm/UserManagerService;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v1

    nop

    if-nez v1, :cond_41

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 2847
    invoke-static {v1}, Landroid/os/UserManager;->isDeviceInDemoMode(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_41

    if-eqz v0, :cond_41

    move v2, v3

    goto :goto_42

    :cond_41
    nop

    .line 2845
    :goto_42
    return v2
.end method

.method public isUserSwitcherEnabled(ZI)Z
    .registers 5
    .param p1, "showEvenIfNotActionable"    # Z
    .param p2, "mUserId"    # I

    .line 2854
    invoke-virtual {p0, p2}, Lcom/android/server/pm/UserManagerService;->isUserSwitcherEnabled(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 2855
    return v1

    .line 2858
    :cond_8
    nop

    nop

    if-nez p1, :cond_1b

    .line 2859
    const-string/jumbo v0, "no_add_user"

    invoke-virtual {p0, v0, p2}, Lcom/android/server/pm/UserManagerService;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 2860
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->areThereMultipleSwitchableUsers()Z

    move-result v0

    if-eqz v0, :cond_1c

    :cond_1b
    const/4 v1, 0x1

    .line 2858
    :cond_1c
    return v1
.end method

.method public isUserTypeEnabled(Ljava/lang/String;)Z
    .registers 4
    .param p1, "userType"    # Ljava/lang/String;

    .line 3785
    const-string v0, "check if user type is enabled."

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 3786
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 3787
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_17

    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->isUserTypeEnabled(Lcom/android/server/pm/UserTypeDetails;)Z

    move-result v1

    if-eqz v1, :cond_17

    const/4 v1, 0x1

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :goto_18
    return v1
.end method

.method isUserTypeSubtypeOfFull(Ljava/lang/String;)Z
    .registers 4
    .param p1, "userType"    # Ljava/lang/String;

    .line 2273
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 2274
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->isFull()Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    return v1
.end method

.method isUserTypeSubtypeOfProfile(Ljava/lang/String;)Z
    .registers 4
    .param p1, "userType"    # Ljava/lang/String;

    .line 2279
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 2280
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->isProfile()Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    return v1
.end method

.method isUserTypeSubtypeOfSystem(Ljava/lang/String;)Z
    .registers 4
    .param p1, "userType"    # Ljava/lang/String;

    .line 2285
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 2286
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->isSystem()Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    return v1
.end method

.method public isUserUnlocked(I)Z
    .registers 3
    .param p1, "userId"    # I

    .line 2479
    const-string/jumbo v0, "isUserUnlocked"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2480
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/UserManagerService$LocalService;->isUserUnlocked(I)Z

    move-result v0

    return v0
.end method

.method public isUserUnlockingOrUnlocked(I)Z
    .registers 3
    .param p1, "userId"    # I

    .line 2472
    const-string/jumbo v0, "isUserUnlockingOrUnlocked"

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserManagerService;->checkManageOrInteractPermissionIfCallerInOtherProfileGroup(ILjava/lang/String;)V

    .line 2474
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/UserManagerService$LocalService;->isUserUnlockingOrUnlocked(I)Z

    move-result v0

    return v0
.end method

.method public isUserVisible(I)Z
    .registers 6
    .param p1, "userId"    # I

    .line 2504
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 2505
    .local v0, "callingUserId":I
    nop

    nop

    if-eq v0, p1, :cond_35

    .line 2506
    const-string v1, "android.permission.INTERACT_ACROSS_USERS"

    invoke-static {v1}, Lcom/android/server/pm/UserManagerService;->hasManageUsersOrPermission(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_35

    .line 2507
    :cond_11
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Caller from user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " needs MANAGE_USERS or INTERACT_ACROSS_USERS permission to check if another user ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") is visible"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2512
    :cond_35
    :goto_35
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserVisibilityMediator:Lcom/android/server/pm/UserVisibilityMediator;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/UserVisibilityMediator;->isUserVisible(I)Z

    move-result v1

    return v1
.end method

.method isUserVisibleOnDisplay(II)Z
    .registers 4
    .param p1, "userId"    # I
    .param p2, "displayId"    # I

    .line 2579
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserVisibilityMediator:Lcom/android/server/pm/UserVisibilityMediator;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/UserVisibilityMediator;->isUserVisible(II)Z

    move-result v0

    return v0
.end method

.method public makeInitialized(I)V
    .registers 8
    .param p1, "userId"    # I

    .line 3224
    const-string/jumbo v0, "makeInitialized"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 3225
    const/4 v0, 0x0

    .line 3227
    .local v0, "scheduleWriteUser":Z
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3228
    :try_start_a
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/UserManagerService$UserData;

    .line 3229
    .local v2, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v2, :cond_1a

    iget-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-boolean v3, v3, Landroid/content/pm/UserInfo;->partial:Z

    if-eqz v3, :cond_1b

    :cond_1a
    goto :goto_36

    .line 3233
    :cond_1b
    iget-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v3, v3, Landroid/content/pm/UserInfo;->flags:I

    and-int/lit8 v3, v3, 0x10

    if-nez v3, :cond_2f

    .line 3234
    iget-object v3, v2, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v4, v3, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit8 v4, v4, 0x10

    iput v4, v3, Landroid/content/pm/UserInfo;->flags:I

    .line 3235
    const/4 v0, 0x1

    goto :goto_2f

    .line 3237
    .end local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_2d
    move-exception v2

    goto :goto_4f

    .restart local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_2f
    :goto_2f
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_a .. :try_end_30} :catchall_2d

    .line 3238
    if-eqz v0, :cond_35

    .line 3239
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->scheduleWriteUser(I)V

    .line 3241
    :cond_35
    return-void

    .line 3230
    :goto_36
    :try_start_36
    const-string v3, "UserManagerService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "makeInitialized: unknown user #"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3231
    monitor-exit v1

    return-void

    .line 3237
    .end local v2    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_4f
    monitor-exit v1
    :try_end_50
    .catchall {:try_start_36 .. :try_end_50} :catchall_2d

    throw v2
.end method

.method public markGuestForDeletion(I)Z
    .registers 9
    .param p1, "userId"    # I

    .line 6117
    const-string v0, "Only the system can remove users"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 6118
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/pm/UserManagerService;->getUserRestrictions(I)Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v1, "no_remove_user"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 6120
    const-string v0, "UserManagerService"

    const-string v1, "Cannot remove user. DISALLOW_REMOVE_USER is enabled."

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6121
    return v2

    .line 6124
    :cond_1f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 6127
    .local v0, "ident":J
    :try_start_23
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_70

    .line 6128
    :try_start_26
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_4c

    .line 6129
    :try_start_29
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v5, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/UserManagerService$UserData;

    .line 6130
    .local v5, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz p1, :cond_3d

    if-eqz v5, :cond_3d

    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mRemovingUserIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v6, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v6

    if-eqz v6, :cond_3e

    :cond_3d
    goto :goto_66

    .line 6133
    :cond_3e
    monitor-exit v4
    :try_end_3f
    .catchall {:try_start_29 .. :try_end_3f} :catchall_64

    .line 6134
    :try_start_3f
    iget-object v4, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isGuest()Z

    move-result v4

    if-nez v4, :cond_4e

    .line 6135
    monitor-exit v3
    :try_end_48
    .catchall {:try_start_3f .. :try_end_48} :catchall_4c

    .line 6149
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6135
    return v2

    .line 6147
    .end local v5    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_4c
    move-exception v2

    goto :goto_6e

    .line 6142
    .restart local v5    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_4e
    :try_start_4e
    iget-object v2, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    const/4 v4, 0x1

    iput-boolean v4, v2, Landroid/content/pm/UserInfo;->guestToRemove:Z

    .line 6145
    iget-object v2, v5, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v6, v2, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit8 v6, v6, 0x40

    iput v6, v2, Landroid/content/pm/UserInfo;->flags:I

    .line 6146
    invoke-direct {p0, v5}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 6147
    monitor-exit v3
    :try_end_5f
    .catchall {:try_start_4e .. :try_end_5f} :catchall_4c

    .line 6149
    .end local v5    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6150
    nop

    .line 6151
    return v4

    .line 6133
    :catchall_64
    move-exception v2

    goto :goto_6c

    .line 6131
    .restart local v5    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_66
    :try_start_66
    monitor-exit v4
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_64

    :try_start_67
    monitor-exit v3
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_4c

    .line 6149
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6131
    return v2

    .line 6133
    .end local v5    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_6c
    :try_start_6c
    monitor-exit v4
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_64

    .end local v0    # "ident":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_6d
    throw v2

    .line 6147
    .restart local v0    # "ident":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_6e
    monitor-exit v3
    :try_end_6f
    .catchall {:try_start_6d .. :try_end_6f} :catchall_4c

    .end local v0    # "ident":J
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_6f
    throw v2
    :try_end_70
    .catchall {:try_start_6f .. :try_end_70} :catchall_70

    .line 6149
    .restart local v0    # "ident":J
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :catchall_70
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 6150
    throw v2
.end method

.method maybeScheduleAlarmToAutoLockPrivateSpace()V
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 647
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 648
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 651
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getMainUserIdUnchecked()I

    move-result v1

    .line 648
    const-string/jumbo v2, "private_space_auto_lock"

    const/4 v3, 0x2

    invoke-static {v0, v2, v3, v1}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    .line 652
    .local v0, "privateSpaceAutoLockPreference":I
    const/4 v1, 0x1

    const-string v2, "UserManagerService"

    if-eq v0, v1, :cond_26

    .line 654
    nop

    .line 655
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 654
    const-string v3, "Not scheduling auto-lock on inactivity,preference is set to %d"

    invoke-static {v2, v3, v1}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 656
    return-void

    .line 658
    :cond_26
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getPrivateProfileUserId()I

    move-result v1

    .line 659
    .local v1, "privateProfileUserId":I
    const/16 v3, -0x2710

    if-eq v1, v3, :cond_49

    .line 660
    invoke-virtual {p0, v1}, Lcom/android/server/pm/UserManagerService;->isQuietModeEnabled(I)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 661
    nop

    .line 662
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 661
    const-string v4, "Not scheduling auto-lock alarm for %d, quiet mode already enabled"

    invoke-static {v2, v4, v3}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 663
    return-void

    .line 665
    :cond_43
    const-wide/32 v2, 0x493e0

    invoke-virtual {p0, v1, v2, v3}, Lcom/android/server/pm/UserManagerService;->scheduleAlarmToAutoLockPrivateSpace(IJ)V

    .line 668
    :cond_49
    return-void
.end method

.method public onBeforeStartUser(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 6922
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 6923
    .local v0, "userInfo":Landroid/content/pm/UserInfo;
    if-nez v0, :cond_7

    .line 6924
    return-void

    .line 6926
    :cond_7
    new-instance v1, Lcom/android/server/utils/TimingsTraceAndSlog;

    invoke-direct {v1}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>()V

    .line 6927
    .local v1, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onBeforeStartUser-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 6929
    sget-object v2, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    iget-object v3, v0, Landroid/content/pm/UserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    .line 6931
    .local v2, "migrateAppsData":Z
    const-string/jumbo v4, "prepareUserData"

    invoke-virtual {v1, v4}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 6932
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUserDataPreparer:Lcom/android/server/pm/UserDataPreparer;

    invoke-virtual {v4, v0, v3}, Lcom/android/server/pm/UserDataPreparer;->prepareUserData(Landroid/content/pm/UserInfo;I)V

    .line 6933
    invoke-virtual {v1}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 6934
    const-string/jumbo v4, "reconcileAppsData"

    invoke-virtual {v1, v4}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 6935
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v4

    invoke-virtual {v4, p1, v3, v2}, Landroid/content/pm/PackageManagerInternal;->reconcileAppsData(IIZ)V

    .line 6937
    invoke-virtual {v1}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 6939
    if-eqz p1, :cond_5e

    .line 6940
    const-string v3, "applyUserRestrictions"

    invoke-virtual {v1, v3}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 6941
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v3

    .line 6942
    :try_start_53
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->applyUserRestrictionsLR(I)V

    .line 6943
    monitor-exit v3
    :try_end_57
    .catchall {:try_start_53 .. :try_end_57} :catchall_5b

    .line 6944
    invoke-virtual {v1}, Landroid/util/TimingsTraceLog;->traceEnd()V

    goto :goto_5e

    .line 6943
    :catchall_5b
    move-exception v4

    :try_start_5c
    monitor-exit v3
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw v4

    .line 6946
    :cond_5e
    :goto_5e
    invoke-virtual {v1}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 6947
    return-void
.end method

.method public onBeforeUnlockUser(I)V
    .registers 9
    .param p1, "userId"    # I

    .line 6954
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 6955
    .local v0, "userInfo":Landroid/content/pm/UserInfo;
    if-nez v0, :cond_7

    .line 6956
    return-void

    .line 6959
    :cond_7
    sget-object v1, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    iget-object v2, v0, Landroid/content/pm/UserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 6962
    .local v1, "migrateAppsData":Z
    new-instance v2, Lcom/android/server/utils/TimingsTraceAndSlog;

    invoke-direct {v2}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>()V

    .line 6963
    .local v2, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "prepareUserData-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 6964
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUserDataPreparer:Lcom/android/server/pm/UserDataPreparer;

    const/4 v4, 0x2

    invoke-virtual {v3, v0, v4}, Lcom/android/server/pm/UserDataPreparer;->prepareUserData(Landroid/content/pm/UserInfo;I)V

    .line 6965
    invoke-virtual {v2}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 6967
    const-class v3, Landroid/os/storage/StorageManagerInternal;

    invoke-static {v3}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/storage/StorageManagerInternal;

    .line 6968
    .local v3, "smInternal":Landroid/os/storage/StorageManagerInternal;
    invoke-virtual {v3, p1}, Landroid/os/storage/StorageManagerInternal;->markCeStoragePrepared(I)V

    .line 6970
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "reconcileAppsData-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 6971
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v5

    invoke-virtual {v5, p1, v4, v1}, Landroid/content/pm/PackageManagerInternal;->reconcileAppsData(IIZ)V

    .line 6973
    invoke-virtual {v2}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 6974
    return-void
.end method

.method public onShellCommand(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)V
    .registers 15
    .param p1, "in"    # Ljava/io/FileDescriptor;
    .param p2, "out"    # Ljava/io/FileDescriptor;
    .param p3, "err"    # Ljava/io/FileDescriptor;
    .param p4, "args"    # [Ljava/lang/String;
    .param p5, "callback"    # Landroid/os/ShellCallback;
    .param p6, "resultReceiver"    # Landroid/os/ResultReceiver;

    .line 7187
    new-instance v0, Lcom/android/server/pm/UserManagerServiceShellCommand;

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mSystemPackageInstaller:Lcom/android/server/pm/UserSystemPackageInstaller;

    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/android/server/pm/UserManagerServiceShellCommand;-><init>(Lcom/android/server/pm/UserManagerService;Lcom/android/server/pm/UserSystemPackageInstaller;Lcom/android/internal/widget/LockPatternUtils;Landroid/content/Context;)V

    .line 7189
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v0 .. v7}, Landroid/os/ShellCommand;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)I

    .line 7190
    return-void
.end method

.method public onUserLoggedIn(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 6994
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v0

    .line 6995
    .local v0, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v0, :cond_c

    iget-object v1, v0, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-boolean v1, v1, Landroid/content/pm/UserInfo;->partial:Z

    if-eqz v1, :cond_d

    :cond_c
    goto :goto_28

    .line 7000
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 7001
    .local v1, "now":J
    const-wide v3, 0xdc46c32800L

    cmp-long v3, v1, v3

    if-lez v3, :cond_1e

    .line 7002
    iget-object v3, v0, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iput-wide v1, v3, Landroid/content/pm/UserInfo;->lastLoggedInTime:J

    .line 7004
    :cond_1e
    iget-object v3, v0, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    sget-object v4, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    iput-object v4, v3, Landroid/content/pm/UserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    .line 7005
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->scheduleWriteUser(I)V

    .line 7006
    return-void

    .line 6996
    .end local v1    # "now":J
    :goto_28
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "userForeground: unknown user #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6997
    return-void
.end method

.method public preCreateUserWithThrow(Ljava/lang/String;)Landroid/content/pm/UserInfo;
    .registers 12
    .param p1, "userType"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceSpecificException;
        }
    .end annotation

    .line 5375
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 5376
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getDefaultUserInfoFlags()I

    move-result v1

    :goto_e
    move v5, v1

    goto :goto_12

    :cond_10
    const/4 v1, 0x0

    goto :goto_e

    .line 5378
    .local v5, "flags":I
    :goto_12
    invoke-static {v5}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(I)V

    .line 5380
    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->isUserTypeEligibleForPreCreation(Lcom/android/server/pm/UserTypeDetails;)Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot pre-create user of type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 5382
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Pre-creating user of type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5385
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/16 v6, -0x2710

    const/4 v7, 0x1

    move-object v2, p0

    move-object v4, p1

    :try_start_4b
    invoke-direct/range {v2 .. v9}, Lcom/android/server/pm/UserManagerService;->createUserInternalUnchecked(Ljava/lang/String;Ljava/lang/String;IIZ[Ljava/lang/String;Ljava/lang/Object;)Landroid/content/pm/UserInfo;

    move-result-object v1
    :try_end_4f
    .catch Landroid/os/UserManager$CheckedUserOperationException; {:try_start_4b .. :try_end_4f} :catch_50

    return-object v1

    .line 5388
    :catch_50
    move-exception v1

    .line 5389
    .local v1, "e":Landroid/os/UserManager$CheckedUserOperationException;
    invoke-virtual {v1}, Landroid/os/UserManager$CheckedUserOperationException;->toServiceSpecificException()Landroid/os/ServiceSpecificException;

    move-result-object v2

    throw v2
.end method

.method putUserInfo(Landroid/content/pm/UserInfo;)Lcom/android/server/pm/UserManagerService$UserData;
    .registers 6
    .param p1, "userInfo"    # Landroid/content/pm/UserInfo;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 6044
    new-instance v0, Lcom/android/server/pm/UserManagerService$UserData;

    invoke-direct {v0}, Lcom/android/server/pm/UserManagerService$UserData;-><init>()V

    .line 6045
    .local v0, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iput-object p1, v0, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 6046
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v1

    .line 6047
    :try_start_a
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    iget v3, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v2, v3, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 6048
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 6049
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->updateUserIds()V

    .line 6050
    return-object v0

    .line 6048
    :catchall_16
    move-exception v2

    :try_start_17
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v2
.end method

.method readUserLP(ILjava/io/InputStream;I)Lcom/android/server/pm/UserManagerService$UserData;
    .registers 63
    .param p1, "id"    # I
    .param p2, "is"    # Ljava/io/InputStream;
    .param p3, "userVersion"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 5104
    move-object/from16 v1, p0

    move/from16 v8, p1

    const/4 v0, 0x0

    .line 5105
    .local v0, "flags":I
    const/4 v2, 0x0

    .line 5106
    .local v2, "userType":Ljava/lang/String;
    move/from16 v3, p1

    .line 5107
    .local v3, "serialNumber":I
    const/4 v4, 0x0

    .line 5108
    .local v4, "name":Ljava/lang/String;
    const/4 v5, 0x0

    .line 5109
    .local v5, "account":Ljava/lang/String;
    const/4 v6, 0x0

    .line 5110
    .local v6, "iconPath":Ljava/lang/String;
    const-wide/16 v9, 0x0

    .line 5111
    .local v9, "creationTime":J
    const-wide/16 v11, 0x0

    .line 5112
    .local v11, "lastLoggedInTime":J
    const-wide/16 v13, 0x0

    .line 5113
    .local v13, "lastRequestQuietModeEnabledTimestamp":J
    const/4 v7, 0x0

    .line 5114
    .local v7, "lastLoggedInFingerprint":Ljava/lang/String;
    const-wide/16 v15, 0x0

    .line 5115
    .local v15, "lastEnteredForegroundTime":J
    const/16 v17, -0x2710

    .line 5116
    .local v17, "profileGroupId":I
    const/16 v18, 0x0

    .line 5117
    .local v18, "profileBadge":I
    const/16 v19, -0x2710

    .line 5118
    .local v19, "restrictedProfileParentId":I
    const/16 v20, 0x0

    .line 5119
    .local v20, "partial":Z
    const/16 v21, 0x0

    .line 5120
    .local v21, "preCreated":Z
    const/16 v22, 0x0

    .line 5121
    .local v22, "converted":Z
    const/16 v23, 0x0

    .line 5122
    .local v23, "guestToRemove":Z
    const/16 v24, 0x0

    .line 5123
    .local v24, "persistSeedData":Z
    const/16 v25, 0x0

    .line 5124
    .local v25, "seedAccountName":Ljava/lang/String;
    const/16 v26, 0x0

    .line 5125
    .local v26, "seedAccountType":Ljava/lang/String;
    const/16 v27, 0x0

    .line 5126
    .local v27, "seedAccountOptions":Landroid/os/PersistableBundle;
    const/16 v28, 0x0

    .line 5127
    .local v28, "userProperties":Landroid/content/pm/UserProperties;
    const/16 v29, 0x0

    .line 5128
    .local v29, "baseRestrictions":Landroid/os/Bundle;
    const/16 v30, 0x0

    .line 5129
    .local v30, "legacyLocalRestrictions":Landroid/os/Bundle;
    const/16 v31, 0x0

    .line 5130
    .local v31, "localRestrictions":Landroid/os/Bundle;
    const/16 v32, 0x0

    .line 5131
    .local v32, "globalRestrictions":Landroid/os/Bundle;
    const/16 v33, 0x1

    .line 5133
    .local v33, "ignorePrepareStorageErrors":Z
    move-wide/from16 v34, v9

    .end local v9    # "creationTime":J
    .local v34, "creationTime":J
    invoke-static/range {p2 .. p2}, Landroid/util/Xml;->resolvePullParser(Ljava/io/InputStream;)Lcom/android/modules/utils/TypedXmlPullParser;

    move-result-object v9

    .line 5135
    .local v9, "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    :goto_3c
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v10

    move/from16 v36, v10

    move/from16 v37, v0

    .end local v0    # "flags":I
    .local v36, "type":I
    .local v37, "flags":I
    const/4 v0, 0x2

    if-eq v10, v0, :cond_4f

    move/from16 v10, v36

    const/4 v0, 0x1

    .end local v36    # "type":I
    .local v10, "type":I
    if-eq v10, v0, :cond_51

    move/from16 v0, v37

    goto :goto_3c

    .end local v10    # "type":I
    .restart local v36    # "type":I
    :cond_4f
    move/from16 v10, v36

    .line 5140
    .end local v36    # "type":I
    .restart local v10    # "type":I
    :cond_51
    const/4 v0, 0x2

    if-eq v10, v0, :cond_70

    .line 5141
    const-string v0, "UserManagerService"

    move-object/from16 v38, v2

    .end local v2    # "userType":Ljava/lang/String;
    .local v38, "userType":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v39, v3

    .end local v3    # "serialNumber":I
    .local v39, "serialNumber":I
    const-string v3, "Unable to read user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5142
    const/4 v0, 0x0

    return-object v0

    .line 5145
    .end local v38    # "userType":Ljava/lang/String;
    .end local v39    # "serialNumber":I
    .restart local v2    # "userType":Ljava/lang/String;
    .restart local v3    # "serialNumber":I
    :cond_70
    move-object/from16 v38, v2

    move/from16 v39, v3

    const/4 v0, 0x0

    .end local v2    # "userType":Ljava/lang/String;
    .end local v3    # "serialNumber":I
    .restart local v38    # "userType":Ljava/lang/String;
    .restart local v39    # "serialNumber":I
    const/4 v3, -0x1

    const/4 v2, 0x2

    if-ne v10, v2, :cond_35c

    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v0, "user"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35c

    .line 5146
    const-string/jumbo v0, "id"

    move-object/from16 v40, v4

    const/4 v2, 0x0

    .end local v4    # "name":Ljava/lang/String;
    .local v40, "name":Ljava/lang/String;
    invoke-interface {v9, v2, v0, v3}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    .line 5147
    .local v4, "storedId":I
    if-eq v4, v8, :cond_9a

    .line 5148
    const-string v0, "UserManagerService"

    const-string v3, "User id does not match the file name"

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5149
    return-object v2

    .line 5151
    :cond_9a
    const-string/jumbo v0, "serialNumber"

    invoke-interface {v9, v2, v0, v8}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v39

    .line 5152
    const-string v0, "flags"

    const/4 v3, 0x0

    invoke-interface {v9, v2, v0, v3}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v37

    .line 5153
    const-string/jumbo v0, "type"

    invoke-interface {v9, v2, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5154
    .end local v38    # "userType":Ljava/lang/String;
    .local v0, "userType":Ljava/lang/String;
    if-eqz v0, :cond_b6

    invoke-virtual {v0}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v2

    goto :goto_b7

    :cond_b6
    const/4 v2, 0x0

    .line 5155
    .end local v0    # "userType":Ljava/lang/String;
    .restart local v2    # "userType":Ljava/lang/String;
    :goto_b7
    const-string/jumbo v0, "icon"

    const/4 v3, 0x0

    invoke-interface {v9, v3, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 5156
    const-string v0, "created"

    move/from16 v43, v4

    move-object/from16 v42, v5

    .end local v4    # "storedId":I
    .end local v5    # "account":Ljava/lang/String;
    .local v42, "account":Ljava/lang/String;
    .local v43, "storedId":I
    const-wide/16 v4, 0x0

    invoke-interface {v9, v3, v0, v4, v5}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v34

    .line 5157
    const-string/jumbo v0, "lastLoggedIn"

    invoke-interface {v9, v3, v0, v4, v5}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v11

    .line 5158
    const-string/jumbo v0, "lastLoggedInFingerprint"

    invoke-interface {v9, v3, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 5160
    const-string/jumbo v0, "lastEnteredForeground"

    .line 5161
    invoke-interface {v9, v3, v0, v4, v5}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v15

    .line 5162
    const-string/jumbo v0, "profileGroupId"

    const/16 v4, -0x2710

    invoke-interface {v9, v3, v0, v4}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v17

    .line 5164
    const-string/jumbo v0, "profileBadge"

    const/4 v5, 0x0

    invoke-interface {v9, v3, v0, v5}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v18

    .line 5165
    const-string/jumbo v0, "restrictedProfileParentId"

    invoke-interface {v9, v3, v0, v4}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v19

    .line 5167
    const-string/jumbo v0, "partial"

    invoke-interface {v9, v3, v0, v5}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v20

    .line 5168
    const-string/jumbo v0, "preCreated"

    invoke-interface {v9, v3, v0, v5}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v21

    .line 5169
    const-string v0, "convertedFromPreCreated"

    invoke-interface {v9, v3, v0, v5}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v22

    .line 5170
    const-string/jumbo v0, "guestToRemove"

    invoke-interface {v9, v3, v0, v5}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v23

    .line 5172
    const-string/jumbo v0, "seedAccountName"

    invoke-interface {v9, v3, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    .line 5173
    const-string/jumbo v0, "seedAccountType"

    invoke-interface {v9, v3, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    .line 5174
    if-nez v25, :cond_125

    if-eqz v26, :cond_127

    .line 5175
    :cond_125
    const/16 v24, 0x1

    .line 5178
    :cond_127
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v3

    move-object/from16 v4, v40

    move-object/from16 v5, v42

    .line 5179
    .end local v40    # "name":Ljava/lang/String;
    .end local v42    # "account":Ljava/lang/String;
    .local v3, "outerDepth":I
    .local v4, "name":Ljava/lang/String;
    .restart local v5    # "account":Ljava/lang/String;
    :goto_12f
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v0

    move v10, v0

    move-object/from16 v38, v4

    const/4 v4, 0x1

    .end local v4    # "name":Ljava/lang/String;
    .local v38, "name":Ljava/lang/String;
    if-eq v0, v4, :cond_31f

    const/4 v0, 0x3

    if-ne v10, v0, :cond_14b

    .line 5180
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v4

    if-le v4, v3, :cond_143

    goto :goto_14b

    :cond_143
    move-object/from16 v41, v2

    move/from16 v42, v10

    move/from16 v10, p3

    goto/16 :goto_327

    .line 5181
    :cond_14b
    :goto_14b
    if-eq v10, v0, :cond_30d

    const/4 v4, 0x4

    if-ne v10, v4, :cond_15a

    .line 5182
    move-object/from16 v41, v2

    move/from16 v44, v3

    move/from16 v42, v10

    move/from16 v10, p3

    goto/16 :goto_315

    .line 5184
    :cond_15a
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    .line 5185
    .local v4, "tag":Ljava/lang/String;
    const-string/jumbo v0, "name"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_185

    .line 5186
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v0

    .line 5187
    .end local v10    # "type":I
    .local v0, "type":I
    const/4 v10, 0x4

    if-ne v0, v10, :cond_17b

    .line 5188
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getText()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v41, v2

    move/from16 v44, v3

    move-object v4, v10

    move/from16 v10, p3

    .end local v38    # "name":Ljava/lang/String;
    .local v10, "name":Ljava/lang/String;
    goto/16 :goto_306

    .line 5187
    .end local v10    # "name":Ljava/lang/String;
    .restart local v38    # "name":Ljava/lang/String;
    :cond_17b
    move/from16 v10, p3

    move-object/from16 v41, v2

    move/from16 v44, v3

    move-object/from16 v4, v38

    goto/16 :goto_306

    .line 5190
    .end local v0    # "type":I
    .local v10, "type":I
    :cond_185
    const-string/jumbo v0, "restrictions"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19f

    .line 5191
    invoke-static {v9}, Lcom/android/server/pm/UserRestrictionsUtils;->readRestrictions(Lcom/android/modules/utils/TypedXmlPullParser;)Landroid/os/Bundle;

    move-result-object v0

    move-object/from16 v29, v0

    move-object/from16 v41, v2

    move/from16 v44, v3

    move v0, v10

    move-object/from16 v4, v38

    move/from16 v10, p3

    .end local v29    # "baseRestrictions":Landroid/os/Bundle;
    .local v0, "baseRestrictions":Landroid/os/Bundle;
    goto/16 :goto_306

    .line 5192
    .end local v0    # "baseRestrictions":Landroid/os/Bundle;
    .restart local v29    # "baseRestrictions":Landroid/os/Bundle;
    :cond_19f
    const-string v0, "device_policy_restrictions"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b8

    .line 5193
    invoke-static {v9}, Lcom/android/server/pm/UserRestrictionsUtils;->readRestrictions(Lcom/android/modules/utils/TypedXmlPullParser;)Landroid/os/Bundle;

    move-result-object v0

    move-object/from16 v30, v0

    move-object/from16 v41, v2

    move/from16 v44, v3

    move v0, v10

    move-object/from16 v4, v38

    move/from16 v10, p3

    .end local v30    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .local v0, "legacyLocalRestrictions":Landroid/os/Bundle;
    goto/16 :goto_306

    .line 5194
    .end local v0    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .restart local v30    # "legacyLocalRestrictions":Landroid/os/Bundle;
    :cond_1b8
    const-string v0, "device_policy_local_restrictions"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1ee

    .line 5195
    const/16 v0, 0xa

    move/from16 v42, v10

    move/from16 v10, p3

    .end local v10    # "type":I
    .local v42, "type":I
    if-ge v10, v0, :cond_1de

    .line 5199
    const-string v0, "device_policy_local_restrictions"

    .line 5200
    invoke-static {v9, v0}, Lcom/android/server/pm/RestrictionsSet;->readRestrictions(Lcom/android/modules/utils/TypedXmlPullParser;Ljava/lang/String;)Lcom/android/server/pm/RestrictionsSet;

    move-result-object v0

    .line 5202
    .local v0, "oldLocalRestrictions":Lcom/android/server/pm/RestrictionsSet;
    invoke-virtual {v0}, Lcom/android/server/pm/RestrictionsSet;->mergeAll()Landroid/os/Bundle;

    move-result-object v0

    .line 5203
    .end local v31    # "localRestrictions":Landroid/os/Bundle;
    .local v0, "localRestrictions":Landroid/os/Bundle;
    move-object/from16 v31, v0

    move-object/from16 v41, v2

    move/from16 v44, v3

    move-object/from16 v4, v38

    move/from16 v0, v42

    goto/16 :goto_306

    .line 5204
    .end local v0    # "localRestrictions":Landroid/os/Bundle;
    .restart local v31    # "localRestrictions":Landroid/os/Bundle;
    :cond_1de
    invoke-static {v9}, Lcom/android/server/pm/UserRestrictionsUtils;->readRestrictions(Lcom/android/modules/utils/TypedXmlPullParser;)Landroid/os/Bundle;

    move-result-object v0

    move-object/from16 v31, v0

    move-object/from16 v41, v2

    move/from16 v44, v3

    move-object/from16 v4, v38

    move/from16 v0, v42

    .end local v31    # "localRestrictions":Landroid/os/Bundle;
    .restart local v0    # "localRestrictions":Landroid/os/Bundle;
    goto/16 :goto_306

    .line 5206
    .end local v0    # "localRestrictions":Landroid/os/Bundle;
    .end local v42    # "type":I
    .restart local v10    # "type":I
    .restart local v31    # "localRestrictions":Landroid/os/Bundle;
    :cond_1ee
    move/from16 v42, v10

    move/from16 v10, p3

    .end local v10    # "type":I
    .restart local v42    # "type":I
    const-string v0, "device_policy_global_restrictions"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20a

    .line 5207
    invoke-static {v9}, Lcom/android/server/pm/UserRestrictionsUtils;->readRestrictions(Lcom/android/modules/utils/TypedXmlPullParser;)Landroid/os/Bundle;

    move-result-object v0

    move-object/from16 v32, v0

    move-object/from16 v41, v2

    move/from16 v44, v3

    move-object/from16 v4, v38

    move/from16 v0, v42

    .end local v32    # "globalRestrictions":Landroid/os/Bundle;
    .local v0, "globalRestrictions":Landroid/os/Bundle;
    goto/16 :goto_306

    .line 5208
    .end local v0    # "globalRestrictions":Landroid/os/Bundle;
    .restart local v32    # "globalRestrictions":Landroid/os/Bundle;
    :cond_20a
    const-string/jumbo v0, "guestRestrictions"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_254

    .line 5209
    :goto_213
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v0

    move/from16 v40, v0

    move/from16 v44, v3

    const/4 v3, 0x1

    .end local v3    # "outerDepth":I
    .end local v42    # "type":I
    .local v40, "type":I
    .local v44, "outerDepth":I
    nop

    if-eq v0, v3, :cond_24c

    move/from16 v3, v40

    const/4 v0, 0x3

    .end local v40    # "type":I
    .local v3, "type":I
    if-eq v3, v0, :cond_24a

    .line 5211
    const/4 v0, 0x2

    if-ne v3, v0, :cond_243

    .line 5212
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    move/from16 v40, v3

    .end local v3    # "type":I
    .restart local v40    # "type":I
    const-string/jumbo v3, "restrictions"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24c

    .line 5213
    iget-object v3, v1, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    monitor-enter v3

    .line 5214
    :try_start_239
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    .line 5215
    invoke-static {v9, v0}, Lcom/android/server/pm/UserRestrictionsUtils;->readRestrictions(Lcom/android/modules/utils/TypedXmlPullParser;Landroid/os/Bundle;)V

    .line 5216
    monitor-exit v3

    goto :goto_24c

    :catchall_240
    move-exception v0

    monitor-exit v3
    :try_end_242
    .catchall {:try_start_239 .. :try_end_242} :catchall_240

    throw v0

    .line 5211
    .end local v40    # "type":I
    .restart local v3    # "type":I
    :cond_243
    move/from16 v40, v3

    .end local v3    # "type":I
    .restart local v40    # "type":I
    move/from16 v42, v40

    move/from16 v3, v44

    goto :goto_213

    .line 5209
    .end local v40    # "type":I
    .restart local v3    # "type":I
    :cond_24a
    move/from16 v40, v3

    .line 5251
    .end local v3    # "type":I
    .end local v4    # "tag":Ljava/lang/String;
    .restart local v40    # "type":I
    :cond_24c
    :goto_24c
    move-object/from16 v41, v2

    move-object/from16 v4, v38

    move/from16 v0, v40

    goto/16 :goto_306

    .line 5221
    .end local v40    # "type":I
    .end local v44    # "outerDepth":I
    .local v3, "outerDepth":I
    .restart local v4    # "tag":Ljava/lang/String;
    .restart local v42    # "type":I
    :cond_254
    move/from16 v44, v3

    .end local v3    # "outerDepth":I
    .restart local v44    # "outerDepth":I
    const-string v0, "account"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_276

    .line 5222
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v0

    .line 5223
    .end local v42    # "type":I
    .local v0, "type":I
    const/4 v3, 0x4

    if-ne v0, v3, :cond_270

    .line 5224
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getText()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v41, v2

    move-object v5, v3

    move-object/from16 v4, v38

    .end local v5    # "account":Ljava/lang/String;
    .local v3, "account":Ljava/lang/String;
    goto/16 :goto_306

    .line 5223
    .end local v3    # "account":Ljava/lang/String;
    .restart local v5    # "account":Ljava/lang/String;
    :cond_270
    move-object/from16 v41, v2

    move-object/from16 v4, v38

    goto/16 :goto_306

    .line 5226
    .end local v0    # "type":I
    .restart local v42    # "type":I
    :cond_276
    const-string/jumbo v0, "seedAccountOptions"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28f

    .line 5227
    invoke-static {v9}, Landroid/os/PersistableBundle;->restoreFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 5228
    .end local v27    # "seedAccountOptions":Landroid/os/PersistableBundle;
    .local v0, "seedAccountOptions":Landroid/os/PersistableBundle;
    const/16 v24, 0x1

    move-object/from16 v27, v0

    move-object/from16 v41, v2

    move-object/from16 v4, v38

    move/from16 v0, v42

    goto/16 :goto_306

    .line 5229
    .end local v0    # "seedAccountOptions":Landroid/os/PersistableBundle;
    .restart local v27    # "seedAccountOptions":Landroid/os/PersistableBundle;
    :cond_28f
    const-string/jumbo v0, "userProperties"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c1

    .line 5232
    iget-object v0, v1, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 5233
    .local v0, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-nez v0, :cond_2ad

    .line 5234
    const-string v3, "UserManagerService"

    move-object/from16 v41, v2

    .end local v2    # "userType":Ljava/lang/String;
    .local v41, "userType":Ljava/lang/String;
    const-string v2, "User has properties but no user type!"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5235
    const/4 v2, 0x0

    return-object v2

    .line 5237
    .end local v41    # "userType":Ljava/lang/String;
    .restart local v2    # "userType":Ljava/lang/String;
    :cond_2ad
    move-object/from16 v41, v2

    const/4 v2, 0x0

    .line 5238
    .end local v2    # "userType":Ljava/lang/String;
    .restart local v41    # "userType":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getDefaultUserPropertiesReference()Landroid/content/pm/UserProperties;

    move-result-object v3

    .line 5239
    .local v3, "defaultProps":Landroid/content/pm/UserProperties;
    new-instance v2, Landroid/content/pm/UserProperties;

    invoke-direct {v2, v9, v3}, Landroid/content/pm/UserProperties;-><init>(Lcom/android/modules/utils/TypedXmlPullParser;Landroid/content/pm/UserProperties;)V

    move-object v0, v2

    .line 5240
    .end local v3    # "defaultProps":Landroid/content/pm/UserProperties;
    .end local v28    # "userProperties":Landroid/content/pm/UserProperties;
    .local v0, "userProperties":Landroid/content/pm/UserProperties;
    move-object/from16 v28, v0

    move-object/from16 v4, v38

    move/from16 v0, v42

    goto :goto_306

    .end local v0    # "userProperties":Landroid/content/pm/UserProperties;
    .end local v41    # "userType":Ljava/lang/String;
    .restart local v2    # "userType":Ljava/lang/String;
    .restart local v28    # "userProperties":Landroid/content/pm/UserProperties;
    :cond_2c1
    move-object/from16 v41, v2

    .end local v2    # "userType":Ljava/lang/String;
    .restart local v41    # "userType":Ljava/lang/String;
    const-string/jumbo v0, "lastRequestQuietModeEnabledCall"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e2

    .line 5241
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v0

    .line 5242
    .end local v42    # "type":I
    .local v0, "type":I
    const/4 v2, 0x4

    if-ne v0, v2, :cond_2df

    .line 5243
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    move-wide v13, v2

    move-object/from16 v4, v38

    .end local v13    # "lastRequestQuietModeEnabledTimestamp":J
    .local v2, "lastRequestQuietModeEnabledTimestamp":J
    goto :goto_306

    .line 5242
    .end local v2    # "lastRequestQuietModeEnabledTimestamp":J
    .restart local v13    # "lastRequestQuietModeEnabledTimestamp":J
    :cond_2df
    move-object/from16 v4, v38

    goto :goto_306

    .line 5245
    .end local v0    # "type":I
    .restart local v42    # "type":I
    :cond_2e2
    const-string/jumbo v0, "ignorePrepareStorageErrors"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_302

    .line 5246
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v0

    .line 5247
    .end local v42    # "type":I
    .restart local v0    # "type":I
    const/4 v2, 0x4

    if-ne v0, v2, :cond_2ff

    .line 5248
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    move/from16 v33, v2

    move-object/from16 v4, v38

    .end local v33    # "ignorePrepareStorageErrors":Z
    .local v2, "ignorePrepareStorageErrors":Z
    goto :goto_306

    .line 5247
    .end local v2    # "ignorePrepareStorageErrors":Z
    .restart local v33    # "ignorePrepareStorageErrors":Z
    :cond_2ff
    move-object/from16 v4, v38

    goto :goto_306

    .line 5245
    .end local v0    # "type":I
    .restart local v42    # "type":I
    :cond_302
    move-object/from16 v4, v38

    move/from16 v0, v42

    .line 5251
    .end local v38    # "name":Ljava/lang/String;
    .end local v42    # "type":I
    .restart local v0    # "type":I
    .local v4, "name":Ljava/lang/String;
    :goto_306
    move v10, v0

    move-object/from16 v2, v41

    move/from16 v3, v44

    goto/16 :goto_12f

    .line 5181
    .end local v0    # "type":I
    .end local v4    # "name":Ljava/lang/String;
    .end local v41    # "userType":Ljava/lang/String;
    .end local v44    # "outerDepth":I
    .local v2, "userType":Ljava/lang/String;
    .local v3, "outerDepth":I
    .restart local v10    # "type":I
    .restart local v38    # "name":Ljava/lang/String;
    :cond_30d
    move-object/from16 v41, v2

    move/from16 v44, v3

    move/from16 v42, v10

    move/from16 v10, p3

    .line 5179
    :goto_315
    move-object/from16 v4, v38

    move-object/from16 v2, v41

    move/from16 v10, v42

    move/from16 v3, v44

    .end local v2    # "userType":Ljava/lang/String;
    .end local v3    # "outerDepth":I
    .end local v10    # "type":I
    .restart local v41    # "userType":Ljava/lang/String;
    .restart local v42    # "type":I
    .restart local v44    # "outerDepth":I
    goto/16 :goto_12f

    .end local v41    # "userType":Ljava/lang/String;
    .end local v42    # "type":I
    .end local v44    # "outerDepth":I
    .restart local v2    # "userType":Ljava/lang/String;
    .restart local v3    # "outerDepth":I
    .restart local v10    # "type":I
    :cond_31f
    move-object/from16 v41, v2

    move/from16 v44, v3

    move/from16 v42, v10

    move/from16 v10, p3

    .line 5255
    .end local v3    # "outerDepth":I
    .end local v43    # "storedId":I
    :goto_327
    move-wide v2, v13

    move/from16 v8, v18

    move/from16 v10, v21

    move/from16 v1, v23

    move/from16 v45, v24

    move-object/from16 v46, v25

    move-object/from16 v47, v26

    move-object/from16 v48, v27

    move-object/from16 v49, v28

    move-object/from16 v50, v29

    move-object/from16 v51, v30

    move-object/from16 v52, v31

    move-object/from16 v53, v32

    move/from16 v36, v42

    move-object v13, v6

    move-object v14, v7

    move-wide/from16 v6, v34

    move/from16 v56, v19

    move-object/from16 v19, v5

    move-wide v4, v11

    move/from16 v12, v22

    move/from16 v11, v39

    move-wide/from16 v57, v15

    move-object/from16 v16, v9

    move/from16 v15, v17

    move/from16 v9, v20

    move-wide/from16 v17, v57

    move/from16 v20, v56

    .end local v2    # "userType":Ljava/lang/String;
    .end local v10    # "type":I
    .restart local v41    # "userType":Ljava/lang/String;
    .restart local v42    # "type":I
    goto :goto_399

    .line 5145
    .end local v41    # "userType":Ljava/lang/String;
    .end local v42    # "type":I
    .restart local v4    # "name":Ljava/lang/String;
    .restart local v10    # "type":I
    .local v38, "userType":Ljava/lang/String;
    :cond_35c
    move-object/from16 v40, v4

    move-object/from16 v42, v5

    move v0, v10

    move/from16 v10, p3

    .line 5255
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "account":Ljava/lang/String;
    .end local v10    # "type":I
    .restart local v0    # "type":I
    .local v40, "name":Ljava/lang/String;
    .local v42, "account":Ljava/lang/String;
    move/from16 v36, v0

    move-wide v4, v11

    move-wide v2, v13

    move/from16 v8, v18

    move/from16 v10, v21

    move/from16 v12, v22

    move/from16 v1, v23

    move/from16 v45, v24

    move-object/from16 v46, v25

    move-object/from16 v47, v26

    move-object/from16 v48, v27

    move-object/from16 v49, v28

    move-object/from16 v50, v29

    move-object/from16 v51, v30

    move-object/from16 v52, v31

    move-object/from16 v53, v32

    move-object/from16 v41, v38

    move/from16 v11, v39

    move-object/from16 v38, v40

    move-object v13, v6

    move-object v14, v7

    move-wide/from16 v6, v34

    move-wide/from16 v56, v15

    move-object/from16 v16, v9

    move/from16 v15, v17

    move/from16 v9, v20

    move-wide/from16 v17, v56

    move/from16 v20, v19

    move-object/from16 v19, v42

    .end local v0    # "type":I
    .end local v7    # "lastLoggedInFingerprint":Ljava/lang/String;
    .end local v18    # "profileBadge":I
    .end local v21    # "preCreated":Z
    .end local v22    # "converted":Z
    .end local v23    # "guestToRemove":Z
    .end local v24    # "persistSeedData":Z
    .end local v25    # "seedAccountName":Ljava/lang/String;
    .end local v26    # "seedAccountType":Ljava/lang/String;
    .end local v27    # "seedAccountOptions":Landroid/os/PersistableBundle;
    .end local v28    # "userProperties":Landroid/content/pm/UserProperties;
    .end local v29    # "baseRestrictions":Landroid/os/Bundle;
    .end local v30    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .end local v31    # "localRestrictions":Landroid/os/Bundle;
    .end local v32    # "globalRestrictions":Landroid/os/Bundle;
    .end local v34    # "creationTime":J
    .end local v39    # "serialNumber":I
    .end local v40    # "name":Ljava/lang/String;
    .end local v42    # "account":Ljava/lang/String;
    .local v1, "guestToRemove":Z
    .local v2, "lastRequestQuietModeEnabledTimestamp":J
    .local v4, "lastLoggedInTime":J
    .local v6, "creationTime":J
    .local v8, "profileBadge":I
    .local v9, "partial":Z
    .local v10, "preCreated":Z
    .local v11, "serialNumber":I
    .local v12, "converted":Z
    .local v13, "iconPath":Ljava/lang/String;
    .local v14, "lastLoggedInFingerprint":Ljava/lang/String;
    .local v15, "profileGroupId":I
    .local v16, "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .local v17, "lastEnteredForegroundTime":J
    .local v19, "account":Ljava/lang/String;
    .local v20, "restrictedProfileParentId":I
    .restart local v36    # "type":I
    .local v38, "name":Ljava/lang/String;
    .restart local v41    # "userType":Ljava/lang/String;
    .local v45, "persistSeedData":Z
    .local v46, "seedAccountName":Ljava/lang/String;
    .local v47, "seedAccountType":Ljava/lang/String;
    .local v48, "seedAccountOptions":Landroid/os/PersistableBundle;
    .local v49, "userProperties":Landroid/content/pm/UserProperties;
    .local v50, "baseRestrictions":Landroid/os/Bundle;
    .local v51, "legacyLocalRestrictions":Landroid/os/Bundle;
    .local v52, "localRestrictions":Landroid/os/Bundle;
    .local v53, "globalRestrictions":Landroid/os/Bundle;
    :goto_399
    new-instance v0, Landroid/content/pm/UserInfo;

    move-wide/from16 v54, v2

    .end local v2    # "lastRequestQuietModeEnabledTimestamp":J
    .local v54, "lastRequestQuietModeEnabledTimestamp":J
    move-object v2, v0

    move/from16 v3, p1

    move/from16 v21, v8

    move/from16 v22, v9

    move-wide v8, v4

    .end local v4    # "lastLoggedInTime":J
    .end local v9    # "partial":Z
    .local v8, "lastLoggedInTime":J
    .local v21, "profileBadge":I
    .local v22, "partial":Z
    move-object/from16 v4, v38

    move-object v5, v13

    move/from16 v24, v12

    move-object/from16 v23, v13

    move-wide v12, v6

    .end local v6    # "creationTime":J
    .end local v13    # "iconPath":Ljava/lang/String;
    .local v12, "creationTime":J
    .local v23, "iconPath":Ljava/lang/String;
    .local v24, "converted":Z
    move/from16 v6, v37

    move-object/from16 v7, v41

    invoke-direct/range {v2 .. v7}, Landroid/content/pm/UserInfo;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 5256
    .local v2, "userInfo":Landroid/content/pm/UserInfo;
    iput v11, v2, Landroid/content/pm/UserInfo;->serialNumber:I

    .line 5257
    iput-wide v12, v2, Landroid/content/pm/UserInfo;->creationTime:J

    .line 5258
    iput-wide v8, v2, Landroid/content/pm/UserInfo;->lastLoggedInTime:J

    .line 5259
    iput-object v14, v2, Landroid/content/pm/UserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    .line 5260
    move/from16 v3, v22

    .end local v22    # "partial":Z
    .local v3, "partial":Z
    iput-boolean v3, v2, Landroid/content/pm/UserInfo;->partial:Z

    .line 5261
    iput-boolean v10, v2, Landroid/content/pm/UserInfo;->preCreated:Z

    .line 5262
    move/from16 v4, v24

    .end local v24    # "converted":Z
    .local v4, "converted":Z
    iput-boolean v4, v2, Landroid/content/pm/UserInfo;->convertedFromPreCreated:Z

    .line 5263
    iput-boolean v1, v2, Landroid/content/pm/UserInfo;->guestToRemove:Z

    .line 5264
    iput v15, v2, Landroid/content/pm/UserInfo;->profileGroupId:I

    .line 5265
    move/from16 v5, v21

    .end local v21    # "profileBadge":I
    .local v5, "profileBadge":I
    iput v5, v2, Landroid/content/pm/UserInfo;->profileBadge:I

    .line 5266
    move/from16 v6, v20

    .end local v20    # "restrictedProfileParentId":I
    .local v6, "restrictedProfileParentId":I
    iput v6, v2, Landroid/content/pm/UserInfo;->restrictedProfileParentId:I

    .line 5269
    new-instance v0, Lcom/android/server/pm/UserManagerService$UserData;

    invoke-direct {v0}, Lcom/android/server/pm/UserManagerService$UserData;-><init>()V

    move-object v7, v0

    .line 5270
    .local v7, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iput-object v2, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 5271
    move/from16 v20, v1

    move-object/from16 v1, v19

    .end local v19    # "account":Ljava/lang/String;
    .local v1, "account":Ljava/lang/String;
    .local v20, "guestToRemove":Z
    iput-object v1, v7, Lcom/android/server/pm/UserManagerService$UserData;->account:Ljava/lang/String;

    .line 5272
    move-object/from16 v1, v46

    .end local v46    # "seedAccountName":Ljava/lang/String;
    .local v1, "seedAccountName":Ljava/lang/String;
    .restart local v19    # "account":Ljava/lang/String;
    iput-object v1, v7, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountName:Ljava/lang/String;

    .line 5273
    move-object/from16 v21, v1

    move-object/from16 v1, v47

    .end local v47    # "seedAccountType":Ljava/lang/String;
    .local v1, "seedAccountType":Ljava/lang/String;
    .local v21, "seedAccountName":Ljava/lang/String;
    iput-object v1, v7, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountType:Ljava/lang/String;

    .line 5274
    move-object/from16 v22, v1

    move/from16 v1, v45

    .end local v45    # "persistSeedData":Z
    .local v1, "persistSeedData":Z
    .local v22, "seedAccountType":Ljava/lang/String;
    iput-boolean v1, v7, Lcom/android/server/pm/UserManagerService$UserData;->persistSeedData:Z

    .line 5275
    move/from16 v24, v1

    move-object/from16 v1, v48

    .end local v48    # "seedAccountOptions":Landroid/os/PersistableBundle;
    .local v1, "seedAccountOptions":Landroid/os/PersistableBundle;
    .local v24, "persistSeedData":Z
    iput-object v1, v7, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountOptions:Landroid/os/PersistableBundle;

    .line 5276
    move-object/from16 v25, v1

    move-object/from16 v1, v49

    .end local v49    # "userProperties":Landroid/content/pm/UserProperties;
    .local v1, "userProperties":Landroid/content/pm/UserProperties;
    .local v25, "seedAccountOptions":Landroid/os/PersistableBundle;
    iput-object v1, v7, Lcom/android/server/pm/UserManagerService$UserData;->userProperties:Landroid/content/pm/UserProperties;

    .line 5277
    move-object/from16 v27, v1

    move-object/from16 v26, v2

    move-wide/from16 v1, v54

    .end local v2    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v54    # "lastRequestQuietModeEnabledTimestamp":J
    .local v1, "lastRequestQuietModeEnabledTimestamp":J
    .local v26, "userInfo":Landroid/content/pm/UserInfo;
    .local v27, "userProperties":Landroid/content/pm/UserProperties;
    invoke-virtual {v7, v1, v2}, Lcom/android/server/pm/UserManagerService$UserData;->setLastRequestQuietModeEnabledMillis(J)V

    .line 5278
    move-wide/from16 v1, v17

    .end local v17    # "lastEnteredForegroundTime":J
    .local v1, "lastEnteredForegroundTime":J
    .restart local v54    # "lastRequestQuietModeEnabledTimestamp":J
    iput-wide v1, v7, Lcom/android/server/pm/UserManagerService$UserData;->mLastEnteredForegroundTimeMillis:J

    .line 5279
    if-eqz v33, :cond_40e

    .line 5280
    invoke-virtual {v7}, Lcom/android/server/pm/UserManagerService$UserData;->setIgnorePrepareStorageErrors()V

    .line 5283
    :cond_40e
    move-wide/from16 v28, v1

    move/from16 v17, v6

    move-object/from16 v6, p0

    .end local v1    # "lastEnteredForegroundTime":J
    .end local v6    # "restrictedProfileParentId":I
    .local v17, "restrictedProfileParentId":I
    .local v28, "lastEnteredForegroundTime":J
    iget-object v1, v6, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v1

    .line 5284
    move-object/from16 v2, v50

    .end local v50    # "baseRestrictions":Landroid/os/Bundle;
    .local v2, "baseRestrictions":Landroid/os/Bundle;
    if-eqz v2, :cond_443

    .line 5285
    :try_start_41b
    iget-object v0, v6, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;
    :try_end_41d
    .catchall {:try_start_41b .. :try_end_41d} :catchall_432

    move/from16 v18, v5

    move/from16 v5, p1

    .end local v5    # "profileBadge":I
    .restart local v18    # "profileBadge":I
    :try_start_421
    invoke-virtual {v0, v5, v2}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z
    :try_end_424
    .catchall {:try_start_421 .. :try_end_424} :catchall_425

    goto :goto_447

    .line 5299
    :catchall_425
    move-exception v0

    move-object/from16 v30, v2

    move/from16 v32, v3

    move-object/from16 v34, v51

    move-object/from16 v31, v52

    move-object/from16 v3, v53

    goto/16 :goto_4a3

    .end local v18    # "profileBadge":I
    .restart local v5    # "profileBadge":I
    :catchall_432
    move-exception v0

    move/from16 v18, v5

    move/from16 v5, p1

    move-object/from16 v30, v2

    move/from16 v32, v3

    move-object/from16 v34, v51

    move-object/from16 v31, v52

    move-object/from16 v3, v53

    .end local v5    # "profileBadge":I
    .restart local v18    # "profileBadge":I
    goto/16 :goto_4a3

    .line 5284
    .end local v18    # "profileBadge":I
    .restart local v5    # "profileBadge":I
    :cond_443
    move/from16 v18, v5

    move/from16 v5, p1

    .line 5287
    .end local v5    # "profileBadge":I
    .restart local v18    # "profileBadge":I
    :goto_447
    move-object/from16 v30, v2

    move-object/from16 v2, v52

    .end local v52    # "localRestrictions":Landroid/os/Bundle;
    .local v2, "localRestrictions":Landroid/os/Bundle;
    .local v30, "baseRestrictions":Landroid/os/Bundle;
    if-eqz v2, :cond_47f

    .line 5288
    :try_start_44d
    iget-object v0, v6, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v0, v5, v2}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z
    :try_end_452
    .catchall {:try_start_44d .. :try_end_452} :catchall_473

    .line 5289
    move-object/from16 v31, v2

    move-object/from16 v2, v51

    .end local v51    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .local v2, "legacyLocalRestrictions":Landroid/os/Bundle;
    .restart local v31    # "localRestrictions":Landroid/os/Bundle;
    if-eqz v2, :cond_470

    .line 5290
    :try_start_458
    const-string v0, "UserManagerService"
    :try_end_45a
    .catchall {:try_start_458 .. :try_end_45a} :catchall_468

    move/from16 v32, v3

    .end local v3    # "partial":Z
    .local v32, "partial":Z
    :try_start_45c
    const-string v3, "Seeing both legacy and current local restrictions in xml"

    invoke-static {v0, v3}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_48c

    .line 5299
    :catchall_462
    move-exception v0

    move-object/from16 v34, v2

    move-object/from16 v3, v53

    goto :goto_4a3

    .end local v32    # "partial":Z
    .restart local v3    # "partial":Z
    :catchall_468
    move-exception v0

    move/from16 v32, v3

    move-object/from16 v34, v2

    move-object/from16 v3, v53

    .end local v3    # "partial":Z
    .restart local v32    # "partial":Z
    goto :goto_4a3

    .line 5289
    .end local v32    # "partial":Z
    .restart local v3    # "partial":Z
    :cond_470
    move/from16 v32, v3

    .end local v3    # "partial":Z
    .restart local v32    # "partial":Z
    goto :goto_48c

    .line 5299
    .end local v31    # "localRestrictions":Landroid/os/Bundle;
    .end local v32    # "partial":Z
    .local v2, "localRestrictions":Landroid/os/Bundle;
    .restart local v3    # "partial":Z
    .restart local v51    # "legacyLocalRestrictions":Landroid/os/Bundle;
    :catchall_473
    move-exception v0

    move-object/from16 v31, v2

    move/from16 v32, v3

    move-object/from16 v2, v51

    move-object/from16 v34, v2

    move-object/from16 v3, v53

    .end local v3    # "partial":Z
    .end local v51    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .local v2, "legacyLocalRestrictions":Landroid/os/Bundle;
    .restart local v31    # "localRestrictions":Landroid/os/Bundle;
    .restart local v32    # "partial":Z
    goto :goto_4a3

    .line 5292
    .end local v31    # "localRestrictions":Landroid/os/Bundle;
    .end local v32    # "partial":Z
    .local v2, "localRestrictions":Landroid/os/Bundle;
    .restart local v3    # "partial":Z
    .restart local v51    # "legacyLocalRestrictions":Landroid/os/Bundle;
    :cond_47f
    move-object/from16 v31, v2

    move/from16 v32, v3

    move-object/from16 v2, v51

    .end local v3    # "partial":Z
    .end local v51    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .local v2, "legacyLocalRestrictions":Landroid/os/Bundle;
    .restart local v31    # "localRestrictions":Landroid/os/Bundle;
    .restart local v32    # "partial":Z
    if-eqz v2, :cond_48c

    .line 5293
    iget-object v0, v6, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v0, v5, v2}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z
    :try_end_48c
    .catchall {:try_start_45c .. :try_end_48c} :catchall_462

    .line 5295
    :cond_48c
    :goto_48c
    move-object/from16 v3, v53

    .end local v53    # "globalRestrictions":Landroid/os/Bundle;
    .local v3, "globalRestrictions":Landroid/os/Bundle;
    if-eqz v3, :cond_49f

    .line 5296
    :try_start_490
    iget-object v0, v6, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;
    :try_end_492
    .catchall {:try_start_490 .. :try_end_492} :catchall_49b

    move-object/from16 v34, v2

    const/4 v2, -0x1

    .end local v2    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .local v34, "legacyLocalRestrictions":Landroid/os/Bundle;
    :try_start_495
    invoke-virtual {v0, v2, v3}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z

    goto :goto_4a1

    .line 5299
    :catchall_499
    move-exception v0

    goto :goto_4a3

    .end local v34    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .restart local v2    # "legacyLocalRestrictions":Landroid/os/Bundle;
    :catchall_49b
    move-exception v0

    move-object/from16 v34, v2

    .end local v2    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .restart local v34    # "legacyLocalRestrictions":Landroid/os/Bundle;
    goto :goto_4a3

    .line 5295
    .end local v34    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .restart local v2    # "legacyLocalRestrictions":Landroid/os/Bundle;
    :cond_49f
    move-object/from16 v34, v2

    .line 5299
    .end local v2    # "legacyLocalRestrictions":Landroid/os/Bundle;
    .restart local v34    # "legacyLocalRestrictions":Landroid/os/Bundle;
    :goto_4a1
    monitor-exit v1

    .line 5300
    return-object v7

    .line 5299
    :goto_4a3
    monitor-exit v1
    :try_end_4a4
    .catchall {:try_start_495 .. :try_end_4a4} :catchall_499

    throw v0
.end method

.method reconcileUsers(Ljava/lang/String;)V
    .registers 5
    .param p1, "volumeUuid"    # Ljava/lang/String;

    .line 6982
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserDataPreparer:Lcom/android/server/pm/UserDataPreparer;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v1, v2}, Lcom/android/server/pm/UserManagerService;->getUsers(ZZZ)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/pm/UserDataPreparer;->reconcileUsers(Ljava/lang/String;Ljava/util/List;)V

    .line 6986
    return-void
.end method

.method public removeUser(I)Z
    .registers 7
    .param p1, "userId"    # I

    .line 6162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "removeUser u"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UserManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6163
    const-string v0, "Only the system can remove users"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 6165
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserRemovalRestriction(I)Ljava/lang/String;

    move-result-object v0

    .line 6166
    .local v0, "restriction":Ljava/lang/String;
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/server/pm/UserManagerService;->getUserRestrictions(I)Landroid/os/Bundle;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 6167
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot remove user. "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is enabled."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6168
    return v3

    .line 6170
    :cond_49
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->removeUserWithProfilesUnchecked(I)Z

    move-result v1

    return v1
.end method

.method public removeUserEvenWhenDisallowed(I)Z
    .registers 3
    .param p1, "userId"    # I

    .line 6229
    const-string v0, "Only the system can remove users"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 6230
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->removeUserWithProfilesUnchecked(I)Z

    move-result v0

    return v0
.end method

.method removeUserInfo(I)V
    .registers 4
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 6055
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6056
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 6057
    monitor-exit v0

    .line 6058
    return-void

    .line 6057
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public removeUserWhenPossible(IZ)I
    .registers 7
    .param p1, "userId"    # I
    .param p2, "overrideDevicePolicy"    # Z

    .line 6350
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "removeUserWhenPossible u"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UserManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6351
    const-string v0, "Only the system can remove users"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 6353
    const/4 v0, 0x0

    if-nez p2, :cond_4c

    .line 6354
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserRemovalRestriction(I)Ljava/lang/String;

    move-result-object v2

    .line 6355
    .local v2, "restriction":Ljava/lang/String;
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/android/server/pm/UserManagerService;->getUserRestrictions(I)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4c

    .line 6356
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot remove user. "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is enabled."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6357
    const/4 v0, -0x2

    return v0

    .line 6360
    .end local v2    # "restriction":Ljava/lang/String;
    :cond_4c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Attempting to immediately remove user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6361
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->removeUserWithProfilesUnchecked(I)Z

    move-result v2

    if-eqz v2, :cond_67

    .line 6362
    return v0

    .line 6364
    :cond_67
    nop

    .line 6365
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 6364
    const-string v2, "Unable to immediately remove user %d. Now trying to set it ephemeral."

    invoke-static {v2, v0}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6366
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->setUserEphemeralUnchecked(I)I

    move-result v0

    return v0
.end method

.method public requestQuietModeEnabled(Ljava/lang/String;ZILandroid/content/IntentSender;I)Z
    .registers 22
    .param p1, "callingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "enableQuietMode"    # Z
    .param p3, "userId"    # I
    .param p4, "target"    # Landroid/content/IntentSender;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "flags"    # I

    .line 1763
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p3

    move-object/from16 v10, p4

    move/from16 v11, p5

    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1765
    if-eqz p2, :cond_11

    if-nez v10, :cond_12

    :cond_11
    goto :goto_1b

    .line 1766
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "target should only be specified when we are disabling quiet mode."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1770
    :goto_1b
    and-int/lit8 v0, v11, 0x2

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v0, :cond_23

    move v0, v12

    goto :goto_24

    :cond_23
    move v0, v13

    :goto_24
    move v14, v0

    .line 1772
    .local v14, "dontAskCredential":Z
    and-int/lit8 v0, v11, 0x1

    if-eqz v0, :cond_2b

    move v0, v12

    goto :goto_2c

    :cond_2b
    move v0, v13

    :goto_2c
    move v15, v0

    .line 1774
    .local v15, "onlyIfCredentialNotRequired":Z
    if-eqz v14, :cond_31

    if-nez v15, :cond_32

    :cond_31
    goto :goto_4a

    .line 1775
    :cond_32
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "invalid flags: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1778
    :goto_4a
    nop

    .line 1779
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    if-eqz v10, :cond_53

    move v5, v12

    goto :goto_54

    :cond_53
    move v5, v13

    .line 1778
    :goto_54
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v4, p3

    move v6, v14

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/UserManagerService;->ensureCanModifyQuietMode(Ljava/lang/String;IIZZ)V

    .line 1781
    if-eqz v15, :cond_72

    .line 1782
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/UserManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManagerInternal;->getSystemUiServiceComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1781
    invoke-virtual {v8, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    :cond_72
    goto :goto_7b

    .line 1785
    :cond_73
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "SystemUI is not allowed to set QUIET_MODE_DISABLE_ONLY_IF_CREDENTIAL_NOT_REQUIRED"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1789
    :goto_7b
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1792
    .local v1, "identity":J
    if-eqz v14, :cond_d1

    .line 1794
    :try_start_81
    iget-object v3, v7, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_b4

    .line 1795
    :try_start_84
    invoke-virtual {v7, v9}, Lcom/android/server/pm/UserManagerService;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 1796
    .local v0, "userInfo":Landroid/content/pm/UserInfo;
    monitor-exit v3
    :try_end_89
    .catchall {:try_start_84 .. :try_end_89} :catchall_ce

    .line 1797
    if-eqz v0, :cond_b7

    .line 1801
    :try_start_8b
    invoke-virtual {v0}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v3

    if-nez v3, :cond_97

    invoke-virtual {v0}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result v3

    if-eqz v3, :cond_98

    :cond_97
    goto :goto_d1

    .line 1802
    :cond_98
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid flags: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ". Can\'t skip credential check for the user"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "identity":J
    .end local v14    # "dontAskCredential":Z
    .end local v15    # "onlyIfCredentialNotRequired":Z
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "callingPackage":Ljava/lang/String;
    .end local p2    # "enableQuietMode":Z
    .end local p3    # "userId":I
    .end local p4    # "target":Landroid/content/IntentSender;
    .end local p5    # "flags":I
    throw v3

    .line 1869
    .end local v0    # "userInfo":Landroid/content/pm/UserInfo;
    .restart local v1    # "identity":J
    .restart local v14    # "dontAskCredential":Z
    .restart local v15    # "onlyIfCredentialNotRequired":Z
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "callingPackage":Ljava/lang/String;
    .restart local p2    # "enableQuietMode":Z
    .restart local p3    # "userId":I
    .restart local p4    # "target":Landroid/content/IntentSender;
    .restart local p5    # "flags":I
    :catchall_b4
    move-exception v0

    goto/16 :goto_1ba

    .line 1798
    .restart local v0    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_b7
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid user. Can\'t find user details for userId "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "identity":J
    .end local v14    # "dontAskCredential":Z
    .end local v15    # "onlyIfCredentialNotRequired":Z
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "callingPackage":Ljava/lang/String;
    .end local p2    # "enableQuietMode":Z
    .end local p3    # "userId":I
    .end local p4    # "target":Landroid/content/IntentSender;
    .end local p5    # "flags":I
    throw v3
    :try_end_ce
    .catchall {:try_start_8b .. :try_end_ce} :catchall_b4

    .line 1796
    .end local v0    # "userInfo":Landroid/content/pm/UserInfo;
    .restart local v1    # "identity":J
    .restart local v14    # "dontAskCredential":Z
    .restart local v15    # "onlyIfCredentialNotRequired":Z
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "callingPackage":Ljava/lang/String;
    .restart local p2    # "enableQuietMode":Z
    .restart local p3    # "userId":I
    .restart local p4    # "target":Landroid/content/IntentSender;
    .restart local p5    # "flags":I
    :catchall_ce
    move-exception v0

    :try_start_cf
    monitor-exit v3
    :try_end_d0
    .catchall {:try_start_cf .. :try_end_d0} :catchall_ce

    .end local v1    # "identity":J
    .end local v14    # "dontAskCredential":Z
    .end local v15    # "onlyIfCredentialNotRequired":Z
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "callingPackage":Ljava/lang/String;
    .end local p2    # "enableQuietMode":Z
    .end local p3    # "userId":I
    .end local p4    # "target":Landroid/content/IntentSender;
    .end local p5    # "flags":I
    :try_start_d0
    throw v0

    .line 1806
    .restart local v1    # "identity":J
    .restart local v14    # "dontAskCredential":Z
    .restart local v15    # "onlyIfCredentialNotRequired":Z
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "callingPackage":Ljava/lang/String;
    .restart local p2    # "enableQuietMode":Z
    .restart local p3    # "userId":I
    .restart local p4    # "target":Landroid/content/IntentSender;
    .restart local p5    # "flags":I
    :cond_d1
    :goto_d1
    if-eqz p2, :cond_db

    .line 1807
    invoke-direct {v7, v9, v12, v10, v8}, Lcom/android/server/pm/UserManagerService;->setQuietModeEnabled(IZLandroid/content/IntentSender;Ljava/lang/String;)V
    :try_end_d6
    .catchall {:try_start_d0 .. :try_end_d6} :catchall_b4

    .line 1808
    nop

    .line 1869
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1808
    return v12

    .line 1810
    :cond_db
    :try_start_db
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->allowPrivateProfile()Z

    move-result v0

    if-eqz v0, :cond_164

    .line 1811
    invoke-static {}, Landroid/multiuser/Flags;->enablePrivateSpaceFeatures()Z

    move-result v0

    if-eqz v0, :cond_164

    .line 1812
    invoke-direct {v7, v9}, Lcom/android/server/pm/UserManagerService;->getUserPropertiesInternal(I)Landroid/content/pm/UserProperties;

    move-result-object v0

    .line 1813
    .local v0, "userProperties":Landroid/content/pm/UserProperties;
    if-eqz v0, :cond_164

    .line 1814
    invoke-virtual {v0}, Landroid/content/pm/UserProperties;->isAuthAlwaysRequiredToDisableQuietMode()Z

    move-result v3
    :try_end_f1
    .catchall {:try_start_db .. :try_end_f1} :catchall_b4

    if-eqz v3, :cond_164

    .line 1815
    if-eqz v15, :cond_fa

    .line 1816
    nop

    .line 1869
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1816
    return v13

    .line 1819
    :cond_fa
    :try_start_fa
    iget-object v3, v7, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-class v4, Landroid/app/KeyguardManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/KeyguardManager;

    .line 1820
    .local v3, "km":Landroid/app/KeyguardManager;
    invoke-virtual {v7, v9}, Lcom/android/server/pm/UserManagerService;->getProfileParentId(I)I

    move-result v4

    .line 1821
    .local v4, "parentUserId":I
    if-eqz v3, :cond_118

    invoke-virtual {v3, v4}, Landroid/app/KeyguardManager;->isDeviceSecure(I)Z

    move-result v5

    if-eqz v5, :cond_118

    .line 1822
    invoke-direct {v7, v9, v10, v8}, Lcom/android/server/pm/UserManagerService;->showConfirmCredentialToDisableQuietMode(ILandroid/content/IntentSender;Ljava/lang/String;)V
    :try_end_113
    .catchall {:try_start_fa .. :try_end_113} :catchall_b4

    .line 1823
    nop

    .line 1869
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1823
    return v13

    .line 1824
    :cond_118
    if-eqz v3, :cond_14e

    :try_start_11a
    invoke-virtual {v3, v4}, Landroid/app/KeyguardManager;->isDeviceSecure(I)Z

    move-result v5

    if-nez v5, :cond_14e

    .line 1825
    invoke-static {}, Landroid/multiuser/Flags;->showSetScreenLockDialog()Z

    move-result v5

    if-eqz v5, :cond_14e

    iget-object v5, v7, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 1828
    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string/jumbo v6, "user_setup_complete"

    invoke-static {v5, v6, v13, v9}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v5

    if-ne v5, v12, :cond_14e

    .line 1830
    nop

    .line 1832
    invoke-static {v12}, Lcom/android/internal/app/SetScreenLockDialogActivity;->createBaseIntent(I)Landroid/content/Intent;

    move-result-object v5

    .line 1833
    .local v5, "setScreenLockPromptIntent":Landroid/content/Intent;
    const-string/jumbo v6, "origin_user_id"

    invoke-virtual {v5, v6, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1834
    iget-object v6, v7, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 1835
    invoke-static {v4}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v12

    .line 1834
    invoke-virtual {v6, v5, v12}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V
    :try_end_149
    .catchall {:try_start_11a .. :try_end_149} :catchall_b4

    .line 1836
    nop

    .line 1869
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1836
    return v13

    .line 1838
    .end local v5    # "setScreenLockPromptIntent":Landroid/content/Intent;
    :cond_14e
    :try_start_14e
    const-string v5, "UserManagerService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Allowing profile unlock even when device credentials are not set for user "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1843
    .end local v0    # "userProperties":Landroid/content/pm/UserProperties;
    .end local v3    # "km":Landroid/app/KeyguardManager;
    .end local v4    # "parentUserId":I
    :cond_164
    iget-object v0, v7, Lcom/android/server/pm/UserManagerService;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    .line 1844
    invoke-virtual {v0, v9}, Lcom/android/internal/widget/LockPatternUtils;->isManagedProfileWithUnifiedChallenge(I)Z

    move-result v0

    .line 1845
    .local v0, "hasUnifiedChallenge":Z
    if-eqz v0, :cond_189

    .line 1846
    iget-object v3, v7, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-class v4, Landroid/app/KeyguardManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/KeyguardManager;

    .line 1851
    .restart local v3    # "km":Landroid/app/KeyguardManager;
    iget-object v4, v7, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    invoke-virtual {v4, v9}, Lcom/android/server/pm/UserManagerService$LocalService;->getProfileParentId(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/app/KeyguardManager;->isDeviceLocked(I)Z

    move-result v4

    if-eqz v4, :cond_184

    if-eqz v15, :cond_189

    .line 1853
    :cond_184
    iget-object v4, v7, Lcom/android/server/pm/UserManagerService;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    invoke-virtual {v4, v9}, Lcom/android/internal/widget/LockPatternUtils;->tryUnlockWithCachedUnifiedChallenge(I)Z

    .line 1856
    .end local v3    # "km":Landroid/app/KeyguardManager;
    :cond_189
    if-nez v14, :cond_19e

    iget-object v3, v7, Lcom/android/server/pm/UserManagerService;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    .line 1857
    invoke-virtual {v3, v9}, Lcom/android/internal/widget/LockPatternUtils;->isSecure(I)Z

    move-result v3

    nop

    if-eqz v3, :cond_19e

    if-eqz v0, :cond_19c

    .line 1858
    invoke-static/range {p3 .. p3}, Landroid/os/storage/StorageManager;->isCeStorageUnlocked(I)Z

    move-result v3
    :try_end_19a
    .catchall {:try_start_14e .. :try_end_19a} :catchall_b4

    if-nez v3, :cond_19e

    :cond_19c
    const/4 v3, 0x1

    goto :goto_19f

    :cond_19e
    move v3, v13

    :goto_19f
    nop

    .line 1859
    .local v3, "needToShowConfirmCredential":Z
    if-eqz v3, :cond_1b1

    .line 1860
    if-eqz v15, :cond_1a9

    .line 1861
    nop

    .line 1869
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1861
    return v13

    .line 1863
    :cond_1a9
    :try_start_1a9
    invoke-direct {v7, v9, v10, v8}, Lcom/android/server/pm/UserManagerService;->showConfirmCredentialToDisableQuietMode(ILandroid/content/IntentSender;Ljava/lang/String;)V
    :try_end_1ac
    .catchall {:try_start_1a9 .. :try_end_1ac} :catchall_b4

    .line 1864
    nop

    .line 1869
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1864
    return v13

    .line 1866
    :cond_1b1
    :try_start_1b1
    invoke-direct {v7, v9, v13, v10, v8}, Lcom/android/server/pm/UserManagerService;->setQuietModeEnabled(IZLandroid/content/IntentSender;Ljava/lang/String;)V
    :try_end_1b4
    .catchall {:try_start_1b1 .. :try_end_1b4} :catchall_b4

    .line 1867
    nop

    .line 1869
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1867
    const/4 v4, 0x1

    return v4

    .line 1869
    .end local v0    # "hasUnifiedChallenge":Z
    .end local v3    # "needToShowConfirmCredential":Z
    :goto_1ba
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1870
    throw v0
.end method

.method public revokeUserAdmin(I)V
    .registers 12
    .param p1, "userId"    # I

    .line 2147
    const-string/jumbo v0, "revoke admin privileges"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUserAndAcrossUsersFullPermission(Ljava/lang/String;)V

    .line 2148
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    const/16 v1, 0x8

    invoke-virtual {v0, p1, v1}, Lcom/android/server/pm/UserJourneyLogger;->logUserJourneyBegin(II)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 2150
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2151
    :try_start_10
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_2b

    .line 2152
    :try_start_13
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v3

    .line 2153
    .local v3, "user":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v3, :cond_2f

    .line 2155
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    .line 2157
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v6

    const-string v8, ""

    .line 2155
    const/16 v5, 0x8

    const/4 v9, -0x1

    move v7, p1

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/pm/UserJourneyLogger;->logNullUserJourneyError(IIILjava/lang/String;I)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 2158
    monitor-exit v2
    :try_end_29
    .catchall {:try_start_13 .. :try_end_29} :catchall_2d

    :try_start_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_2b

    return-void

    .line 2168
    .end local v3    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_2b
    move-exception v1

    goto :goto_62

    .line 2167
    :catchall_2d
    move-exception v1

    goto :goto_60

    .line 2159
    .restart local v3    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_2f
    :try_start_2f
    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isAdmin()Z

    move-result v4

    if-nez v4, :cond_46

    .line 2161
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v5

    iget-object v6, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    const/4 v7, 0x6

    invoke-virtual {v4, v5, v6, v1, v7}, Lcom/android/server/pm/UserJourneyLogger;->logUserJourneyFinishWithError(ILandroid/content/pm/UserInfo;II)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 2163
    monitor-exit v2
    :try_end_44
    .catchall {:try_start_2f .. :try_end_44} :catchall_2d

    :try_start_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_2b

    return-void

    .line 2165
    :cond_46
    :try_start_46
    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v5, v4, Landroid/content/pm/UserInfo;->flags:I

    xor-int/lit8 v5, v5, 0x2

    iput v5, v4, Landroid/content/pm/UserInfo;->flags:I

    .line 2166
    invoke-direct {p0, v3}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 2167
    monitor-exit v2
    :try_end_52
    .catchall {:try_start_46 .. :try_end_52} :catchall_2d

    .line 2168
    :try_start_52
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_2b

    .line 2169
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v2

    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    const/4 v5, -0x1

    invoke-virtual {v0, v2, v4, v1, v5}, Lcom/android/server/pm/UserJourneyLogger;->logUserJourneyFinishWithError(ILandroid/content/pm/UserInfo;II)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 2171
    return-void

    .line 2167
    .end local v3    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_60
    :try_start_60
    monitor-exit v2
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_2d

    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_61
    throw v1

    .line 2168
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_61 .. :try_end_63} :catchall_2b

    throw v1
.end method

.method scheduleAlarmToAutoLockPrivateSpace(IJ)V
    .registers 16
    .param p1, "userId"    # I
    .param p2, "delayInMillis"    # J
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 672
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 673
    .local v0, "alarmManager":Landroid/app/AlarmManager;
    if-nez v0, :cond_14

    .line 674
    const-string v1, "UserManagerService"

    const-string v2, "AlarmManager not available, cannot schedule auto-lock alarm"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    return-void

    .line 677
    :cond_14
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->initPrivateSpaceAutoLockTimer(I)V

    .line 678
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    add-long v10, v1, p2

    .line 679
    .local v10, "alarmWindowStartTime":J
    sget-wide v5, Lcom/android/server/pm/UserManagerService;->PRIVATE_SPACE_AUTO_LOCK_INACTIVITY_ALARM_WINDOW_MS:J

    new-instance v8, Landroid/os/HandlerExecutor;

    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    invoke-direct {v8, v1}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object v9, p0, Lcom/android/server/pm/UserManagerService;->mPrivateSpaceAutoLockTimer:Lcom/android/server/pm/UserManagerService$PrivateSpaceAutoLockTimer;

    const/4 v2, 0x2

    const-string v7, "PrivateSpaceAutoLockTimer"

    move-object v1, v0

    move-wide v3, v10

    invoke-virtual/range {v1 .. v9}, Landroid/app/AlarmManager;->setWindow(IJJLjava/lang/String;Ljava/util/concurrent/Executor;Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 685
    return-void
.end method

.method public setApplicationRestrictions(Ljava/lang/String;Landroid/os/Bundle;I)V
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "restrictions"    # Landroid/os/Bundle;
    .param p3, "userId"    # I

    .line 6602
    const-string/jumbo v0, "set application restrictions"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkSystemOrRoot(Ljava/lang/String;)V

    .line 6603
    nop

    .line 6604
    const/4 v0, 0x0

    invoke-static {p1, v0, v0}, Landroid/content/pm/parsing/FrameworkParsingPackageUtils;->validateName(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v0

    .line 6605
    .local v0, "validationResult":Ljava/lang/String;
    if-nez v0, :cond_4a

    .line 6608
    if-eqz p2, :cond_14

    .line 6609
    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->setDefusable(Z)V

    .line 6612
    :cond_14
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mAppRestrictionsLock:Ljava/lang/Object;

    monitor-enter v1

    .line 6613
    if-eqz p2, :cond_1f

    :try_start_19
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_20

    :cond_1f
    goto :goto_27

    .line 6617
    :cond_20
    invoke-static {p1, p2, p3}, Lcom/android/server/pm/UserManagerService;->writeApplicationRestrictionsLAr(Ljava/lang/String;Landroid/os/Bundle;I)V

    .line 6619
    const/4 v2, 0x1

    .local v2, "changed":Z
    goto :goto_2b

    .line 6621
    .end local v2    # "changed":Z
    :catchall_25
    move-exception v2

    goto :goto_48

    .line 6614
    :goto_27
    invoke-static {p1, p3}, Lcom/android/server/pm/UserManagerService;->cleanAppRestrictionsForPackageLAr(Ljava/lang/String;I)Z

    move-result v2

    .line 6621
    .restart local v2    # "changed":Z
    :goto_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_19 .. :try_end_2c} :catchall_25

    .line 6623
    if-nez v2, :cond_2f

    .line 6624
    return-void

    .line 6628
    :cond_2f
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.APPLICATION_RESTRICTIONS_CHANGED"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6629
    .local v1, "changeIntent":Landroid/content/Intent;
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 6630
    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 6631
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-static {p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 6632
    return-void

    .line 6621
    .end local v1    # "changeIntent":Landroid/content/Intent;
    .end local v2    # "changed":Z
    :goto_48
    :try_start_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_25

    throw v2

    .line 6606
    :cond_4a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid package name: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public setBootUser(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 1305
    const-string v0, "Set boot user"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 1306
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1308
    :try_start_8
    const-string v1, "UserManagerService"

    const-string/jumbo v2, "setBootUser %d"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1309
    iput p1, p0, Lcom/android/server/pm/UserManagerService;->mBootUser:I

    .line 1310
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_21

    .line 1311
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mBootUserLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1312
    return-void

    .line 1310
    :catchall_21
    move-exception v1

    :try_start_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    throw v1
.end method

.method public setDefaultGuestRestrictions(Landroid/os/Bundle;)V
    .registers 6
    .param p1, "restrictions"    # Landroid/os/Bundle;

    .line 3270
    const-string/jumbo v0, "setDefaultGuestRestrictions"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 3271
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getGuestUsers()Ljava/util/List;

    move-result-object v0

    .line 3272
    .local v0, "guests":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3273
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    :try_start_e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_24

    .line 3274
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/UserInfo;

    iget v3, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, p1, v3}, Lcom/android/server/pm/UserManagerService;->updateUserRestrictionsInternalLR(Landroid/os/Bundle;I)V

    .line 3273
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 3276
    .end local v2    # "i":I
    :catchall_22
    move-exception v2

    goto :goto_42

    .line 3273
    .restart local v2    # "i":I
    :cond_24
    nop

    .line 3276
    .end local v2    # "i":I
    monitor-exit v1
    :try_end_26
    .catchall {:try_start_e .. :try_end_26} :catchall_22

    .line 3277
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    monitor-enter v2

    .line 3278
    :try_start_29
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    invoke-virtual {v1}, Landroid/os/Bundle;->clear()V

    .line 3279
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    invoke-virtual {v1, p1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 3280
    monitor-exit v2
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_3f

    .line 3281
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3282
    :try_start_37
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->writeUserListLP()V

    .line 3283
    monitor-exit v1

    .line 3284
    return-void

    .line 3283
    :catchall_3c
    move-exception v2

    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_3c

    throw v2

    .line 3280
    :catchall_3f
    move-exception v1

    :try_start_40
    monitor-exit v2
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw v1

    .line 3276
    :goto_42
    :try_start_42
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_22

    throw v2
.end method

.method setOrUpdateAutoLockPreferenceForPrivateProfile(I)V
    .registers 10
    .param p1, "autoLockPreference"    # I
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.SUBSCRIBE_TO_KEYGUARD_LOCKED_STATE"
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 740
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getPrivateProfileUserId()I

    move-result v0

    .line 741
    .local v0, "privateProfileUserId":I
    const/16 v1, -0x2710

    const-string v2, "UserManagerService"

    if-ne v0, v1, :cond_10

    .line 742
    const-string v1, "Auto-lock preference updated but private space user not found"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    return-void

    .line 746
    :cond_10
    const/4 v1, 0x1

    if-ne p1, v1, :cond_40

    .line 748
    iget-boolean v3, p0, Lcom/android/server/pm/UserManagerService;->mIsDeviceInactivityBroadcastReceiverRegistered:Z

    if-nez v3, :cond_56

    .line 749
    const-string v3, "Registering device inactivity broadcast receivers"

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mDeviceInactivityBroadcastReceiver:Landroid/content/BroadcastReceiver;

    new-instance v5, Landroid/content/IntentFilter;

    const-string v6, "android.intent.action.SCREEN_OFF"

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v5, v7, v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 754
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mDeviceInactivityBroadcastReceiver:Landroid/content/BroadcastReceiver;

    new-instance v5, Landroid/content/IntentFilter;

    const-string v6, "android.intent.action.SCREEN_ON"

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v3, v4, v5, v7, v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 758
    iput-boolean v1, p0, Lcom/android/server/pm/UserManagerService;->mIsDeviceInactivityBroadcastReceiverRegistered:Z

    goto :goto_56

    .line 762
    :cond_40
    iget-boolean v1, p0, Lcom/android/server/pm/UserManagerService;->mIsDeviceInactivityBroadcastReceiverRegistered:Z

    if-eqz v1, :cond_56

    .line 763
    const-string v1, "Removing device inactivity broadcast receivers"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 764
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->cancelPendingAutoLockAlarms()V

    .line 765
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mDeviceInactivityBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 766
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/pm/UserManagerService;->mIsDeviceInactivityBroadcastReceiverRegistered:Z

    .line 770
    :cond_56
    :goto_56
    if-nez p1, :cond_5c

    .line 772
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->initializeAndRegisterKeyguardLockedStateListener()V

    goto :goto_77

    .line 776
    :cond_5c
    :try_start_5c
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    const-class v3, Landroid/app/KeyguardManager;

    .line 777
    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    .line 778
    .local v1, "keyguardManager":Landroid/app/KeyguardManager;
    const-string v3, "Removing keyguard locked state listener"

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mKeyguardLockedStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    invoke-virtual {v1, v3}, Landroid/app/KeyguardManager;->removeKeyguardLockedStateListener(Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_70} :catch_71

    .line 782
    .end local v1    # "keyguardManager":Landroid/app/KeyguardManager;
    goto :goto_77

    .line 780
    :catch_71
    move-exception v1

    .line 781
    .local v1, "e":Ljava/lang/Exception;
    const-string v3, "Error adding keyguard locked state listener "

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 784
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_77
    return-void
.end method

.method setQuietModeEnabledAsync(IZLandroid/content/IntentSender;Ljava/lang/String;)V
    .registers 13
    .param p1, "userId"    # I
    .param p2, "enableQuietMode"    # Z
    .param p3, "target"    # Landroid/content/IntentSender;
    .param p4, "callingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 816
    invoke-static {}, Landroid/multiuser/Flags;->moveQuietModeOperationsToSeparateThread()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 819
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Calling setQuietModeEnabled for user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " on a separate thread"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UserManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 821
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mInternalExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v7, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda4;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/pm/UserManagerService;IZLandroid/content/IntentSender;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    goto :goto_44

    .line 825
    :cond_32
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v7, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda5;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/UserManagerService$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/pm/UserManagerService;IZLandroid/content/IntentSender;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 830
    :goto_44
    return-void
.end method

.method public setSeedAccountData(ILjava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;Z)V
    .registers 7
    .param p1, "userId"    # I
    .param p2, "accountName"    # Ljava/lang/String;
    .param p3, "accountType"    # Ljava/lang/String;
    .param p4, "accountOptions"    # Landroid/os/PersistableBundle;
    .param p5, "persist"    # Z

    .line 7061
    const-string/jumbo v0, "set user seed account data"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 7062
    invoke-direct/range {p0 .. p5}, Lcom/android/server/pm/UserManagerService;->setSeedAccountDataNoChecks(ILjava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;Z)V

    .line 7063
    return-void
.end method

.method public setUserAccount(ILjava/lang/String;)V
    .registers 10
    .param p1, "userId"    # I
    .param p2, "accountName"    # Ljava/lang/String;

    .line 1235
    const-string/jumbo v0, "set user account"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUserAndAcrossUsersFullPermission(Ljava/lang/String;)V

    .line 1236
    const/4 v0, 0x0

    .line 1237
    .local v0, "userToUpdate":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1238
    :try_start_a
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_30

    .line 1239
    :try_start_d
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v3, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerService$UserData;

    .line 1240
    .local v3, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v3, :cond_34

    .line 1241
    const-string v4, "UserManagerService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "User not found for setting user account: u"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1242
    monitor-exit v2
    :try_end_2e
    .catchall {:try_start_d .. :try_end_2e} :catchall_32

    :try_start_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_30

    return-void

    .line 1254
    .end local v3    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_30
    move-exception v2

    goto :goto_49

    .line 1249
    :catchall_32
    move-exception v3

    goto :goto_47

    .line 1244
    .restart local v3    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_34
    :try_start_34
    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->account:Ljava/lang/String;

    .line 1245
    .local v4, "currentAccount":Ljava/lang/String;
    invoke-static {v4, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3f

    .line 1246
    iput-object p2, v3, Lcom/android/server/pm/UserManagerService$UserData;->account:Ljava/lang/String;

    .line 1247
    move-object v0, v3

    .line 1249
    .end local v3    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v4    # "currentAccount":Ljava/lang/String;
    :cond_3f
    monitor-exit v2
    :try_end_40
    .catchall {:try_start_34 .. :try_end_40} :catchall_32

    .line 1251
    if-eqz v0, :cond_45

    .line 1252
    :try_start_42
    invoke-direct {p0, v0}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 1254
    :cond_45
    monitor-exit v1
    :try_end_46
    .catchall {:try_start_42 .. :try_end_46} :catchall_30

    .line 1255
    return-void

    .line 1249
    :goto_47
    :try_start_47
    monitor-exit v2
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_32

    .end local v0    # "userToUpdate":Lcom/android/server/pm/UserManagerService$UserData;
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    .end local p2    # "accountName":Ljava/lang/String;
    :try_start_48
    throw v3

    .line 1254
    .restart local v0    # "userToUpdate":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    .restart local p2    # "accountName":Ljava/lang/String;
    :goto_49
    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_48 .. :try_end_4a} :catchall_30

    throw v2
.end method

.method public setUserAdmin(I)V
    .registers 12
    .param p1, "userId"    # I

    .line 2119
    const-string/jumbo v0, "set user admin"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUserAndAcrossUsersFullPermission(Ljava/lang/String;)V

    .line 2120
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    const/4 v1, 0x7

    invoke-virtual {v0, p1, v1}, Lcom/android/server/pm/UserJourneyLogger;->logUserJourneyBegin(II)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 2122
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2123
    :try_start_f
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_29

    .line 2124
    :try_start_12
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v3

    .line 2125
    .local v3, "user":Lcom/android/server/pm/UserManagerService$UserData;
    if-nez v3, :cond_2d

    .line 2127
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    .line 2128
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v6

    const-string v8, ""

    .line 2127
    const/4 v5, 0x7

    const/4 v9, -0x1

    move v7, p1

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/pm/UserJourneyLogger;->logNullUserJourneyError(IIILjava/lang/String;I)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 2129
    monitor-exit v2
    :try_end_27
    .catchall {:try_start_12 .. :try_end_27} :catchall_2b

    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_29

    return-void

    .line 2140
    .end local v3    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_29
    move-exception v1

    goto :goto_60

    .line 2139
    :catchall_2b
    move-exception v1

    goto :goto_5e

    .line 2130
    .restart local v3    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_2d
    :try_start_2d
    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isAdmin()Z

    move-result v4

    if-eqz v4, :cond_44

    .line 2132
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v5

    iget-object v6, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    const/4 v7, 0x5

    invoke-virtual {v4, v5, v6, v1, v7}, Lcom/android/server/pm/UserJourneyLogger;->logUserJourneyFinishWithError(ILandroid/content/pm/UserInfo;II)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 2135
    monitor-exit v2
    :try_end_42
    .catchall {:try_start_2d .. :try_end_42} :catchall_2b

    :try_start_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_29

    return-void

    .line 2137
    :cond_44
    :try_start_44
    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v5, v4, Landroid/content/pm/UserInfo;->flags:I

    xor-int/lit8 v5, v5, 0x2

    iput v5, v4, Landroid/content/pm/UserInfo;->flags:I

    .line 2138
    invoke-direct {p0, v3}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 2139
    monitor-exit v2
    :try_end_50
    .catchall {:try_start_44 .. :try_end_50} :catchall_2b

    .line 2140
    :try_start_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_29

    .line 2141
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserJourneyLogger:Lcom/android/server/pm/UserJourneyLogger;

    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getCurrentUserId()I

    move-result v2

    iget-object v4, v3, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    const/4 v5, -0x1

    invoke-virtual {v0, v2, v4, v1, v5}, Lcom/android/server/pm/UserJourneyLogger;->logUserJourneyFinishWithError(ILandroid/content/pm/UserInfo;II)Lcom/android/server/pm/UserJourneyLogger$UserJourneySession;

    .line 2143
    return-void

    .line 2139
    .end local v3    # "user":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_5e
    :try_start_5e
    monitor-exit v2
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_2b

    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_5f
    throw v1

    .line 2140
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_60
    monitor-exit v0
    :try_end_61
    .catchall {:try_start_5f .. :try_end_61} :catchall_29

    throw v1
.end method

.method public setUserEnabled(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 2099
    const-string v0, "enable user"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 2101
    const/4 v0, 0x0

    .line 2102
    .local v0, "wasUserDisabled":Z
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2103
    :try_start_9
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_3f

    .line 2104
    :try_start_c
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserInfoLU(I)Landroid/content/pm/UserInfo;

    move-result-object v3

    .line 2105
    .local v3, "info":Landroid/content/pm/UserInfo;
    if-eqz v3, :cond_2b

    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isEnabled()Z

    move-result v4

    if-nez v4, :cond_2b

    .line 2106
    const/4 v0, 0x1

    .line 2107
    iget v4, v3, Landroid/content/pm/UserInfo;->flags:I

    xor-int/lit8 v4, v4, 0x40

    iput v4, v3, Landroid/content/pm/UserInfo;->flags:I

    .line 2108
    iget v4, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->getUserDataLU(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    goto :goto_2b

    .line 2110
    .end local v3    # "info":Landroid/content/pm/UserInfo;
    :catchall_29
    move-exception v3

    goto :goto_41

    .restart local v3    # "info":Landroid/content/pm/UserInfo;
    :cond_2b
    :goto_2b
    monitor-exit v2
    :try_end_2c
    .catchall {:try_start_c .. :try_end_2c} :catchall_29

    .line 2111
    :try_start_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_3f

    .line 2112
    if-eqz v0, :cond_3e

    if-eqz v3, :cond_3e

    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isProfile()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 2113
    iget v1, v3, Landroid/content/pm/UserInfo;->profileGroupId:I

    iget v2, v3, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v1, v2}, Lcom/android/server/pm/UserManagerService;->sendProfileAddedBroadcast(II)V

    .line 2115
    :cond_3e
    return-void

    .line 2111
    .end local v3    # "info":Landroid/content/pm/UserInfo;
    :catchall_3f
    move-exception v2

    goto :goto_43

    .line 2110
    :goto_41
    :try_start_41
    monitor-exit v2
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_29

    .end local v0    # "wasUserDisabled":Z
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userId":I
    :try_start_42
    throw v3

    .line 2111
    .restart local v0    # "wasUserDisabled":Z
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userId":I
    :goto_43
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_42 .. :try_end_44} :catchall_3f

    throw v2
.end method

.method public setUserEphemeral(IZ)Z
    .registers 4
    .param p1, "userId"    # I
    .param p2, "enableEphemeral"    # Z

    .line 3113
    const-string/jumbo v0, "update ephemeral user flag"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 3114
    if-eqz p2, :cond_11

    .line 3115
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->setUserEphemeralUnchecked(I)I

    move-result v0

    invoke-static {v0}, Landroid/os/UserManager;->isRemoveResultSuccessful(I)Z

    move-result v0

    goto :goto_15

    .line 3116
    :cond_11
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->setUserNonEphemeralUnchecked(I)Z

    move-result v0

    .line 3114
    :goto_15
    return v0
.end method

.method public setUserIcon(ILandroid/graphics/Bitmap;)V
    .registers 5
    .param p1, "userId"    # I
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;

    .line 3169
    :try_start_0
    const-string/jumbo v0, "update users"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 3170
    const-string/jumbo v0, "no_set_user_icon"

    const-string v1, "Cannot set user icon"

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/pm/UserManagerService;->enforceUserRestriction(Ljava/lang/String;ILjava/lang/String;)V

    .line 3172
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mLocalService:Lcom/android/server/pm/UserManagerService$LocalService;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/UserManagerService$LocalService;->setUserIcon(ILandroid/graphics/Bitmap;)V
    :try_end_13
    .catch Landroid/os/UserManager$CheckedUserOperationException; {:try_start_0 .. :try_end_13} :catch_15

    .line 3175
    nop

    .line 3176
    return-void

    .line 3173
    :catch_15
    move-exception v0

    .line 3174
    .local v0, "e":Landroid/os/UserManager$CheckedUserOperationException;
    invoke-virtual {v0}, Landroid/os/UserManager$CheckedUserOperationException;->toServiceSpecificException()Landroid/os/ServiceSpecificException;

    move-result-object v1

    throw v1
.end method

.method public setUserName(ILjava/lang/String;)V
    .registers 9
    .param p1, "userId"    # I
    .param p2, "name"    # Ljava/lang/String;

    .line 3082
    const-string/jumbo v0, "rename users"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 3083
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mPackagesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3084
    :try_start_9
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v1

    .line 3085
    .local v1, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v1, :cond_15

    iget-object v2, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-boolean v2, v2, Landroid/content/pm/UserInfo;->partial:Z

    if-eqz v2, :cond_16

    :cond_15
    goto :goto_78

    .line 3089
    :cond_16
    iget-object v2, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v2, v2, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    invoke-static {p2, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 3090
    const-string v2, "UserManagerService"

    const-string/jumbo v3, "setUserName: ignoring for user #%d as it didn\'t change (%s)"

    .line 3091
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Lcom/android/server/pm/UserManagerService;->getRedacted(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 3090
    invoke-static {v2, v3, v4}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3092
    monitor-exit v0

    return-void

    .line 3102
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_36
    move-exception v1

    goto :goto_8a

    .line 3094
    .restart local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_38
    if-nez p2, :cond_4b

    .line 3095
    const-string v2, "UserManagerService"

    const-string/jumbo v3, "setUserName: resetting name of user #%d"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_5f

    .line 3097
    :cond_4b
    const-string v2, "UserManagerService"

    const-string/jumbo v3, "setUserName: setting name of user #%d to %s"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 3098
    invoke-static {p2}, Lcom/android/server/pm/UserManagerService;->getRedacted(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 3097
    invoke-static {v2, v3, v4}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3100
    :goto_5f
    iget-object v2, v1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iput-object p2, v2, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    .line 3101
    invoke-direct {p0, v1}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 3102
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v0
    :try_end_67
    .catchall {:try_start_9 .. :try_end_67} :catchall_36

    .line 3103
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3105
    .local v0, "ident":J
    :try_start_6b
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->sendUserInfoChangedBroadcast(I)V
    :try_end_6e
    .catchall {:try_start_6b .. :try_end_6e} :catchall_73

    .line 3107
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3108
    nop

    .line 3109
    return-void

    .line 3107
    :catchall_73
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3108
    throw v2

    .line 3086
    .end local v0    # "ident":J
    .restart local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_78
    :try_start_78
    const-string v2, "UserManagerService"

    const-string/jumbo v3, "setUserName: unknown user #%d"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3087
    monitor-exit v0

    return-void

    .line 3102
    .end local v1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :goto_8a
    monitor-exit v0
    :try_end_8b
    .catchall {:try_start_78 .. :try_end_8b} :catchall_36

    throw v1
.end method

.method public setUserRestriction(Ljava/lang/String;ZI)V
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Z
    .param p3, "userId"    # I

    .line 3507
    const-string/jumbo v0, "setUserRestriction"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 3508
    invoke-static {p1}, Lcom/android/server/pm/UserRestrictionsUtils;->isValidRestriction(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 3509
    return-void

    .line 3512
    :cond_d
    invoke-virtual {p0, p3}, Lcom/android/server/pm/UserManagerService;->userExists(I)Z

    move-result v0

    if-nez v0, :cond_23

    .line 3513
    const-string v0, "UserManagerService"

    const-string v1, "Cannot set user restriction %s. User with id %d does not exist"

    .line 3514
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 3513
    invoke-static {v0, v1, v2}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3515
    return-void

    .line 3517
    :cond_23
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3520
    :try_start_26
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 3521
    invoke-virtual {v1, p3}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v1

    .line 3520
    invoke-static {v1}, Lcom/android/server/BundleUtils;->clone(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 3522
    .local v1, "newRestrictions":Landroid/os/Bundle;
    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3524
    invoke-direct {p0, v1, p3}, Lcom/android/server/pm/UserManagerService;->updateUserRestrictionsInternalLR(Landroid/os/Bundle;I)V

    .line 3525
    .end local v1    # "newRestrictions":Landroid/os/Bundle;
    monitor-exit v0

    .line 3526
    return-void

    .line 3525
    :catchall_38
    move-exception v1

    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_26 .. :try_end_3a} :catchall_38

    throw v1
.end method

.method setUserRestrictionInner(ILjava/lang/String;Z)V
    .registers 7
    .param p1, "userId"    # I
    .param p2, "key"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "value"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 3288
    invoke-static {p2}, Lcom/android/server/pm/UserRestrictionsUtils;->isValidRestriction(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 3289
    const-string v0, "UserManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Setting invalid restriction "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3290
    return-void

    .line 3292
    :cond_1d
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3293
    :try_start_20
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 3294
    invoke-virtual {v1, p1}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v1

    .line 3293
    invoke-static {v1}, Lcom/android/server/BundleUtils;->clone(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 3295
    .local v1, "newRestrictions":Landroid/os/Bundle;
    invoke-virtual {v1, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3297
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    invoke-virtual {v2, p1, v1}, Lcom/android/server/pm/RestrictionsSet;->updateRestrictions(ILandroid/os/Bundle;)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 3298
    const/4 v2, -0x1

    if-ne p1, v2, :cond_3e

    .line 3299
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->applyUserRestrictionsForAllUsersLR()V

    goto :goto_41

    .line 3304
    .end local v1    # "newRestrictions":Landroid/os/Bundle;
    :catchall_3c
    move-exception v1

    goto :goto_43

    .line 3301
    .restart local v1    # "newRestrictions":Landroid/os/Bundle;
    :cond_3e
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserManagerService;->applyUserRestrictionsLR(I)V

    .line 3304
    .end local v1    # "newRestrictions":Landroid/os/Bundle;
    :cond_41
    :goto_41
    monitor-exit v0

    .line 3305
    return-void

    .line 3304
    :goto_43
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_20 .. :try_end_44} :catchall_3c

    throw v1
.end method

.method public someUserHasAccount(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p1, "accountName"    # Ljava/lang/String;
    .param p2, "accountType"    # Ljava/lang/String;

    .line 7161
    const-string v0, "check seed account information"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkCreateUsersPermission(Ljava/lang/String;)V

    .line 7162
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->someUserHasAccountNoChecks(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public someUserHasSeedAccount(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p1, "accountName"    # Ljava/lang/String;
    .param p2, "accountType"    # Ljava/lang/String;

    .line 7136
    const-string v0, "check seed account information"

    invoke-static {v0}, Lcom/android/server/pm/UserManagerService;->checkManageUsersPermission(Ljava/lang/String;)V

    .line 7137
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserManagerService;->someUserHasSeedAccountNoChecks(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method systemReady()V
    .registers 7

    .line 1102
    const-string v0, "appops"

    .line 1103
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1102
    invoke-static {v0}, Lcom/android/internal/app/IAppOpsService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/app/IAppOpsService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/UserManagerService;->mAppOpsService:Lcom/android/internal/app/IAppOpsService;

    .line 1105
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1106
    const/4 v1, 0x0

    :try_start_10
    invoke-direct {p0, v1}, Lcom/android/server/pm/UserManagerService;->applyUserRestrictionsLR(I)V

    .line 1107
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_74

    .line 1109
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mDisableQuietModeCallback:Landroid/content/BroadcastReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "com.android.server.pm.DISABLE_QUIET_MODE_AFTER_UNLOCK"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 1113
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mConfigurationChangeReceiver:Landroid/content/BroadcastReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 1117
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->isAutoLockForPrivateSpaceEnabled()Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 1119
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getMainUserIdUnchecked()I

    move-result v0

    .line 1120
    .local v0, "mainUserId":I
    const/16 v2, -0x2710

    if-eq v0, v2, :cond_6a

    .line 1121
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string/jumbo v3, "private_space_auto_lock"

    .line 1122
    invoke-static {v3}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mPrivateSpaceAutoLockSettingsObserver:Lcom/android/server/pm/UserManagerService$SettingsObserver;

    .line 1124
    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v5

    .line 1121
    invoke-virtual {v2, v3, v1, v4, v5}, Landroid/content/ContentResolver;->registerContentObserverAsUser(Landroid/net/Uri;ZLandroid/database/ContentObserver;Landroid/os/UserHandle;)V

    .line 1126
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 1127
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v2, "private_space_auto_lock"

    const/4 v3, 0x2

    invoke-static {v1, v2, v3, v0}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v1

    .line 1126
    invoke-virtual {p0, v1}, Lcom/android/server/pm/UserManagerService;->setOrUpdateAutoLockPreferenceForPrivateProfile(I)V

    .line 1134
    .end local v0    # "mainUserId":I
    :cond_6a
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->isAutoLockingPrivateSpaceOnRestartsEnabled()Z

    move-result v0

    if-eqz v0, :cond_73

    .line 1135
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->autoLockPrivateSpace()V

    .line 1137
    :cond_73
    return-void

    .line 1107
    :catchall_74
    move-exception v1

    :try_start_75
    monitor-exit v0
    :try_end_76
    .catchall {:try_start_75 .. :try_end_76} :catchall_74

    throw v1
.end method

.method tryAutoLockingPrivateSpaceOnKeyguardChanged(Z)V
    .registers 6
    .param p1, "isKeyguardLocked"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 788
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->isAutoLockForPrivateSpaceEnabled()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 789
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 792
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getMainUserIdUnchecked()I

    move-result v1

    .line 789
    const-string/jumbo v2, "private_space_auto_lock"

    const/4 v3, 0x2

    invoke-static {v0, v2, v3, v1}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    .line 793
    .local v0, "autoLockPreference":I
    if-nez v0, :cond_1c

    const/4 v1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v1, 0x0

    .line 795
    .local v1, "isAutoLockOnDeviceLockSelected":Z
    :goto_1d
    if-eqz p1, :cond_24

    if-eqz v1, :cond_24

    .line 796
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->autoLockPrivateSpace()V

    .line 799
    .end local v0    # "autoLockPreference":I
    .end local v1    # "isAutoLockOnDeviceLockSelected":Z
    :cond_24
    return-void
.end method

.method upgradeIfNecessaryLP(II)V
    .registers 16
    .param p1, "userVersion"    # I
    .param p2, "userTypeVersion"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 4441
    const-string v0, "UserManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Upgrading users from userVersion "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xb

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4442
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 4443
    .local v0, "userIdsToWrite":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    iget v1, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    .line 4444
    .local v1, "originalVersion":I
    iget v3, p0, Lcom/android/server/pm/UserManagerService;->mUserTypeVersion:I

    .line 4445
    .local v3, "originalUserTypeVersion":I
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ge p1, v5, :cond_5a

    .line 4447
    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v6

    .line 4448
    .local v6, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    const-string v7, "Primary"

    iget-object v8, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v8, v8, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_59

    .line 4449
    iget-object v7, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v8, p0, Lcom/android/server/pm/UserManagerService;->mContext:Landroid/content/Context;

    .line 4450
    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x10406c9

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    .line 4451
    iget-object v7, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v7, v7, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4453
    :cond_59
    const/4 p1, 0x1

    .line 4456
    .end local v6    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_5a
    const/4 v6, 0x2

    if-ge p1, v6, :cond_7d

    .line 4458
    invoke-direct {p0, v4}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v6

    .line 4459
    .restart local v6    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v7, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v7, v7, Landroid/content/pm/UserInfo;->flags:I

    and-int/lit8 v7, v7, 0x10

    if-nez v7, :cond_7c

    .line 4460
    iget-object v7, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v8, v7, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit8 v8, v8, 0x10

    iput v8, v7, Landroid/content/pm/UserInfo;->flags:I

    .line 4461
    iget-object v7, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v7, v7, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4463
    :cond_7c
    const/4 p1, 0x2

    .line 4467
    .end local v6    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_7d
    const/4 v6, 0x4

    if-ge p1, v6, :cond_81

    .line 4468
    const/4 p1, 0x4

    .line 4471
    :cond_81
    const/4 v6, 0x5

    if-ge p1, v6, :cond_88

    .line 4472
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->initDefaultGuestRestrictions()V

    .line 4473
    const/4 p1, 0x5

    .line 4476
    :cond_88
    const/4 v6, 0x6

    if-ge p1, v6, :cond_ca

    .line 4477
    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v6

    .line 4478
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_8f
    :try_start_8f
    iget-object v8, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v8}, Landroid/util/SparseArray;->size()I

    move-result v8

    if-ge v7, v8, :cond_c4

    .line 4479
    iget-object v8, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v8, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/pm/UserManagerService$UserData;

    .line 4481
    .local v8, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v9, v8, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-virtual {v9}, Landroid/content/pm/UserInfo;->isRestricted()Z

    move-result v9

    if-eqz v9, :cond_c1

    iget-object v9, v8, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v9, v9, Landroid/content/pm/UserInfo;->restrictedProfileParentId:I

    const/16 v10, -0x2710

    if-ne v9, v10, :cond_c1

    .line 4483
    iget-object v9, v8, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iput v4, v9, Landroid/content/pm/UserInfo;->restrictedProfileParentId:I

    .line 4484
    iget-object v9, v8, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v9, v9, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_c1

    .line 4487
    .end local v7    # "i":I
    .end local v8    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_bf
    move-exception v2

    goto :goto_c8

    .line 4478
    .restart local v7    # "i":I
    :cond_c1
    :goto_c1
    add-int/lit8 v7, v7, 0x1

    goto :goto_8f

    :cond_c4
    nop

    .line 4487
    .end local v7    # "i":I
    monitor-exit v6

    .line 4488
    const/4 p1, 0x6

    goto :goto_ca

    .line 4487
    :goto_c8
    monitor-exit v6
    :try_end_c9
    .catchall {:try_start_8f .. :try_end_c9} :catchall_bf

    throw v2

    .line 4491
    :cond_ca
    :goto_ca
    const/4 v6, 0x7

    if-ge p1, v6, :cond_118

    .line 4493
    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v6

    .line 4494
    :try_start_d0
    iget-object v7, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    const-string v8, "ensure_verify_apps"

    invoke-virtual {v7, v8}, Lcom/android/server/pm/RestrictionsSet;->removeRestrictionsForAllUsers(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_e9

    .line 4496
    iget-object v7, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Lcom/android/server/pm/RestrictionsSet;->getRestrictionsNonNull(I)Landroid/os/Bundle;

    move-result-object v7

    const-string v8, "ensure_verify_apps"

    .line 4497
    invoke-virtual {v7, v8, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_e9

    .line 4499
    :catchall_e7
    move-exception v2

    goto :goto_116

    :cond_e9
    :goto_e9
    monitor-exit v6
    :try_end_ea
    .catchall {:try_start_d0 .. :try_end_ea} :catchall_e7

    .line 4501
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->getGuestUsers()Ljava/util/List;

    move-result-object v6

    .line 4502
    .local v6, "guestUsers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    const/4 v7, 0x0

    .restart local v7    # "i":I
    :goto_ef
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_113

    .line 4503
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/UserInfo;

    .line 4504
    .local v8, "guestUser":Landroid/content/pm/UserInfo;
    if-eqz v8, :cond_110

    const-string/jumbo v9, "no_config_wifi"

    iget v10, v8, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p0, v9, v10}, Lcom/android/server/pm/UserManagerService;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v9

    if-nez v9, :cond_110

    .line 4506
    const-string/jumbo v9, "no_config_wifi"

    iget v10, v8, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p0, v9, v5, v10}, Lcom/android/server/pm/UserManagerService;->setUserRestriction(Ljava/lang/String;ZI)V

    .line 4502
    .end local v8    # "guestUser":Landroid/content/pm/UserInfo;
    :cond_110
    add-int/lit8 v7, v7, 0x1

    goto :goto_ef

    :cond_113
    nop

    .line 4509
    .end local v7    # "i":I
    const/4 p1, 0x7

    goto :goto_118

    .line 4499
    .end local v6    # "guestUsers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    :goto_116
    :try_start_116
    monitor-exit v6
    :try_end_117
    .catchall {:try_start_116 .. :try_end_117} :catchall_e7

    throw v2

    .line 4512
    :cond_118
    :goto_118
    const/16 v5, 0x8

    if-ge p1, v5, :cond_182

    .line 4514
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v5

    .line 4515
    :try_start_11f
    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v6, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/pm/UserManagerService$UserData;

    .line 4516
    .local v6, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v7, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v8, v7, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit16 v8, v8, 0x800

    iput v8, v7, Landroid/content/pm/UserInfo;->flags:I

    .line 4521
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->isDefaultHeadlessSystemUserMode()Z

    move-result v7

    if-nez v7, :cond_140

    .line 4522
    iget-object v7, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v8, v7, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit16 v8, v8, 0x400

    iput v8, v7, Landroid/content/pm/UserInfo;->flags:I

    goto :goto_140

    .line 4535
    .end local v6    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :catchall_13e
    move-exception v2

    goto :goto_180

    .line 4524
    .restart local v6    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_140
    :goto_140
    iget-object v7, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v7, v7, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4528
    const/4 v7, 0x1

    .restart local v7    # "i":I
    :goto_14c
    iget-object v8, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v8}, Landroid/util/SparseArray;->size()I

    move-result v8

    if-ge v7, v8, :cond_17b

    .line 4529
    iget-object v8, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v8, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/pm/UserManagerService$UserData;

    move-object v6, v8

    .line 4530
    iget-object v8, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v8, v8, Landroid/content/pm/UserInfo;->flags:I

    and-int/lit8 v8, v8, 0x20

    if-nez v8, :cond_178

    .line 4531
    iget-object v8, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v9, v8, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit16 v9, v9, 0x400

    iput v9, v8, Landroid/content/pm/UserInfo;->flags:I

    .line 4532
    iget-object v8, v6, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v8, v8, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4528
    :cond_178
    add-int/lit8 v7, v7, 0x1

    goto :goto_14c

    :cond_17b
    nop

    .line 4535
    .end local v6    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v7    # "i":I
    monitor-exit v5

    .line 4536
    const/16 p1, 0x8

    goto :goto_182

    .line 4535
    :goto_180
    monitor-exit v5
    :try_end_181
    .catchall {:try_start_11f .. :try_end_181} :catchall_13e

    throw v2

    .line 4539
    :cond_182
    :goto_182
    const/16 v5, 0x9

    if-ge p1, v5, :cond_23d

    .line 4541
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v5

    .line 4542
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_18a
    :try_start_18a
    iget-object v7, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_236

    .line 4543
    iget-object v7, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/UserManagerService$UserData;

    .line 4544
    .local v7, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v8, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v8, v8, Landroid/content/pm/UserInfo;->flags:I

    .line 4545
    .local v8, "flags":I
    and-int/lit16 v9, v8, 0x800

    if-eqz v9, :cond_1b7

    .line 4546
    and-int/lit16 v9, v8, 0x400

    if-eqz v9, :cond_1b0

    .line 4547
    iget-object v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    const-string v10, "android.os.usertype.full.SYSTEM"

    iput-object v10, v9, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    goto :goto_1c0

    .line 4573
    .end local v6    # "i":I
    .end local v7    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v8    # "flags":I
    :catchall_1ad
    move-exception v2

    goto/16 :goto_23b

    .line 4549
    .restart local v6    # "i":I
    .restart local v7    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v8    # "flags":I
    :cond_1b0
    iget-object v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    const-string v10, "android.os.usertype.system.HEADLESS"

    iput-object v10, v9, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;
    :try_end_1b6
    .catchall {:try_start_18a .. :try_end_1b6} :catchall_1ad

    goto :goto_1c0

    .line 4553
    :cond_1b7
    :try_start_1b7
    iget-object v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    invoke-static {v8}, Landroid/content/pm/UserInfo;->getDefaultUserType(I)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;
    :try_end_1bf
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b7 .. :try_end_1bf} :catch_214
    .catchall {:try_start_1b7 .. :try_end_1bf} :catchall_1ad

    .line 4559
    nop

    .line 4563
    :goto_1c0
    :try_start_1c0
    iget-object v9, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    iget-object v10, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v10, v10, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v9, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/pm/UserTypeDetails;

    .line 4564
    .local v9, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v9, :cond_1e8

    .line 4570
    iget-object v10, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v11, v10, Landroid/content/pm/UserInfo;->flags:I

    invoke-virtual {v9}, Lcom/android/server/pm/UserTypeDetails;->getDefaultUserInfoFlags()I

    move-result v12

    or-int/2addr v11, v12

    iput v11, v10, Landroid/content/pm/UserInfo;->flags:I

    .line 4571
    iget-object v10, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v10, v10, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v0, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4542
    nop

    .end local v7    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v8    # "flags":I
    .end local v9    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    add-int/lit8 v6, v6, 0x1

    goto :goto_18a

    .line 4565
    .restart local v7    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v8    # "flags":I
    .restart local v9    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    :cond_1e8
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Cannot upgrade user with flags "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4566
    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " because "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v10, v10, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " isn\'t defined on this device!"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "userIdsToWrite":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .end local v1    # "originalVersion":I
    .end local v3    # "originalUserTypeVersion":I
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userVersion":I
    .end local p2    # "userTypeVersion":I
    throw v2

    .line 4554
    .end local v9    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .restart local v0    # "userIdsToWrite":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .restart local v1    # "originalVersion":I
    .restart local v3    # "originalUserTypeVersion":I
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userVersion":I
    .restart local p2    # "userTypeVersion":I
    :catch_214
    move-exception v2

    nop

    .line 4556
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Cannot upgrade user with flags "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4557
    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " because it doesn\'t correspond to a valid user type."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v4, v9, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "userIdsToWrite":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .end local v1    # "originalVersion":I
    .end local v3    # "originalUserTypeVersion":I
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userVersion":I
    .end local p2    # "userTypeVersion":I
    throw v4

    .line 4542
    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    .end local v7    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v8    # "flags":I
    .restart local v0    # "userIdsToWrite":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .restart local v1    # "originalVersion":I
    .restart local v3    # "originalUserTypeVersion":I
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userVersion":I
    .restart local p2    # "userTypeVersion":I
    :cond_236
    nop

    .line 4573
    .end local v6    # "i":I
    monitor-exit v5

    .line 4574
    const/16 p1, 0x9

    goto :goto_23d

    .line 4573
    :goto_23b
    monitor-exit v5
    :try_end_23c
    .catchall {:try_start_1c0 .. :try_end_23c} :catchall_1ad

    throw v2

    .line 4577
    :cond_23d
    :goto_23d
    const/16 v5, 0xa

    if-ge p1, v5, :cond_2a6

    .line 4579
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v5

    .line 4580
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_245
    :try_start_245
    iget-object v7, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_29f

    .line 4581
    iget-object v7, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/UserManagerService$UserData;

    .line 4582
    .restart local v7    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v8, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    iget-object v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v9, v9, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/pm/UserTypeDetails;

    .line 4583
    .local v8, "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v8, :cond_27f

    .line 4588
    new-instance v9, Landroid/content/pm/UserProperties;

    .line 4589
    invoke-virtual {v8}, Lcom/android/server/pm/UserTypeDetails;->getDefaultUserPropertiesReference()Landroid/content/pm/UserProperties;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/content/pm/UserProperties;-><init>(Landroid/content/pm/UserProperties;)V

    iput-object v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->userProperties:Landroid/content/pm/UserProperties;

    .line 4590
    iget-object v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v9, v9, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4580
    nop

    .end local v7    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v8    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    add-int/lit8 v6, v6, 0x1

    goto :goto_245

    .line 4592
    .end local v6    # "i":I
    :catchall_27d
    move-exception v2

    goto :goto_2a4

    .line 4584
    .restart local v6    # "i":I
    .restart local v7    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local v8    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    :cond_27f
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Cannot upgrade user because "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v7, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget-object v9, v9, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " isn\'t defined on this device!"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "userIdsToWrite":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .end local v1    # "originalVersion":I
    .end local v3    # "originalUserTypeVersion":I
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userVersion":I
    .end local p2    # "userTypeVersion":I
    throw v2

    .line 4580
    .end local v7    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local v8    # "userTypeDetails":Lcom/android/server/pm/UserTypeDetails;
    .restart local v0    # "userIdsToWrite":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .restart local v1    # "originalVersion":I
    .restart local v3    # "originalUserTypeVersion":I
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userVersion":I
    .restart local p2    # "userTypeVersion":I
    :cond_29f
    nop

    .line 4592
    .end local v6    # "i":I
    monitor-exit v5

    .line 4593
    const/16 p1, 0xa

    goto :goto_2a6

    .line 4592
    :goto_2a4
    monitor-exit v5
    :try_end_2a5
    .catchall {:try_start_245 .. :try_end_2a5} :catchall_27d

    throw v2

    .line 4596
    :cond_2a6
    :goto_2a6
    if-ge p1, v2, :cond_2f0

    .line 4598
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->isHeadlessSystemUserMode()Z

    move-result v5

    if-eqz v5, :cond_2ca

    .line 4599
    invoke-virtual {p0}, Lcom/android/server/pm/UserManagerService;->isMainUserPermanentAdmin()Z

    move-result v4

    if-eqz v4, :cond_2ea

    .line 4600
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->getEarliestCreatedFullUser()Landroid/content/pm/UserInfo;

    move-result-object v4

    .line 4601
    .local v4, "earliestCreatedUser":Landroid/content/pm/UserInfo;
    if-eqz v4, :cond_2c9

    .line 4602
    iget v5, v4, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit16 v5, v5, 0x4000

    iput v5, v4, Landroid/content/pm/UserInfo;->flags:I

    .line 4603
    iget v5, v4, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4605
    .end local v4    # "earliestCreatedUser":Landroid/content/pm/UserInfo;
    :cond_2c9
    goto :goto_2ea

    .line 4607
    :cond_2ca
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v5

    .line 4608
    :try_start_2cd
    iget-object v6, p0, Lcom/android/server/pm/UserManagerService;->mUsers:Landroid/util/SparseArray;

    invoke-virtual {v6, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/UserManagerService$UserData;

    .line 4609
    .local v4, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    iget-object v6, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v7, v6, Landroid/content/pm/UserInfo;->flags:I

    or-int/lit16 v7, v7, 0x4000

    iput v7, v6, Landroid/content/pm/UserInfo;->flags:I

    .line 4610
    iget-object v6, v4, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    iget v6, v6, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4611
    nop

    .end local v4    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    monitor-exit v5

    .line 4613
    :cond_2ea
    :goto_2ea
    const/16 p1, 0xb

    goto :goto_2f0

    .line 4611
    :catchall_2ed
    move-exception v2

    monitor-exit v5
    :try_end_2ef
    .catchall {:try_start_2cd .. :try_end_2ef} :catchall_2ed

    throw v2

    .line 4620
    :cond_2f0
    :goto_2f0
    invoke-static {}, Lcom/android/server/pm/UserTypeFactory;->getUserTypeVersion()I

    move-result v4

    .line 4621
    .local v4, "newUserTypeVersion":I
    if-le v4, p2, :cond_307

    .line 4622
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v5

    .line 4623
    :try_start_2f9
    invoke-static {}, Lcom/android/server/pm/UserTypeFactory;->getUserTypeUpgrades()Ljava/util/List;

    move-result-object v6

    iget-object v7, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    invoke-direct {p0, v6, v7, p2, v0}, Lcom/android/server/pm/UserManagerService;->upgradeUserTypesLU(Ljava/util/List;Landroid/util/ArrayMap;ILjava/util/Set;)V

    .line 4625
    monitor-exit v5

    goto :goto_307

    :catchall_304
    move-exception v2

    monitor-exit v5
    :try_end_306
    .catchall {:try_start_2f9 .. :try_end_306} :catchall_304

    throw v2

    .line 4628
    :cond_307
    :goto_307
    if-ge p1, v2, :cond_32a

    .line 4629
    const-string v5, "UserManagerService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "User version "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " didn\'t upgrade as expected to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_37e

    .line 4632
    :cond_32a
    if-le p1, v2, :cond_351

    .line 4633
    const-string v5, "UserManagerService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Upgraded user version "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " is higher the SDK\'s one of "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". Someone forgot to update USER_VERSION?"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 4637
    :cond_351
    iput p1, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    .line 4638
    iput v4, p0, Lcom/android/server/pm/UserManagerService;->mUserTypeVersion:I

    .line 4640
    iget v2, p0, Lcom/android/server/pm/UserManagerService;->mUserVersion:I

    if-lt v1, v2, :cond_35d

    iget v2, p0, Lcom/android/server/pm/UserManagerService;->mUserTypeVersion:I

    if-ge v3, v2, :cond_37e

    .line 4641
    :cond_35d
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_361
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_37b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 4642
    .local v5, "userId":I
    invoke-direct {p0, v5}, Lcom/android/server/pm/UserManagerService;->getUserDataNoChecks(I)Lcom/android/server/pm/UserManagerService$UserData;

    move-result-object v6

    .line 4643
    .local v6, "userData":Lcom/android/server/pm/UserManagerService$UserData;
    if-eqz v6, :cond_37a

    .line 4644
    invoke-direct {p0, v6}, Lcom/android/server/pm/UserManagerService;->writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;)V

    .line 4646
    .end local v5    # "userId":I
    .end local v6    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    :cond_37a
    goto :goto_361

    .line 4647
    :cond_37b
    invoke-direct {p0}, Lcom/android/server/pm/UserManagerService;->writeUserListLP()V

    .line 4650
    :cond_37e
    :goto_37e
    return-void
.end method

.method upgradeProfileToTypeLU(Landroid/content/pm/UserInfo;Lcom/android/server/pm/UserTypeDetails;)V
    .registers 8
    .param p1, "userInfo"    # Landroid/content/pm/UserInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "newUserType"    # Lcom/android/server/pm/UserTypeDetails;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsersLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 4694
    const-string v0, "UserManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Upgrading user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4696
    invoke-virtual {p2}, Lcom/android/server/pm/UserTypeDetails;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4694
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4698
    invoke-virtual {p1}, Landroid/content/pm/UserInfo;->isProfile()Z

    move-result v0

    if-eqz v0, :cond_cb

    .line 4705
    invoke-virtual {p2}, Lcom/android/server/pm/UserTypeDetails;->getName()Ljava/lang/String;

    move-result-object v0

    iget v1, p1, Landroid/content/pm/UserInfo;->profileGroupId:I

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/server/pm/UserManagerService;->canAddMoreProfilesToUser(Ljava/lang/String;IZ)Z

    move-result v0

    if-nez v0, :cond_71

    .line 4706
    const-string v0, "UserManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exceeded maximum profiles of type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4707
    invoke-virtual {p2}, Lcom/android/server/pm/UserTypeDetails;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". Maximum allowed= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4709
    invoke-virtual {p2}, Lcom/android/server/pm/UserTypeDetails;->getMaxAllowedPerParent()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4706
    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4712
    :cond_71
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUserTypes:Landroid/util/ArrayMap;

    iget-object v1, p1, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserTypeDetails;

    .line 4714
    .local v0, "oldUserType":Lcom/android/server/pm/UserTypeDetails;
    if-eqz v0, :cond_82

    .line 4715
    invoke-virtual {v0}, Lcom/android/server/pm/UserTypeDetails;->getDefaultUserInfoFlags()I

    move-result v1

    .local v1, "oldFlags":I
    goto :goto_84

    .line 4718
    .end local v1    # "oldFlags":I
    :cond_82
    const/16 v1, 0x1000

    .line 4722
    .restart local v1    # "oldFlags":I
    :goto_84
    invoke-virtual {p2}, Lcom/android/server/pm/UserTypeDetails;->getName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    .line 4724
    invoke-virtual {p2}, Lcom/android/server/pm/UserTypeDetails;->getDefaultUserInfoFlags()I

    move-result v2

    iget v3, p1, Landroid/content/pm/UserInfo;->flags:I

    xor-int/2addr v3, v1

    or-int/2addr v2, v3

    iput v2, p1, Landroid/content/pm/UserInfo;->flags:I

    .line 4727
    iget-object v2, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v2

    .line 4728
    :try_start_97
    invoke-virtual {p2}, Lcom/android/server/pm/UserTypeDetails;->getDefaultRestrictions()Landroid/os/Bundle;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/BundleUtils;->isEmpty(Landroid/os/Bundle;)Z

    move-result v3

    if-nez v3, :cond_bd

    .line 4729
    iget-object v3, p0, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    iget v4, p1, Landroid/content/pm/UserInfo;->id:I

    .line 4730
    invoke-virtual {v3, v4}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v3

    .line 4729
    invoke-static {v3}, Lcom/android/server/BundleUtils;->clone(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v3

    .line 4731
    .local v3, "newRestrictions":Landroid/os/Bundle;
    nop

    .line 4732
    invoke-virtual {p2}, Lcom/android/server/pm/UserTypeDetails;->getDefaultRestrictions()Landroid/os/Bundle;

    move-result-object v4

    .line 4731
    invoke-static {v3, v4}, Lcom/android/server/pm/UserRestrictionsUtils;->merge(Landroid/os/Bundle;Landroid/os/Bundle;)V

    .line 4733
    iget v4, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v3, v4}, Lcom/android/server/pm/UserManagerService;->updateUserRestrictionsInternalLR(Landroid/os/Bundle;I)V

    goto :goto_bd

    .line 4739
    .end local v3    # "newRestrictions":Landroid/os/Bundle;
    :catchall_bb
    move-exception v3

    goto :goto_c9

    :cond_bd
    :goto_bd
    monitor-exit v2
    :try_end_be
    .catchall {:try_start_97 .. :try_end_be} :catchall_bb

    .line 4742
    iget v2, p1, Landroid/content/pm/UserInfo;->profileGroupId:I

    iget-object v3, p1, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {p0, v2, v3}, Lcom/android/server/pm/UserManagerService;->getFreeProfileBadgeLU(ILjava/lang/String;)I

    move-result v2

    iput v2, p1, Landroid/content/pm/UserInfo;->profileBadge:I

    .line 4743
    return-void

    .line 4739
    :goto_c9
    :try_start_c9
    monitor-exit v2
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_bb

    throw v3

    .line 4699
    .end local v0    # "oldUserType":Lcom/android/server/pm/UserTypeDetails;
    .end local v1    # "oldFlags":I
    :cond_cb
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can only upgrade profile types. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is not a profile type."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method userExists(I)Z
    .registers 8
    .param p1, "id"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 4151
    iget-object v0, p0, Lcom/android/server/pm/UserManagerService;->mUsersLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4152
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mUserIds:[I

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_8
    if-ge v4, v2, :cond_17

    aget v5, v1, v4

    .line 4153
    .local v5, "userId":I
    if-ne v5, p1, :cond_13

    .line 4154
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 4157
    .end local v5    # "userId":I
    :catchall_11
    move-exception v1

    goto :goto_19

    .line 4153
    .restart local v5    # "userId":I
    :cond_13
    nop

    .line 4152
    .end local v5    # "userId":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 4157
    :cond_17
    monitor-exit v0

    .line 4158
    return v3

    .line 4157
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_11

    throw v1
.end method

.method writeUserLP(Lcom/android/server/pm/UserManagerService$UserData;Ljava/io/OutputStream;)V
    .registers 11
    .param p1, "userData"    # Lcom/android/server/pm/UserManagerService$UserData;
    .param p2, "os"    # Ljava/io/OutputStream;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPackagesLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 4890
    invoke-static {p2}, Landroid/util/Xml;->resolveSerializer(Ljava/io/OutputStream;)Lcom/android/modules/utils/TypedXmlSerializer;

    move-result-object v0

    .line 4891
    .local v0, "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v0, v3, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 4892
    const-string/jumbo v2, "http://xmlpull.org/v1/doc/features.html#indent-output"

    invoke-interface {v0, v2, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->setFeature(Ljava/lang/String;Z)V

    .line 4894
    iget-object v2, p1, Lcom/android/server/pm/UserManagerService$UserData;->info:Landroid/content/pm/UserInfo;

    .line 4895
    .local v2, "userInfo":Landroid/content/pm/UserInfo;
    const-string/jumbo v4, "user"

    invoke-interface {v0, v3, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4896
    const-string/jumbo v4, "id"

    iget v5, v2, Landroid/content/pm/UserInfo;->id:I

    invoke-interface {v0, v3, v4, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 4897
    const-string/jumbo v4, "serialNumber"

    iget v5, v2, Landroid/content/pm/UserInfo;->serialNumber:I

    invoke-interface {v0, v3, v4, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 4898
    const-string v4, "flags"

    iget v5, v2, Landroid/content/pm/UserInfo;->flags:I

    invoke-interface {v0, v3, v4, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 4899
    const-string/jumbo v4, "type"

    iget-object v5, v2, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-interface {v0, v3, v4, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4900
    const-string v4, "created"

    iget-wide v5, v2, Landroid/content/pm/UserInfo;->creationTime:J

    invoke-interface {v0, v3, v4, v5, v6}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeLong(Ljava/lang/String;Ljava/lang/String;J)Lorg/xmlpull/v1/XmlSerializer;

    .line 4901
    const-string/jumbo v4, "lastLoggedIn"

    iget-wide v5, v2, Landroid/content/pm/UserInfo;->lastLoggedInTime:J

    invoke-interface {v0, v3, v4, v5, v6}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeLong(Ljava/lang/String;Ljava/lang/String;J)Lorg/xmlpull/v1/XmlSerializer;

    .line 4902
    iget-object v4, v2, Landroid/content/pm/UserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    if-eqz v4, :cond_55

    .line 4903
    const-string/jumbo v4, "lastLoggedInFingerprint"

    iget-object v5, v2, Landroid/content/pm/UserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    invoke-interface {v0, v3, v4, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4906
    :cond_55
    const-string/jumbo v4, "lastEnteredForeground"

    iget-wide v5, p1, Lcom/android/server/pm/UserManagerService$UserData;->mLastEnteredForegroundTimeMillis:J

    invoke-interface {v0, v3, v4, v5, v6}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeLong(Ljava/lang/String;Ljava/lang/String;J)Lorg/xmlpull/v1/XmlSerializer;

    .line 4908
    iget-object v4, v2, Landroid/content/pm/UserInfo;->iconPath:Ljava/lang/String;

    if-eqz v4, :cond_69

    .line 4909
    const-string/jumbo v4, "icon"

    iget-object v5, v2, Landroid/content/pm/UserInfo;->iconPath:Ljava/lang/String;

    invoke-interface {v0, v3, v4, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4911
    :cond_69
    iget-boolean v4, v2, Landroid/content/pm/UserInfo;->partial:Z

    if-eqz v4, :cond_73

    .line 4912
    const-string/jumbo v4, "partial"

    invoke-interface {v0, v3, v4, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 4914
    :cond_73
    iget-boolean v4, v2, Landroid/content/pm/UserInfo;->preCreated:Z

    if-eqz v4, :cond_7d

    .line 4915
    const-string/jumbo v4, "preCreated"

    invoke-interface {v0, v3, v4, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 4917
    :cond_7d
    iget-boolean v4, v2, Landroid/content/pm/UserInfo;->convertedFromPreCreated:Z

    if-eqz v4, :cond_86

    .line 4918
    const-string v4, "convertedFromPreCreated"

    invoke-interface {v0, v3, v4, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 4920
    :cond_86
    iget-boolean v4, v2, Landroid/content/pm/UserInfo;->guestToRemove:Z

    if-eqz v4, :cond_90

    .line 4921
    const-string/jumbo v4, "guestToRemove"

    invoke-interface {v0, v3, v4, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 4923
    :cond_90
    iget v1, v2, Landroid/content/pm/UserInfo;->profileGroupId:I

    const/16 v4, -0x2710

    if-eq v1, v4, :cond_9e

    .line 4924
    const-string/jumbo v1, "profileGroupId"

    iget v5, v2, Landroid/content/pm/UserInfo;->profileGroupId:I

    invoke-interface {v0, v3, v1, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 4926
    :cond_9e
    const-string/jumbo v1, "profileBadge"

    iget v5, v2, Landroid/content/pm/UserInfo;->profileBadge:I

    invoke-interface {v0, v3, v1, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 4927
    iget v1, v2, Landroid/content/pm/UserInfo;->restrictedProfileParentId:I

    if-eq v1, v4, :cond_b2

    .line 4928
    const-string/jumbo v1, "restrictedProfileParentId"

    iget v4, v2, Landroid/content/pm/UserInfo;->restrictedProfileParentId:I

    invoke-interface {v0, v3, v1, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 4932
    :cond_b2
    iget-boolean v1, p1, Lcom/android/server/pm/UserManagerService$UserData;->persistSeedData:Z

    if-eqz v1, :cond_d8

    .line 4933
    iget-object v1, p1, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountName:Ljava/lang/String;

    const/16 v4, 0x1f4

    if-eqz v1, :cond_c8

    .line 4934
    const-string/jumbo v1, "seedAccountName"

    iget-object v5, p1, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountName:Ljava/lang/String;

    .line 4935
    invoke-direct {p0, v5, v4}, Lcom/android/server/pm/UserManagerService;->truncateString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 4934
    invoke-interface {v0, v3, v1, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4938
    :cond_c8
    iget-object v1, p1, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountType:Ljava/lang/String;

    if-eqz v1, :cond_d8

    .line 4939
    const-string/jumbo v1, "seedAccountType"

    iget-object v5, p1, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountType:Ljava/lang/String;

    .line 4940
    invoke-direct {p0, v5, v4}, Lcom/android/server/pm/UserManagerService;->truncateString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 4939
    invoke-interface {v0, v3, v1, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4944
    :cond_d8
    iget-object v1, v2, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    if-eqz v1, :cond_f3

    .line 4945
    const-string/jumbo v1, "name"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4946
    iget-object v1, v2, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    const/16 v4, 0x64

    invoke-direct {p0, v1, v4}, Lcom/android/server/pm/UserManagerService;->truncateString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4947
    const-string/jumbo v1, "name"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4949
    :cond_f3
    iget-object v1, p0, Lcom/android/server/pm/UserManagerService;->mRestrictionsLock:Ljava/lang/Object;

    monitor-enter v1

    .line 4950
    :try_start_f6
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mBaseUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    iget v5, v2, Landroid/content/pm/UserInfo;->id:I

    .line 4951
    invoke-virtual {v4, v5}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v4

    const-string/jumbo v5, "restrictions"

    .line 4950
    invoke-static {v0, v4, v5}, Lcom/android/server/pm/UserRestrictionsUtils;->writeRestrictions(Lcom/android/modules/utils/TypedXmlSerializer;Landroid/os/Bundle;Ljava/lang/String;)V

    .line 4953
    invoke-static {}, Landroid/multiuser/Flags;->saveGlobalAndGuestRestrictionsOnSystemUserXmlReadOnly()Z

    move-result v4

    const/4 v5, -0x1

    if-eqz v4, :cond_139

    .line 4954
    iget v4, v2, Landroid/content/pm/UserInfo;->id:I

    if-nez v4, :cond_144

    .line 4955
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 4956
    invoke-virtual {v4, v5}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "device_policy_global_restrictions"

    .line 4955
    invoke-static {v0, v4, v5}, Lcom/android/server/pm/UserRestrictionsUtils;->writeRestrictions(Lcom/android/modules/utils/TypedXmlSerializer;Landroid/os/Bundle;Ljava/lang/String;)V

    .line 4959
    const-string/jumbo v4, "guestRestrictions"

    invoke-interface {v0, v3, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4960
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    monitor-enter v4
    :try_end_123
    .catchall {:try_start_f6 .. :try_end_123} :catchall_133

    .line 4961
    :try_start_123
    iget-object v5, p0, Lcom/android/server/pm/UserManagerService;->mGuestRestrictions:Landroid/os/Bundle;

    const-string/jumbo v6, "restrictions"

    invoke-static {v0, v5, v6}, Lcom/android/server/pm/UserRestrictionsUtils;->writeRestrictions(Lcom/android/modules/utils/TypedXmlSerializer;Landroid/os/Bundle;Ljava/lang/String;)V

    .line 4963
    monitor-exit v4
    :try_end_12c
    .catchall {:try_start_123 .. :try_end_12c} :catchall_136

    .line 4964
    :try_start_12c
    const-string/jumbo v4, "guestRestrictions"

    invoke-interface {v0, v3, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_132
    .catchall {:try_start_12c .. :try_end_132} :catchall_133

    goto :goto_144

    .line 4975
    :catchall_133
    move-exception v3

    goto/16 :goto_1d5

    .line 4963
    :catchall_136
    move-exception v3

    :try_start_137
    monitor-exit v4
    :try_end_138
    .catchall {:try_start_137 .. :try_end_138} :catchall_136

    .end local v0    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    .end local v2    # "userInfo":Landroid/content/pm/UserInfo;
    .end local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .end local p1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .end local p2    # "os":Ljava/io/OutputStream;
    :try_start_138
    throw v3

    .line 4967
    .restart local v0    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    .restart local v2    # "userInfo":Landroid/content/pm/UserInfo;
    .restart local p0    # "this":Lcom/android/server/pm/UserManagerService;
    .restart local p1    # "userData":Lcom/android/server/pm/UserManagerService$UserData;
    .restart local p2    # "os":Ljava/io/OutputStream;
    :cond_139
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    .line 4968
    invoke-virtual {v4, v5}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "device_policy_global_restrictions"

    .line 4967
    invoke-static {v0, v4, v5}, Lcom/android/server/pm/UserRestrictionsUtils;->writeRestrictions(Lcom/android/modules/utils/TypedXmlSerializer;Landroid/os/Bundle;Ljava/lang/String;)V

    .line 4972
    :cond_144
    :goto_144
    iget-object v4, p0, Lcom/android/server/pm/UserManagerService;->mDevicePolicyUserRestrictions:Lcom/android/server/pm/RestrictionsSet;

    iget v5, v2, Landroid/content/pm/UserInfo;->id:I

    .line 4973
    invoke-virtual {v4, v5}, Lcom/android/server/pm/RestrictionsSet;->getRestrictions(I)Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "device_policy_local_restrictions"

    .line 4972
    invoke-static {v0, v4, v5}, Lcom/android/server/pm/UserRestrictionsUtils;->writeRestrictions(Lcom/android/modules/utils/TypedXmlSerializer;Landroid/os/Bundle;Ljava/lang/String;)V

    .line 4975
    monitor-exit v1
    :try_end_152
    .catchall {:try_start_138 .. :try_end_152} :catchall_133

    .line 4977
    iget-object v1, p1, Lcom/android/server/pm/UserManagerService$UserData;->account:Ljava/lang/String;

    if-eqz v1, :cond_165

    .line 4978
    const-string v1, "account"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4979
    iget-object v1, p1, Lcom/android/server/pm/UserManagerService$UserData;->account:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4980
    const-string v1, "account"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4983
    :cond_165
    iget-boolean v1, p1, Lcom/android/server/pm/UserManagerService$UserData;->persistSeedData:Z

    if-eqz v1, :cond_17e

    iget-object v1, p1, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountOptions:Landroid/os/PersistableBundle;

    if-eqz v1, :cond_17e

    .line 4984
    const-string/jumbo v1, "seedAccountOptions"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4985
    iget-object v1, p1, Lcom/android/server/pm/UserManagerService$UserData;->seedAccountOptions:Landroid/os/PersistableBundle;

    invoke-virtual {v1, v0}, Landroid/os/PersistableBundle;->saveToXml(Lcom/android/modules/utils/TypedXmlSerializer;)V

    .line 4986
    const-string/jumbo v1, "seedAccountOptions"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4989
    :cond_17e
    iget-object v1, p1, Lcom/android/server/pm/UserManagerService$UserData;->userProperties:Landroid/content/pm/UserProperties;

    if-eqz v1, :cond_193

    .line 4990
    const-string/jumbo v1, "userProperties"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4991
    iget-object v1, p1, Lcom/android/server/pm/UserManagerService$UserData;->userProperties:Landroid/content/pm/UserProperties;

    invoke-virtual {v1, v0}, Landroid/content/pm/UserProperties;->writeToXml(Lcom/android/modules/utils/TypedXmlSerializer;)V

    .line 4992
    const-string/jumbo v1, "userProperties"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4995
    :cond_193
    invoke-virtual {p1}, Lcom/android/server/pm/UserManagerService$UserData;->getLastRequestQuietModeEnabledMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-eqz v1, :cond_1b4

    .line 4996
    const-string/jumbo v1, "lastRequestQuietModeEnabledCall"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4997
    invoke-virtual {p1}, Lcom/android/server/pm/UserManagerService$UserData;->getLastRequestQuietModeEnabledMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 4998
    const-string/jumbo v1, "lastRequestQuietModeEnabledCall"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 5001
    :cond_1b4
    const-string/jumbo v1, "ignorePrepareStorageErrors"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 5002
    invoke-virtual {p1}, Lcom/android/server/pm/UserManagerService$UserData;->getIgnorePrepareStorageErrors()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 5003
    const-string/jumbo v1, "ignorePrepareStorageErrors"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 5005
    const-string/jumbo v1, "user"

    invoke-interface {v0, v3, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 5007
    invoke-interface {v0}, Lcom/android/modules/utils/TypedXmlSerializer;->endDocument()V

    .line 5008
    return-void

    .line 4975
    :goto_1d5
    :try_start_1d5
    monitor-exit v1
    :try_end_1d6
    .catchall {:try_start_1d5 .. :try_end_1d6} :catchall_133

    throw v3
.end method
