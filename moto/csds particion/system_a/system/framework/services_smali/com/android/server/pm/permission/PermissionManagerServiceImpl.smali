.class public Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
.super Ljava/lang/Object;
.source "PermissionManagerServiceImpl.java"

# interfaces
.implements Lcom/android/server/pm/permission/PermissionManagerServiceInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;,
        Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;,
        Lcom/android/server/pm/permission/PermissionManagerServiceImpl$UpdatePermissionFlags;
    }
.end annotation


# static fields
.field private static final BACKGROUND_RATIONALE_CHANGE_ID:J = 0x8c7dff3L

.field private static final BACKUP_TIMEOUT_MILLIS:J

.field private static final BLOCKING_PERMISSION_FLAGS:I = 0x34

.field private static final EMPTY_INT_ARRAY:[I

.field private static final FULLER_PERMISSION_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_PERMISSION_TREE_FOOTPRINT:I = 0x8000

.field private static final NEARBY_DEVICES_PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final NOTIFICATION_PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final READ_MEDIA_AURAL_PERMISSIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final READ_MEDIA_VISUAL_PERMISSIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SKIP_KILL_APP_REASON_NOTIFICATION_TEST:Ljava/lang/String; = "skip permission revoke app kill for notification test"

.field private static final STORAGE_PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "PermissionManager"

.field private static final UPDATE_PERMISSIONS_ALL:I = 0x1

.field private static final UPDATE_PERMISSIONS_REPLACE_ALL:I = 0x4

.field private static final UPDATE_PERMISSIONS_REPLACE_PKG:I = 0x2

.field private static final USER_PERMISSION_FLAGS:I = 0x3


# instance fields
.field private final mApexManager:Lcom/android/server/pm/ApexManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

.field private final mGlobalGids:[I
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field private final mHasNoDelayedPermBackup:Landroid/util/SparseBooleanArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mIsLeanback:Z

.field private final mLock:Lcom/android/server/pm/PackageManagerTracedLock;

.field private final mMetricsLogger:Lcom/android/internal/logging/MetricsLogger;

.field private final mOnPermissionChangeListeners:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

.field private mPermissionControllerManager:Landroid/permission/PermissionControllerManager;

.field private mPermissionPolicyInternal:Lcom/android/server/policy/PermissionPolicyInternal;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mPlatformCompat:Lcom/android/internal/compat/IPlatformCompat;

.field private mPrivappPermissionsViolations:Landroid/util/ArraySet;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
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

.field private final mPrivilegedPermissionAllowlistSourcePackageNames:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mState:Lcom/android/server/pm/permission/DevicePermissionState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mSystemPermissions:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private mSystemReady:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;


# direct methods
.method public static synthetic $r8$lambda$8Sme45Qvw9zW2bBrdtvASVYcOVo(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;Ljava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$updatePermissions$11(Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;Ljava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;Lcom/android/server/pm/pkg/AndroidPackage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DfvddoHDfyKGCzWx8aYmsFkA5kE(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;[ILjava/lang/String;ZILcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$revokeRuntimePermissionsIfPermissionDefinitionChangedInternal$7([ILjava/lang/String;ZILcom/android/server/pm/pkg/AndroidPackage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IZGdZLu9IXWwkIE-78RVorfH6ro(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;ILjava/lang/Boolean;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$restoreDelayedRuntimePermissions$5(ILjava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LgrGsOx7VAKdJc4oDshdvCpA0pQ(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;[ILcom/android/server/pm/PackageSetting;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$writeLegacyPermissionStateTEMP$16([ILcom/android/server/pm/PackageSetting;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MGC-4_nFjXpM3q4woMu1yIiXTSs(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;[ILcom/android/server/pm/pkg/PackageStateInternal;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$readLegacyPermissionStateTEMP$15([ILcom/android/server/pm/pkg/PackageStateInternal;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TVcfivNHjY7gHyGgY0IQMMyc0DA(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;I[ZIILcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$updatePermissionFlagsForAllApps$2(I[ZIILcom/android/server/pm/pkg/AndroidPackage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WSkE5PiNBH1FdUtUU2bp3jGFnOc(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;[ILjava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;Ljava/lang/String;ILcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$revokeRuntimePermissionsIfGroupChangedInternal$6([ILjava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;Ljava/lang/String;ILcom/android/server/pm/pkg/AndroidPackage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XO0n9wIy3T3IzcC-Y6FduT8bcSY(I)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$revokeSharedUserPermissionsForLeavingPackageInternal$10(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$XR_K49R0rSNeTixW4kIpcd-NnlQ(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$onSystemReady$14(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZvgQQyQrxfZ6zPfSBdxIwcK3hmU(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;ZLcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/util/List;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$onPackageAddedInternal$17(ZLcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bgZmqAeD0LQYW4VoaxyUvyEFrhM(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;ILcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$getGrantedPermissionsInternal$8(ILcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$chxVBKurN-nt7lKNd-xdsXYMz9E(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;IILandroid/content/pm/PermissionGroupInfo;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$getAllPermissionGroups$0(IILandroid/content/pm/PermissionGroupInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$k2_g4EmAjzmPTbLZVw7_encYyNA(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;IILandroid/content/pm/PermissionInfo;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$queryPermissionsByGroup$1(IILandroid/content/pm/PermissionInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$mKXsRlf-7x5d8JK782Hg-sGYT70(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;Lcom/android/server/pm/permission/Permission;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$updatePermissionSourcePackage$12(Lcom/android/server/pm/permission/Permission;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;Lcom/android/server/pm/pkg/AndroidPackage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qozdUvGVCPDUPIg8wD0NT0Qxa2A(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;Lcom/android/server/pm/permission/Permission;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$updatePermissionSourcePackage$13(Lcom/android/server/pm/permission/Permission;Lcom/android/server/pm/pkg/AndroidPackage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rv8NY-skAa_mYmvAKzbU4Y3WvPs(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$resetRuntimePermissionsInternal$3(ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;Lcom/android/server/pm/pkg/AndroidPackage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uWRHC5nVKduB4K_FGz2O8nzlqsA(II)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$resetRuntimePermissionsInternal$4(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$yPrF8ewzWaNwnhsFhJAbRXoJvTU(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;Ljava/lang/String;II)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->lambda$grantRequestedPermissionsInternal$9(Ljava/lang/String;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDefaultPermissionCallback(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;)Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnPermissionChangeListeners(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;)Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mOnPermissionChangeListeners:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageManagerInt(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;)Landroid/content/pm/PackageManagerInternal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckUidPermission(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;ILjava/lang/String;)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkUidPermission(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetLOG_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smkillUid(IILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->killUid(IILjava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 181
    const-class v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->LOG_TAG:Ljava/lang/String;

    .line 187
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->BACKUP_TIMEOUT_MILLIS:J

    .line 192
    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->EMPTY_INT_ARRAY:[I

    .line 207
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->STORAGE_PERMISSIONS:Ljava/util/List;

    .line 209
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    sput-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_AURAL_PERMISSIONS:Ljava/util/Set;

    .line 211
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    sput-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_VISUAL_PERMISSIONS:Ljava/util/Set;

    .line 214
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NEARBY_DEVICES_PERMISSIONS:Ljava/util/List;

    .line 228
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NOTIFICATION_PERMISSIONS:Ljava/util/List;

    .line 231
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->FULLER_PERMISSION_MAP:Ljava/util/Map;

    .line 234
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->FULLER_PERMISSION_MAP:Ljava/util/Map;

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->FULLER_PERMISSION_MAP:Ljava/util/Map;

    const-string v1, "android.permission.INTERACT_ACROSS_USERS"

    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->STORAGE_PERMISSIONS:Ljava/util/List;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->STORAGE_PERMISSIONS:Ljava/util/List;

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_AURAL_PERMISSIONS:Ljava/util/Set;

    const-string v1, "android.permission.READ_MEDIA_AUDIO"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 241
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_VISUAL_PERMISSIONS:Ljava/util/Set;

    const-string v1, "android.permission.READ_MEDIA_VIDEO"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 242
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_VISUAL_PERMISSIONS:Ljava/util/Set;

    const-string v1, "android.permission.READ_MEDIA_IMAGES"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 243
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_VISUAL_PERMISSIONS:Ljava/util/Set;

    const-string v1, "android.permission.ACCESS_MEDIA_LOCATION"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 244
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_VISUAL_PERMISSIONS:Ljava/util/Set;

    const-string v1, "android.permission.READ_MEDIA_VISUAL_USER_SELECTED"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 245
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NEARBY_DEVICES_PERMISSIONS:Ljava/util/List;

    const-string v1, "android.permission.BLUETOOTH_ADVERTISE"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NEARBY_DEVICES_PERMISSIONS:Ljava/util/List;

    const-string v1, "android.permission.BLUETOOTH_CONNECT"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NEARBY_DEVICES_PERMISSIONS:Ljava/util/List;

    const-string v1, "android.permission.BLUETOOTH_SCAN"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 248
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NOTIFICATION_PERMISSIONS:Ljava/util/List;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 249
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/ArrayMap;)V
    .registers 14
    .param p1, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/ArrayMap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/content/pm/FeatureInfo;",
            ">;)V"
        }
    .end annotation

    .line 424
    .local p2, "availableFeatures":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/content/pm/FeatureInfo;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 254
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPrivilegedPermissionAllowlistSourcePackageNames:Landroid/util/ArraySet;

    .line 258
    new-instance v0, Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-direct {v0}, Lcom/android/server/pm/PackageManagerTracedLock;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 266
    new-instance v0, Lcom/android/server/pm/permission/DevicePermissionState;

    invoke-direct {v0}, Lcom/android/server/pm/permission/DevicePermissionState;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;

    .line 285
    new-instance v0, Lcom/android/internal/logging/MetricsLogger;

    invoke-direct {v0}, Lcom/android/internal/logging/MetricsLogger;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mMetricsLogger:Lcom/android/internal/logging/MetricsLogger;

    .line 286
    const-string/jumbo v0, "platform_compat"

    .line 287
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 286
    invoke-static {v0}, Lcom/android/internal/compat/IPlatformCompat$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/compat/IPlatformCompat;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPlatformCompat:Lcom/android/internal/compat/IPlatformCompat;

    .line 290
    new-instance v0, Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-direct {v0}, Lcom/android/server/pm/permission/PermissionRegistry;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    .line 311
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mHasNoDelayedPermBackup:Landroid/util/SparseBooleanArray;

    .line 325
    new-instance v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$1;

    invoke-direct {v0, p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$1;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;)V

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    .line 428
    invoke-static {}, Landroid/content/pm/PackageManager;->invalidatePackageInfoCache()V

    .line 429
    invoke-static {}, Landroid/permission/PermissionManager;->disablePackageNamePermissionCache()V

    .line 431
    iput-object p1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    .line 432
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 433
    const-class v0, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserManagerInternal;

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    .line 434
    const-string v0, "android.software.leanback"

    invoke-virtual {p2, v0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mIsLeanback:Z

    .line 435
    invoke-static {}, Lcom/android/server/pm/ApexManager;->getInstance()Lcom/android/server/pm/ApexManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mApexManager:Lcom/android/server/pm/ApexManager;

    .line 437
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPrivilegedPermissionAllowlistSourcePackageNames:Landroid/util/ArraySet;

    const-string v1, "android"

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 440
    const-string v0, "android.hardware.type.automotive"

    invoke-virtual {p2, v0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    .line 442
    const-string/jumbo v0, "ro.android.car.carservice.package"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 444
    .local v0, "carServicePackage":Ljava/lang/String;
    if-eqz v0, :cond_89

    .line 445
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPrivilegedPermissionAllowlistSourcePackageNames:Landroid/util/ArraySet;

    invoke-virtual {v1, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 449
    .end local v0    # "carServicePackage":Ljava/lang/String;
    :cond_89
    new-instance v0, Lcom/android/server/ServiceThread;

    const-string v1, "PermissionManager"

    const/16 v2, 0xa

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    .line 451
    .local v0, "handlerThread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 452
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mHandler:Landroid/os/Handler;

    .line 453
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Lcom/android/server/Watchdog;->addThread(Landroid/os/Handler;)V

    .line 455
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v1

    .line 456
    .local v1, "systemConfig":Lcom/android/server/SystemConfig;
    invoke-virtual {v1}, Lcom/android/server/SystemConfig;->getSystemPermissions()Landroid/util/SparseArray;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mSystemPermissions:Landroid/util/SparseArray;

    .line 457
    invoke-virtual {v1}, Lcom/android/server/SystemConfig;->getGlobalGids()[I

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mGlobalGids:[I

    .line 458
    new-instance v2, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;

    invoke-static {}, Lcom/android/server/FgThread;->get()Lcom/android/server/FgThread;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mOnPermissionChangeListeners:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;

    .line 462
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/SystemConfig;->getPermissions()Landroid/util/ArrayMap;

    move-result-object v2

    .line 463
    .local v2, "permConfig":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Lcom/android/server/SystemConfig$PermissionEntry;>;"
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v4

    .line 464
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_d8
    :try_start_d8
    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v6

    if-ge v5, v6, :cond_10e

    .line 465
    invoke-virtual {v2, v5}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/SystemConfig$PermissionEntry;

    .line 466
    .local v6, "perm":Lcom/android/server/SystemConfig$PermissionEntry;
    iget-object v7, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    iget-object v8, v6, Lcom/android/server/SystemConfig$PermissionEntry;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v7

    .line 467
    .local v7, "bp":Lcom/android/server/pm/permission/Permission;
    if-nez v7, :cond_100

    .line 468
    new-instance v8, Lcom/android/server/pm/permission/Permission;

    iget-object v9, v6, Lcom/android/server/SystemConfig$PermissionEntry;->name:Ljava/lang/String;

    const-string v10, "android"

    invoke-direct {v8, v9, v10, v3}, Lcom/android/server/pm/permission/Permission;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    move-object v7, v8

    .line 469
    iget-object v8, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v8, v7}, Lcom/android/server/pm/permission/PermissionRegistry;->addPermission(Lcom/android/server/pm/permission/Permission;)V

    goto :goto_100

    .line 475
    .end local v5    # "i":I
    .end local v6    # "perm":Lcom/android/server/SystemConfig$PermissionEntry;
    .end local v7    # "bp":Lcom/android/server/pm/permission/Permission;
    :catchall_fe
    move-exception v3

    goto :goto_114

    .line 471
    .restart local v5    # "i":I
    .restart local v6    # "perm":Lcom/android/server/SystemConfig$PermissionEntry;
    .restart local v7    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_100
    :goto_100
    iget-object v8, v6, Lcom/android/server/SystemConfig$PermissionEntry;->gids:[I

    if-eqz v8, :cond_10b

    .line 472
    iget-object v8, v6, Lcom/android/server/SystemConfig$PermissionEntry;->gids:[I

    iget-boolean v9, v6, Lcom/android/server/SystemConfig$PermissionEntry;->perUser:Z

    invoke-virtual {v7, v8, v9}, Lcom/android/server/pm/permission/Permission;->setGids([IZ)V

    .line 464
    .end local v6    # "perm":Lcom/android/server/SystemConfig$PermissionEntry;
    .end local v7    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_10b
    add-int/lit8 v5, v5, 0x1

    goto :goto_d8

    :cond_10e
    nop

    .line 475
    .end local v5    # "i":I
    monitor-exit v4
    :try_end_110
    .catchall {:try_start_d8 .. :try_end_110} :catchall_fe

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 476
    return-void

    .line 475
    :goto_114
    :try_start_114
    monitor-exit v4
    :try_end_115
    .catchall {:try_start_114 .. :try_end_115} :catchall_fe

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3
.end method

.method private addAllPermissionGroupsInternal(Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 15
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2355
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 2356
    :try_start_6
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissionGroups()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v1

    .line 2357
    .local v1, "N":I
    const/4 v2, 0x0

    .line 2358
    .local v2, "r":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_10
    if-ge v3, v1, :cond_b7

    .line 2359
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissionGroups()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    .line 2360
    .local v4, "pg":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionGroup(Ljava/lang/String;)Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    move-result-object v5

    .line 2361
    .local v5, "cur":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    if-nez v5, :cond_2a

    const/4 v6, 0x0

    goto :goto_2e

    :cond_2a
    invoke-interface {v5}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 2362
    .local v6, "curPackageName":Ljava/lang/String;
    :goto_2e
    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 2363
    .local v7, "isPackageUpdate":Z
    const/16 v8, 0x20

    const/16 v9, 0x100

    if-eqz v5, :cond_3e

    if-eqz v7, :cond_3f

    :cond_3e
    goto :goto_90

    .line 2377
    :cond_3f
    const-string v10, "PermissionManager"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Permission group "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " from package "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2378
    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " ignored: original from "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2379
    invoke-interface {v5}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2377
    invoke-static {v10, v11}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2380
    sget-boolean v10, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_SCANNING:Z

    if-eqz v10, :cond_b3

    .line 2381
    if-nez v2, :cond_80

    .line 2382
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v2, v8

    goto :goto_83

    .line 2394
    .end local v1    # "N":I
    .end local v2    # "r":Ljava/lang/StringBuilder;
    .end local v3    # "i":I
    .end local v4    # "pg":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    .end local v5    # "cur":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    .end local v6    # "curPackageName":Ljava/lang/String;
    .end local v7    # "isPackageUpdate":Z
    :catchall_7e
    move-exception v1

    goto :goto_d9

    .line 2384
    .restart local v1    # "N":I
    .restart local v2    # "r":Ljava/lang/StringBuilder;
    .restart local v3    # "i":I
    .restart local v4    # "pg":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    .restart local v5    # "cur":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    .restart local v6    # "curPackageName":Ljava/lang/String;
    .restart local v7    # "isPackageUpdate":Z
    :cond_80
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2386
    :goto_83
    const-string v8, "DUP:"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2387
    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b3

    .line 2364
    :goto_90
    iget-object v10, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v10, v4}, Lcom/android/server/pm/permission/PermissionRegistry;->addPermissionGroup(Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;)V

    .line 2365
    sget-boolean v10, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_SCANNING:Z

    if-eqz v10, :cond_b3

    .line 2366
    if-nez v2, :cond_a2

    .line 2367
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v2, v8

    goto :goto_a5

    .line 2369
    :cond_a2
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2371
    :goto_a5
    if-eqz v7, :cond_ac

    .line 2372
    const-string v8, "UPD:"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2374
    :cond_ac
    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2358
    .end local v4    # "pg":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    .end local v5    # "cur":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    .end local v6    # "curPackageName":Ljava/lang/String;
    .end local v7    # "isPackageUpdate":Z
    :cond_b3
    :goto_b3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_10

    :cond_b7
    nop

    .line 2391
    .end local v3    # "i":I
    if-eqz v2, :cond_d4

    sget-boolean v3, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_SCANNING:Z

    if-eqz v3, :cond_d4

    .line 2392
    const-string v3, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  Permission Groups: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2394
    .end local v1    # "N":I
    .end local v2    # "r":Ljava/lang/StringBuilder;
    :cond_d4
    monitor-exit v0
    :try_end_d5
    .catchall {:try_start_6 .. :try_end_d5} :catchall_7e

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2395
    return-void

    .line 2394
    :goto_d9
    :try_start_d9
    monitor-exit v0
    :try_end_da
    .catchall {:try_start_d9 .. :try_end_da} :catchall_7e

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private addAllPermissionsInternal(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;
    .registers 13
    .param p1, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/PackageState;",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2304
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v0

    .line 2305
    .local v0, "N":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2306
    .local v1, "definitionChangedPermissions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    if-ge v2, v0, :cond_ec

    .line 2307
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/pm/pkg/component/ParsedPermission;

    .line 2311
    .local v3, "p":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v4

    .line 2316
    :try_start_20
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v5

    const/16 v6, 0x16

    if-le v5, v6, :cond_7a

    .line 2317
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    .line 2318
    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getGroup()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionGroup(Ljava/lang/String;)Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    move-result-object v5

    .line 2317
    invoke-static {v3, v5}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setParsedPermissionGroup(Lcom/android/internal/pm/pkg/component/ParsedPermission;Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;)V

    .line 2320
    sget-boolean v5, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    if-eqz v5, :cond_7a

    .line 2321
    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getGroup()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7a

    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getParsedPermissionGroup()Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    move-result-object v5

    if-nez v5, :cond_7a

    .line 2322
    const-string v5, "PermissionManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Permission "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " from package "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2323
    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " in an unknown group "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getGroup()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2322
    invoke-static {v5, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7a

    .line 2331
    :catchall_78
    move-exception v5

    goto :goto_e7

    .line 2327
    :cond_7a
    :goto_7a
    const-wide/16 v5, 0x80

    invoke-static {v3, v5, v6}, Lcom/android/server/pm/parsing/PackageInfoUtils;->generatePermissionInfo(Lcom/android/internal/pm/pkg/component/ParsedPermission;J)Landroid/content/pm/PermissionInfo;

    move-result-object v5

    .line 2329
    .local v5, "permissionInfo":Landroid/content/pm/PermissionInfo;
    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->isTree()Z

    move-result v6

    if-eqz v6, :cond_91

    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionTree(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v6

    goto :goto_9b

    .line 2330
    :cond_91
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v6

    :goto_9b
    nop

    .line 2331
    .local v6, "oldPermission":Lcom/android/server/pm/permission/Permission;
    monitor-exit v4
    :try_end_9d
    .catchall {:try_start_20 .. :try_end_9d} :catchall_78

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2334
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-static {v6, v5, v4}, Lcom/android/server/pm/permission/Permission;->isOverridingSystemPermission(Lcom/android/server/pm/permission/Permission;Landroid/content/pm/PermissionInfo;Landroid/content/pm/PackageManagerInternal;)Z

    move-result v7

    .line 2336
    .local v7, "isOverridingSystemPermission":Z
    iget-object v8, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v8

    .line 2337
    :try_start_ac
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    .line 2338
    invoke-virtual {v4}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionTrees()Ljava/util/Collection;

    move-result-object v4

    .line 2337
    invoke-static {v6, v5, p1, v4, v7}, Lcom/android/server/pm/permission/Permission;->createOrUpdate(Lcom/android/server/pm/permission/Permission;Landroid/content/pm/PermissionInfo;Lcom/android/server/pm/pkg/PackageState;Ljava/util/Collection;Z)Lcom/android/server/pm/permission/Permission;

    move-result-object v4

    .line 2340
    .local v4, "permission":Lcom/android/server/pm/permission/Permission;
    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->isTree()Z

    move-result v9

    if-eqz v9, :cond_c4

    .line 2341
    iget-object v9, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v9, v4}, Lcom/android/server/pm/permission/PermissionRegistry;->addPermissionTree(Lcom/android/server/pm/permission/Permission;)V

    goto :goto_c9

    .line 2349
    .end local v4    # "permission":Lcom/android/server/pm/permission/Permission;
    :catchall_c2
    move-exception v4

    goto :goto_e2

    .line 2343
    .restart local v4    # "permission":Lcom/android/server/pm/permission/Permission;
    :cond_c4
    iget-object v9, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v9, v4}, Lcom/android/server/pm/permission/PermissionRegistry;->addPermission(Lcom/android/server/pm/permission/Permission;)V

    .line 2345
    :goto_c9
    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->isDefinitionChanged()Z

    move-result v9

    if-eqz v9, :cond_da

    .line 2346
    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2347
    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Lcom/android/server/pm/permission/Permission;->setDefinitionChanged(Z)V

    .line 2349
    .end local v4    # "permission":Lcom/android/server/pm/permission/Permission;
    :cond_da
    monitor-exit v8
    :try_end_db
    .catchall {:try_start_ac .. :try_end_db} :catchall_c2

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2306
    .end local v3    # "p":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    .end local v5    # "permissionInfo":Landroid/content/pm/PermissionInfo;
    .end local v6    # "oldPermission":Lcom/android/server/pm/permission/Permission;
    .end local v7    # "isOverridingSystemPermission":Z
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_e

    .line 2349
    .restart local v3    # "p":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    .restart local v5    # "permissionInfo":Landroid/content/pm/PermissionInfo;
    .restart local v6    # "oldPermission":Lcom/android/server/pm/permission/Permission;
    .restart local v7    # "isOverridingSystemPermission":Z
    :goto_e2
    :try_start_e2
    monitor-exit v8
    :try_end_e3
    .catchall {:try_start_e2 .. :try_end_e3} :catchall_c2

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v4

    .line 2331
    .end local v5    # "permissionInfo":Landroid/content/pm/PermissionInfo;
    .end local v6    # "oldPermission":Lcom/android/server/pm/permission/Permission;
    .end local v7    # "isOverridingSystemPermission":Z
    :goto_e7
    :try_start_e7
    monitor-exit v4
    :try_end_e8
    .catchall {:try_start_e7 .. :try_end_e8} :catchall_78

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v5

    .line 2306
    .end local v3    # "p":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    :cond_ec
    nop

    .line 2351
    .end local v2    # "i":I
    return-object v1
.end method

.method private addAllowlistedRestrictedPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;II)V
    .registers 8
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)V"
        }
    .end annotation

    .line 5009
    .local p2, "allowlistedRestrictedPermissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0, p1, p3, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllowlistedRestrictedPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;II)Ljava/util/List;

    move-result-object v0

    .line 5010
    .local v0, "permissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_15

    .line 5011
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1, v0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 5012
    .local v1, "permissionSet":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    invoke-virtual {v1, p2}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 5013
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v2

    .line 5014
    .end local v1    # "permissionSet":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto :goto_16

    .line 5015
    :cond_15
    move-object v0, p2

    .line 5017
    :goto_16
    invoke-direct {p0, p1, v0, p3, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->setAllowlistedRestrictedPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;II)V

    .line 5018
    return-void
.end method

.method private static buildInvalidCrossUserPermissionMessage(IILjava/lang/String;Z)Ljava/lang/String;
    .registers 6
    .param p0, "callingUid"    # I
    .param p1, "userId"    # I
    .param p2, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "requireFullPermission"    # Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4331
    .local v0, "builder":Ljava/lang/StringBuilder;
    if-eqz p2, :cond_f

    .line 4332
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4333
    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4335
    :cond_f
    const-string v1, "UID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4336
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 4337
    const-string v1, " requires "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4338
    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4339
    if-nez p3, :cond_2d

    .line 4340
    const-string v1, " or "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4341
    const-string v1, "android.permission.INTERACT_ACROSS_USERS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4343
    :cond_2d
    const-string v1, " to access user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4344
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 4345
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4346
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private calculateCurrentPermissionFootprintLocked(Lcom/android/server/pm/permission/Permission;)I
    .registers 6
    .param p1, "permissionTree"    # Lcom/android/server/pm/permission/Permission;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 4351
    const/4 v0, 0x0

    .line 4352
    .local v0, "size":I
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v1}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissions()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/permission/Permission;

    .line 4353
    .local v2, "permission":Lcom/android/server/pm/permission/Permission;
    invoke-virtual {p1, v2}, Lcom/android/server/pm/permission/Permission;->calculateFootprint(Lcom/android/server/pm/permission/Permission;)I

    move-result v3

    add-int/2addr v0, v3

    .line 4354
    .end local v2    # "permission":Lcom/android/server/pm/permission/Permission;
    goto :goto_b

    .line 4355
    :cond_1d
    return v0
.end method

.method private canAdoptPermissionsInternal(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;)Z
    .registers 10
    .param p1, "oldPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "newPkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4717
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 4718
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 4719
    .local v0, "oldPs":Lcom/android/server/pm/pkg/PackageStateInternal;
    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 4720
    return v1

    .line 4722
    :cond_a
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v2

    const-string v3, " to "

    const-string v4, "Unable to update from "

    const-string v5, "PermissionManager"

    if-nez v2, :cond_3c

    .line 4723
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4724
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": old package not in system partition"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4723
    invoke-static {v5, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4726
    return v1

    .line 4728
    :cond_3c
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v2

    if-eqz v2, :cond_6e

    .line 4729
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4730
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": old package still exists"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4729
    invoke-static {v5, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4732
    return v1

    .line 4734
    :cond_6e
    const/4 v1, 0x1

    return v1
.end method

.method private static canGrantOemPermission(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Z
    .registers 7
    .param p0, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "permission"    # Ljava/lang/String;

    .line 3548
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->isOem()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 3549
    return v1

    .line 3551
    :cond_8
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 3553
    .local v0, "packageName":Ljava/lang/String;
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/SystemConfig;->getPermissionAllowlist()Lcom/android/server/pm/permission/PermissionAllowlist;

    move-result-object v2

    .line 3554
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Lcom/android/server/pm/permission/PermissionAllowlist;->getOemAppAllowlistState(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    .line 3555
    .local v2, "granted":Ljava/lang/Boolean;
    if-eqz v2, :cond_24

    .line 3560
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    if-ne v3, v2, :cond_23

    const/4 v1, 0x1

    :cond_23
    return v1

    .line 3556
    :cond_24
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OEM permission "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " requested by package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " must be explicitly declared granted or not"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private checkCallingOrSelfPermission(Ljava/lang/String;)Z
    .registers 3
    .param p1, "permission"    # Ljava/lang/String;

    .line 4323
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private checkCrossUserPermission(IIIZ)Z
    .registers 7
    .param p1, "callingUid"    # I
    .param p2, "callingUserId"    # I
    .param p3, "userId"    # I
    .param p4, "requireFullPermission"    # Z

    .line 4308
    const/4 v0, 0x1

    if-ne p3, p2, :cond_4

    .line 4309
    return v0

    .line 4311
    :cond_4
    const/16 v1, 0x3e8

    if-eq p1, v1, :cond_a

    if-nez p1, :cond_b

    :cond_a
    goto :goto_28

    .line 4314
    :cond_b
    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    if-eqz p4, :cond_14

    .line 4315
    invoke-direct {p0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkCallingOrSelfPermission(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 4318
    :cond_14
    invoke-direct {p0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkCallingOrSelfPermission(Ljava/lang/String;)Z

    move-result v1

    nop

    if-nez v1, :cond_26

    .line 4319
    const-string v1, "android.permission.INTERACT_ACROSS_USERS"

    invoke-direct {p0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkCallingOrSelfPermission(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_24

    goto :goto_26

    :cond_24
    const/4 v0, 0x0

    goto :goto_27

    :cond_26
    :goto_26
    nop

    .line 4318
    :goto_27
    return v0

    .line 4312
    :goto_28
    return v0
.end method

.method private checkExistsAndEnforceCannotModifyImmutablyRestrictedPermission(Ljava/lang/String;)Z
    .registers 9
    .param p1, "permName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1199
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 1200
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v1

    .line 1201
    .local v1, "bp":Lcom/android/server/pm/permission/Permission;
    const/4 v2, 0x0

    if-nez v1, :cond_2c

    .line 1202
    const-string v3, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No such permissions: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1203
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_6 .. :try_end_26} :catchall_2a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v2

    .line 1208
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    :catchall_2a
    move-exception v1

    goto :goto_8b

    .line 1205
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_2c
    :try_start_2c
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1206
    .local v3, "permissionPackageName":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isHardOrSoftRestricted()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_3f

    .line 1207
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isImmutablyRestricted()Z

    move-result v4

    if-eqz v4, :cond_3f

    move v4, v5

    goto :goto_40

    :cond_3f
    move v4, v2

    :goto_40
    move v1, v4

    .line 1208
    .local v1, "isImmutablyRestrictedPermission":Z
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_2c .. :try_end_42} :catchall_2a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1210
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1211
    .local v0, "callingUid":I
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    .line 1212
    .local v4, "callingUserId":I
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v6, v3, v0, v4, v2}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v6

    if-eqz v6, :cond_66

    .line 1214
    const-string v5, "186404356"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6, p1}, [Ljava/lang/Object;

    move-result-object v5

    const v6, 0x534e4554

    invoke-static {v6, v5}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 1215
    return v2

    .line 1218
    :cond_66
    if-eqz v1, :cond_72

    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v6, "android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-virtual {v2, v6}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_73

    :cond_72
    goto :goto_8a

    .line 1221
    :cond_73
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Cannot modify allowlisting of an immutably restricted permission: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1225
    :goto_8a
    return v5

    .line 1208
    .end local v0    # "callingUid":I
    .end local v1    # "isImmutablyRestrictedPermission":Z
    .end local v3    # "permissionPackageName":Ljava/lang/String;
    .end local v4    # "callingUserId":I
    :goto_8b
    :try_start_8b
    monitor-exit v0
    :try_end_8c
    .catchall {:try_start_8b .. :try_end_8c} :catchall_2a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private checkIfLegacyStorageOpsNeedToBeUpdated(Lcom/android/server/pm/pkg/AndroidPackage;Z[I[I)[I
    .registers 7
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "replace"    # Z
    .param p3, "userIds"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "updatedUserIds"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 3120
    if-eqz p2, :cond_27

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isRequestLegacyExternalStorage()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 3121
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 3122
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 3123
    :cond_20
    invoke-virtual {p3}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0

    .line 3126
    :cond_27
    return-object p4
.end method

.method private checkPermission(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 5
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "userId"    # I

    .line 930
    const-string v0, "default:0"

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkPermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private checkPermissionInternal(Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;I)I
    .registers 14
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "isPackageExplicit"    # Z
    .param p3, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userId"    # I

    .line 949
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 950
    .local v0, "callingUid":I
    const/4 v1, 0x0

    const/4 v2, -0x1

    if-nez p2, :cond_e

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_f

    :cond_e
    goto :goto_18

    .line 956
    :cond_f
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v3, v0}, Landroid/content/pm/PackageManagerInternal;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_25

    .line 957
    return v2

    .line 951
    :goto_18
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v0, p4, v1}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 953
    return v2

    .line 961
    :cond_25
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v3

    invoke-static {p4, v3}, Landroid/os/UserHandle;->getUid(II)I

    move-result v3

    .line 962
    .local v3, "uid":I
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v4, v3}, Landroid/content/pm/PackageManagerInternal;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_37

    const/4 v4, 0x1

    goto :goto_38

    :cond_37
    move v4, v1

    .line 964
    .local v4, "isInstantApp":Z
    :goto_38
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v5

    .line 965
    :try_start_3e
    invoke-direct {p0, p1, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v6

    .line 966
    .local v6, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v6, :cond_6d

    .line 967
    const-string v1, "PermissionManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Missing permissions state for "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " and user "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 969
    monitor-exit v5
    :try_end_67
    .catchall {:try_start_3e .. :try_end_67} :catchall_6b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v2

    .line 981
    .end local v6    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_6b
    move-exception v1

    goto :goto_92

    .line 972
    .restart local v6    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_6d
    :try_start_6d
    invoke-direct {p0, v6, p3, v4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkSinglePermissionInternalLocked(Lcom/android/server/pm/permission/UidPermissionState;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_78

    .line 973
    monitor-exit v5
    :try_end_74
    .catchall {:try_start_6d .. :try_end_74} :catchall_6b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v1

    .line 976
    :cond_78
    :try_start_78
    sget-object v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->FULLER_PERMISSION_MAP:Ljava/util/Map;

    invoke-interface {v7, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 977
    .local v7, "fullerPermissionName":Ljava/lang/String;
    if-eqz v7, :cond_8d

    invoke-direct {p0, v6, v7, v4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkSinglePermissionInternalLocked(Lcom/android/server/pm/permission/UidPermissionState;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_8d

    .line 979
    monitor-exit v5
    :try_end_89
    .catchall {:try_start_78 .. :try_end_89} :catchall_6b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v1

    .line 981
    .end local v6    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v7    # "fullerPermissionName":Ljava/lang/String;
    :cond_8d
    :try_start_8d
    monitor-exit v5
    :try_end_8e
    .catchall {:try_start_8d .. :try_end_8e} :catchall_6b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 983
    return v2

    .line 981
    :goto_92
    :try_start_92
    monitor-exit v5
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_6b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private checkPrivilegedPermissionAllowlist(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/permission/Permission;)Z
    .registers 14
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageSetting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "permission"    # Lcom/android/server/pm/permission/Permission;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3257
    sget-boolean v0, Lcom/android/internal/os/RoSystemProperties;->CONTROL_PRIVAPP_PERMISSIONS_DISABLE:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    .line 3258
    return v1

    .line 3260
    :cond_6
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 3261
    .local v0, "packageName":Ljava/lang/String;
    const-string v2, "android"

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 3262
    return v1

    .line 3264
    :cond_13
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isPrivileged()Z

    move-result v2

    if-nez v2, :cond_21

    :cond_1f
    goto/16 :goto_ce

    .line 3267
    :cond_21
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPrivilegedPermissionAllowlistSourcePackageNames:Landroid/util/ArraySet;

    .line 3268
    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 3269
    return v1

    .line 3271
    :cond_2e
    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v2

    .line 3272
    .local v2, "permissionName":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mApexManager:Lcom/android/server/pm/ApexManager;

    .line 3273
    invoke-virtual {v3, v0}, Lcom/android/server/pm/ApexManager;->getActiveApexPackageNameContainingPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 3274
    .local v3, "containingApexPackageName":Ljava/lang/String;
    invoke-direct {p0, p2, v2, v3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPrivilegedPermissionAllowlistState(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v4

    .line 3276
    .local v4, "allowlistState":Ljava/lang/Boolean;
    if-eqz v4, :cond_43

    .line 3277
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 3280
    :cond_43
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isUpdatedSystemApp()Z

    move-result v5

    if-eqz v5, :cond_4a

    .line 3289
    return v1

    .line 3292
    :cond_4a
    iget-boolean v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mSystemReady:Z

    if-nez v5, :cond_ca

    .line 3293
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isApkInUpdatedApex()Z

    move-result v5

    .line 3295
    .local v5, "isInUpdatedApex":Z
    if-nez v5, :cond_ca

    .line 3296
    const-string v6, "PermissionManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Privileged permission "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " for package "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3297
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ") not in privapp-permissions allowlist"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 3296
    invoke-static {v6, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3299
    sget-boolean v6, Lcom/android/internal/os/RoSystemProperties;->CONTROL_PRIVAPP_PERMISSIONS_ENFORCE:Z

    if-eqz v6, :cond_ca

    .line 3300
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v6

    .line 3301
    :try_start_8d
    iget-object v7, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPrivappPermissionsViolations:Landroid/util/ArraySet;

    if-nez v7, :cond_9b

    .line 3302
    new-instance v7, Landroid/util/ArraySet;

    invoke-direct {v7}, Landroid/util/ArraySet;-><init>()V

    iput-object v7, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPrivappPermissionsViolations:Landroid/util/ArraySet;

    goto :goto_9b

    .line 3306
    :catchall_99
    move-exception v1

    goto :goto_c5

    .line 3304
    :cond_9b
    :goto_9b
    iget-object v7, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPrivappPermissionsViolations:Landroid/util/ArraySet;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "): "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 3306
    monitor-exit v6
    :try_end_c1
    .catchall {:try_start_8d .. :try_end_c1} :catchall_99

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto :goto_ca

    :goto_c5
    :try_start_c5
    monitor-exit v6
    :try_end_c6
    .catchall {:try_start_c5 .. :try_end_c6} :catchall_99

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1

    .line 3310
    .end local v5    # "isInUpdatedApex":Z
    :cond_ca
    :goto_ca
    sget-boolean v5, Lcom/android/internal/os/RoSystemProperties;->CONTROL_PRIVAPP_PERMISSIONS_ENFORCE:Z

    xor-int/2addr v1, v5

    return v1

    .line 3265
    .end local v2    # "permissionName":Ljava/lang/String;
    .end local v3    # "containingApexPackageName":Ljava/lang/String;
    .end local v4    # "allowlistState":Ljava/lang/Boolean;
    :goto_ce
    return v1
.end method

.method private checkSinglePermissionInternalLocked(Lcom/android/server/pm/permission/UidPermissionState;Ljava/lang/String;Z)Z
    .registers 8
    .param p1, "uidState"    # Lcom/android/server/pm/permission/UidPermissionState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "isInstantApp"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 989
    invoke-virtual {p1, p2}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionGranted(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 990
    return v1

    .line 993
    :cond_8
    const/4 v0, 0x1

    if-eqz p3, :cond_1b

    .line 994
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2, p2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v2

    .line 995
    .local v2, "permission":Lcom/android/server/pm/permission/Permission;
    if-eqz v2, :cond_1a

    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isInstant()Z

    move-result v3

    if-eqz v3, :cond_1a

    move v1, v0

    :cond_1a
    return v1

    .line 998
    .end local v2    # "permission":Lcom/android/server/pm/permission/Permission;
    :cond_1b
    return v0
.end method

.method private checkSingleUidPermissionInternalLocked(ILjava/lang/String;)Z
    .registers 5
    .param p1, "uid"    # I
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1055
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mSystemPermissions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArraySet;

    .line 1056
    .local v0, "permissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    if-eqz v0, :cond_12

    invoke-virtual {v0, p2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    return v1
.end method

.method private checkUidPermission(ILjava/lang/String;)I
    .registers 4
    .param p1, "uid"    # I
    .param p2, "permName"    # Ljava/lang/String;

    .line 1002
    const-string v0, "default:0"

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkUidPermission(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private checkUidPermissionInternal(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/lang/String;)I
    .registers 8
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "uid"    # I
    .param p3, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1032
    const/4 v0, 0x0

    if-eqz p1, :cond_c

    .line 1033
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 1034
    .local v1, "userId":I
    invoke-direct {p0, p1, v0, p3, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkPermissionInternal(Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;I)I

    move-result v0

    return v0

    .line 1037
    .end local v1    # "userId":I
    :cond_c
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 1038
    :try_start_12
    invoke-direct {p0, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkSingleUidPermissionInternalLocked(ILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 1039
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_1d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v0

    .line 1047
    :catchall_1d
    move-exception v0

    goto :goto_3a

    .line 1042
    :cond_1f
    :try_start_1f
    sget-object v2, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->FULLER_PERMISSION_MAP:Ljava/util/Map;

    invoke-interface {v2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1043
    .local v2, "fullerPermissionName":Ljava/lang/String;
    if-eqz v2, :cond_34

    .line 1044
    invoke-direct {p0, p2, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkSingleUidPermissionInternalLocked(ILjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_34

    .line 1045
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_1f .. :try_end_30} :catchall_1d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v0

    .line 1047
    .end local v2    # "fullerPermissionName":Ljava/lang/String;
    :cond_34
    :try_start_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_1d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1049
    const/4 v0, -0x1

    return v0

    .line 1047
    :goto_3a
    :try_start_3a
    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_1d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0
.end method

.method private enforceCrossUserPermission(IIZZLjava/lang/String;)V
    .registers 9
    .param p1, "callingUid"    # I
    .param p2, "userId"    # I
    .param p3, "requireFullPermission"    # Z
    .param p4, "checkShell"    # Z
    .param p5, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 4274
    if-ltz p2, :cond_24

    .line 4277
    if-eqz p4, :cond_a

    .line 4278
    const-string/jumbo v0, "no_debugging_features"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->enforceShellRestriction(Ljava/lang/String;II)V

    .line 4280
    :cond_a
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 4281
    .local v0, "callingUserId":I
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkCrossUserPermission(IIIZ)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 4282
    return-void

    .line 4284
    :cond_15
    invoke-static {p1, p2, p5, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->buildInvalidCrossUserPermissionMessage(IILjava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 4286
    .local v1, "errorMessage":Ljava/lang/String;
    const-string v2, "PermissionManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4287
    new-instance v2, Ljava/lang/SecurityException;

    invoke-direct {v2, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 4275
    .end local v0    # "callingUserId":I
    .end local v1    # "errorMessage":Ljava/lang/String;
    :cond_24
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid userId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private enforceGrantRevokeGetRuntimePermissionPermissions(Ljava/lang/String;)V
    .registers 8
    .param p1, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4252
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.GET_RUNTIME_PERMISSIONS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    nop

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    .line 4254
    const-string v2, "android.permission.GRANT_RUNTIME_PERMISSIONS"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    nop

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    .line 4256
    const-string v3, "android.permission.REVOKE_RUNTIME_PERMISSIONS"

    invoke-virtual {v0, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_21

    goto :goto_49

    .line 4258
    :cond_21
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " requires "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " or "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4263
    :cond_49
    :goto_49
    return-void
.end method

.method private enforceGrantRevokeRuntimePermissionPermissions(Ljava/lang/String;)V
    .registers 7
    .param p1, "message"    # Ljava/lang/String;

    .line 4241
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.GRANT_RUNTIME_PERMISSIONS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    nop

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    .line 4243
    const-string v2, "android.permission.REVOKE_RUNTIME_PERMISSIONS"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_16

    goto :goto_38

    .line 4245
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

    .line 4249
    :cond_38
    :goto_38
    return-void
.end method

.method private enforcePermissionCapLocked(Landroid/content/pm/PermissionInfo;Lcom/android/server/pm/permission/Permission;)V
    .registers 6
    .param p1, "info"    # Landroid/content/pm/PermissionInfo;
    .param p2, "tree"    # Lcom/android/server/pm/permission/Permission;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 4362
    invoke-virtual {p2}, Lcom/android/server/pm/permission/Permission;->getUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_1f

    .line 4363
    invoke-direct {p0, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->calculateCurrentPermissionFootprintLocked(Lcom/android/server/pm/permission/Permission;)I

    move-result v0

    .line 4364
    .local v0, "curTreeSize":I
    invoke-virtual {p1}, Landroid/content/pm/PermissionInfo;->calculateFootprint()I

    move-result v1

    add-int/2addr v1, v0

    const v2, 0x8000

    if-gt v1, v2, :cond_17

    goto :goto_1f

    .line 4365
    :cond_17
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Permission tree size cap exceeded"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4368
    .end local v0    # "curTreeSize":I
    :cond_1f
    :goto_1f
    return-void
.end method

.method private enforceShellRestriction(Ljava/lang/String;II)V
    .registers 7
    .param p1, "restriction"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callingUid"    # I
    .param p3, "userId"    # I

    .line 4295
    const/16 v0, 0x7d0

    if-ne p2, v0, :cond_4b

    .line 4296
    if-ltz p3, :cond_e

    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0, p1, p3}, Lcom/android/server/pm/UserManagerInternal;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_f

    :cond_e
    goto :goto_26

    .line 4297
    :cond_f
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Shell does not have permission to access user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4299
    :goto_26
    if-gez p3, :cond_4b

    .line 4300
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to check shell permission for user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n\t"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4301
    const/4 v2, 0x3

    invoke-static {v2}, Landroid/os/Debug;->getCallers(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4300
    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4304
    :cond_4b
    return-void
.end method

.method private getAllUserIds()[I
    .registers 2

    .line 2985
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->getInstance()Lcom/android/server/pm/UserManagerService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerService;->getUserIdsIncludingPreCreated()[I

    move-result-object v0

    return-object v0
.end method

.method private getAllowlistedRestrictedPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;II)Ljava/util/List;
    .registers 12
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "flags"    # I
    .param p3, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "II)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1135
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 1136
    :try_start_6
    invoke-direct {p0, p1, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v1

    .line 1137
    .local v1, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v1, :cond_36

    .line 1138
    const-string v2, "PermissionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing permissions state for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " and user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1140
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_6 .. :try_end_2f} :catchall_34

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    const/4 v0, 0x0

    return-object v0

    .line 1168
    .end local v1    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_34
    move-exception v1

    goto :goto_78

    .line 1143
    .restart local v1    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_36
    const/4 v2, 0x0

    .line 1144
    .local v2, "queryFlags":I
    and-int/lit8 v3, p2, 0x1

    if-eqz v3, :cond_3d

    .line 1145
    or-int/lit16 v2, v2, 0x1000

    .line 1147
    :cond_3d
    and-int/lit8 v3, p2, 0x4

    if-eqz v3, :cond_43

    .line 1148
    or-int/lit16 v2, v2, 0x2000

    .line 1150
    :cond_43
    and-int/lit8 v3, p2, 0x2

    if-eqz v3, :cond_49

    .line 1151
    or-int/lit16 v2, v2, 0x800

    .line 1154
    :cond_49
    const/4 v3, 0x0

    .line 1156
    .local v3, "allowlistedPermissions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :try_start_4a
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_52
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_73

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1157
    .local v5, "permissionName":Ljava/lang/String;
    nop

    .line 1158
    invoke-virtual {v1, v5}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionFlags(Ljava/lang/String;)I

    move-result v6

    .line 1159
    .local v6, "currentFlags":I
    and-int v7, v6, v2

    if-eqz v7, :cond_72

    .line 1160
    if-nez v3, :cond_6f

    .line 1161
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v7

    .line 1163
    :cond_6f
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1165
    .end local v5    # "permissionName":Ljava/lang/String;
    .end local v6    # "currentFlags":I
    :cond_72
    goto :goto_52

    .line 1167
    :cond_73
    monitor-exit v0
    :try_end_74
    .catchall {:try_start_4a .. :try_end_74} :catchall_34

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v3

    .line 1168
    .end local v1    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v2    # "queryFlags":I
    .end local v3    # "allowlistedPermissions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :goto_78
    :try_start_78
    monitor-exit v0
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_34

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private getAppOpPermissionPackagesInternal(Ljava/lang/String;)[Ljava/lang/String;
    .registers 5
    .param p1, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 506
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 507
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/permission/PermissionRegistry;->getAppOpPermissionPackages(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v1

    .line 509
    .local v1, "packageNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    if-nez v1, :cond_17

    .line 510
    sget-object v2, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_15

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v2

    .line 513
    .end local v1    # "packageNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_15
    move-exception v1

    goto :goto_25

    .line 512
    .restart local v1    # "packageNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_17
    const/4 v2, 0x0

    :try_start_18
    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_15

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v2

    .line 513
    .end local v1    # "packageNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_25
    :try_start_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_15

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private getGrantedPermissionsInternal(Ljava/lang/String;I)Ljava/util/Set;
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2452
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 2453
    .local v0, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v0, :cond_d

    .line 2454
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    return-object v1

    .line 2457
    :cond_d
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 2458
    :try_start_13
    invoke-direct {p0, v0, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/PackageStateInternal;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v2

    .line 2459
    .local v2, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v2, :cond_42

    .line 2460
    const-string v3, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Missing permissions state for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " and user "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2461
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_13 .. :try_end_3c} :catchall_40

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v3

    .line 2485
    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_40
    move-exception v2

    goto :goto_6b

    .line 2463
    .restart local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_42
    :try_start_42
    invoke-interface {v0, p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageUserState;->isInstantApp()Z

    move-result v3

    if-nez v3, :cond_55

    .line 2464
    invoke-virtual {v2}, Lcom/android/server/pm/permission/UidPermissionState;->getGrantedPermissions()Ljava/util/Set;

    move-result-object v3

    monitor-exit v1
    :try_end_51
    .catchall {:try_start_42 .. :try_end_51} :catchall_40

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v3

    .line 2469
    :cond_55
    :try_start_55
    new-instance v3, Landroid/util/ArraySet;

    .line 2470
    invoke-virtual {v2}, Lcom/android/server/pm/permission/UidPermissionState;->getGrantedPermissions()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 2471
    .local v3, "instantPermissions":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v4, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, p2, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;ILcom/android/server/pm/pkg/PackageStateInternal;)V

    invoke-interface {v3, v4}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 2483
    monitor-exit v1
    :try_end_67
    .catchall {:try_start_55 .. :try_end_67} :catchall_40

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v3

    .line 2485
    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v3    # "instantPermissions":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_6b
    :try_start_6b
    monitor-exit v1
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_40

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method private getPermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;II)I
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "callingUid"    # I
    .param p4, "userId"    # I

    .line 709
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0, p4}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 710
    return v1

    .line 713
    :cond_a
    const-string v0, "getPermissionFlags"

    invoke-direct {p0, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->enforceGrantRevokeGetRuntimePermissionPermissions(Ljava/lang/String;)V

    .line 714
    const/4 v6, 0x0

    const-string v7, "getPermissionFlags"

    const/4 v5, 0x1

    move-object v2, p0

    move v3, p3

    move v4, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 719
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    .line 720
    .local v0, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v0, :cond_22

    .line 721
    return v1

    .line 723
    :cond_22
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v2, p1, p3, p4, v1}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 725
    return v1

    .line 728
    :cond_2b
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 729
    :try_start_31
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v3, p2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v3

    if-nez v3, :cond_40

    .line 730
    monitor-exit v2
    :try_end_3a
    .catchall {:try_start_31 .. :try_end_3a} :catchall_3e

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v1

    .line 740
    :catchall_3e
    move-exception v1

    goto :goto_72

    .line 733
    :cond_40
    :try_start_40
    invoke-direct {p0, v0, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v3

    .line 734
    .local v3, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v3, :cond_69

    .line 735
    const-string v4, "PermissionManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Missing permissions state for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " and user "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 736
    monitor-exit v2
    :try_end_65
    .catchall {:try_start_40 .. :try_end_65} :catchall_3e

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v1

    .line 739
    :cond_69
    :try_start_69
    invoke-virtual {v3, p2}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionFlags(Ljava/lang/String;)I

    move-result v1

    monitor-exit v2
    :try_end_6e
    .catchall {:try_start_69 .. :try_end_6e} :catchall_3e

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v1

    .line 740
    .end local v3    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :goto_72
    :try_start_72
    monitor-exit v2
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_3e

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private getPermissionGidsInternal(Ljava/lang/String;I)[I
    .registers 6
    .param p1, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2490
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 2491
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v1

    .line 2492
    .local v1, "permission":Lcom/android/server/pm/permission/Permission;
    if-nez v1, :cond_17

    .line 2493
    sget-object v2, Llibcore/util/EmptyArray;->INT:[I

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_15

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v2

    .line 2496
    .end local v1    # "permission":Lcom/android/server/pm/permission/Permission;
    :catchall_15
    move-exception v1

    goto :goto_20

    .line 2495
    .restart local v1    # "permission":Lcom/android/server/pm/permission/Permission;
    :cond_17
    :try_start_17
    invoke-virtual {v1, p2}, Lcom/android/server/pm/permission/Permission;->computeGids(I)[I

    move-result-object v2

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_17 .. :try_end_1c} :catchall_15

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v2

    .line 2496
    .end local v1    # "permission":Lcom/android/server/pm/permission/Permission;
    :goto_20
    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_15

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private getPermissionInfoCallingTargetSdkVersion(Lcom/android/server/pm/pkg/AndroidPackage;I)I
    .registers 6
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "uid"    # I

    .line 597
    invoke-static {p2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    .line 598
    .local v0, "appId":I
    const/16 v1, 0x2710

    if-eqz v0, :cond_10

    const/16 v2, 0x3e8

    if-eq v0, v2, :cond_10

    const/16 v2, 0x7d0

    if-ne v0, v2, :cond_11

    :cond_10
    goto :goto_19

    .line 603
    :cond_11
    if-nez p1, :cond_14

    .line 604
    return v1

    .line 606
    :cond_14
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v1

    return v1

    .line 601
    :goto_19
    return v1
.end method

.method private getPrivilegedPermissionAllowlistState(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 9
    .param p1, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "containingApexPackageName"    # Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 3317
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/SystemConfig;->getPermissionAllowlist()Lcom/android/server/pm/permission/PermissionAllowlist;

    move-result-object v0

    .line 3318
    .local v0, "permissionAllowlist":Lcom/android/server/pm/permission/PermissionAllowlist;
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 3319
    .local v1, "packageName":Ljava/lang/String;
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->isVendor()Z

    move-result v2

    if-nez v2, :cond_18

    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->isOdm()Z

    move-result v2

    if-eqz v2, :cond_19

    :cond_18
    goto :goto_6f

    .line 3322
    :cond_19
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->isProduct()Z

    move-result v2

    if-eqz v2, :cond_24

    .line 3323
    invoke-virtual {v0, v1, p2}, Lcom/android/server/pm/permission/PermissionAllowlist;->getProductPrivilegedAppAllowlistState(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    return-object v2

    .line 3325
    :cond_24
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->isSystemExt()Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 3326
    invoke-virtual {v0, v1, p2}, Lcom/android/server/pm/permission/PermissionAllowlist;->getSystemExtPrivilegedAppAllowlistState(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    return-object v2

    .line 3328
    :cond_2f
    if-eqz p3, :cond_6a

    .line 3329
    nop

    .line 3330
    invoke-virtual {v0, v1, p2}, Lcom/android/server/pm/permission/PermissionAllowlist;->getPrivilegedAppAllowlistState(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    .line 3331
    .local v2, "nonApexAllowlistState":Ljava/lang/Boolean;
    if-eqz v2, :cond_5b

    .line 3334
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is an APK in APEX, but has permission allowlist on the system image. Please bundle the allowlist in the "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " APEX instead."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PermissionManager"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3338
    :cond_5b
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mApexManager:Lcom/android/server/pm/ApexManager;

    invoke-virtual {v3, p3}, Lcom/android/server/pm/ApexManager;->getApexModuleNameForPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 3340
    .local v3, "moduleName":Ljava/lang/String;
    nop

    .line 3341
    invoke-virtual {v0, v3, v1, p2}, Lcom/android/server/pm/permission/PermissionAllowlist;->getApexPrivilegedAppAllowlistState(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v4

    .line 3343
    .local v4, "apexAllowlistState":Ljava/lang/Boolean;
    if-eqz v4, :cond_69

    .line 3344
    return-object v4

    .line 3346
    :cond_69
    return-object v2

    .line 3348
    .end local v2    # "nonApexAllowlistState":Ljava/lang/Boolean;
    .end local v3    # "moduleName":Ljava/lang/String;
    .end local v4    # "apexAllowlistState":Ljava/lang/Boolean;
    :cond_6a
    invoke-virtual {v0, v1, p2}, Lcom/android/server/pm/permission/PermissionAllowlist;->getPrivilegedAppAllowlistState(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    return-object v2

    .line 3320
    :goto_6f
    invoke-virtual {v0, v1, p2}, Lcom/android/server/pm/permission/PermissionAllowlist;->getVendorPrivilegedAppAllowlistState(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    return-object v2
.end method

.method private getSourcePackageSetting(Lcom/android/server/pm/permission/Permission;)Lcom/android/server/pm/pkg/PackageStateInternal;
    .registers 4
    .param p1, "bp"    # Lcom/android/server/pm/permission/Permission;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 3542
    invoke-virtual {p1}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 3543
    .local v0, "sourcePackageName":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v1

    return-object v1
.end method

.method private getSourcePackageSigningDetails(Lcom/android/server/pm/permission/Permission;)Landroid/content/pm/SigningDetails;
    .registers 4
    .param p1, "bp"    # Lcom/android/server/pm/permission/Permission;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 3533
    invoke-direct {p0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getSourcePackageSetting(Lcom/android/server/pm/permission/Permission;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 3534
    .local v0, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v0, :cond_9

    .line 3535
    sget-object v1, Landroid/content/pm/SigningDetails;->UNKNOWN:Landroid/content/pm/SigningDetails;

    return-object v1

    .line 3537
    :cond_9
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v1

    return-object v1
.end method

.method private getSplitPermissionInfos()Ljava/util/List;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/permission/PermissionManager$SplitPermissionInfo;",
            ">;"
        }
    .end annotation

    .line 3237
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/SystemConfig;->getSplitPermissions()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method private getUidStateLocked(II)Lcom/android/server/pm/permission/UidPermissionState;
    .registers 5
    .param p1, "appId"    # I
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 4457
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;

    invoke-virtual {v0, p2}, Lcom/android/server/pm/permission/DevicePermissionState;->getUserState(I)Lcom/android/server/pm/permission/UserPermissionState;

    move-result-object v0

    .line 4458
    .local v0, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    if-nez v0, :cond_a

    .line 4459
    const/4 v1, 0x0

    return-object v1

    .line 4461
    :cond_a
    invoke-virtual {v0, p1}, Lcom/android/server/pm/permission/UserPermissionState;->getUidState(I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v1

    return-object v1
.end method

.method private getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;
    .registers 4
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 4451
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(II)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v0

    return-object v0
.end method

.method private getUidStateLocked(Lcom/android/server/pm/pkg/PackageStateInternal;I)Lcom/android/server/pm/permission/UidPermissionState;
    .registers 4
    .param p1, "ps"    # Lcom/android/server/pm/pkg/PackageStateInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 4444
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(II)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v0

    return-object v0
.end method

.method private static getVolumeUuidForPackage(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;
    .registers 2
    .param p0, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 4398
    if-nez p0, :cond_5

    .line 4399
    sget-object v0, Landroid/os/storage/StorageManager;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    return-object v0

    .line 4401
    :cond_5
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->isExternalStorage()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 4402
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getVolumeUuid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 4403
    const-string/jumbo v0, "primary_physical"

    return-object v0

    .line 4405
    :cond_19
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getVolumeUuid()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 4408
    :cond_1e
    sget-object v0, Landroid/os/storage/StorageManager;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    return-object v0
.end method

.method private grantRequestedPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;Landroid/util/ArrayMap;I)V
    .registers 28
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/ArrayMap;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 3599
    .local p2, "permissionStates":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    move-object/from16 v10, p0

    move/from16 v11, p3

    const/16 v12, 0x14

    .line 3602
    .local v12, "immutableFlags":I
    const/16 v13, 0x48

    .line 3605
    .local v13, "compatFlags":I
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    const/16 v1, 0x17

    const/4 v15, 0x1

    if-lt v0, v1, :cond_13

    move v0, v15

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    move/from16 v16, v0

    .line 3608
    .local v16, "supportsRuntimePermissions":Z
    iget-object v0, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v11}, Landroid/content/pm/PackageManagerInternal;->isInstantApp(Ljava/lang/String;I)Z

    move-result v17

    .line 3610
    .local v17, "instantApp":Z
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v9

    .line 3612
    .local v9, "myUid":I
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_130

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Ljava/lang/String;

    .line 3613
    .local v8, "permission":Ljava/lang/String;
    move-object/from16 v7, p2

    invoke-virtual {v7, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v18, v1

    check-cast v18, Ljava/lang/Integer;

    .line 3615
    .local v18, "permissionState":Ljava/lang/Integer;
    if-eqz v18, :cond_12b

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_4c

    .line 3616
    goto :goto_2c

    .line 3621
    :cond_4c
    iget-object v1, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 3622
    :try_start_52
    iget-object v2, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2, v8}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v2
    :try_end_58
    .catchall {:try_start_52 .. :try_end_58} :catchall_120

    .line 3623
    .local v2, "bp":Lcom/android/server/pm/permission/Permission;
    if-nez v2, :cond_65

    .line 3624
    :try_start_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_5f

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto :goto_2c

    .line 3631
    .end local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    :catchall_5f
    move-exception v0

    move-object v14, v8

    move/from16 v22, v9

    goto/16 :goto_124

    .line 3626
    .restart local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_65
    :try_start_65
    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v3
    :try_end_69
    .catchall {:try_start_65 .. :try_end_69} :catchall_120

    if-nez v3, :cond_71

    :try_start_6b
    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isDevelopment()Z

    move-result v3

    if-eqz v3, :cond_89

    :cond_71
    if-eqz v17, :cond_79

    .line 3627
    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isInstant()Z

    move-result v3

    if-eqz v3, :cond_89

    :cond_79
    if-nez v16, :cond_81

    .line 3628
    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isRuntimeOnly()Z

    move-result v3
    :try_end_7f
    .catchall {:try_start_6b .. :try_end_7f} :catchall_5f

    if-nez v3, :cond_89

    .line 3629
    :cond_81
    :try_start_81
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v15, :cond_89

    move v3, v15

    goto :goto_8a

    :cond_89
    const/4 v3, 0x0

    :goto_8a
    move/from16 v19, v3

    .line 3630
    .local v19, "shouldGrantRuntimePermission":Z
    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isAppOp()Z

    move-result v3

    move/from16 v20, v3

    .line 3631
    .end local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    .local v20, "isAppOpPermission":Z
    monitor-exit v1
    :try_end_93
    .catchall {:try_start_81 .. :try_end_93} :catchall_120

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 3633
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v10, v1, v8, v9, v11}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v21

    .line 3635
    .local v21, "flags":I
    if-eqz v19, :cond_e7

    .line 3636
    if-eqz v16, :cond_c1

    .line 3638
    and-int/lit8 v1, v21, 0x14

    if-nez v1, :cond_be

    .line 3639
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    iget-object v6, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    move-object/from16 v1, p0

    move-object v3, v8

    move v5, v9

    move-object/from16 v22, v6

    move/from16 v6, p3

    move-object/from16 v7, v22

    invoke-direct/range {v1 .. v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->grantRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    move/from16 v22, v9

    goto/16 :goto_11c

    .line 3638
    :cond_be
    move/from16 v22, v9

    goto :goto_11c

    .line 3645
    :cond_c1
    and-int/lit8 v1, v21, 0x48

    if-eqz v1, :cond_e3

    .line 3646
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v22, 0x0

    iget-object v7, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    const/16 v4, 0x48

    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-object v3, v8

    move v6, v9

    move-object/from16 v23, v7

    move/from16 v7, p3

    move-object v14, v8

    .end local v8    # "permission":Ljava/lang/String;
    .local v14, "permission":Ljava/lang/String;
    move/from16 v8, v22

    move/from16 v22, v9

    .end local v9    # "myUid":I
    .local v22, "myUid":I
    move-object/from16 v9, v23

    invoke-direct/range {v1 .. v9}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updatePermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;IIIIZLcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    goto :goto_11c

    .line 3645
    .end local v14    # "permission":Ljava/lang/String;
    .end local v22    # "myUid":I
    .restart local v8    # "permission":Ljava/lang/String;
    .restart local v9    # "myUid":I
    :cond_e3
    move-object v14, v8

    move/from16 v22, v9

    .end local v8    # "permission":Ljava/lang/String;
    .end local v9    # "myUid":I
    .restart local v14    # "permission":Ljava/lang/String;
    .restart local v22    # "myUid":I
    goto :goto_11c

    .line 3650
    .end local v14    # "permission":Ljava/lang/String;
    .end local v22    # "myUid":I
    .restart local v8    # "permission":Ljava/lang/String;
    .restart local v9    # "myUid":I
    :cond_e7
    move-object v14, v8

    move/from16 v22, v9

    .end local v8    # "permission":Ljava/lang/String;
    .end local v9    # "myUid":I
    .restart local v14    # "permission":Ljava/lang/String;
    .restart local v22    # "myUid":I
    nop

    if-eqz v20, :cond_11c

    sget-object v1, Lcom/android/server/pm/PackageInstallerService;->INSTALLER_CHANGEABLE_APP_OP_PERMISSIONS:Ljava/util/Set;

    .line 3652
    invoke-interface {v1, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11c

    .line 3653
    and-int/lit8 v1, v21, 0x1

    if-eqz v1, :cond_fd

    .line 3654
    move/from16 v9, v22

    goto/16 :goto_2c

    .line 3657
    :cond_fd
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v15, :cond_105

    const/4 v1, 0x0

    goto :goto_106

    :cond_105
    const/4 v1, 0x2

    .line 3658
    .local v1, "mode":I
    :goto_106
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v2

    invoke-static {v11, v2}, Landroid/os/UserHandle;->getUid(II)I

    move-result v2

    .line 3659
    .local v2, "uid":I
    invoke-static {v14}, Landroid/app/AppOpsManager;->permissionToOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 3660
    .local v3, "appOp":Ljava/lang/String;
    iget-object v4, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mHandler:Landroid/os/Handler;

    new-instance v5, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda6;

    invoke-direct {v5, v10, v3, v2, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;Ljava/lang/String;II)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3665
    .end local v1    # "mode":I
    .end local v2    # "uid":I
    .end local v3    # "appOp":Ljava/lang/String;
    .end local v14    # "permission":Ljava/lang/String;
    .end local v18    # "permissionState":Ljava/lang/Integer;
    .end local v19    # "shouldGrantRuntimePermission":Z
    .end local v20    # "isAppOpPermission":Z
    .end local v21    # "flags":I
    :cond_11c
    :goto_11c
    move/from16 v9, v22

    goto/16 :goto_2c

    .line 3631
    .end local v22    # "myUid":I
    .restart local v8    # "permission":Ljava/lang/String;
    .restart local v9    # "myUid":I
    .restart local v18    # "permissionState":Ljava/lang/Integer;
    :catchall_120
    move-exception v0

    move-object v14, v8

    move/from16 v22, v9

    .end local v8    # "permission":Ljava/lang/String;
    .end local v9    # "myUid":I
    .restart local v14    # "permission":Ljava/lang/String;
    .restart local v22    # "myUid":I
    :goto_124
    :try_start_124
    monitor-exit v1
    :try_end_125
    .catchall {:try_start_124 .. :try_end_125} :catchall_129

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    :catchall_129
    move-exception v0

    goto :goto_124

    .line 3615
    .end local v14    # "permission":Ljava/lang/String;
    .end local v22    # "myUid":I
    .restart local v8    # "permission":Ljava/lang/String;
    .restart local v9    # "myUid":I
    :cond_12b
    move-object v14, v8

    move/from16 v22, v9

    .end local v8    # "permission":Ljava/lang/String;
    .end local v9    # "myUid":I
    .restart local v14    # "permission":Ljava/lang/String;
    .restart local v22    # "myUid":I
    goto/16 :goto_2c

    .line 3666
    .end local v14    # "permission":Ljava/lang/String;
    .end local v18    # "permissionState":Ljava/lang/Integer;
    .end local v22    # "myUid":I
    .restart local v9    # "myUid":I
    :cond_130
    return-void
.end method

.method private grantRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    .registers 27
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "overridePolicy"    # Z
    .param p4, "callingUid"    # I
    .param p5, "userId"    # I
    .param p6, "callback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    .line 1352
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p4

    move/from16 v11, p5

    move-object/from16 v12, p6

    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0, v11}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 1353
    const-string v0, "PermissionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No such user:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1354
    return-void

    .line 1357
    :cond_2b
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.GRANT_RUNTIME_PERMISSIONS"

    const-string/jumbo v2, "grantRuntimePermission"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1361
    const/4 v5, 0x1

    const-string/jumbo v6, "grantRuntimePermission"

    const/4 v4, 0x1

    move-object/from16 v1, p0

    move/from16 v2, p4

    move/from16 v3, p5

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 1366
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, v8}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v1

    .line 1367
    .local v1, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, v8}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v2

    .line 1368
    .local v2, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v1, :cond_53

    if-nez v2, :cond_55

    :cond_53
    goto/16 :goto_357

    .line 1372
    :cond_55
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    const/4 v3, 0x0

    invoke-virtual {v0, v8, v10, v11, v3}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v0

    if-nez v0, :cond_340

    .line 1379
    iget-object v4, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v4

    .line 1380
    :try_start_64
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v0, v9}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v0

    .line 1381
    .local v0, "permission":Lcom/android/server/pm/permission/Permission;
    if-eqz v0, :cond_324

    .line 1384
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRole()Z

    move-result v5

    .line 1385
    .local v5, "isRolePermission":Z
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isSoftRestricted()Z

    move-result v6

    .line 1386
    .end local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    .local v6, "isSoftRestrictedPermission":Z
    monitor-exit v4
    :try_end_75
    .catchall {:try_start_64 .. :try_end_75} :catchall_322

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1387
    const/4 v0, 0x1

    if-eqz v5, :cond_83

    .line 1388
    invoke-direct {v7, v10}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mayManageRolePermission(I)Z

    move-result v4

    if-eqz v4, :cond_83

    move v4, v0

    goto :goto_84

    :cond_83
    move v4, v3

    :goto_84
    move v13, v4

    .line 1389
    .local v13, "mayGrantRolePermission":Z
    nop

    nop

    if-eqz v6, :cond_9f

    iget-object v4, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    .line 1391
    invoke-static {v1}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->generateAppInfoWithoutState(Lcom/android/server/pm/pkg/AndroidPackage;)Landroid/content/pm/ApplicationInfo;

    move-result-object v14

    .line 1392
    invoke-static/range {p5 .. p5}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v15

    .line 1390
    invoke-static {v4, v14, v1, v15, v9}, Lcom/android/server/policy/SoftRestrictedPermissionPolicy;->forPermission(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Lcom/android/server/pm/pkg/AndroidPackage;Landroid/os/UserHandle;Ljava/lang/String;)Lcom/android/server/policy/SoftRestrictedPermissionPolicy;

    move-result-object v4

    .line 1393
    invoke-virtual {v4}, Lcom/android/server/policy/SoftRestrictedPermissionPolicy;->mayGrantPermission()Z

    move-result v4

    if-eqz v4, :cond_9f

    move v3, v0

    goto :goto_a0

    :cond_9f
    nop

    :goto_a0
    nop

    .line 1397
    .local v3, "mayGrantSoftRestrictedPermission":Z
    iget-object v14, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v14

    .line 1398
    :try_start_a7
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v0, v9}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v0

    .line 1399
    .local v0, "bp":Lcom/android/server/pm/permission/Permission;
    if-eqz v0, :cond_300

    .line 1403
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v4

    .line 1404
    .local v4, "isRuntimePermission":Z
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->hasGids()Z

    move-result v15
    :try_end_b7
    .catchall {:try_start_a7 .. :try_end_b7} :catchall_2f8

    .line 1405
    .local v15, "permissionHasGids":Z
    if-nez v4, :cond_133

    :try_start_b9
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isDevelopment()Z

    move-result v16

    if-eqz v16, :cond_c5

    move/from16 v16, v5

    move/from16 v17, v6

    goto/16 :goto_137

    .line 1407
    :cond_c5
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRole()Z

    move-result v16
    :try_end_c9
    .catchall {:try_start_b9 .. :try_end_c9} :catchall_12a

    if-eqz v16, :cond_fe

    .line 1408
    if-eqz v13, :cond_d2

    move/from16 v16, v5

    move/from16 v17, v6

    goto :goto_137

    .line 1409
    :cond_d2
    move/from16 v16, v5

    .end local v5    # "isRolePermission":Z
    .local v16, "isRolePermission":Z
    :try_start_d4
    new-instance v5, Ljava/lang/SecurityException;
    :try_end_d6
    .catchall {:try_start_d4 .. :try_end_d6} :catchall_f7

    move/from16 v17, v6

    .end local v6    # "isSoftRestrictedPermission":Z
    .local v17, "isSoftRestrictedPermission":Z
    :try_start_d8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Permission "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " is managed by role"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v3    # "mayGrantSoftRestrictedPermission":Z
    .end local v13    # "mayGrantRolePermission":Z
    .end local v16    # "isRolePermission":Z
    .end local v17    # "isSoftRestrictedPermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "callingUid":I
    .end local p5    # "userId":I
    .end local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v5

    .line 1485
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v4    # "isRuntimePermission":Z
    .end local v15    # "permissionHasGids":Z
    .restart local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v3    # "mayGrantSoftRestrictedPermission":Z
    .restart local v13    # "mayGrantRolePermission":Z
    .restart local v16    # "isRolePermission":Z
    .restart local v17    # "isSoftRestrictedPermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "callingUid":I
    .restart local p5    # "userId":I
    .restart local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :catchall_f2
    move-exception v0

    move/from16 v18, v13

    goto/16 :goto_31d

    .end local v17    # "isSoftRestrictedPermission":Z
    .restart local v6    # "isSoftRestrictedPermission":Z
    :catchall_f7
    move-exception v0

    move/from16 v17, v6

    move/from16 v18, v13

    .end local v6    # "isSoftRestrictedPermission":Z
    .restart local v17    # "isSoftRestrictedPermission":Z
    goto/16 :goto_31d

    .line 1412
    .end local v16    # "isRolePermission":Z
    .end local v17    # "isSoftRestrictedPermission":Z
    .restart local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v4    # "isRuntimePermission":Z
    .restart local v5    # "isRolePermission":Z
    .restart local v6    # "isSoftRestrictedPermission":Z
    .restart local v15    # "permissionHasGids":Z
    :cond_fe
    move/from16 v16, v5

    move/from16 v17, v6

    .end local v5    # "isRolePermission":Z
    .end local v6    # "isSoftRestrictedPermission":Z
    .restart local v16    # "isRolePermission":Z
    .restart local v17    # "isSoftRestrictedPermission":Z
    new-instance v5, Ljava/lang/SecurityException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Permission "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " requested by "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1413
    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " is not a changeable permission type"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v3    # "mayGrantSoftRestrictedPermission":Z
    .end local v13    # "mayGrantRolePermission":Z
    .end local v16    # "isRolePermission":Z
    .end local v17    # "isSoftRestrictedPermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "callingUid":I
    .end local p5    # "userId":I
    .end local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v5
    :try_end_12a
    .catchall {:try_start_d8 .. :try_end_12a} :catchall_f2

    .line 1485
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v4    # "isRuntimePermission":Z
    .end local v15    # "permissionHasGids":Z
    .restart local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v3    # "mayGrantSoftRestrictedPermission":Z
    .restart local v5    # "isRolePermission":Z
    .restart local v6    # "isSoftRestrictedPermission":Z
    .restart local v13    # "mayGrantRolePermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "callingUid":I
    .restart local p5    # "userId":I
    .restart local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :catchall_12a
    move-exception v0

    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v13

    .end local v5    # "isRolePermission":Z
    .end local v6    # "isSoftRestrictedPermission":Z
    .restart local v16    # "isRolePermission":Z
    .restart local v17    # "isSoftRestrictedPermission":Z
    goto/16 :goto_31d

    .line 1405
    .end local v16    # "isRolePermission":Z
    .end local v17    # "isSoftRestrictedPermission":Z
    .restart local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v4    # "isRuntimePermission":Z
    .restart local v5    # "isRolePermission":Z
    .restart local v6    # "isSoftRestrictedPermission":Z
    .restart local v15    # "permissionHasGids":Z
    :cond_133
    move/from16 v16, v5

    move/from16 v17, v6

    .line 1416
    .end local v5    # "isRolePermission":Z
    .end local v6    # "isSoftRestrictedPermission":Z
    .restart local v16    # "isRolePermission":Z
    .restart local v17    # "isSoftRestrictedPermission":Z
    :goto_137
    :try_start_137
    invoke-direct {v7, v1, v11}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v5

    .line 1417
    .local v5, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v5, :cond_16e

    .line 1418
    const-string v6, "PermissionManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_144
    .catchall {:try_start_137 .. :try_end_144} :catchall_169

    move/from16 v18, v13

    .end local v13    # "mayGrantRolePermission":Z
    .local v18, "mayGrantRolePermission":Z
    :try_start_146
    const-string v13, "Missing permissions state for "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " and user "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1420
    monitor-exit v14
    :try_end_162
    .catchall {:try_start_146 .. :try_end_162} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1485
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v4    # "isRuntimePermission":Z
    .end local v5    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v15    # "permissionHasGids":Z
    :catchall_166
    move-exception v0

    goto/16 :goto_31d

    .end local v18    # "mayGrantRolePermission":Z
    .restart local v13    # "mayGrantRolePermission":Z
    :catchall_169
    move-exception v0

    move/from16 v18, v13

    .end local v13    # "mayGrantRolePermission":Z
    .restart local v18    # "mayGrantRolePermission":Z
    goto/16 :goto_31d

    .line 1423
    .end local v18    # "mayGrantRolePermission":Z
    .restart local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v4    # "isRuntimePermission":Z
    .restart local v5    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v13    # "mayGrantRolePermission":Z
    .restart local v15    # "permissionHasGids":Z
    :cond_16e
    move/from16 v18, v13

    .end local v13    # "mayGrantRolePermission":Z
    .restart local v18    # "mayGrantRolePermission":Z
    :try_start_170
    invoke-virtual {v5, v9}, Lcom/android/server/pm/permission/UidPermissionState;->hasPermissionState(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1a4

    .line 1424
    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_181

    goto :goto_1a4

    .line 1425
    :cond_181
    new-instance v6, Ljava/lang/SecurityException;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Package "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " has not requested permission "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v6, v10}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v3    # "mayGrantSoftRestrictedPermission":Z
    .end local v16    # "isRolePermission":Z
    .end local v17    # "isSoftRestrictedPermission":Z
    .end local v18    # "mayGrantRolePermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "callingUid":I
    .end local p5    # "userId":I
    .end local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v6

    .line 1433
    .restart local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v3    # "mayGrantSoftRestrictedPermission":Z
    .restart local v16    # "isRolePermission":Z
    .restart local v17    # "isSoftRestrictedPermission":Z
    .restart local v18    # "mayGrantRolePermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "callingUid":I
    .restart local p5    # "userId":I
    .restart local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :cond_1a4
    :goto_1a4
    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v6

    const/16 v10, 0x17

    if-ge v6, v10, :cond_1b7

    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v6

    if-eqz v6, :cond_1b7

    .line 1434
    monitor-exit v14
    :try_end_1b3
    .catchall {:try_start_170 .. :try_end_1b3} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1437
    :cond_1b7
    :try_start_1b7
    invoke-virtual {v5, v9}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionFlags(Ljava/lang/String;)I

    move-result v6

    .line 1438
    .local v6, "flags":I
    and-int/lit8 v13, v6, 0x10

    if-eqz v13, :cond_1e4

    .line 1439
    const-string v10, "PermissionManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v19, v15

    .end local v15    # "permissionHasGids":Z
    .local v19, "permissionHasGids":Z
    const-string v15, "Cannot grant system fixed permission "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " for package "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1441
    monitor-exit v14
    :try_end_1e0
    .catchall {:try_start_1b7 .. :try_end_1e0} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1443
    .end local v19    # "permissionHasGids":Z
    .restart local v15    # "permissionHasGids":Z
    :cond_1e4
    move/from16 v19, v15

    .end local v15    # "permissionHasGids":Z
    .restart local v19    # "permissionHasGids":Z
    if-nez p3, :cond_20f

    and-int/lit8 v13, v6, 0x4

    if-eqz v13, :cond_20f

    .line 1444
    :try_start_1ec
    const-string v10, "PermissionManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Cannot grant policy fixed permission "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " for package "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1446
    monitor-exit v14
    :try_end_20b
    .catchall {:try_start_1ec .. :try_end_20b} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1449
    :cond_20f
    :try_start_20f
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isHardRestricted()Z

    move-result v13

    if-eqz v13, :cond_23c

    and-int/lit16 v13, v6, 0x3800

    if-nez v13, :cond_23c

    .line 1451
    const-string v10, "PermissionManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Cannot grant hard restricted non-exempt permission "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " for package "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1453
    monitor-exit v14
    :try_end_238
    .catchall {:try_start_20f .. :try_end_238} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1456
    :cond_23c
    :try_start_23c
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isSoftRestricted()Z

    move-result v13

    if-eqz v13, :cond_267

    if-nez v3, :cond_267

    .line 1457
    const-string v10, "PermissionManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Cannot grant soft restricted permission "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " for package "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1459
    monitor-exit v14
    :try_end_263
    .catchall {:try_start_23c .. :try_end_263} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1462
    :cond_267
    :try_start_267
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isDevelopment()Z

    move-result v13

    if-nez v13, :cond_273

    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRole()Z

    move-result v13

    if-eqz v13, :cond_274

    :cond_273
    goto :goto_2c1

    .line 1471
    :cond_274
    invoke-interface {v2, v11}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v13

    invoke-interface {v13}, Lcom/android/server/pm/pkg/PackageUserState;->isInstantApp()Z

    move-result v13

    if-eqz v13, :cond_284

    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isInstant()Z

    move-result v13

    if-eqz v13, :cond_285

    :cond_284
    goto :goto_2a4

    .line 1472
    :cond_285
    new-instance v10, Ljava/lang/SecurityException;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Cannot grant non-ephemeral permission "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " for package "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v10, v13}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v3    # "mayGrantSoftRestrictedPermission":Z
    .end local v16    # "isRolePermission":Z
    .end local v17    # "isSoftRestrictedPermission":Z
    .end local v18    # "mayGrantRolePermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "callingUid":I
    .end local p5    # "userId":I
    .end local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v10

    .line 1476
    .restart local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v3    # "mayGrantSoftRestrictedPermission":Z
    .restart local v16    # "isRolePermission":Z
    .restart local v17    # "isSoftRestrictedPermission":Z
    .restart local v18    # "mayGrantRolePermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "callingUid":I
    .restart local p5    # "userId":I
    .restart local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :goto_2a4
    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v13

    if-ge v13, v10, :cond_2b6

    .line 1477
    const-string v10, "PermissionManager"

    const-string v13, "Cannot grant runtime permission to a legacy app"

    invoke-static {v10, v13}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1478
    monitor-exit v14
    :try_end_2b2
    .catchall {:try_start_267 .. :try_end_2b2} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1481
    :cond_2b6
    :try_start_2b6
    invoke-virtual {v5, v0}, Lcom/android/server/pm/permission/UidPermissionState;->grantPermission(Lcom/android/server/pm/permission/Permission;)Z

    move-result v10

    if-nez v10, :cond_2cc

    .line 1482
    monitor-exit v14
    :try_end_2bd
    .catchall {:try_start_2b6 .. :try_end_2bd} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1467
    :goto_2c1
    :try_start_2c1
    invoke-virtual {v5, v0}, Lcom/android/server/pm/permission/UidPermissionState;->grantPermission(Lcom/android/server/pm/permission/Permission;)Z

    move-result v10

    if-nez v10, :cond_2cc

    .line 1468
    monitor-exit v14
    :try_end_2c8
    .catchall {:try_start_2c1 .. :try_end_2c8} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1485
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v5    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v6    # "flags":I
    :cond_2cc
    :try_start_2cc
    monitor-exit v14
    :try_end_2cd
    .catchall {:try_start_2cc .. :try_end_2cd} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1487
    if-eqz v4, :cond_2d7

    .line 1488
    const/16 v0, 0x4db

    invoke-direct {v7, v0, v9, v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->logPermission(ILjava/lang/String;Ljava/lang/String;)V

    .line 1492
    :cond_2d7
    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v0

    invoke-static {v11, v0}, Landroid/os/UserHandle;->getUid(II)I

    move-result v0

    .line 1493
    .local v0, "uid":I
    if-eqz v12, :cond_2f7

    .line 1494
    if-eqz v4, :cond_2e7

    .line 1495
    invoke-virtual {v12, v0, v11}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onPermissionGranted(II)V

    goto :goto_2ea

    .line 1497
    :cond_2e7
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onInstallPermissionGranted()V

    .line 1499
    :goto_2ea
    if-eqz v19, :cond_2f7

    .line 1500
    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v5

    invoke-static {v5}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v5

    invoke-virtual {v12, v5, v11}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onGidsChanged(II)V

    .line 1503
    :cond_2f7
    return-void

    .line 1485
    .end local v0    # "uid":I
    .end local v4    # "isRuntimePermission":Z
    .end local v16    # "isRolePermission":Z
    .end local v17    # "isSoftRestrictedPermission":Z
    .end local v18    # "mayGrantRolePermission":Z
    .end local v19    # "permissionHasGids":Z
    .local v5, "isRolePermission":Z
    .local v6, "isSoftRestrictedPermission":Z
    .restart local v13    # "mayGrantRolePermission":Z
    :catchall_2f8
    move-exception v0

    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v13

    .end local v5    # "isRolePermission":Z
    .end local v6    # "isSoftRestrictedPermission":Z
    .end local v13    # "mayGrantRolePermission":Z
    .restart local v16    # "isRolePermission":Z
    .restart local v17    # "isSoftRestrictedPermission":Z
    .restart local v18    # "mayGrantRolePermission":Z
    goto :goto_31d

    .line 1400
    .end local v16    # "isRolePermission":Z
    .end local v17    # "isSoftRestrictedPermission":Z
    .end local v18    # "mayGrantRolePermission":Z
    .local v0, "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v5    # "isRolePermission":Z
    .restart local v6    # "isSoftRestrictedPermission":Z
    .restart local v13    # "mayGrantRolePermission":Z
    :cond_300
    move/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v13

    .end local v5    # "isRolePermission":Z
    .end local v6    # "isSoftRestrictedPermission":Z
    .end local v13    # "mayGrantRolePermission":Z
    .restart local v16    # "isRolePermission":Z
    .restart local v17    # "isSoftRestrictedPermission":Z
    .restart local v18    # "mayGrantRolePermission":Z
    :try_start_306
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown permission: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v3    # "mayGrantSoftRestrictedPermission":Z
    .end local v16    # "isRolePermission":Z
    .end local v17    # "isSoftRestrictedPermission":Z
    .end local v18    # "mayGrantRolePermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "callingUid":I
    .end local p5    # "userId":I
    .end local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v4

    .line 1485
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v3    # "mayGrantSoftRestrictedPermission":Z
    .restart local v16    # "isRolePermission":Z
    .restart local v17    # "isSoftRestrictedPermission":Z
    .restart local v18    # "mayGrantRolePermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "callingUid":I
    .restart local p5    # "userId":I
    .restart local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :goto_31d
    monitor-exit v14
    :try_end_31e
    .catchall {:try_start_306 .. :try_end_31e} :catchall_166

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 1386
    .end local v3    # "mayGrantSoftRestrictedPermission":Z
    .end local v16    # "isRolePermission":Z
    .end local v17    # "isSoftRestrictedPermission":Z
    .end local v18    # "mayGrantRolePermission":Z
    :catchall_322
    move-exception v0

    goto :goto_33b

    .line 1382
    .local v0, "permission":Lcom/android/server/pm/permission/Permission;
    :cond_324
    :try_start_324
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown permission: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "callingUid":I
    .end local p5    # "userId":I
    .end local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v3

    .line 1386
    .end local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    .restart local v1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v2    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "callingUid":I
    .restart local p5    # "userId":I
    .restart local p6    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :goto_33b
    monitor-exit v4
    :try_end_33c
    .catchall {:try_start_324 .. :try_end_33c} :catchall_322

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 1374
    :cond_340
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown package: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1369
    :goto_357
    const-string v0, "PermissionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown package: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1370
    return-void
.end method

.method private handleAppIdMigration(Lcom/android/server/pm/pkg/AndroidPackage;I)V
    .registers 23
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "previousAppId"    # I

    .line 4900
    move-object/from16 v1, p0

    move/from16 v2, p2

    iget-object v0, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 4901
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v3

    .line 4903
    .local v3, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->hasSharedUser()Z

    move-result v0

    const/4 v4, 0x0

    if-eqz v0, :cond_da

    .line 4910
    iget-object v5, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v5

    .line 4911
    :try_start_1b
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllUserIds()[I

    move-result-object v0

    array-length v6, v0

    :goto_20
    if-ge v4, v6, :cond_ce

    aget v7, v0, v4

    .line 4912
    .local v7, "userId":I
    iget-object v8, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;

    invoke-virtual {v8, v7}, Lcom/android/server/pm/permission/DevicePermissionState;->getOrCreateUserState(I)Lcom/android/server/pm/permission/UserPermissionState;

    move-result-object v8

    .line 4915
    .local v8, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    invoke-virtual {v8, v2}, Lcom/android/server/pm/permission/UserPermissionState;->getUidState(I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v9

    .line 4916
    .local v9, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v9, :cond_36

    .line 4917
    move-object/from16 v16, v0

    move/from16 v17, v6

    goto/16 :goto_c6

    .line 4921
    :cond_36
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v10

    invoke-virtual {v8, v10}, Lcom/android/server/pm/permission/UserPermissionState;->getUidState(I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v10

    .line 4922
    .local v10, "sharedUidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v10, :cond_54

    .line 4924
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v11

    invoke-virtual {v8, v11, v9}, Lcom/android/server/pm/permission/UserPermissionState;->createUidStateWithExisting(ILcom/android/server/pm/permission/UidPermissionState;)Lcom/android/server/pm/permission/UidPermissionState;

    move-object/from16 v16, v0

    move/from16 v17, v6

    move/from16 v18, v7

    move-object/from16 v19, v9

    goto/16 :goto_c3

    .line 4949
    .end local v7    # "userId":I
    .end local v8    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "sharedUidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_51
    move-exception v0

    goto/16 :goto_d5

    .line 4926
    .restart local v7    # "userId":I
    .restart local v8    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "sharedUidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_54
    invoke-virtual {v9}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionStates()Ljava/util/List;

    move-result-object v11

    .line 4927
    .local v11, "states":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/PermissionState;>;"
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    .line 4928
    .local v12, "count":I
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_5d
    if-ge v13, v12, :cond_bb

    .line 4929
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/pm/permission/PermissionState;

    .line 4930
    .local v14, "srcState":Lcom/android/server/pm/permission/PermissionState;
    nop

    .line 4931
    invoke-virtual {v14}, Lcom/android/server/pm/permission/PermissionState;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v15}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionState(Ljava/lang/String;)Lcom/android/server/pm/permission/PermissionState;

    move-result-object v15

    .line 4932
    .local v15, "destState":Lcom/android/server/pm/permission/PermissionState;
    if-eqz v15, :cond_99

    .line 4934
    nop

    .line 4935
    move-object/from16 v16, v0

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v0

    invoke-direct {v1, v0, v14, v15}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mergePermissionState(ILcom/android/server/pm/permission/PermissionState;Lcom/android/server/pm/permission/PermissionState;)Landroid/util/Pair;

    move-result-object v0

    .line 4936
    .local v0, "newState":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Integer;>;"
    move/from16 v17, v6

    invoke-virtual {v14}, Lcom/android/server/pm/permission/PermissionState;->getPermission()Lcom/android/server/pm/permission/Permission;

    move-result-object v6

    move/from16 v18, v7

    .end local v7    # "userId":I
    .local v18, "userId":I
    iget-object v7, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Boolean;

    .line 4937
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    move-object/from16 v19, v9

    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v19, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    iget-object v9, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 4936
    invoke-virtual {v10, v6, v7, v9}, Lcom/android/server/pm/permission/UidPermissionState;->putPermissionState(Lcom/android/server/pm/permission/Permission;ZI)V

    .line 4938
    .end local v0    # "newState":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Integer;>;"
    goto :goto_b0

    .line 4940
    .end local v18    # "userId":I
    .end local v19    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v7    # "userId":I
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_99
    move-object/from16 v16, v0

    move/from16 v17, v6

    move/from16 v18, v7

    move-object/from16 v19, v9

    .end local v7    # "userId":I
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v18    # "userId":I
    .restart local v19    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    invoke-virtual {v14}, Lcom/android/server/pm/permission/PermissionState;->getPermission()Lcom/android/server/pm/permission/Permission;

    move-result-object v0

    .line 4941
    invoke-virtual {v14}, Lcom/android/server/pm/permission/PermissionState;->isGranted()Z

    move-result v6

    invoke-virtual {v14}, Lcom/android/server/pm/permission/PermissionState;->getFlags()I

    move-result v7

    .line 4940
    invoke-virtual {v10, v0, v6, v7}, Lcom/android/server/pm/permission/UidPermissionState;->putPermissionState(Lcom/android/server/pm/permission/Permission;ZI)V

    .line 4928
    .end local v14    # "srcState":Lcom/android/server/pm/permission/PermissionState;
    .end local v15    # "destState":Lcom/android/server/pm/permission/PermissionState;
    :goto_b0
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, v16

    move/from16 v6, v17

    move/from16 v7, v18

    move-object/from16 v9, v19

    goto :goto_5d

    .end local v18    # "userId":I
    .end local v19    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v7    # "userId":I
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_bb
    move-object/from16 v16, v0

    move/from16 v17, v6

    move/from16 v18, v7

    move-object/from16 v19, v9

    .line 4947
    .end local v7    # "userId":I
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v11    # "states":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/PermissionState;>;"
    .end local v12    # "count":I
    .end local v13    # "i":I
    .restart local v18    # "userId":I
    .restart local v19    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :goto_c3
    invoke-virtual {v8, v2}, Lcom/android/server/pm/permission/UserPermissionState;->removeUidState(I)V

    .line 4911
    .end local v8    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v10    # "sharedUidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v18    # "userId":I
    .end local v19    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :goto_c6
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, v16

    move/from16 v6, v17

    goto/16 :goto_20

    .line 4949
    :cond_ce
    monitor-exit v5
    :try_end_cf
    .catchall {:try_start_1b .. :try_end_cf} :catchall_51

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    move-object/from16 v11, p1

    goto :goto_12f

    :goto_d5
    :try_start_d5
    monitor-exit v5
    :try_end_d6
    .catchall {:try_start_d5 .. :try_end_d6} :catchall_51

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 4959
    :cond_da
    iget-object v0, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 4960
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManagerInternal;->getPackagesForAppId(I)Ljava/util/List;

    move-result-object v5

    .line 4962
    .local v5, "origSharedUserPackages":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    iget-object v6, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v6

    .line 4963
    :try_start_e6
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllUserIds()[I

    move-result-object v0

    array-length v7, v0

    :goto_eb
    if-ge v4, v7, :cond_129

    aget v8, v0, v4

    .line 4965
    .local v8, "userId":I
    iget-object v9, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;

    invoke-virtual {v9, v8}, Lcom/android/server/pm/permission/DevicePermissionState;->getUserState(I)Lcom/android/server/pm/permission/UserPermissionState;

    move-result-object v9

    .line 4966
    .local v9, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    if-nez v9, :cond_fa

    .line 4967
    move-object/from16 v11, p1

    goto :goto_124

    .line 4969
    :cond_fa
    invoke-virtual {v9, v2}, Lcom/android/server/pm/permission/UserPermissionState;->getUidState(I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v10

    .line 4970
    .local v10, "prevUidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v10, :cond_103

    .line 4971
    move-object/from16 v11, p1

    goto :goto_124

    .line 4975
    :cond_103
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v11

    invoke-virtual {v9, v11, v10}, Lcom/android/server/pm/permission/UserPermissionState;->createUidStateWithExisting(ILcom/android/server/pm/permission/UidPermissionState;)Lcom/android/server/pm/permission/UidPermissionState;

    .line 4979
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_11f

    .line 4980
    nop

    .line 4981
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v11

    .line 4980
    invoke-direct {v1, v2, v11, v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->removeUidStateAndResetPackageInstallPermissionsFixed(ILjava/lang/String;I)V
    :try_end_118
    .catchall {:try_start_e6 .. :try_end_118} :catchall_11b

    move-object/from16 v11, p1

    goto :goto_124

    .line 4987
    .end local v8    # "userId":I
    .end local v9    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v10    # "prevUidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_11b
    move-exception v0

    move-object/from16 v11, p1

    goto :goto_130

    .line 4983
    .restart local v8    # "userId":I
    .restart local v9    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v10    # "prevUidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_11f
    move-object/from16 v11, p1

    :try_start_121
    invoke-direct {v1, v11, v2, v5, v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeSharedUserPermissionsForLeavingPackageInternal(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/util/List;I)V

    .line 4963
    .end local v8    # "userId":I
    .end local v9    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v10    # "prevUidState":Lcom/android/server/pm/permission/UidPermissionState;
    :goto_124
    add-int/lit8 v4, v4, 0x1

    goto :goto_eb

    .line 4987
    :catchall_127
    move-exception v0

    goto :goto_130

    :cond_129
    move-object/from16 v11, p1

    monitor-exit v6
    :try_end_12c
    .catchall {:try_start_121 .. :try_end_12c} :catchall_127

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4989
    .end local v5    # "origSharedUserPackages":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    :goto_12f
    return-void

    .line 4987
    .restart local v5    # "origSharedUserPackages":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    :goto_130
    :try_start_130
    monitor-exit v6
    :try_end_131
    .catchall {:try_start_130 .. :try_end_131} :catchall_127

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0
.end method

.method private static hasPermission(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Z
    .registers 6
    .param p0, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p1, "permName"    # Ljava/lang/String;

    .line 4413
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 4414
    return v1

    .line 4417
    :cond_c
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    .local v0, "i":I
    :goto_16
    if-ltz v0, :cond_30

    .line 4418
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/pm/pkg/component/ParsedPermission;

    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 4419
    return v2

    .line 4417
    :cond_2d
    add-int/lit8 v0, v0, -0x1

    goto :goto_16

    :cond_30
    nop

    .line 4422
    .end local v0    # "i":I
    return v1
.end method

.method private inheritPermissionStateToNewImplicitPermissionLocked(Landroid/util/ArraySet;Ljava/lang/String;Lcom/android/server/pm/permission/UidPermissionState;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 12
    .param p1    # Landroid/util/ArraySet;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "newPerm"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "ps"    # Lcom/android/server/pm/permission/UidPermissionState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/permission/UidPermissionState;",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ")V"
        }
    .end annotation

    .line 3072
    .local p1, "sourcePerms":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    invoke-interface {p4}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 3073
    .local v0, "pkgName":Ljava/lang/String;
    const/4 v1, 0x0

    .line 3074
    .local v1, "isGranted":Z
    const/4 v2, 0x0

    .line 3076
    .local v2, "flags":I
    invoke-virtual {p1}, Landroid/util/ArraySet;->size()I

    move-result v3

    .line 3077
    .local v3, "numSourcePerm":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_b
    if-ge v4, v3, :cond_2d

    .line 3078
    invoke-virtual {p1, v4}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 3079
    .local v5, "sourcePerm":Ljava/lang/String;
    invoke-virtual {p3, v5}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionGranted(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_23

    .line 3080
    if-nez v1, :cond_1c

    .line 3081
    const/4 v2, 0x0

    .line 3084
    :cond_1c
    const/4 v1, 0x1

    .line 3085
    invoke-virtual {p3, v5}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionFlags(Ljava/lang/String;)I

    move-result v6

    or-int/2addr v2, v6

    goto :goto_2a

    .line 3087
    :cond_23
    if-nez v1, :cond_2a

    .line 3088
    invoke-virtual {p3, v5}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionFlags(Ljava/lang/String;)I

    move-result v6

    or-int/2addr v2, v6

    .line 3077
    .end local v5    # "sourcePerm":Ljava/lang/String;
    :cond_2a
    :goto_2a
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_2d
    nop

    .line 3093
    .end local v4    # "i":I
    if-eqz v1, :cond_5e

    .line 3094
    sget-boolean v4, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    if-eqz v4, :cond_55

    .line 3095
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " inherits runtime perm grant from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "PermissionManager"

    invoke-static {v5, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3099
    :cond_55
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v4, p2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v4

    invoke-virtual {p3, v4}, Lcom/android/server/pm/permission/UidPermissionState;->grantPermission(Lcom/android/server/pm/permission/Permission;)Z

    .line 3103
    :cond_5e
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v4, p2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v4

    invoke-virtual {p3, v4, v2, v2}, Lcom/android/server/pm/permission/UidPermissionState;->updatePermissionFlags(Lcom/android/server/pm/permission/Permission;II)Z

    .line 3104
    return-void
.end method

.method private static isCompatPlatformPermissionForPackage(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;)Z
    .registers 8
    .param p0, "perm"    # Ljava/lang/String;
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 3241
    const/4 v0, 0x0

    .line 3242
    .local v0, "allowed":Z
    const/4 v1, 0x0

    .local v1, "i":I
    sget-object v2, Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;->COMPAT_PERMS:[Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;

    array-length v2, v2

    .local v2, "size":I
    :goto_5
    if-ge v1, v2, :cond_46

    .line 3243
    sget-object v3, Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;->COMPAT_PERMS:[Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;

    aget-object v3, v3, v1

    .line 3244
    .local v3, "info":Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;
    invoke-virtual {v3}, Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_43

    .line 3245
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v4

    invoke-virtual {v3}, Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;->getSdkVersion()I

    move-result v5

    if-ge v4, v5, :cond_43

    .line 3246
    const/4 v0, 0x1

    .line 3247
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Auto-granting "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " to old pkg "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3248
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3247
    const-string v5, "PermissionManager"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3249
    goto :goto_46

    .line 3242
    .end local v3    # "info":Lcom/android/internal/pm/permission/CompatibilityPermissionInfo;
    :cond_43
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 3252
    .end local v1    # "i":I
    .end local v2    # "size":I
    :cond_46
    :goto_46
    return v0
.end method

.method private isEffectivelyGranted(Lcom/android/server/pm/permission/PermissionState;)Z
    .registers 7
    .param p1, "state"    # Lcom/android/server/pm/permission/PermissionState;

    .line 4738
    invoke-virtual {p1}, Lcom/android/server/pm/permission/PermissionState;->getFlags()I

    move-result v0

    .line 4739
    .local v0, "flags":I
    const v1, 0x10048

    .line 4743
    .local v1, "denyMask":I
    and-int/lit8 v2, v0, 0x10

    const/4 v3, 0x1

    if-eqz v2, :cond_d

    .line 4744
    return v3

    .line 4745
    :cond_d
    and-int/lit8 v2, v0, 0x4

    const/4 v4, 0x0

    if-eqz v2, :cond_1f

    .line 4746
    and-int/lit8 v2, v0, 0x8

    if-nez v2, :cond_1d

    invoke-virtual {p1}, Lcom/android/server/pm/permission/PermissionState;->isGranted()Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_1e

    :cond_1d
    move v3, v4

    :goto_1e
    return v3

    .line 4747
    :cond_1f
    const v2, 0x10048

    and-int/2addr v2, v0

    if-eqz v2, :cond_26

    .line 4748
    return v4

    .line 4750
    :cond_26
    invoke-virtual {p1}, Lcom/android/server/pm/permission/PermissionState;->isGranted()Z

    move-result v2

    return v2
.end method

.method private isPermissionDeclaredByDisabledSystemPkg(Lcom/android/server/pm/permission/Permission;)Z
    .registers 9
    .param p1, "permission"    # Lcom/android/server/pm/permission/Permission;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4143
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 4144
    invoke-virtual {p1}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 4143
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManagerInternal;->getDisabledSystemPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 4145
    .local v0, "disabledSourcePs":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v0, :cond_46

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v1

    if-eqz v1, :cond_46

    .line 4146
    invoke-virtual {p1}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v1

    .line 4147
    .local v1, "permissionName":Ljava/lang/String;
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getPermissions()Ljava/util/List;

    move-result-object v2

    .line 4148
    .local v2, "sourcePerms":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedPermission;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_22
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    nop

    if-eqz v4, :cond_46

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/pm/pkg/component/ParsedPermission;

    .line 4149
    .local v4, "sourcePerm":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_45

    .line 4150
    invoke-virtual {p1}, Lcom/android/server/pm/permission/Permission;->getProtectionLevel()I

    move-result v5

    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getProtectionLevel()I

    move-result v6

    if-ne v5, v6, :cond_45

    .line 4151
    const/4 v3, 0x1

    return v3

    .line 4153
    .end local v4    # "sourcePerm":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    :cond_45
    goto :goto_22

    .line 4155
    .end local v1    # "permissionName":Ljava/lang/String;
    .end local v2    # "sourcePerms":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/pm/pkg/component/ParsedPermission;>;"
    :cond_46
    const/4 v1, 0x0

    return v1
.end method

.method private isPermissionSplitFromNonRuntime(Ljava/lang/String;I)Z
    .registers 11
    .param p1, "permName"    # Ljava/lang/String;
    .param p2, "targetSdk"    # I

    .line 1872
    invoke-direct {p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getSplitPermissionInfos()Ljava/util/List;

    move-result-object v0

    .line 1873
    .local v0, "splitPerms":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 1874
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    const/4 v3, 0x0

    if-ge v2, v1, :cond_4b

    .line 1875
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/permission/PermissionManager$SplitPermissionInfo;

    .line 1876
    .local v4, "splitPerm":Landroid/permission/PermissionManager$SplitPermissionInfo;
    invoke-virtual {v4}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getTargetSdk()I

    move-result v5

    if-ge p2, v5, :cond_48

    .line 1877
    invoke-virtual {v4}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getNewPermissions()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_48

    .line 1878
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v5

    .line 1879
    :try_start_28
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    .line 1880
    invoke-virtual {v4}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getSplitPermission()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v6

    .line 1881
    .local v6, "perm":Lcom/android/server/pm/permission/Permission;
    if-eqz v6, :cond_3e

    invoke-virtual {v6}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v7

    if-nez v7, :cond_3e

    const/4 v3, 0x1

    goto :goto_3e

    .line 1882
    .end local v6    # "perm":Lcom/android/server/pm/permission/Permission;
    :catchall_3c
    move-exception v3

    goto :goto_43

    .line 1881
    .restart local v6    # "perm":Lcom/android/server/pm/permission/Permission;
    :cond_3e
    :goto_3e
    monitor-exit v5
    :try_end_3f
    .catchall {:try_start_28 .. :try_end_3f} :catchall_3c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v3

    .line 1882
    .end local v6    # "perm":Lcom/android/server/pm/permission/Permission;
    :goto_43
    :try_start_43
    monitor-exit v5
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_3c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3

    .line 1874
    .end local v4    # "splitPerm":Landroid/permission/PermissionManager$SplitPermissionInfo;
    :cond_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_4b
    nop

    .line 1885
    .end local v2    # "i":I
    return v3
.end method

.method private isPermissionsReviewRequiredInternal(Ljava/lang/String;I)Z
    .registers 10
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 3575
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    .line 3576
    .local v0, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 3577
    return v1

    .line 3581
    :cond_a
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v2

    const/16 v3, 0x17

    if-lt v2, v3, :cond_13

    .line 3582
    return v1

    .line 3586
    :cond_13
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 3587
    :try_start_19
    invoke-direct {p0, v0, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v3

    .line 3588
    .local v3, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v3, :cond_48

    .line 3589
    const-string v4, "PermissionManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Missing permissions state for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " and user "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3591
    monitor-exit v2
    :try_end_42
    .catchall {:try_start_19 .. :try_end_42} :catchall_46

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v1

    .line 3594
    .end local v3    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_46
    move-exception v1

    goto :goto_51

    .line 3593
    .restart local v3    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_48
    :try_start_48
    invoke-virtual {v3}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionsReviewRequired()Z

    move-result v1

    monitor-exit v2
    :try_end_4d
    .catchall {:try_start_48 .. :try_end_4d} :catchall_46

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v1

    .line 3594
    .end local v3    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :goto_51
    :try_start_51
    monitor-exit v2
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_46

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private static isProfileOwner(I)Z
    .registers 4
    .param p0, "uid"    # I

    .line 3564
    const-class v0, Landroid/app/admin/DevicePolicyManagerInternal;

    .line 3565
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManagerInternal;

    .line 3567
    .local v0, "dpmInternal":Landroid/app/admin/DevicePolicyManagerInternal;
    const/4 v1, 0x0

    if-eqz v0, :cond_19

    .line 3568
    invoke-virtual {v0, p0}, Landroid/app/admin/DevicePolicyManagerInternal;->isActiveProfileOwner(I)Z

    move-result v2

    if-nez v2, :cond_17

    invoke-virtual {v0, p0}, Landroid/app/admin/DevicePolicyManagerInternal;->isActiveDeviceOwner(I)Z

    move-result v2

    if-eqz v2, :cond_18

    :cond_17
    const/4 v1, 0x1

    :cond_18
    return v1

    .line 3570
    :cond_19
    return v1
.end method

.method private static killUid(IILjava/lang/String;)V
    .registers 7
    .param p0, "appId"    # I
    .param p1, "userId"    # I
    .param p2, "reason"    # Ljava/lang/String;

    .line 489
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 491
    .local v0, "identity":J
    :try_start_4
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v2
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_e

    .line 492
    .local v2, "am":Landroid/app/IActivityManager;
    if-eqz v2, :cond_11

    .line 494
    :try_start_a
    invoke-interface {v2, p0, p1, p2}, Landroid/app/IActivityManager;->killUidForPermissionChange(IILjava/lang/String;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_d} :catch_10
    .catchall {:try_start_a .. :try_end_d} :catchall_e

    .line 497
    goto :goto_11

    .line 500
    .end local v2    # "am":Landroid/app/IActivityManager;
    :catchall_e
    move-exception v2

    goto :goto_16

    .line 495
    .restart local v2    # "am":Landroid/app/IActivityManager;
    :catch_10
    move-exception v3

    .line 500
    .end local v2    # "am":Landroid/app/IActivityManager;
    :cond_11
    :goto_11
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 501
    nop

    .line 502
    return-void

    .line 500
    :goto_16
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 501
    throw v2
.end method

.method private synthetic lambda$getAllPermissionGroups$0(IILandroid/content/pm/PermissionGroupInfo;)Z
    .registers 7
    .param p1, "callingUid"    # I
    .param p2, "callingUserId"    # I
    .param p3, "it"    # Landroid/content/pm/PermissionGroupInfo;

    .line 533
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    iget-object v1, p3, Landroid/content/pm/PermissionGroupInfo;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, p2, v2}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v0

    return v0
.end method

.method private synthetic lambda$getGrantedPermissionsInternal$8(ILcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)Z
    .registers 8
    .param p1, "userId"    # I
    .param p2, "ps"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p3, "permissionName"    # Ljava/lang/String;

    .line 2472
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v0, p3}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v0

    .line 2473
    .local v0, "permission":Lcom/android/server/pm/permission/Permission;
    const/4 v1, 0x1

    if-nez v0, :cond_a

    .line 2474
    return v1

    .line 2476
    :cond_a
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isInstant()Z

    move-result v2

    if-nez v2, :cond_2a

    .line 2477
    nop

    .line 2478
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v2

    .line 2477
    invoke-static {p1, v2}, Landroid/os/UserHandle;->getUid(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "140256621"

    filled-new-array {v3, v2, p3}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x534e4554

    invoke-static {v3, v2}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 2479
    return v1

    .line 2481
    :cond_2a
    const/4 v1, 0x0

    return v1
.end method

.method private synthetic lambda$grantRequestedPermissionsInternal$9(Ljava/lang/String;II)V
    .registers 6
    .param p1, "appOp"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "mode"    # I

    .line 3661
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 3662
    .local v0, "appOpsManager":Landroid/app/AppOpsManager;
    invoke-virtual {v0, p1, p2, p3}, Landroid/app/AppOpsManager;->setUidMode(Ljava/lang/String;II)V

    .line 3663
    return-void
.end method

.method private synthetic lambda$onPackageAddedInternal$17(ZLcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/util/List;)V
    .registers 6
    .param p1, "hasOldPkg"    # Z
    .param p2, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p3, "oldPkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p4, "hasPermissionDefinitionChanges"    # Z
    .param p5, "permissionsWithChangedDefinition"    # Ljava/util/List;

    .line 4702
    if-eqz p1, :cond_b

    .line 4703
    invoke-direct {p0, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeRuntimePermissionsIfGroupChangedInternal(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 4704
    invoke-direct {p0, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeStoragePermissionsIfScopeExpandedInternal(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 4705
    invoke-direct {p0, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeSystemAlertWindowIfUpgradedPast23(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 4707
    :cond_b
    if-eqz p4, :cond_10

    .line 4708
    invoke-direct {p0, p5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeRuntimePermissionsIfPermissionDefinitionChangedInternal(Ljava/util/List;)V

    .line 4711
    :cond_10
    return-void
.end method

.method private synthetic lambda$onSystemReady$14(I)V
    .registers 4
    .param p1, "userId"    # I

    .line 4381
    sget-object v0, Landroid/os/storage/StorageManager;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updateAllPermissions(Ljava/lang/String;Z)V

    return-void
.end method

.method private synthetic lambda$queryPermissionsByGroup$1(IILandroid/content/pm/PermissionInfo;)Z
    .registers 7
    .param p1, "callingUid"    # I
    .param p2, "callingUserId"    # I
    .param p3, "it"    # Landroid/content/pm/PermissionInfo;

    .line 638
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    iget-object v1, p3, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, p2, v2}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v0

    return v0
.end method

.method private synthetic lambda$readLegacyPermissionStateTEMP$15([ILcom/android/server/pm/pkg/PackageStateInternal;)V
    .registers 12
    .param p1, "userIds"    # [I
    .param p2, "ps"    # Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 4480
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v0

    .line 4482
    .local v0, "appId":I
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->hasSharedUser()Z

    move-result v1

    if-eqz v1, :cond_32

    .line 4483
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getSharedUserAppId()I

    move-result v1

    .line 4484
    .local v1, "sharedUserId":I
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v2, v1}, Landroid/content/pm/PackageManagerInternal;->getSharedUserApi(I)Lcom/android/server/pm/pkg/SharedUserApi;

    move-result-object v2

    .line 4485
    .local v2, "sharedUserApi":Lcom/android/server/pm/pkg/SharedUserApi;
    if-nez v2, :cond_2d

    .line 4486
    const-string v3, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Missing shared user Api for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 4487
    return-void

    .line 4489
    :cond_2d
    invoke-interface {v2}, Lcom/android/server/pm/pkg/SharedUserApi;->getSharedUserLegacyPermissionState()Lcom/android/server/pm/permission/LegacyPermissionState;

    move-result-object v1

    .line 4490
    .end local v2    # "sharedUserApi":Lcom/android/server/pm/pkg/SharedUserApi;
    .local v1, "legacyState":Lcom/android/server/pm/permission/LegacyPermissionState;
    goto :goto_36

    .line 4491
    .end local v1    # "legacyState":Lcom/android/server/pm/permission/LegacyPermissionState;
    :cond_32
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getLegacyPermissionState()Lcom/android/server/pm/permission/LegacyPermissionState;

    move-result-object v1

    .line 4493
    .restart local v1    # "legacyState":Lcom/android/server/pm/permission/LegacyPermissionState;
    :goto_36
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 4494
    :try_start_3c
    array-length v3, p1

    const/4 v4, 0x0

    :goto_3e
    if-ge v4, v3, :cond_6e

    aget v5, p1, v4

    .line 4495
    .local v5, "userId":I
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;

    invoke-virtual {v6, v5}, Lcom/android/server/pm/permission/DevicePermissionState;->getOrCreateUserState(I)Lcom/android/server/pm/permission/UserPermissionState;

    move-result-object v6

    .line 4497
    .local v6, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 4498
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isInstallPermissionsFixed()Z

    move-result v8

    .line 4497
    invoke-virtual {v6, v7, v8}, Lcom/android/server/pm/permission/UserPermissionState;->setInstallPermissionsFixed(Ljava/lang/String;Z)V

    .line 4499
    invoke-virtual {v6, v0}, Lcom/android/server/pm/permission/UserPermissionState;->getOrCreateUidState(I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v7

    .line 4500
    .local v7, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    invoke-virtual {v7}, Lcom/android/server/pm/permission/UidPermissionState;->reset()V

    .line 4501
    invoke-virtual {v1, v5}, Lcom/android/server/pm/permission/LegacyPermissionState;->isMissing(I)Z

    move-result v8

    invoke-virtual {v7, v8}, Lcom/android/server/pm/permission/UidPermissionState;->setMissing(Z)V

    .line 4502
    nop

    .line 4503
    invoke-virtual {v1, v5}, Lcom/android/server/pm/permission/LegacyPermissionState;->getPermissionStates(I)Ljava/util/Collection;

    move-result-object v8

    .line 4502
    invoke-direct {p0, v7, v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->readLegacyPermissionStatesLocked(Lcom/android/server/pm/permission/UidPermissionState;Ljava/util/Collection;)V

    .line 4494
    .end local v5    # "userId":I
    .end local v6    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v7    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    add-int/lit8 v4, v4, 0x1

    goto :goto_3e

    .line 4505
    :catchall_6c
    move-exception v3

    goto :goto_73

    :cond_6e
    monitor-exit v2
    :try_end_6f
    .catchall {:try_start_3c .. :try_end_6f} :catchall_6c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4506
    return-void

    .line 4505
    :goto_73
    :try_start_73
    monitor-exit v2
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_6c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3
.end method

.method private synthetic lambda$resetRuntimePermissionsInternal$3(ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 4
    .param p1, "userId"    # I
    .param p2, "delayingPermCallback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    .param p3, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 1741
    invoke-direct {p0, p3, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->resetRuntimePermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    return-void
.end method

.method private static synthetic lambda$resetRuntimePermissionsInternal$4(II)V
    .registers 4
    .param p0, "revocationUID"    # I
    .param p1, "revocationUserId"    # I

    .line 1760
    invoke-static {p0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    const-string/jumbo v1, "permissions revoked"

    invoke-static {v0, p1, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->killUid(IILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$restoreDelayedRuntimePermissions$5(ILjava/lang/Boolean;)V
    .registers 6
    .param p1, "userId"    # I
    .param p2, "hasMoreBackup"    # Ljava/lang/Boolean;

    .line 2055
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2056
    return-void

    .line 2058
    :cond_7
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 2059
    :try_start_d
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mHasNoDelayedPermBackup:Landroid/util/SparseBooleanArray;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2060
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_18

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2061
    return-void

    .line 2060
    :catchall_18
    move-exception v1

    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private synthetic lambda$revokeRuntimePermissionsIfGroupChangedInternal$6([ILjava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;Ljava/lang/String;ILcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 26
    .param p1, "userIds"    # [I
    .param p2, "permissionName"    # Ljava/lang/String;
    .param p3, "newPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p4, "oldPermissionGroupName"    # Ljava/lang/String;
    .param p5, "newPermissionGroupName"    # Ljava/lang/String;
    .param p6, "callingUid"    # I
    .param p7, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 2206
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    invoke-interface/range {p7 .. p7}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v12

    .line 2207
    .local v12, "packageName":Ljava/lang/String;
    array-length v13, v10

    const/4 v0, 0x0

    move v14, v0

    :goto_d
    if-ge v14, v13, :cond_91

    aget v15, v10, v14

    .line 2208
    .local v15, "userId":I
    nop

    .line 2209
    invoke-direct {v9, v12, v11, v15}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v16

    .line 2210
    .local v16, "permissionState":I
    if-nez v16, :cond_8d

    .line 2211
    nop

    .line 2212
    invoke-interface/range {p3 .. p3}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Revoking permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " from package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " as the group changed from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v8, p4

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, p5

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "72710897"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 2211
    const v1, 0x534e4554

    invoke-static {v1, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 2219
    :try_start_5a
    iget-object v0, v9, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    const/4 v4, 0x0

    const/16 v17, 0x0

    move-object/from16 v1, p0

    move-object v2, v12

    move-object/from16 v3, p2

    move/from16 v5, p6

    move v6, v15

    move-object/from16 v7, v17

    move-object v8, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    :try_end_6d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5a .. :try_end_6d} :catch_6e

    .line 2225
    goto :goto_8d

    .line 2222
    :catch_6e
    move-exception v0

    .line 2223
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not revoke "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PermissionManager"

    invoke-static {v2, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2207
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    .end local v15    # "userId":I
    .end local v16    # "permissionState":I
    :cond_8d
    :goto_8d
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_d

    .line 2228
    :cond_91
    return-void
.end method

.method private synthetic lambda$revokeRuntimePermissionsIfPermissionDefinitionChangedInternal$7([ILjava/lang/String;ZILcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 28
    .param p1, "userIds"    # [I
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "isInternalPermission"    # Z
    .param p4, "callingUid"    # I
    .param p5, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 2257
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    invoke-interface/range {p5 .. p5}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v12

    .line 2258
    .local v12, "packageName":Ljava/lang/String;
    invoke-interface/range {p5 .. p5}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v13

    .line 2259
    .local v13, "appId":I
    const/16 v0, 0x2710

    if-ge v13, v0, :cond_13

    .line 2261
    return-void

    .line 2263
    :cond_13
    array-length v14, v10

    const/4 v0, 0x0

    move v15, v0

    :goto_16
    if-ge v15, v14, :cond_110

    aget v8, v10, v15

    .line 2264
    .local v8, "userId":I
    invoke-direct {v9, v12, v11, v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v16

    .line 2266
    .local v16, "permissionState":I
    const-string v0, "default:0"

    invoke-virtual {v9, v12, v11, v0, v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v17

    .line 2268
    .local v17, "flags":I
    const v18, 0x8034

    .line 2272
    .local v18, "flagMask":I
    if-nez v16, :cond_10a

    const v0, 0x8034

    and-int v0, v17, v0

    if-nez v0, :cond_10a

    .line 2274
    invoke-static {v8, v13}, Landroid/os/UserHandle;->getUid(II)I

    move-result v19

    .line 2275
    .local v19, "uid":I
    const v0, 0x534e4554

    const-string v1, " due to definition change"

    const-string v2, " from package "

    const-string v3, "Revoking permission "

    if-eqz p3, :cond_65

    .line 2276
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "195338390"

    filled-new-array {v6, v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    goto :goto_af

    .line 2280
    :cond_65
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "154505240"

    filled-new-array {v6, v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 2283
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "168319670"

    filled-new-array {v6, v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 2287
    :goto_af
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v7, "PermissionManager"

    invoke-static {v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2290
    :try_start_cc
    iget-object v0, v9, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :try_end_ce
    .catch Ljava/lang/Exception; {:try_start_cc .. :try_end_ce} :catch_e6

    const/4 v4, 0x0

    const/16 v20, 0x0

    move-object/from16 v1, p0

    move-object v2, v12

    move-object/from16 v3, p2

    move/from16 v5, p4

    move v6, v8

    move-object/from16 v21, v7

    move-object/from16 v7, v20

    move/from16 v20, v8

    .end local v8    # "userId":I
    .local v20, "userId":I
    move-object v8, v0

    :try_start_e0
    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    :try_end_e3
    .catch Ljava/lang/Exception; {:try_start_e0 .. :try_end_e3} :catch_e4

    .line 2295
    goto :goto_10c

    .line 2292
    :catch_e4
    move-exception v0

    goto :goto_eb

    .end local v20    # "userId":I
    .restart local v8    # "userId":I
    :catch_e6
    move-exception v0

    move-object/from16 v21, v7

    move/from16 v20, v8

    .line 2293
    .end local v8    # "userId":I
    .local v0, "e":Ljava/lang/Exception;
    .restart local v20    # "userId":I
    :goto_eb
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not revoke "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, v21

    invoke-static {v2, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_10c

    .line 2272
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v19    # "uid":I
    .end local v20    # "userId":I
    .restart local v8    # "userId":I
    :cond_10a
    move/from16 v20, v8

    .line 2263
    .end local v8    # "userId":I
    .end local v16    # "permissionState":I
    .end local v17    # "flags":I
    .end local v18    # "flagMask":I
    :goto_10c
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_16

    .line 2298
    :cond_110
    return-void
.end method

.method private static synthetic lambda$revokeSharedUserPermissionsForLeavingPackageInternal$10(I)V
    .registers 3
    .param p0, "appId"    # I

    .line 3873
    const/4 v0, -0x1

    const-string/jumbo v1, "permission grant or revoke changed gids"

    invoke-static {p0, v0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->killUid(IILjava/lang/String;)V

    .line 3874
    return-void
.end method

.method private synthetic lambda$updatePermissionFlagsForAllApps$2(I[ZIILcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 11
    .param p1, "userId"    # I
    .param p2, "changed"    # [Z
    .param p3, "effectiveFlagMask"    # I
    .param p4, "effectiveFlagValues"    # I
    .param p5, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 910
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 911
    :try_start_6
    invoke-direct {p0, p5, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v1

    .line 912
    .local v1, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v1, :cond_35

    .line 913
    const-string v2, "PermissionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing permissions state for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 914
    invoke-interface {p5}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " and user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 913
    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 916
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_6 .. :try_end_2f} :catchall_33

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 920
    .end local v1    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_33
    move-exception v1

    goto :goto_4d

    .line 918
    .restart local v1    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_35
    const/4 v2, 0x0

    :try_start_36
    aget-boolean v3, p2, v2

    invoke-virtual {v1, p3, p4}, Lcom/android/server/pm/permission/UidPermissionState;->updatePermissionFlagsForAllPermissions(II)Z

    move-result v4

    or-int/2addr v3, v4

    aput-boolean v3, p2, v2

    .line 920
    .end local v1    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_33

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 921
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mOnPermissionChangeListeners:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;

    invoke-interface {p5}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;->onPermissionsChanged(I)V

    .line 922
    return-void

    .line 920
    :goto_4d
    :try_start_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_33

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private synthetic lambda$updatePermissionSourcePackage$12(Lcom/android/server/pm/permission/Permission;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 11
    .param p1, "bp"    # Lcom/android/server/pm/permission/Permission;
    .param p2, "userId"    # I
    .param p3, "callback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    .param p4, "p"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 4099
    invoke-interface {p4}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 4100
    invoke-virtual {p1}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v2

    .line 4099
    const/4 v3, 0x1

    move-object v0, p0

    move v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokePermissionFromPackageForUser(Ljava/lang/String;Ljava/lang/String;ZILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    return-void
.end method

.method private synthetic lambda$updatePermissionSourcePackage$13(Lcom/android/server/pm/permission/Permission;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 12
    .param p1, "bp"    # Lcom/android/server/pm/permission/Permission;
    .param p2, "p"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 4104
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v0

    .line 4105
    .local v0, "userIds":[I
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 4106
    :try_start_c
    array-length v2, v0

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v2, :cond_47

    aget v4, v0, v3

    .line 4107
    .local v4, "userId":I
    invoke-direct {p0, p2, v4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v5

    .line 4109
    .local v5, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v5, :cond_3d

    .line 4110
    const-string v6, "PermissionManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Missing permissions state for "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4111
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " and user "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 4110
    invoke-static {v6, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4112
    goto :goto_44

    .line 4116
    .end local v4    # "userId":I
    .end local v5    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_3b
    move-exception v2

    goto :goto_4c

    .line 4114
    .restart local v4    # "userId":I
    .restart local v5    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_3d
    invoke-virtual {p1}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/pm/permission/UidPermissionState;->removePermissionState(Ljava/lang/String;)Z

    .line 4106
    .end local v4    # "userId":I
    .end local v5    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :goto_44
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 4116
    :cond_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_c .. :try_end_48} :catchall_3b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4117
    return-void

    .line 4116
    :goto_4c
    :try_start_4c
    monitor-exit v1
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_3b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method private synthetic lambda$updatePermissions$11(Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;Ljava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 15
    .param p1, "changingPkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "replaceAll"    # Z
    .param p3, "replaceVolumeUuid"    # Ljava/lang/String;
    .param p4, "changingPkgName"    # Ljava/lang/String;
    .param p5, "callback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    .param p6, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 4025
    if-ne p6, p1, :cond_3

    .line 4026
    return-void

    .line 4029
    :cond_3
    invoke-static {p6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getVolumeUuidForPackage(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v0

    .line 4030
    .local v0, "volumeUuid":Ljava/lang/String;
    if-eqz p2, :cond_12

    invoke-static {p3, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 v1, 0x1

    :goto_10
    move v4, v1

    goto :goto_14

    :cond_12
    const/4 v1, 0x0

    goto :goto_10

    .line 4031
    .local v4, "replace":Z
    :goto_14
    const/4 v7, -0x1

    move-object v2, p0

    move-object v3, p6

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v2 .. v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->restorePermissionState(Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;I)V

    .line 4033
    return-void
.end method

.method private synthetic lambda$writeLegacyPermissionStateTEMP$16([ILcom/android/server/pm/PackageSetting;)V
    .registers 20
    .param p1, "userIds"    # [I
    .param p2, "ps"    # Lcom/android/server/pm/PackageSetting;

    .line 4531
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Lcom/android/server/pm/PackageSetting;->setInstallPermissionsFixed(Z)Lcom/android/server/pm/PackageSetting;

    .line 4533
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/PackageSetting;->hasSharedUser()Z

    move-result v4

    if-eqz v4, :cond_38

    .line 4534
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/PackageSetting;->getSharedUserAppId()I

    move-result v4

    .line 4535
    .local v4, "sharedUserId":I
    iget-object v5, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v5, v4}, Landroid/content/pm/PackageManagerInternal;->getSharedUserApi(I)Lcom/android/server/pm/pkg/SharedUserApi;

    move-result-object v5

    .line 4536
    .local v5, "sharedUserApi":Lcom/android/server/pm/pkg/SharedUserApi;
    if-nez v5, :cond_33

    .line 4537
    const-string v0, "PermissionManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Missing shared user Api for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 4538
    return-void

    .line 4540
    :cond_33
    invoke-interface {v5}, Lcom/android/server/pm/pkg/SharedUserApi;->getSharedUserLegacyPermissionState()Lcom/android/server/pm/permission/LegacyPermissionState;

    move-result-object v4

    .line 4541
    .end local v5    # "sharedUserApi":Lcom/android/server/pm/pkg/SharedUserApi;
    .local v4, "legacyState":Lcom/android/server/pm/permission/LegacyPermissionState;
    goto :goto_3c

    .line 4542
    .end local v4    # "legacyState":Lcom/android/server/pm/permission/LegacyPermissionState;
    :cond_38
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/PackageSetting;->getLegacyPermissionState()Lcom/android/server/pm/permission/LegacyPermissionState;

    move-result-object v4

    .line 4544
    .restart local v4    # "legacyState":Lcom/android/server/pm/permission/LegacyPermissionState;
    :goto_3c
    invoke-virtual {v4}, Lcom/android/server/pm/permission/LegacyPermissionState;->reset()V

    .line 4545
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v5

    .line 4547
    .local v5, "appId":I
    iget-object v6, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v6

    .line 4548
    :try_start_49
    array-length v7, v2

    :goto_4a
    if-ge v0, v7, :cond_104

    aget v8, v2, v0

    .line 4549
    .local v8, "userId":I
    iget-object v9, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;

    invoke-virtual {v9, v8}, Lcom/android/server/pm/permission/DevicePermissionState;->getUserState(I)Lcom/android/server/pm/permission/UserPermissionState;

    move-result-object v9
    :try_end_54
    .catchall {:try_start_49 .. :try_end_54} :catchall_f2

    .line 4550
    .local v9, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    if-nez v9, :cond_75

    .line 4551
    :try_start_56
    const-string v10, "PermissionManager"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Missing user state for "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6c
    .catchall {:try_start_56 .. :try_end_6c} :catchall_70

    .line 4552
    move/from16 v16, v5

    goto/16 :goto_f8

    .line 4579
    .end local v8    # "userId":I
    .end local v9    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_70
    move-exception v0

    move/from16 v16, v5

    goto/16 :goto_10b

    .line 4555
    .restart local v8    # "userId":I
    .restart local v9    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_75
    :try_start_75
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/android/server/pm/permission/UserPermissionState;->areInstallPermissionsFixed(Ljava/lang/String;)Z

    move-result v10
    :try_end_7d
    .catchall {:try_start_75 .. :try_end_7d} :catchall_f2

    if-eqz v10, :cond_83

    .line 4556
    const/4 v10, 0x1

    :try_start_80
    invoke-virtual {v3, v10}, Lcom/android/server/pm/PackageSetting;->setInstallPermissionsFixed(Z)Lcom/android/server/pm/PackageSetting;
    :try_end_83
    .catchall {:try_start_80 .. :try_end_83} :catchall_70

    .line 4559
    :cond_83
    :try_start_83
    invoke-virtual {v9, v5}, Lcom/android/server/pm/permission/UserPermissionState;->getUidState(I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v10
    :try_end_87
    .catchall {:try_start_83 .. :try_end_87} :catchall_f2

    .line 4560
    .local v10, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v10, :cond_ae

    .line 4561
    :try_start_89
    const-string v11, "PermissionManager"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Missing permission state for "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " and user "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ab
    .catchall {:try_start_89 .. :try_end_ab} :catchall_70

    .line 4563
    move/from16 v16, v5

    goto :goto_f8

    .line 4566
    :cond_ae
    :try_start_ae
    invoke-virtual {v10}, Lcom/android/server/pm/permission/UidPermissionState;->isMissing()Z

    move-result v11

    invoke-virtual {v4, v11, v8}, Lcom/android/server/pm/permission/LegacyPermissionState;->setMissing(ZI)V

    .line 4567
    invoke-virtual {v10}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionStates()Ljava/util/List;

    move-result-object v11

    .line 4568
    .local v11, "permissionStates":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/PermissionState;>;"
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    .line 4569
    .local v12, "permissionStatesSize":I
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_be
    if-ge v13, v12, :cond_f6

    .line 4570
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/pm/permission/PermissionState;

    .line 4572
    .local v14, "permissionState":Lcom/android/server/pm/permission/PermissionState;
    new-instance v15, Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;

    .line 4573
    invoke-virtual {v14}, Lcom/android/server/pm/permission/PermissionState;->getName()Ljava/lang/String;

    move-result-object v1

    .line 4574
    invoke-virtual {v14}, Lcom/android/server/pm/permission/PermissionState;->getPermission()Lcom/android/server/pm/permission/Permission;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v2

    .line 4575
    invoke-virtual {v14}, Lcom/android/server/pm/permission/PermissionState;->isGranted()Z

    move-result v3
    :try_end_d8
    .catchall {:try_start_ae .. :try_end_d8} :catchall_f2

    move/from16 v16, v5

    .end local v5    # "appId":I
    .local v16, "appId":I
    :try_start_da
    invoke-virtual {v14}, Lcom/android/server/pm/permission/PermissionState;->getFlags()I

    move-result v5

    invoke-direct {v15, v1, v2, v3, v5}, Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;-><init>(Ljava/lang/String;ZZI)V

    move-object v1, v15

    .line 4576
    .local v1, "legacyPermissionState":Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;
    invoke-virtual {v4, v1, v8}, Lcom/android/server/pm/permission/LegacyPermissionState;->putPermissionState(Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;I)V

    .line 4569
    .end local v1    # "legacyPermissionState":Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;
    .end local v14    # "permissionState":Lcom/android/server/pm/permission/PermissionState;
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v5, v16

    goto :goto_be

    .line 4579
    .end local v8    # "userId":I
    .end local v9    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v10    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v11    # "permissionStates":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/PermissionState;>;"
    .end local v12    # "permissionStatesSize":I
    .end local v13    # "i":I
    :catchall_f0
    move-exception v0

    goto :goto_10b

    .end local v16    # "appId":I
    .restart local v5    # "appId":I
    :catchall_f2
    move-exception v0

    move/from16 v16, v5

    .end local v5    # "appId":I
    .restart local v16    # "appId":I
    goto :goto_10b

    .line 4569
    .end local v16    # "appId":I
    .restart local v5    # "appId":I
    .restart local v8    # "userId":I
    .restart local v9    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v10    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v11    # "permissionStates":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/PermissionState;>;"
    .restart local v12    # "permissionStatesSize":I
    .restart local v13    # "i":I
    :cond_f6
    move/from16 v16, v5

    .line 4548
    .end local v5    # "appId":I
    .end local v8    # "userId":I
    .end local v9    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v10    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v11    # "permissionStates":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/PermissionState;>;"
    .end local v12    # "permissionStatesSize":I
    .end local v13    # "i":I
    .restart local v16    # "appId":I
    :goto_f8
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v5, v16

    goto/16 :goto_4a

    .line 4579
    .end local v16    # "appId":I
    .restart local v5    # "appId":I
    :cond_104
    move/from16 v16, v5

    .end local v5    # "appId":I
    .restart local v16    # "appId":I
    monitor-exit v6
    :try_end_107
    .catchall {:try_start_da .. :try_end_107} :catchall_f0

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4580
    return-void

    .line 4579
    :goto_10b
    :try_start_10b
    monitor-exit v6
    :try_end_10c
    .catchall {:try_start_10b .. :try_end_10c} :catchall_f0

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0
.end method

.method private logPermission(ILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "action"    # I
    .param p2, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4433
    new-instance v0, Landroid/metrics/LogMaker;

    invoke-direct {v0, p1}, Landroid/metrics/LogMaker;-><init>(I)V

    .line 4434
    .local v0, "log":Landroid/metrics/LogMaker;
    invoke-virtual {v0, p3}, Landroid/metrics/LogMaker;->setPackageName(Ljava/lang/String;)Landroid/metrics/LogMaker;

    .line 4435
    const/16 v1, 0x4d9

    invoke-virtual {v0, v1, p2}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    .line 4437
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mMetricsLogger:Lcom/android/internal/logging/MetricsLogger;

    invoke-virtual {v1, v0}, Lcom/android/internal/logging/MetricsLogger;->write(Landroid/metrics/LogMaker;)V

    .line 4438
    return-void
.end method

.method private mayManageRolePermission(I)Z
    .registers 6
    .param p1, "uid"    # I

    .line 1661
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1662
    .local v0, "packageManager":Landroid/content/pm/PackageManager;
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v1

    .line 1663
    .local v1, "packageNames":[Ljava/lang/String;
    if-nez v1, :cond_e

    .line 1664
    const/4 v2, 0x0

    return v2

    .line 1666
    :cond_e
    nop

    .line 1667
    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getPermissionControllerPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1668
    .local v2, "permissionControllerPackageName":Ljava/lang/String;
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    return v3
.end method

.method private mergePermissionState(ILcom/android/server/pm/permission/PermissionState;Lcom/android/server/pm/permission/PermissionState;)Landroid/util/Pair;
    .registers 21
    .param p1, "appId"    # I
    .param p2, "srcState"    # Lcom/android/server/pm/permission/PermissionState;
    .param p3, "destState"    # Lcom/android/server/pm/permission/PermissionState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/android/server/pm/permission/PermissionState;",
            "Lcom/android/server/pm/permission/PermissionState;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 4764
    move-object/from16 v0, p0

    const v1, 0x80003

    .line 4768
    .local v1, "userSettableMask":I
    const v2, 0x8020

    .line 4771
    .local v2, "defaultGrantMask":I
    const/16 v3, 0x14

    .line 4774
    .local v3, "priorityFixedMask":I
    const v4, 0x8034

    .line 4776
    .local v4, "priorityMask":I
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/pm/permission/PermissionState;->getFlags()I

    move-result v5

    .line 4777
    .local v5, "destFlags":I
    move-object/from16 v6, p3

    invoke-direct {v0, v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->isEffectivelyGranted(Lcom/android/server/pm/permission/PermissionState;)Z

    move-result v7

    .line 4779
    .local v7, "destIsGranted":Z
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/permission/PermissionState;->getFlags()I

    move-result v8

    .line 4780
    .local v8, "srcFlags":I
    move-object/from16 v9, p2

    invoke-direct {v0, v9}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->isEffectivelyGranted(Lcom/android/server/pm/permission/PermissionState;)Z

    move-result v10

    .line 4782
    .local v10, "srcIsGranted":Z
    or-int v11, v5, v8

    .line 4786
    .local v11, "combinedFlags":I
    const/4 v12, 0x0

    .line 4790
    .local v12, "newFlags":I
    const v13, 0x80003

    and-int/2addr v13, v5

    or-int/2addr v12, v13

    .line 4793
    and-int/lit16 v13, v11, 0x3800

    or-int/2addr v12, v13

    .line 4795
    and-int/lit16 v13, v12, 0x3800

    if-nez v13, :cond_32

    .line 4796
    or-int/lit16 v12, v12, 0x4000

    .line 4800
    :cond_32
    const v13, 0x8034

    and-int v14, v11, v13

    or-int/2addr v12, v14

    .line 4803
    and-int v14, v11, v13

    if-nez v14, :cond_3f

    .line 4804
    and-int/lit16 v14, v11, 0x80

    or-int/2addr v12, v14

    .line 4808
    :cond_3f
    and-int/lit8 v14, v12, 0x14

    if-nez v14, :cond_60

    .line 4809
    const v14, 0x88023

    and-int/2addr v14, v12

    nop

    if-nez v14, :cond_5a

    sget-object v14, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NOTIFICATION_PERMISSIONS:Ljava/util/List;

    .line 4810
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/permission/PermissionState;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v14, v15}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5a

    .line 4813
    and-int/lit8 v13, v11, 0x40

    or-int/2addr v12, v13

    goto :goto_60

    .line 4814
    :cond_5a
    and-int/2addr v13, v12

    if-nez v13, :cond_60

    .line 4816
    and-int/lit8 v13, v5, 0x40

    or-int/2addr v12, v13

    .line 4823
    :cond_60
    :goto_60
    and-int/lit8 v13, v12, 0x10

    if-eqz v13, :cond_66

    .line 4824
    const/4 v13, 0x1

    .local v13, "effectivelyGranted":Z
    goto :goto_a9

    .line 4825
    .end local v13    # "effectivelyGranted":Z
    :cond_66
    and-int/lit8 v13, v5, 0x4

    if-eqz v13, :cond_6c

    .line 4827
    move v13, v7

    .restart local v13    # "effectivelyGranted":Z
    goto :goto_a9

    .line 4828
    .end local v13    # "effectivelyGranted":Z
    :cond_6c
    and-int/lit8 v13, v8, 0x4

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-eqz v13, :cond_7e

    .line 4829
    if-nez v7, :cond_76

    if-eqz v10, :cond_77

    :cond_76
    goto :goto_78

    :cond_77
    move v14, v15

    :goto_78
    move v13, v14

    .line 4832
    .restart local v13    # "effectivelyGranted":Z
    if-eq v7, v10, :cond_a9

    .line 4833
    and-int/lit8 v12, v12, -0x5

    goto :goto_a9

    .line 4835
    .end local v13    # "effectivelyGranted":Z
    :cond_7e
    const v13, 0x8020

    and-int v16, v5, v13

    if-eqz v16, :cond_87

    .line 4841
    move v13, v7

    .restart local v13    # "effectivelyGranted":Z
    goto :goto_a9

    .line 4842
    .end local v13    # "effectivelyGranted":Z
    :cond_87
    and-int/2addr v13, v8

    if-eqz v13, :cond_92

    .line 4843
    if-nez v7, :cond_8e

    if-eqz v10, :cond_8f

    :cond_8e
    goto :goto_90

    :cond_8f
    move v14, v15

    :goto_90
    move v13, v14

    .restart local v13    # "effectivelyGranted":Z
    goto :goto_a9

    .line 4844
    .end local v13    # "effectivelyGranted":Z
    :cond_92
    and-int/lit16 v13, v5, 0x80

    if-eqz v13, :cond_98

    .line 4847
    move v13, v7

    .restart local v13    # "effectivelyGranted":Z
    goto :goto_a9

    .line 4848
    .end local v13    # "effectivelyGranted":Z
    :cond_98
    and-int/lit16 v13, v8, 0x80

    if-eqz v13, :cond_a8

    .line 4849
    if-nez v7, :cond_a0

    if-eqz v10, :cond_a1

    :cond_a0
    goto :goto_a2

    :cond_a1
    move v14, v15

    :goto_a2
    move v13, v14

    .line 4852
    .restart local v13    # "effectivelyGranted":Z
    if-eqz v7, :cond_a9

    .line 4853
    and-int/lit16 v12, v12, -0x81

    goto :goto_a9

    .line 4857
    .end local v13    # "effectivelyGranted":Z
    :cond_a8
    move v13, v7

    .line 4862
    .restart local v13    # "effectivelyGranted":Z
    :cond_a9
    :goto_a9
    if-nez v13, :cond_b2

    .line 4864
    const/high16 v14, 0x20000

    and-int/2addr v14, v11

    or-int/2addr v12, v14

    .line 4867
    and-int/lit16 v12, v12, -0x81

    goto :goto_b4

    .line 4870
    :cond_b2
    and-int/lit8 v12, v12, -0x41

    .line 4873
    :goto_b4
    if-eq v13, v7, :cond_ba

    .line 4875
    const v14, -0x80004

    and-int/2addr v12, v14

    .line 4880
    :cond_ba
    if-nez v13, :cond_d4

    .line 4881
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/permission/PermissionState;->getName()Ljava/lang/String;

    move-result-object v14

    iget-object v15, v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 4882
    move/from16 v16, v1

    move/from16 v1, p1

    .end local v1    # "userSettableMask":I
    .local v16, "userSettableMask":I
    invoke-virtual {v15, v1}, Landroid/content/pm/PackageManagerInternal;->getUidTargetSdkVersion(I)I

    move-result v15

    .line 4880
    invoke-direct {v0, v14, v15}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->isPermissionSplitFromNonRuntime(Ljava/lang/String;I)Z

    move-result v14

    if-eqz v14, :cond_d8

    .line 4885
    or-int/lit8 v12, v12, 0x8

    .line 4886
    const/4 v14, 0x1

    .local v14, "newGrantState":Z
    goto :goto_d9

    .line 4880
    .end local v14    # "newGrantState":Z
    .end local v16    # "userSettableMask":I
    .restart local v1    # "userSettableMask":I
    :cond_d4
    move/from16 v16, v1

    move/from16 v1, p1

    .line 4890
    .end local v1    # "userSettableMask":I
    .restart local v16    # "userSettableMask":I
    :cond_d8
    move v14, v13

    .line 4893
    .restart local v14    # "newGrantState":Z
    :goto_d9
    new-instance v15, Landroid/util/Pair;

    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v15, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v15
.end method

.method private onPackageAddedInternal(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;ZLcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 16
    .param p1, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "isInstantApp"    # Z
    .param p4, "oldPkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 4659
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getAdoptPermissions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_65

    .line 4662
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getAdoptPermissions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_14
    if-ltz v0, :cond_65

    .line 4663
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getAdoptPermissions()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 4664
    .local v2, "origName":Ljava/lang/String;
    invoke-direct {p0, v2, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->canAdoptPermissionsInternal(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v3

    if-eqz v3, :cond_62

    .line 4665
    const-string v3, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Adopting permissions from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4666
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 4665
    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4667
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v3

    .line 4668
    :try_start_4e
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Lcom/android/server/pm/permission/PermissionRegistry;->transferPermissions(Ljava/lang/String;Ljava/lang/String;)V

    .line 4669
    monitor-exit v3
    :try_end_58
    .catchall {:try_start_4e .. :try_end_58} :catchall_5c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto :goto_62

    :catchall_5c
    move-exception v1

    :try_start_5d
    monitor-exit v3
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1

    .line 4662
    .end local v2    # "origName":Ljava/lang/String;
    :cond_62
    :goto_62
    add-int/lit8 v0, v0, -0x1

    goto :goto_14

    .line 4675
    .end local v0    # "i":I
    :cond_65
    if-eqz p3, :cond_87

    .line 4676
    const-string v0, "PermissionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Permission groups from package "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ignored: instant apps cannot define new permission groups."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8a

    .line 4679
    :cond_87
    invoke-direct {p0, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->addAllPermissionGroupsInternal(Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 4686
    :goto_8a
    if-eqz p3, :cond_ad

    .line 4687
    const/4 v0, 0x0

    .line 4688
    .local v0, "permissionsWithChangedDefinition":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v2, "PermissionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Permissions from package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ignored: instant apps cannot define new permissions."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b1

    .line 4691
    .end local v0    # "permissionsWithChangedDefinition":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_ad
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->addAllPermissionsInternal(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object v0

    .line 4694
    .restart local v0    # "permissionsWithChangedDefinition":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_b1
    if-eqz p4, :cond_b5

    move v2, v1

    goto :goto_b6

    :cond_b5
    const/4 v2, 0x0

    :goto_b6
    move v9, v2

    .line 4695
    .local v9, "hasOldPkg":Z
    nop

    .line 4696
    invoke-static {v0}, Lcom/android/internal/util/CollectionUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v2

    xor-int/2addr v1, v2

    .line 4697
    .local v1, "hasPermissionDefinitionChanges":Z
    if-nez v9, :cond_c1

    if-eqz v1, :cond_d0

    .line 4701
    :cond_c1
    new-instance v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda7;

    move-object v2, v10

    move-object v3, p0

    move v4, v9

    move-object v5, p2

    move-object v6, p4

    move v7, v1

    move-object v8, v0

    invoke-direct/range {v2 .. v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;ZLcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/util/List;)V

    invoke-static {v10}, Landroid/os/AsyncTask;->execute(Ljava/lang/Runnable;)V

    .line 4713
    :cond_d0
    return-void
.end method

.method private onPackageInstalledInternal(Lcom/android/server/pm/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;[I)V
    .registers 10
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "previousAppId"    # I
    .param p3, "params"    # Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userIds"    # [I

    .line 4994
    const/4 v0, -0x1

    if-eq p2, v0, :cond_6

    .line 4995
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->handleAppIdMigration(Lcom/android/server/pm/pkg/AndroidPackage;I)V

    .line 4997
    :cond_6
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updatePermissions(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 4998
    array-length v0, p4

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v0, :cond_26

    aget v2, p4, v1

    .line 4999
    .local v2, "userId":I
    nop

    .line 5000
    invoke-virtual {p3}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;->getAllowlistedRestrictedPermissions()Ljava/util/List;

    move-result-object v3

    .line 4999
    const/4 v4, 0x2

    invoke-direct {p0, p1, v3, v4, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->addAllowlistedRestrictedPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;II)V

    .line 5002
    invoke-virtual {p3}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;->getPermissionStates()Landroid/util/ArrayMap;

    move-result-object v3

    invoke-direct {p0, p1, v3, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->grantRequestedPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;Landroid/util/ArrayMap;I)V

    .line 4998
    .end local v2    # "userId":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 5004
    :cond_26
    return-void
.end method

.method private onPackageRemovedInternal(Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 2
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 5021
    invoke-direct {p0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->removeAllPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 5022
    return-void
.end method

.method private onPackageUninstalledInternal(Ljava/lang/String;ILcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;[I)V
    .registers 11
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "appId"    # I
    .param p3, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "userIds"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/android/server/pm/pkg/PackageState;",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "Ljava/util/List<",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ">;[I)V"
        }
    .end annotation

    .line 5031
    .local p5, "sharedUserPkgs":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    invoke-interface {p3}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    if-eqz p4, :cond_1d

    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 5035
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 5039
    array-length v0, p6

    :goto_12
    if-ge v1, v0, :cond_1c

    aget v2, p6, v1

    .line 5040
    .local v2, "userId":I
    invoke-direct {p0, p4, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->resetRuntimePermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;I)V

    .line 5039
    .end local v2    # "userId":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 5042
    :cond_1c
    return-void

    .line 5044
    :cond_1d
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updatePermissions(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 5045
    array-length v0, p6

    :goto_22
    if-ge v1, v0, :cond_36

    aget v2, p6, v1

    .line 5046
    .restart local v2    # "userId":I
    invoke-interface {p5}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_30

    .line 5047
    invoke-direct {p0, p2, p1, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->removeUidStateAndResetPackageInstallPermissionsFixed(ILjava/lang/String;I)V

    goto :goto_33

    .line 5054
    :cond_30
    invoke-direct {p0, p4, p2, p5, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeSharedUserPermissionsForLeavingPackageInternal(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/util/List;I)V

    .line 5045
    .end local v2    # "userId":I
    :goto_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 5058
    :cond_36
    return-void
.end method

.method private readLegacyPermissionStatesLocked(Lcom/android/server/pm/permission/UidPermissionState;Ljava/util/Collection;)V
    .registers 9
    .param p1, "uidState"    # Lcom/android/server/pm/permission/UidPermissionState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/Collection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/permission/UidPermissionState;",
            "Ljava/util/Collection<",
            "Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;",
            ">;)V"
        }
    .end annotation

    .line 4512
    .local p2, "permissionStates":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;>;"
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;

    .line 4513
    .local v1, "permissionState":Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;
    invoke-virtual {v1}, Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;->getName()Ljava/lang/String;

    move-result-object v2

    .line 4514
    .local v2, "permissionName":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v3, v2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v3

    .line 4515
    .local v3, "permission":Lcom/android/server/pm/permission/Permission;
    if-nez v3, :cond_33

    .line 4516
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown permission: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "PermissionManager"

    invoke-static {v5, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4517
    goto :goto_4

    .line 4519
    :cond_33
    invoke-virtual {v1}, Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;->isGranted()Z

    move-result v4

    .line 4520
    invoke-virtual {v1}, Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;->getFlags()I

    move-result v5

    .line 4519
    invoke-virtual {p1, v3, v4, v5}, Lcom/android/server/pm/permission/UidPermissionState;->putPermissionState(Lcom/android/server/pm/permission/Permission;ZI)V

    .line 4521
    .end local v1    # "permissionState":Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;
    .end local v2    # "permissionName":Ljava/lang/String;
    .end local v3    # "permission":Lcom/android/server/pm/permission/Permission;
    goto :goto_4

    .line 4522
    :cond_3f
    return-void
.end method

.method private removeAllPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 11
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2398
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 2399
    :try_start_6
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v1

    .line 2400
    .local v1, "n":I
    const/4 v2, 0x0

    .line 2401
    .local v2, "r":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_10
    if-ge v3, v1, :cond_74

    .line 2402
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/pm/pkg/component/ParsedPermission;

    .line 2403
    .local v4, "p":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v5

    .line 2404
    .local v5, "bp":Lcom/android/server/pm/permission/Permission;
    if-nez v5, :cond_37

    .line 2405
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionTree(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v6

    move-object v5, v6

    goto :goto_37

    .line 2438
    .end local v1    # "n":I
    .end local v2    # "r":Ljava/lang/StringBuilder;
    .end local v3    # "i":I
    .end local v4    # "p":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    .end local v5    # "bp":Lcom/android/server/pm/permission/Permission;
    :catchall_34
    move-exception v1

    goto/16 :goto_df

    .line 2407
    .restart local v1    # "n":I
    .restart local v2    # "r":Ljava/lang/StringBuilder;
    .restart local v3    # "i":I
    .restart local v4    # "p":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    .restart local v5    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_37
    :goto_37
    if-eqz v5, :cond_5e

    invoke-virtual {v5, v4}, Lcom/android/server/pm/permission/Permission;->isPermission(Lcom/android/internal/pm/pkg/component/ParsedPermission;)Z

    move-result v6

    if-eqz v6, :cond_5e

    .line 2408
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lcom/android/server/pm/permission/Permission;->setPermissionInfo(Landroid/content/pm/PermissionInfo;)V

    .line 2409
    sget-boolean v6, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v6, :cond_5e

    .line 2410
    if-nez v2, :cond_52

    .line 2411
    new-instance v6, Ljava/lang/StringBuilder;

    const/16 v7, 0x100

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v2, v6

    goto :goto_57

    .line 2413
    :cond_52
    const/16 v6, 0x20

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2415
    :goto_57
    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2418
    :cond_5e
    invoke-static {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermissionUtils;->isAppOp(Lcom/android/internal/pm/pkg/component/ParsedPermission;)Z

    move-result v6

    if-eqz v6, :cond_71

    .line 2420
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lcom/android/server/pm/permission/PermissionRegistry;->removeAppOpPermissionPackage(Ljava/lang/String;Ljava/lang/String;)V

    .line 2401
    .end local v4    # "p":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    .end local v5    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_71
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_74
    nop

    .line 2423
    .end local v3    # "i":I
    if-eqz v2, :cond_91

    .line 2424
    sget-boolean v3, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v3, :cond_91

    const-string v3, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  Permissions: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2427
    :cond_91
    const/4 v2, 0x0

    .line 2428
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_be

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 2429
    .local v4, "permissionName":Ljava/lang/String;
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v5, v4}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v5

    .line 2430
    .local v5, "permission":Lcom/android/server/pm/permission/Permission;
    if-eqz v5, :cond_bd

    invoke-virtual {v5}, Lcom/android/server/pm/permission/Permission;->isAppOp()Z

    move-result v6

    if-eqz v6, :cond_bd

    .line 2431
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    .line 2432
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 2431
    invoke-virtual {v6, v4, v7}, Lcom/android/server/pm/permission/PermissionRegistry;->removeAppOpPermissionPackage(Ljava/lang/String;Ljava/lang/String;)V

    .line 2434
    .end local v4    # "permissionName":Ljava/lang/String;
    .end local v5    # "permission":Lcom/android/server/pm/permission/Permission;
    :cond_bd
    goto :goto_9a

    .line 2435
    :cond_be
    if-eqz v2, :cond_da

    .line 2436
    sget-boolean v3, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v3, :cond_da

    const-string v3, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  Permissions: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2438
    .end local v1    # "n":I
    .end local v2    # "r":Ljava/lang/StringBuilder;
    :cond_da
    monitor-exit v0
    :try_end_db
    .catchall {:try_start_6 .. :try_end_db} :catchall_34

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2439
    return-void

    .line 2438
    :goto_df
    :try_start_df
    monitor-exit v0
    :try_end_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_34

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private removeUidStateAndResetPackageInstallPermissionsFixed(ILjava/lang/String;I)V
    .registers 7
    .param p1, "appId"    # I
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I

    .line 4466
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 4467
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;

    invoke-virtual {v1, p3}, Lcom/android/server/pm/permission/DevicePermissionState;->getUserState(I)Lcom/android/server/pm/permission/UserPermissionState;

    move-result-object v1

    .line 4468
    .local v1, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    if-nez v1, :cond_15

    .line 4469
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_13

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 4473
    .end local v1    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_13
    move-exception v1

    goto :goto_21

    .line 4471
    .restart local v1    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_15
    :try_start_15
    invoke-virtual {v1, p1}, Lcom/android/server/pm/permission/UserPermissionState;->removeUidState(I)V

    .line 4472
    const/4 v2, 0x0

    invoke-virtual {v1, p2, v2}, Lcom/android/server/pm/permission/UserPermissionState;->setInstallPermissionsFixed(Ljava/lang/String;Z)V

    .line 4473
    .end local v1    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_15 .. :try_end_1d} :catchall_13

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4474
    return-void

    .line 4473
    :goto_21
    :try_start_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_13

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method private resetRuntimePermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;I)V
    .registers 16
    .param p1, "filterPkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 1680
    const/4 v0, 0x1

    new-array v7, v0, [Z

    .line 1681
    .local v7, "permissionRemoved":[Z
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    move-object v8, v1

    .line 1682
    .local v8, "revokedPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    new-instance v4, Landroid/util/ArraySet;

    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    .line 1683
    .local v4, "syncUpdatedUsers":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Integer;>;"
    new-instance v5, Landroid/util/ArraySet;

    invoke-direct {v5}, Landroid/util/ArraySet;-><init>()V

    .line 1685
    .local v5, "asyncUpdatedUsers":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Integer;>;"
    new-instance v9, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$2;

    move-object v1, v9

    move-object v2, p0

    move-object v3, v8

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$2;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;Landroid/util/ArraySet;Landroid/util/ArraySet;Landroid/util/ArraySet;[Z)V

    .line 1737
    .local v1, "delayingPermCallback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    if-eqz p1, :cond_22

    .line 1738
    invoke-direct {p0, p1, p2, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->resetRuntimePermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    goto :goto_2c

    .line 1740
    :cond_22
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    new-instance v3, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda15;

    invoke-direct {v3, p0, p2, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManagerInternal;->forEachPackage(Ljava/util/function/Consumer;)V

    .line 1745
    :goto_2c
    const/4 v2, 0x0

    aget-boolean v3, v7, v2

    if-eqz v3, :cond_36

    .line 1746
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    invoke-virtual {v3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onPermissionRemoved()V

    .line 1751
    :cond_36
    invoke-virtual {v8}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_71

    .line 1752
    invoke-virtual {v8}, Landroid/util/ArraySet;->size()I

    move-result v3

    .line 1753
    .local v3, "numRevokedPermissions":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_41
    if-ge v6, v3, :cond_71

    .line 1754
    invoke-virtual {v8, v6}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/android/internal/util/IntPair;->first(J)I

    move-result v9

    .line 1755
    .local v9, "revocationUID":I
    invoke-virtual {v8, v6}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    invoke-static {v10, v11}, Lcom/android/internal/util/IntPair;->second(J)I

    move-result v10

    .line 1757
    .local v10, "revocationUserId":I
    iget-object v11, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mOnPermissionChangeListeners:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;

    invoke-virtual {v11, v9}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;->onPermissionsChanged(I)V

    .line 1760
    iget-object v11, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mHandler:Landroid/os/Handler;

    new-instance v12, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda16;

    invoke-direct {v12, v9, v10}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda16;-><init>(II)V

    invoke-virtual {v11, v12}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1753
    .end local v9    # "revocationUID":I
    .end local v10    # "revocationUserId":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_41

    .line 1765
    .end local v3    # "numRevokedPermissions":I
    .end local v6    # "i":I
    :cond_71
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-static {v4}, Lcom/android/internal/util/ArrayUtils;->convertToIntArray(Landroid/util/ArraySet;)[I

    move-result-object v6

    invoke-virtual {v3, v6, v2}, Landroid/content/pm/PackageManagerInternal;->writePermissionSettings([IZ)V

    .line 1767
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-static {v5}, Lcom/android/internal/util/ArrayUtils;->convertToIntArray(Landroid/util/ArraySet;)[I

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/content/pm/PackageManagerInternal;->writePermissionSettings([IZ)V

    .line 1769
    return-void
.end method

.method private resetRuntimePermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    .registers 26
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "delayingPermCallback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1774
    move-object/from16 v10, p0

    move/from16 v11, p2

    const v12, 0x9004b

    .line 1781
    .local v12, "userSettableMask":I
    const/16 v13, 0x14

    .line 1784
    .local v13, "policyOrSystemFlags":I
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    .line 1785
    .local v14, "packageName":Ljava/lang/String;
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_11f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Ljava/lang/String;

    .line 1786
    .local v15, "permName":Ljava/lang/String;
    iget-boolean v1, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mIsLeanback:Z

    if-eqz v1, :cond_2f

    sget-object v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NOTIFICATION_PERMISSIONS:Ljava/util/List;

    invoke-interface {v1, v15}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 1788
    goto :goto_15

    .line 1791
    :cond_2f
    iget-object v1, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 1792
    :try_start_35
    iget-object v2, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2, v15}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v2

    .line 1793
    .local v2, "permission":Lcom/android/server/pm/permission/Permission;
    if-nez v2, :cond_45

    .line 1794
    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_35 .. :try_end_3e} :catchall_42

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto :goto_15

    .line 1801
    .end local v2    # "permission":Lcom/android/server/pm/permission/Permission;
    :catchall_42
    move-exception v0

    goto/16 :goto_11a

    .line 1797
    .restart local v2    # "permission":Lcom/android/server/pm/permission/Permission;
    :cond_45
    :try_start_45
    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isRemoved()Z

    move-result v3

    if-eqz v3, :cond_50

    .line 1798
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_45 .. :try_end_4c} :catchall_42

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto :goto_15

    .line 1800
    :cond_50
    :try_start_50
    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v3

    move/from16 v16, v3

    .line 1801
    .end local v2    # "permission":Lcom/android/server/pm/permission/Permission;
    .local v16, "isRuntimePermission":Z
    monitor-exit v1
    :try_end_57
    .catchall {:try_start_50 .. :try_end_57} :catchall_42

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1804
    iget-object v1, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 1805
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1804
    invoke-virtual {v1, v2, v11}, Landroid/content/pm/PackageManagerInternal;->getSharedUserPackagesForPackage(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v9

    .line 1806
    .local v9, "pkgNames":[Ljava/lang/String;
    array-length v1, v9

    const/4 v2, 0x0

    if-lez v1, :cond_94

    .line 1807
    const/4 v1, 0x0

    .line 1808
    .local v1, "used":Z
    array-length v3, v9

    move v4, v2

    :goto_6b
    nop

    if-ge v4, v3, :cond_91

    aget-object v5, v9, v4

    .line 1809
    .local v5, "sharedPkgName":Ljava/lang/String;
    iget-object v6, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 1810
    invoke-virtual {v6, v5}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v6

    .line 1811
    .local v6, "sharedPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v6, :cond_8e

    invoke-interface {v6}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8e

    .line 1812
    invoke-interface {v6}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8e

    .line 1813
    const/4 v1, 0x1

    .line 1814
    goto :goto_91

    .line 1808
    .end local v5    # "sharedPkgName":Ljava/lang/String;
    .end local v6    # "sharedPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_8e
    add-int/lit8 v4, v4, 0x1

    goto :goto_6b

    .line 1817
    :cond_91
    :goto_91
    if-eqz v1, :cond_94

    .line 1818
    goto :goto_15

    .line 1822
    .end local v1    # "used":Z
    :cond_94
    nop

    .line 1823
    const/16 v1, 0x3e8

    invoke-direct {v10, v14, v15, v1, v11}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v17

    .line 1828
    .local v17, "oldFlags":I
    iget-object v1, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v14, v3, v4, v11}, Landroid/content/pm/PackageManagerInternal;->getPackageUid(Ljava/lang/String;JI)I

    move-result v8

    .line 1829
    .local v8, "uid":I
    iget-object v1, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, v8}, Landroid/content/pm/PackageManagerInternal;->getUidTargetSdkVersion(I)I

    move-result v7

    .line 1830
    .local v7, "targetSdk":I
    const/16 v1, 0x17

    if-ge v7, v1, :cond_b2

    if-eqz v16, :cond_b2

    .line 1831
    const/16 v2, 0x48

    goto :goto_b3

    .line 1832
    :cond_b2
    nop

    :goto_b3
    move/from16 v18, v2

    .line 1834
    .local v18, "flags":I
    const/16 v6, 0x3e8

    const/16 v19, 0x0

    const v4, 0x9004b

    move-object/from16 v1, p0

    move-object v2, v14

    move-object v3, v15

    move/from16 v5, v18

    move/from16 v20, v7

    .end local v7    # "targetSdk":I
    .local v20, "targetSdk":I
    move/from16 v7, p2

    move/from16 v21, v8

    .end local v8    # "uid":I
    .local v21, "uid":I
    move/from16 v8, v19

    move-object/from16 v19, v9

    .end local v9    # "pkgNames":[Ljava/lang/String;
    .local v19, "pkgNames":[Ljava/lang/String;
    move-object/from16 v9, p3

    invoke-direct/range {v1 .. v9}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updatePermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;IIIIZLcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    .line 1839
    if-nez v16, :cond_d5

    .line 1840
    goto/16 :goto_15

    .line 1844
    :cond_d5
    and-int/lit8 v1, v17, 0x14

    if-eqz v1, :cond_db

    .line 1845
    goto/16 :goto_15

    .line 1849
    :cond_db
    and-int/lit8 v1, v17, 0x20

    if-nez v1, :cond_108

    const v1, 0x8000

    and-int v1, v17, v1

    if-eqz v1, :cond_e9

    move/from16 v9, v20

    goto :goto_10a

    .line 1858
    :cond_e9
    and-int/lit8 v1, v18, 0x40

    if-nez v1, :cond_105

    .line 1859
    move/from16 v9, v20

    .end local v20    # "targetSdk":I
    .local v9, "targetSdk":I
    invoke-direct {v10, v15, v9}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->isPermissionSplitFromNonRuntime(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_118

    .line 1861
    const/16 v5, 0x3e8

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    move-object v2, v14

    move-object v3, v15

    move/from16 v6, p2

    move-object/from16 v8, p3

    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    goto :goto_118

    .line 1858
    .end local v9    # "targetSdk":I
    .restart local v20    # "targetSdk":I
    :cond_105
    move/from16 v9, v20

    .end local v20    # "targetSdk":I
    .restart local v9    # "targetSdk":I
    goto :goto_118

    .line 1849
    .end local v9    # "targetSdk":I
    .restart local v20    # "targetSdk":I
    :cond_108
    move/from16 v9, v20

    .line 1852
    .end local v20    # "targetSdk":I
    .restart local v9    # "targetSdk":I
    :goto_10a
    const/4 v4, 0x0

    const/16 v5, 0x3e8

    move-object/from16 v1, p0

    move-object v2, v14

    move-object v3, v15

    move/from16 v6, p2

    move-object/from16 v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->grantRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    .line 1864
    .end local v9    # "targetSdk":I
    .end local v15    # "permName":Ljava/lang/String;
    .end local v16    # "isRuntimePermission":Z
    .end local v17    # "oldFlags":I
    .end local v18    # "flags":I
    .end local v19    # "pkgNames":[Ljava/lang/String;
    .end local v21    # "uid":I
    :cond_118
    :goto_118
    goto/16 :goto_15

    .line 1801
    .restart local v15    # "permName":Ljava/lang/String;
    :goto_11a
    :try_start_11a
    monitor-exit v1
    :try_end_11b
    .catchall {:try_start_11a .. :try_end_11b} :catchall_42

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 1865
    .end local v15    # "permName":Ljava/lang/String;
    :cond_11f
    return-void
.end method

.method private restorePermissionState(Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;I)V
    .registers 51
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "replace"    # Z
    .param p3, "changingPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "callback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "filterUserId"    # I

    .line 2529
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    move/from16 v13, p5

    iget-object v0, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 2530
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v14

    .line 2531
    .local v14, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v14, :cond_19

    .line 2532
    return-void

    .line 2535
    :cond_19
    const/4 v0, -0x1

    const/4 v15, 0x1

    const/4 v7, 0x0

    if-ne v13, v0, :cond_23

    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllUserIds()[I

    move-result-object v0

    goto :goto_27

    .line 2536
    :cond_23
    new-array v0, v15, [I

    aput v13, v0, v7

    :goto_27
    move-object v6, v0

    .line 2538
    .local v6, "userIds":[I
    const/4 v1, 0x0

    .line 2539
    .local v1, "installPermissionsChanged":Z
    const/4 v2, 0x0

    .line 2540
    .local v2, "runtimePermissionsRevoked":Z
    sget-object v3, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->EMPTY_INT_ARRAY:[I

    .line 2542
    .local v3, "updatedUserIds":[I
    const/4 v0, 0x0

    .line 2543
    .local v0, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .line 2544
    .local v4, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v5, 0x0

    .line 2545
    .local v5, "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    new-instance v16, Landroid/util/ArraySet;

    invoke-direct/range {v16 .. v16}, Landroid/util/ArraySet;-><init>()V

    move-object/from16 v17, v16

    .line 2546
    .local v17, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v16

    .line 2547
    .local v16, "requestedPermissions":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v18

    invoke-interface/range {v18 .. v18}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v18

    move-object v7, v5

    move-object v5, v0

    .end local v0    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v5, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v7, "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_44
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_d0

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v15, v19

    check-cast v15, Ljava/lang/String;

    .line 2549
    .local v15, "permissionName":Ljava/lang/String;
    move/from16 v19, v1

    .end local v1    # "installPermissionsChanged":Z
    .local v19, "installPermissionsChanged":Z
    iget-object v1, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 2550
    :try_start_5a
    iget-object v0, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v0, v15}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v0

    .line 2551
    .local v0, "permission":Lcom/android/server/pm/permission/Permission;
    monitor-exit v1
    :try_end_61
    .catchall {:try_start_5a .. :try_end_61} :catchall_c6

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2552
    if-nez v0, :cond_6a

    .line 2553
    move/from16 v1, v19

    const/4 v15, 0x1

    goto :goto_44

    .line 2555
    :cond_6a
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isPrivileged()Z

    move-result v1

    if-eqz v1, :cond_81

    .line 2556
    invoke-direct {v8, v9, v14, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkPrivilegedPermissionAllowlist(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/permission/Permission;)Z

    move-result v1

    if-eqz v1, :cond_81

    .line 2557
    if-nez v5, :cond_7e

    .line 2558
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    move-object v5, v1

    .line 2560
    :cond_7e
    invoke-virtual {v5, v15}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 2562
    :cond_81
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isSignature()Z

    move-result v1

    if-eqz v1, :cond_a5

    invoke-direct {v8, v9, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->shouldGrantPermissionBySignature(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/permission/Permission;)Z

    move-result v1

    if-nez v1, :cond_96

    .line 2563
    move-object/from16 v1, v17

    .end local v17    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v1, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    invoke-direct {v8, v9, v14, v0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->shouldGrantPermissionByProtectionFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/permission/Permission;Landroid/util/ArraySet;)Z

    move-result v17

    if-eqz v17, :cond_a7

    goto :goto_98

    .line 2562
    .end local v1    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v17    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_96
    move-object/from16 v1, v17

    .line 2565
    .end local v17    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v1    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_98
    if-nez v4, :cond_a1

    .line 2566
    new-instance v17, Landroid/util/ArraySet;

    invoke-direct/range {v17 .. v17}, Landroid/util/ArraySet;-><init>()V

    move-object/from16 v4, v17

    .line 2568
    :cond_a1
    invoke-virtual {v4, v15}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_a7

    .line 2562
    .end local v1    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v17    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_a5
    move-object/from16 v1, v17

    .line 2570
    .end local v17    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v1    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_a7
    :goto_a7
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isInternal()Z

    move-result v17

    if-eqz v17, :cond_bf

    .line 2571
    invoke-direct {v8, v9, v14, v0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->shouldGrantPermissionByProtectionFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/permission/Permission;Landroid/util/ArraySet;)Z

    move-result v17

    if-eqz v17, :cond_bf

    .line 2573
    if-nez v7, :cond_bc

    .line 2574
    new-instance v17, Landroid/util/ArraySet;

    invoke-direct/range {v17 .. v17}, Landroid/util/ArraySet;-><init>()V

    move-object/from16 v7, v17

    .line 2576
    :cond_bc
    invoke-virtual {v7, v15}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 2578
    .end local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    .end local v15    # "permissionName":Ljava/lang/String;
    :cond_bf
    move-object/from16 v17, v1

    move/from16 v1, v19

    const/4 v15, 0x1

    goto/16 :goto_44

    .line 2551
    .end local v1    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v15    # "permissionName":Ljava/lang/String;
    .restart local v17    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_c6
    move-exception v0

    move-object/from16 v13, v17

    .end local v17    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v13, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_c9
    :try_start_c9
    monitor-exit v1
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_ce

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    :catchall_ce
    move-exception v0

    goto :goto_c9

    .line 2580
    .end local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v15    # "permissionName":Ljava/lang/String;
    .end local v19    # "installPermissionsChanged":Z
    .local v1, "installPermissionsChanged":Z
    .restart local v17    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_d0
    move/from16 v19, v1

    move-object/from16 v13, v17

    .end local v1    # "installPermissionsChanged":Z
    .end local v17    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v19    # "installPermissionsChanged":Z
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    move-object v15, v0

    .line 2581
    .local v15, "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    iget-object v0, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPermissionPolicyInternal:Lcom/android/server/policy/PermissionPolicyInternal;

    if-eqz v0, :cond_fe

    .line 2582
    array-length v0, v6

    const/4 v1, 0x0

    :goto_e0
    if-ge v1, v0, :cond_fb

    move/from16 v17, v0

    aget v0, v6, v1

    .line 2583
    .local v0, "userId":I
    move/from16 v18, v2

    .end local v2    # "runtimePermissionsRevoked":Z
    .local v18, "runtimePermissionsRevoked":Z
    iget-object v2, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPermissionPolicyInternal:Lcom/android/server/policy/PermissionPolicyInternal;

    invoke-virtual {v2, v0}, Lcom/android/server/policy/PermissionPolicyInternal;->isInitialized(I)Z

    move-result v2

    if-eqz v2, :cond_f4

    .line 2584
    const/4 v2, 0x1

    invoke-virtual {v15, v0, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2582
    .end local v0    # "userId":I
    :cond_f4
    add-int/lit8 v1, v1, 0x1

    move/from16 v0, v17

    move/from16 v2, v18

    goto :goto_e0

    .end local v18    # "runtimePermissionsRevoked":Z
    .restart local v2    # "runtimePermissionsRevoked":Z
    :cond_fb
    move/from16 v18, v2

    .end local v2    # "runtimePermissionsRevoked":Z
    .restart local v18    # "runtimePermissionsRevoked":Z
    goto :goto_100

    .line 2581
    .end local v18    # "runtimePermissionsRevoked":Z
    .restart local v2    # "runtimePermissionsRevoked":Z
    :cond_fe
    move/from16 v18, v2

    .line 2592
    .end local v2    # "runtimePermissionsRevoked":Z
    .restart local v18    # "runtimePermissionsRevoked":Z
    :goto_100
    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageState;->hasSharedUser()Z

    move-result v0

    if-nez v0, :cond_11b

    .line 2593
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    .line 2594
    .local v0, "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getImplicitPermissions()Ljava/util/Set;

    move-result-object v1

    .line 2595
    .local v1, "uidImplicitPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v2

    move-object v12, v0

    move-object/from16 v23, v1

    move-object/from16 v22, v3

    move-object/from16 v17, v7

    move v7, v2

    .local v2, "uidTargetSdkVersion":I
    goto :goto_179

    .line 2597
    .end local v0    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v1    # "uidImplicitPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v2    # "uidTargetSdkVersion":I
    :cond_11b
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 2598
    .restart local v0    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 2599
    .restart local v1    # "uidImplicitPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    const/16 v2, 0x2710

    .line 2600
    .restart local v2    # "uidTargetSdkVersion":I
    move/from16 v17, v2

    .end local v2    # "uidTargetSdkVersion":I
    .local v17, "uidTargetSdkVersion":I
    iget-object v2, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 2601
    move-object/from16 v22, v3

    .end local v3    # "updatedUserIds":[I
    .local v22, "updatedUserIds":[I
    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageState;->getSharedUserAppId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManagerInternal;->getSharedUserPackages(I)Landroid/util/ArraySet;

    move-result-object v2

    .line 2602
    .local v2, "packages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    move-result v3

    .line 2603
    .local v3, "packagesSize":I
    const/16 v23, 0x0

    move/from16 v12, v17

    move-object/from16 v17, v7

    move/from16 v7, v23

    .local v7, "i":I
    .local v12, "uidTargetSdkVersion":I
    .local v17, "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_141
    if-ge v7, v3, :cond_173

    .line 2604
    nop

    .line 2605
    invoke-virtual {v2, v7}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Lcom/android/server/pm/pkg/PackageStateInternal;

    invoke-interface/range {v23 .. v23}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v23

    .line 2606
    .local v23, "sharedUserPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v23, :cond_153

    .line 2607
    move-object/from16 v24, v2

    goto :goto_16e

    .line 2609
    :cond_153
    nop

    .line 2610
    move-object/from16 v24, v2

    .end local v2    # "packages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .local v24, "packages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    invoke-interface/range {v23 .. v23}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v2

    .line 2609
    invoke-interface {v0, v2}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    .line 2611
    nop

    .line 2612
    invoke-interface/range {v23 .. v23}, Lcom/android/server/pm/pkg/AndroidPackage;->getImplicitPermissions()Ljava/util/Set;

    move-result-object v2

    .line 2611
    invoke-interface {v1, v2}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    .line 2613
    nop

    .line 2614
    invoke-interface/range {v23 .. v23}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v2

    .line 2613
    invoke-static {v12, v2}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 2603
    .end local v23    # "sharedUserPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_16e
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v2, v24

    goto :goto_141

    .end local v24    # "packages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v2    # "packages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    :cond_173
    move-object/from16 v24, v2

    .end local v2    # "packages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v24    # "packages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    move-object/from16 v23, v1

    move v7, v12

    move-object v12, v0

    .line 2618
    .end local v0    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v1    # "uidImplicitPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v3    # "packagesSize":I
    .end local v24    # "packages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .local v7, "uidTargetSdkVersion":I
    .local v12, "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .local v23, "uidImplicitPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    :goto_179
    iget-object v3, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v3

    .line 2619
    :try_start_17f
    array-length v2, v6
    :try_end_180
    .catchall {:try_start_17f .. :try_end_180} :catchall_cba

    move-object/from16 v1, v22

    const/4 v0, 0x0

    .end local v22    # "updatedUserIds":[I
    .local v1, "updatedUserIds":[I
    :goto_183
    if-ge v0, v2, :cond_c7a

    :try_start_185
    aget v22, v6, v0

    move/from16 v24, v22

    .line 2620
    .local v24, "userId":I
    move/from16 v22, v0

    iget-object v0, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;
    :try_end_18d
    .catchall {:try_start_185 .. :try_end_18d} :catchall_c5c

    move-object/from16 v25, v6

    move/from16 v6, v24

    .end local v24    # "userId":I
    .local v6, "userId":I
    .local v25, "userIds":[I
    :try_start_191
    invoke-virtual {v0, v6}, Lcom/android/server/pm/permission/DevicePermissionState;->getOrCreateUserState(I)Lcom/android/server/pm/permission/UserPermissionState;

    move-result-object v0

    .line 2621
    .local v0, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    move/from16 v24, v2

    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/server/pm/permission/UserPermissionState;->getOrCreateUidState(I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v2

    .line 2623
    .local v2, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    invoke-virtual {v2}, Lcom/android/server/pm/permission/UidPermissionState;->isMissing()Z

    move-result v26
    :try_end_1a3
    .catchall {:try_start_191 .. :try_end_1a3} :catchall_c3d

    move-object/from16 v27, v0

    .end local v0    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .local v27, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    if-eqz v26, :cond_27c

    .line 2624
    :try_start_1a7
    invoke-interface {v12}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_1ab
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v28

    if-eqz v28, :cond_26a

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v28

    check-cast v28, Ljava/lang/String;

    move-object/from16 v29, v28

    .line 2625
    .local v29, "permissionName":Ljava/lang/String;
    iget-object v0, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;
    :try_end_1bb
    .catchall {:try_start_1a7 .. :try_end_1bb} :catchall_247

    move-object/from16 v30, v13

    move-object/from16 v13, v29

    .end local v29    # "permissionName":Ljava/lang/String;
    .local v13, "permissionName":Ljava/lang/String;
    .local v30, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :try_start_1bf
    invoke-virtual {v0, v13}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v0

    .line 2626
    .local v0, "permission":Lcom/android/server/pm/permission/Permission;
    if-nez v0, :cond_1c8

    .line 2627
    move-object/from16 v13, v30

    goto :goto_1ab

    .line 2629
    :cond_1c8
    move-object/from16 v29, v13

    .end local v13    # "permissionName":Ljava/lang/String;
    .restart local v29    # "permissionName":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v13
    :try_end_1ce
    .catchall {:try_start_1bf .. :try_end_1ce} :catchall_226

    move-object/from16 v31, v4

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v31, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :try_start_1d0
    const-string v4, "android"

    invoke-static {v13, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_221

    .line 2630
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v4

    if-eqz v4, :cond_221

    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRemoved()Z

    move-result v4

    if-nez v4, :cond_221

    .line 2631
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isHardOrSoftRestricted()Z

    move-result v4

    if-nez v4, :cond_210

    .line 2632
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isImmutablyRestricted()Z

    move-result v4

    if-eqz v4, :cond_215

    goto :goto_210

    .line 2959
    .end local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v6    # "userId":I
    .end local v27    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v29    # "permissionName":Ljava/lang/String;
    :catchall_1f1
    move-exception v0

    move-object/from16 v29, v1

    move-object/from16 v24, v3

    move/from16 v27, v7

    move-object v2, v8

    move v8, v10

    move-object/from16 v32, v12

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v3, p4

    move-object/from16 v31, v5

    move-object/from16 v30, v14

    goto/16 :goto_cd5

    .line 2633
    .restart local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v6    # "userId":I
    .restart local v27    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v29    # "permissionName":Ljava/lang/String;
    :cond_210
    :goto_210
    const/16 v4, 0x2000

    invoke-virtual {v2, v0, v4, v4}, Lcom/android/server/pm/permission/UidPermissionState;->updatePermissionFlags(Lcom/android/server/pm/permission/Permission;II)Z

    .line 2637
    :cond_215
    const/16 v4, 0x17

    if-ge v7, v4, :cond_221

    .line 2638
    const/16 v4, 0x48

    invoke-virtual {v2, v0, v4, v4}, Lcom/android/server/pm/permission/UidPermissionState;->updatePermissionFlags(Lcom/android/server/pm/permission/Permission;II)Z

    .line 2643
    invoke-virtual {v2, v0}, Lcom/android/server/pm/permission/UidPermissionState;->grantPermission(Lcom/android/server/pm/permission/Permission;)Z

    .line 2646
    .end local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    .end local v29    # "permissionName":Ljava/lang/String;
    :cond_221
    move-object/from16 v13, v30

    move-object/from16 v4, v31

    goto :goto_1ab

    .line 2959
    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v6    # "userId":I
    .end local v27    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_226
    move-exception v0

    move-object/from16 v31, v4

    move-object/from16 v29, v1

    move-object/from16 v24, v3

    move/from16 v27, v7

    move-object v2, v8

    move v8, v10

    move-object/from16 v32, v12

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v3, p4

    move-object/from16 v31, v5

    move-object/from16 v30, v14

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v13, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_247
    move-exception v0

    move-object/from16 v31, v4

    move-object/from16 v30, v13

    move-object/from16 v29, v1

    move-object/from16 v24, v3

    move/from16 v27, v7

    move-object v2, v8

    move v8, v10

    move-object/from16 v32, v12

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v3, p4

    move-object/from16 v31, v5

    move-object/from16 v30, v14

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .line 2648
    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v6    # "userId":I
    .restart local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v27    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_26a
    move-object/from16 v31, v4

    move-object/from16 v30, v13

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Lcom/android/server/pm/permission/UidPermissionState;->setMissing(Z)V

    move/from16 v21, v22

    move-object/from16 v13, v27

    .line 2649
    .end local v27    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .local v13, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    invoke-static {v1, v6}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v4
    :try_end_27a
    .catchall {:try_start_1d0 .. :try_end_27a} :catchall_1f1

    move-object v1, v4

    goto :goto_284

    .line 2623
    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v13, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v27    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_27c
    move-object/from16 v31, v4

    move-object/from16 v30, v13

    move/from16 v21, v22

    move-object/from16 v13, v27

    .line 2652
    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v27    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .local v13, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_284
    move-object v4, v2

    .line 2654
    .local v4, "origState":Lcom/android/server/pm/permission/UidPermissionState;
    const/16 v22, 0x0

    .line 2656
    .local v22, "installPermissionsChangedForUser":Z
    if-eqz v10, :cond_2f1

    .line 2657
    :try_start_289
    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v0
    :try_end_28d
    .catchall {:try_start_289 .. :try_end_28d} :catchall_2d2

    move/from16 v27, v7

    const/4 v7, 0x0

    .end local v7    # "uidTargetSdkVersion":I
    .local v27, "uidTargetSdkVersion":I
    :try_start_290
    invoke-virtual {v13, v0, v7}, Lcom/android/server/pm/permission/UserPermissionState;->setInstallPermissionsFixed(Ljava/lang/String;Z)V

    .line 2658
    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageState;->hasSharedUser()Z

    move-result v0

    if-nez v0, :cond_2c2

    .line 2659
    new-instance v0, Lcom/android/server/pm/permission/UidPermissionState;

    invoke-direct {v0, v2}, Lcom/android/server/pm/permission/UidPermissionState;-><init>(Lcom/android/server/pm/permission/UidPermissionState;)V

    move-object v4, v0

    .line 2660
    invoke-virtual {v2}, Lcom/android/server/pm/permission/UidPermissionState;->reset()V

    move-object v0, v4

    goto/16 :goto_2f5

    .line 2959
    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v4    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v6    # "userId":I
    .end local v13    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v22    # "installPermissionsChangedForUser":Z
    :catchall_2a5
    move-exception v0

    move-object/from16 v29, v1

    move-object/from16 v24, v3

    move-object v2, v8

    move v8, v10

    move-object/from16 v32, v12

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v3, p4

    move-object/from16 v31, v5

    move-object/from16 v30, v14

    goto/16 :goto_cd5

    .line 2667
    .restart local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v4    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v6    # "userId":I
    .restart local v13    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v22    # "installPermissionsChangedForUser":Z
    :cond_2c2
    invoke-direct {v8, v12, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeUnusedSharedUserPermissionsLocked(Ljava/util/Collection;Lcom/android/server/pm/permission/UidPermissionState;)Z

    move-result v0

    if-eqz v0, :cond_2f4

    .line 2669
    invoke-static {v1, v6}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v0
    :try_end_2cc
    .catchall {:try_start_290 .. :try_end_2cc} :catchall_2a5

    .line 2670
    .end local v1    # "updatedUserIds":[I
    .local v0, "updatedUserIds":[I
    const/4 v1, 0x1

    move/from16 v18, v1

    move-object v1, v0

    move-object v0, v4

    .end local v18    # "runtimePermissionsRevoked":Z
    .local v1, "runtimePermissionsRevoked":Z
    goto :goto_2f5

    .line 2959
    .end local v0    # "updatedUserIds":[I
    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v4    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v6    # "userId":I
    .end local v13    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v27    # "uidTargetSdkVersion":I
    .local v1, "updatedUserIds":[I
    .restart local v7    # "uidTargetSdkVersion":I
    .restart local v18    # "runtimePermissionsRevoked":Z
    :catchall_2d2
    move-exception v0

    move/from16 v27, v7

    move-object/from16 v29, v1

    move-object/from16 v24, v3

    move-object v2, v8

    move v8, v10

    move-object/from16 v32, v12

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v3, p4

    move-object/from16 v31, v5

    move-object/from16 v30, v14

    .end local v7    # "uidTargetSdkVersion":I
    .restart local v27    # "uidTargetSdkVersion":I
    goto/16 :goto_cd5

    .line 2656
    .end local v27    # "uidTargetSdkVersion":I
    .restart local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v4    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v6    # "userId":I
    .restart local v7    # "uidTargetSdkVersion":I
    .restart local v13    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v22    # "installPermissionsChangedForUser":Z
    :cond_2f1
    move/from16 v27, v7

    const/4 v7, 0x0

    .line 2675
    .end local v7    # "uidTargetSdkVersion":I
    .restart local v27    # "uidTargetSdkVersion":I
    :cond_2f4
    move-object v0, v4

    .end local v4    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v0, "origState":Lcom/android/server/pm/permission/UidPermissionState;
    :goto_2f5
    :try_start_2f5
    new-instance v4, Landroid/util/ArraySet;

    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    .line 2676
    .local v4, "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_2ff
    .catchall {:try_start_2f5 .. :try_end_2ff} :catchall_c1f

    move-object/from16 v29, v1

    .end local v1    # "updatedUserIds":[I
    .local v29, "updatedUserIds":[I
    :try_start_301
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    .line 2678
    .local v7, "friendlyName":Ljava/lang/String;
    invoke-interface/range {v16 .. v16}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1
    :try_end_322
    .catchall {:try_start_301 .. :try_end_322} :catchall_c03

    move-object/from16 v32, v12

    move-object/from16 v12, v29

    .end local v29    # "updatedUserIds":[I
    .local v12, "updatedUserIds":[I
    .local v32, "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    :goto_326
    :try_start_326
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v29
    :try_end_32a
    .catchall {:try_start_326 .. :try_end_32a} :catchall_be6

    if-eqz v29, :cond_ac5

    :try_start_32c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    check-cast v29, Ljava/lang/String;

    move-object/from16 v33, v29

    .line 2679
    .local v33, "permName":Ljava/lang/String;
    move-object/from16 v34, v1

    iget-object v1, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    move-object/from16 v10, v33

    .end local v33    # "permName":Ljava/lang/String;
    .local v10, "permName":Ljava/lang/String;
    invoke-virtual {v1, v10}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v1
    :try_end_33e
    .catchall {:try_start_32c .. :try_end_33e} :catchall_aa2

    .line 2680
    .local v1, "bp":Lcom/android/server/pm/permission/Permission;
    nop

    .line 2681
    move-object/from16 v33, v5

    .end local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v33, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :try_start_341
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v5
    :try_end_345
    .catchall {:try_start_341 .. :try_end_345} :catchall_a81

    move-object/from16 v29, v12

    const/16 v12, 0x17

    .end local v12    # "updatedUserIds":[I
    .restart local v29    # "updatedUserIds":[I
    if-lt v5, v12, :cond_34d

    const/4 v5, 0x1

    goto :goto_34e

    :cond_34d
    const/4 v5, 0x0

    .line 2683
    .local v5, "appSupportsRuntimePermissions":Z
    :goto_34e
    :try_start_34e
    sget-boolean v28, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z
    :try_end_350
    .catchall {:try_start_34e .. :try_end_350} :catchall_a61

    if-eqz v28, :cond_399

    if-eqz v1, :cond_399

    .line 2684
    :try_start_354
    const-string v12, "PermissionManager"

    move-object/from16 v35, v2

    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v35, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v36, v6

    .end local v6    # "userId":I
    .local v36, "userId":I
    const-string v6, "Package "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " checking "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v12, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_39d

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v4    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v7    # "friendlyName":Ljava/lang/String;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v13    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v35    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v36    # "userId":I
    :catchall_37f
    move-exception v0

    move-object/from16 v24, v3

    move-object v2, v8

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move/from16 v8, p2

    move-object/from16 v3, p4

    move-object/from16 v30, v14

    goto/16 :goto_cd5

    .line 2683
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v4    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "userId":I
    .restart local v7    # "friendlyName":Ljava/lang/String;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v13    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v22    # "installPermissionsChangedForUser":Z
    :cond_399
    move-object/from16 v35, v2

    move/from16 v36, v6

    .line 2691
    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v6    # "userId":I
    .restart local v35    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v36    # "userId":I
    :goto_39d
    if-nez v1, :cond_3ce

    .line 2692
    if-eqz v11, :cond_3ab

    .line 2693
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 2692
    invoke-virtual {v11, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42c

    .line 2694
    :cond_3ab
    sget-boolean v2, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    if-eqz v2, :cond_42c

    .line 2695
    const-string v2, "PermissionManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Unknown permission "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " in package "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3cd
    .catchall {:try_start_354 .. :try_end_3cd} :catchall_37f

    goto :goto_42c

    .line 2704
    :cond_3ce
    :try_start_3ce
    invoke-virtual {v0, v10}, Lcom/android/server/pm/permission/UidPermissionState;->hasPermissionState(Ljava/lang/String;)Z

    move-result v2
    :try_end_3d2
    .catchall {:try_start_3ce .. :try_end_3d2} :catchall_a61

    if-nez v2, :cond_3fe

    .line 2705
    :try_start_3d4
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getImplicitPermissions()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3fe

    .line 2707
    invoke-virtual {v4, v10}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 2708
    sget-boolean v2, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    if-eqz v2, :cond_3fe

    .line 2709
    const-string v2, "PermissionManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " is newly added for "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3fe
    .catchall {:try_start_3d4 .. :try_end_3fe} :catchall_37f

    .line 2725
    :cond_3fe
    :try_start_3fe
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isRuntimeOnly()Z

    move-result v2
    :try_end_402
    .catchall {:try_start_3fe .. :try_end_402} :catchall_a61

    if-eqz v2, :cond_43a

    if-nez v5, :cond_43a

    .line 2726
    :try_start_406
    sget-boolean v2, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    if-eqz v2, :cond_42c

    .line 2727
    const-string v2, "PermissionManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Denying runtime-only permission "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " for package "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_42c
    .catchall {:try_start_406 .. :try_end_42c} :catchall_37f

    .line 2678
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v10    # "permName":Ljava/lang/String;
    :cond_42c
    :goto_42c
    move/from16 v10, p2

    move-object/from16 v12, v29

    move-object/from16 v5, v33

    move-object/from16 v1, v34

    move-object/from16 v2, v35

    move/from16 v6, v36

    goto/16 :goto_326

    .line 2733
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v10    # "permName":Ljava/lang/String;
    :cond_43a
    :try_start_43a
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v2

    .line 2736
    .local v2, "perm":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isAppOp()Z

    move-result v6
    :try_end_442
    .catchall {:try_start_43a .. :try_end_442} :catchall_a61

    if-eqz v6, :cond_44d

    .line 2737
    :try_start_444
    iget-object v6, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v2, v12}, Lcom/android/server/pm/permission/PermissionRegistry;->addAppOpPermissionPackage(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_44d
    .catchall {:try_start_444 .. :try_end_44d} :catchall_37f

    .line 2740
    :cond_44d
    const/4 v6, 0x1

    .line 2741
    .local v6, "shouldGrantNormalPermission":Z
    :try_start_44e
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isNormal()Z

    move-result v12
    :try_end_452
    .catchall {:try_start_44e .. :try_end_452} :catchall_a61

    if-eqz v12, :cond_471

    :try_start_454
    invoke-virtual {v0, v2}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionGranted(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_471

    .line 2745
    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v12

    if-nez v12, :cond_471

    .line 2746
    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v12

    .line 2745
    invoke-virtual {v13, v12}, Lcom/android/server/pm/permission/UserPermissionState;->areInstallPermissionsFixed(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_471

    .line 2750
    invoke-static {v2, v9}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->isCompatPlatformPermissionForPackage(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v12
    :try_end_46e
    .catchall {:try_start_454 .. :try_end_46e} :catchall_37f

    if-nez v12, :cond_471

    .line 2751
    const/4 v6, 0x0

    .line 2756
    :cond_471
    :try_start_471
    sget-boolean v12, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z
    :try_end_473
    .catchall {:try_start_471 .. :try_end_473} :catchall_a61

    if-eqz v12, :cond_49a

    .line 2757
    :try_start_475
    const-string v12, "PermissionManager"

    move-object/from16 v37, v4

    .end local v4    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v37, "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Considering granting permission "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " to package "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2758
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2757
    invoke-static {v12, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_499
    .catchall {:try_start_475 .. :try_end_499} :catchall_37f

    goto :goto_49c

    .line 2756
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v4    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_49a
    move-object/from16 v37, v4

    .line 2761
    .end local v4    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_49c
    :try_start_49c
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isNormal()Z

    move-result v4
    :try_end_4a0
    .catchall {:try_start_49c .. :try_end_4a0} :catchall_a61

    if-nez v4, :cond_739

    :try_start_4a2
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isSignature()Z

    move-result v4

    if-nez v4, :cond_739

    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isInternal()Z

    move-result v4

    if-eqz v4, :cond_4be

    move-object/from16 v40, v7

    move-object/from16 v42, v13

    move-object/from16 v41, v15

    move-object/from16 v7, v29

    move-object/from16 v9, v35

    move/from16 v11, v36

    move-object/from16 v35, v14

    goto/16 :goto_747

    .line 2810
    :cond_4be
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v4

    if-eqz v4, :cond_6fa

    .line 2811
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isHardRestricted()Z

    move-result v4

    .line 2812
    .local v4, "hardRestricted":Z
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isSoftRestricted()Z

    move-result v12

    .line 2817
    .local v12, "softRestricted":Z
    nop

    .line 2818
    move/from16 v11, v36

    .end local v36    # "userId":I
    .local v11, "userId":I
    invoke-virtual {v15, v11}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v36

    .line 2820
    .local v36, "permissionPolicyInitialized":Z
    invoke-virtual {v0, v2}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionState(Ljava/lang/String;)Lcom/android/server/pm/permission/PermissionState;

    move-result-object v38
    :try_end_4d7
    .catchall {:try_start_4a2 .. :try_end_4d7} :catchall_6d9

    .line 2821
    .local v38, "origPermState":Lcom/android/server/pm/permission/PermissionState;
    if-eqz v38, :cond_4de

    :try_start_4d9
    invoke-virtual/range {v38 .. v38}, Lcom/android/server/pm/permission/PermissionState;->getFlags()I

    move-result v39
    :try_end_4dd
    .catchall {:try_start_4d9 .. :try_end_4dd} :catchall_37f

    goto :goto_4e0

    :cond_4de
    const/16 v39, 0x0

    :goto_4e0
    move/from16 v40, v39

    .line 2823
    .local v40, "flags":I
    const/16 v39, 0x0

    .line 2825
    .local v39, "wasChanged":Z
    nop

    .line 2826
    move-object/from16 v41, v15

    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .local v41, "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    :try_start_4e7
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionFlags(Ljava/lang/String;)I

    move-result v15

    and-int/lit16 v15, v15, 0x3800

    if-eqz v15, :cond_4f5

    const/4 v15, 0x1

    goto :goto_4f6

    :cond_4f5
    const/4 v15, 0x0

    .line 2828
    .local v15, "restrictionExempt":Z
    :goto_4f6
    nop

    .line 2829
    move-object/from16 v42, v13

    .end local v13    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .local v42, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v13

    .line 2828
    invoke-virtual {v0, v13}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionFlags(Ljava/lang/String;)I

    move-result v13
    :try_end_501
    .catchall {:try_start_4e7 .. :try_end_501} :catchall_6ba

    and-int/lit16 v13, v13, 0x4000

    if-eqz v13, :cond_507

    const/4 v13, 0x1

    goto :goto_508

    :cond_507
    const/4 v13, 0x0

    .line 2831
    .local v13, "restrictionApplied":Z
    :goto_508
    if-eqz v5, :cond_5ed

    .line 2833
    if-eqz v36, :cond_558

    if-eqz v4, :cond_558

    .line 2834
    if-nez v15, :cond_551

    .line 2835
    if-eqz v38, :cond_53d

    :try_start_512
    invoke-virtual/range {v38 .. v38}, Lcom/android/server/pm/permission/PermissionState;->isGranted()Z

    move-result v43

    if-eqz v43, :cond_53d

    .line 2836
    move-object/from16 v9, v35

    .end local v35    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v9, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    invoke-virtual {v9, v1}, Lcom/android/server/pm/permission/UidPermissionState;->revokePermission(Lcom/android/server/pm/permission/Permission;)Z

    move-result v35
    :try_end_51e
    .catchall {:try_start_512 .. :try_end_51e} :catchall_523

    if-eqz v35, :cond_53f

    .line 2837
    const/16 v39, 0x1

    goto :goto_53f

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v4    # "hardRestricted":Z
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v7    # "friendlyName":Ljava/lang/String;
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v12    # "softRestricted":Z
    .end local v13    # "restrictionApplied":Z
    .end local v15    # "restrictionExempt":Z
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v36    # "permissionPolicyInitialized":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v38    # "origPermState":Lcom/android/server/pm/permission/PermissionState;
    .end local v39    # "wasChanged":Z
    .end local v40    # "flags":I
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_523
    move-exception v0

    move-object/from16 v9, p1

    move-object/from16 v24, v3

    move-object v2, v8

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move/from16 v8, p2

    move-object/from16 v3, p4

    move-object/from16 v30, v14

    goto/16 :goto_cd5

    .line 2835
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v4    # "hardRestricted":Z
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .restart local v7    # "friendlyName":Ljava/lang/String;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v12    # "softRestricted":Z
    .restart local v13    # "restrictionApplied":Z
    .restart local v15    # "restrictionExempt":Z
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v35    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v36    # "permissionPolicyInitialized":Z
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v38    # "origPermState":Lcom/android/server/pm/permission/PermissionState;
    .restart local v39    # "wasChanged":Z
    .restart local v40    # "flags":I
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_53d
    move-object/from16 v9, v35

    .line 2839
    .end local v35    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_53f
    :goto_53f
    if-nez v13, :cond_54c

    .line 2840
    move-object/from16 v35, v14

    move/from16 v14, v40

    .end local v40    # "flags":I
    .local v14, "flags":I
    .local v35, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    or-int/lit16 v14, v14, 0x4000

    .line 2841
    const/16 v39, 0x1

    move/from16 v40, v14

    goto :goto_56f

    .line 2839
    .end local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v14, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v40    # "flags":I
    :cond_54c
    move-object/from16 v35, v14

    move/from16 v14, v40

    .end local v40    # "flags":I
    .local v14, "flags":I
    .restart local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    goto :goto_56f

    .line 2834
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v14, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v35, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v40    # "flags":I
    :cond_551
    move-object/from16 v9, v35

    move-object/from16 v35, v14

    move/from16 v14, v40

    .end local v40    # "flags":I
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v14, "flags":I
    .local v35, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    goto :goto_56d

    .line 2833
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v14, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v35, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v40    # "flags":I
    :cond_558
    move-object/from16 v9, v35

    move-object/from16 v35, v14

    move/from16 v14, v40

    .line 2845
    .end local v40    # "flags":I
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v14, "flags":I
    .local v35, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v36, :cond_56d

    if-eqz v12, :cond_56d

    .line 2848
    if-nez v15, :cond_56d

    if-nez v13, :cond_56d

    .line 2849
    or-int/lit16 v14, v14, 0x4000

    .line 2850
    const/16 v39, 0x1

    move/from16 v40, v14

    goto :goto_56f

    .line 2855
    :cond_56d
    :goto_56d
    move/from16 v40, v14

    .end local v14    # "flags":I
    .restart local v40    # "flags":I
    :goto_56f
    :try_start_56f
    sget-object v14, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NOTIFICATION_PERMISSIONS:Ljava/util/List;

    invoke-interface {v14, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_57f

    .line 2856
    and-int/lit8 v14, v40, 0x40

    if-eqz v14, :cond_57f

    .line 2857
    and-int/lit8 v40, v40, -0x41

    .line 2858
    const/16 v39, 0x1

    .line 2862
    :cond_57f
    and-int/lit8 v14, v40, 0x8

    if-eqz v14, :cond_5ac

    .line 2864
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v14

    .line 2863
    invoke-direct {v8, v10, v14}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->isPermissionSplitFromNonRuntime(Ljava/lang/String;I)Z

    move-result v14

    if-nez v14, :cond_5ac

    .line 2865
    and-int/lit8 v40, v40, -0x9

    .line 2866
    const/16 v39, 0x1

    goto :goto_5c2

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v4    # "hardRestricted":Z
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v7    # "friendlyName":Ljava/lang/String;
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v12    # "softRestricted":Z
    .end local v13    # "restrictionApplied":Z
    .end local v15    # "restrictionExempt":Z
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v36    # "permissionPolicyInitialized":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v38    # "origPermState":Lcom/android/server/pm/permission/PermissionState;
    .end local v39    # "wasChanged":Z
    .end local v40    # "flags":I
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_592
    move-exception v0

    move-object/from16 v9, p1

    move-object/from16 v24, v3

    move-object v2, v8

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v30, v35

    move/from16 v8, p2

    move-object/from16 v3, p4

    goto/16 :goto_cd5

    .line 2868
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v4    # "hardRestricted":Z
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .restart local v7    # "friendlyName":Ljava/lang/String;
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v12    # "softRestricted":Z
    .restart local v13    # "restrictionApplied":Z
    .restart local v15    # "restrictionExempt":Z
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v36    # "permissionPolicyInitialized":Z
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v38    # "origPermState":Lcom/android/server/pm/permission/PermissionState;
    .restart local v39    # "wasChanged":Z
    .restart local v40    # "flags":I
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_5ac
    if-eqz v36, :cond_5b2

    if-eqz v4, :cond_5b2

    if-eqz v15, :cond_5c2

    .line 2870
    :cond_5b2
    if-eqz v38, :cond_5c2

    invoke-virtual/range {v38 .. v38}, Lcom/android/server/pm/permission/PermissionState;->isGranted()Z

    move-result v14

    if-eqz v14, :cond_5c2

    .line 2871
    invoke-virtual {v9, v1}, Lcom/android/server/pm/permission/UidPermissionState;->grantPermission(Lcom/android/server/pm/permission/Permission;)Z

    move-result v14

    if-nez v14, :cond_5c2

    .line 2872
    const/16 v39, 0x1

    .line 2876
    :cond_5c2
    :goto_5c2
    iget-boolean v14, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mIsLeanback:Z

    if-eqz v14, :cond_5e7

    sget-object v14, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NOTIFICATION_PERMISSIONS:Ljava/util/List;

    invoke-interface {v14, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5e7

    .line 2877
    invoke-virtual {v9, v1}, Lcom/android/server/pm/permission/UidPermissionState;->grantPermission(Lcom/android/server/pm/permission/Permission;)Z

    .line 2878
    if-eqz v38, :cond_5d9

    invoke-virtual/range {v38 .. v38}, Lcom/android/server/pm/permission/PermissionState;->isGranted()Z

    move-result v14

    if-nez v14, :cond_5e7

    .line 2879
    :cond_5d9
    invoke-virtual {v9, v1}, Lcom/android/server/pm/permission/UidPermissionState;->grantPermission(Lcom/android/server/pm/permission/Permission;)Z

    move-result v14
    :try_end_5dd
    .catchall {:try_start_56f .. :try_end_5dd} :catchall_592

    if-eqz v14, :cond_5e7

    .line 2880
    const/16 v39, 0x1

    move/from16 v14, v40

    move-object/from16 v40, v7

    goto/16 :goto_64e

    .line 2913
    :cond_5e7
    move/from16 v14, v40

    move-object/from16 v40, v7

    goto/16 :goto_64e

    .line 2885
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v14, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v35, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_5ed
    move-object/from16 v9, v35

    move-object/from16 v35, v14

    move/from16 v14, v40

    .end local v40    # "flags":I
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v14, "flags":I
    .local v35, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v38, :cond_62a

    .line 2887
    :try_start_5f5
    const-string v8, "android"

    .line 2888
    move-object/from16 v40, v7

    .end local v7    # "friendlyName":Ljava/lang/String;
    .local v40, "friendlyName":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 2887
    invoke-virtual {v8, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_62c

    .line 2889
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isRemoved()Z

    move-result v7
    :try_end_607
    .catchall {:try_start_5f5 .. :try_end_607} :catchall_60f

    if-nez v7, :cond_62c

    .line 2890
    or-int/lit8 v7, v14, 0x48

    .line 2892
    .end local v14    # "flags":I
    .local v7, "flags":I
    const/16 v39, 0x1

    move v14, v7

    goto :goto_62c

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v4    # "hardRestricted":Z
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v7    # "flags":I
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v12    # "softRestricted":Z
    .end local v13    # "restrictionApplied":Z
    .end local v15    # "restrictionExempt":Z
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v36    # "permissionPolicyInitialized":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v38    # "origPermState":Lcom/android/server/pm/permission/PermissionState;
    .end local v39    # "wasChanged":Z
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_60f
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v30, v35

    move-object/from16 v3, p4

    goto/16 :goto_cd5

    .line 2885
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v4    # "hardRestricted":Z
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .local v7, "friendlyName":Ljava/lang/String;
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v12    # "softRestricted":Z
    .restart local v13    # "restrictionApplied":Z
    .restart local v14    # "flags":I
    .restart local v15    # "restrictionExempt":Z
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v36    # "permissionPolicyInitialized":Z
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v38    # "origPermState":Lcom/android/server/pm/permission/PermissionState;
    .restart local v39    # "wasChanged":Z
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_62a
    move-object/from16 v40, v7

    .line 2897
    .end local v7    # "friendlyName":Ljava/lang/String;
    .restart local v40    # "friendlyName":Ljava/lang/String;
    :cond_62c
    :goto_62c
    :try_start_62c
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionGranted(Ljava/lang/String;)Z

    move-result v7
    :try_end_634
    .catchall {:try_start_62c .. :try_end_634} :catchall_69d

    if-nez v7, :cond_63f

    .line 2898
    :try_start_636
    invoke-virtual {v9, v1}, Lcom/android/server/pm/permission/UidPermissionState;->grantPermission(Lcom/android/server/pm/permission/Permission;)Z

    move-result v7
    :try_end_63a
    .catchall {:try_start_636 .. :try_end_63a} :catchall_60f

    if-eqz v7, :cond_63f

    .line 2899
    const/4 v7, 0x1

    move/from16 v39, v7

    .line 2904
    :cond_63f
    if-eqz v36, :cond_64e

    if-nez v4, :cond_645

    if-eqz v12, :cond_64e

    :cond_645
    if-nez v15, :cond_64e

    if-nez v13, :cond_64e

    .line 2907
    or-int/lit16 v7, v14, 0x4000

    .line 2908
    .end local v14    # "flags":I
    .local v7, "flags":I
    const/16 v39, 0x1

    move v14, v7

    .line 2913
    .end local v7    # "flags":I
    .restart local v14    # "flags":I
    :cond_64e
    :goto_64e
    if-eqz v36, :cond_663

    .line 2914
    if-nez v4, :cond_654

    if-eqz v12, :cond_656

    :cond_654
    if-eqz v15, :cond_663

    .line 2915
    :cond_656
    if-eqz v13, :cond_663

    .line 2916
    and-int/lit16 v7, v14, -0x4001

    .line 2918
    .end local v14    # "flags":I
    .restart local v7    # "flags":I
    if-nez v5, :cond_660

    .line 2919
    or-int/lit8 v7, v7, 0x40

    move v14, v7

    goto :goto_661

    .line 2918
    :cond_660
    move v14, v7

    .line 2921
    .end local v7    # "flags":I
    .restart local v14    # "flags":I
    :goto_661
    const/16 v39, 0x1

    .line 2926
    :cond_663
    if-eqz v39, :cond_68a

    .line 2927
    move-object/from16 v7, v29

    .end local v29    # "updatedUserIds":[I
    .local v7, "updatedUserIds":[I
    :try_start_667
    invoke-static {v7, v11}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v8

    move-object v7, v8

    goto :goto_68c

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v4    # "hardRestricted":Z
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v12    # "softRestricted":Z
    .end local v13    # "restrictionApplied":Z
    .end local v14    # "flags":I
    .end local v15    # "restrictionExempt":Z
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v36    # "permissionPolicyInitialized":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v38    # "origPermState":Lcom/android/server/pm/permission/PermissionState;
    .end local v39    # "wasChanged":Z
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_66d
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v29, v7

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v30, v35

    move-object/from16 v3, p4

    goto/16 :goto_cd5

    .line 2926
    .end local v7    # "updatedUserIds":[I
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v4    # "hardRestricted":Z
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v12    # "softRestricted":Z
    .restart local v13    # "restrictionApplied":Z
    .restart local v14    # "flags":I
    .restart local v15    # "restrictionExempt":Z
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v29    # "updatedUserIds":[I
    .restart local v36    # "permissionPolicyInitialized":Z
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v38    # "origPermState":Lcom/android/server/pm/permission/PermissionState;
    .restart local v39    # "wasChanged":Z
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_68a
    move-object/from16 v7, v29

    .line 2930
    .end local v29    # "updatedUserIds":[I
    .restart local v7    # "updatedUserIds":[I
    :goto_68c
    const v8, 0x3fbff

    invoke-virtual {v9, v1, v8, v14}, Lcom/android/server/pm/permission/UidPermissionState;->updatePermissionFlags(Lcom/android/server/pm/permission/Permission;II)Z

    .line 2932
    move-object v6, v9

    move-object/from16 v13, v17

    move-object/from16 v12, v30

    move-object/from16 v5, v35

    move-object/from16 v9, p1

    .end local v4    # "hardRestricted":Z
    .end local v12    # "softRestricted":Z
    .end local v13    # "restrictionApplied":Z
    .end local v14    # "flags":I
    .end local v15    # "restrictionExempt":Z
    .end local v36    # "permissionPolicyInitialized":Z
    .end local v38    # "origPermState":Lcom/android/server/pm/permission/PermissionState;
    .end local v39    # "wasChanged":Z
    goto/16 :goto_a01

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v7    # "updatedUserIds":[I
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v29    # "updatedUserIds":[I
    :catchall_69d
    move-exception v0

    move-object/from16 v7, v29

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v30, v35

    move-object/from16 v3, p4

    .end local v29    # "updatedUserIds":[I
    .restart local v7    # "updatedUserIds":[I
    goto/16 :goto_cd5

    .end local v7    # "updatedUserIds":[I
    .end local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v14, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v29    # "updatedUserIds":[I
    :catchall_6ba
    move-exception v0

    move-object/from16 v35, v14

    move-object/from16 v7, v29

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v30, v35

    move-object/from16 v3, p4

    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v29    # "updatedUserIds":[I
    .restart local v7    # "updatedUserIds":[I
    .restart local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    goto/16 :goto_cd5

    .end local v7    # "updatedUserIds":[I
    .end local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v15, "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v29    # "updatedUserIds":[I
    :catchall_6d9
    move-exception v0

    move-object/from16 v35, v14

    move-object/from16 v41, v15

    move-object/from16 v7, v29

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v30, v35

    move-object/from16 v3, p4

    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v29    # "updatedUserIds":[I
    .restart local v7    # "updatedUserIds":[I
    .restart local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    goto/16 :goto_cd5

    .line 2933
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .local v7, "friendlyName":Ljava/lang/String;
    .restart local v10    # "permName":Ljava/lang/String;
    .local v13, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v29    # "updatedUserIds":[I
    .local v35, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v36, "userId":I
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_6fa
    move-object/from16 v40, v7

    move-object/from16 v42, v13

    move-object/from16 v41, v15

    move-object/from16 v7, v29

    move-object/from16 v9, v35

    move/from16 v11, v36

    move-object/from16 v35, v14

    .end local v13    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v29    # "updatedUserIds":[I
    .end local v36    # "userId":I
    .local v7, "updatedUserIds":[I
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v11    # "userId":I
    .local v35, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    sget-object v4, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Unknown permission protection "

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getProtection()I

    move-result v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " for permission "

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2934
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2933
    invoke-static {v4, v8}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_72e
    .catchall {:try_start_667 .. :try_end_72e} :catchall_66d

    move-object v6, v9

    move-object/from16 v13, v17

    move-object/from16 v12, v30

    move-object/from16 v5, v35

    move-object/from16 v9, p1

    goto/16 :goto_a01

    .line 2761
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v11    # "userId":I
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .local v7, "friendlyName":Ljava/lang/String;
    .restart local v13    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v29    # "updatedUserIds":[I
    .local v35, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v36    # "userId":I
    :cond_739
    move-object/from16 v40, v7

    move-object/from16 v42, v13

    move-object/from16 v41, v15

    move-object/from16 v7, v29

    move-object/from16 v9, v35

    move/from16 v11, v36

    move-object/from16 v35, v14

    .line 2762
    .end local v13    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v29    # "updatedUserIds":[I
    .end local v36    # "userId":I
    .local v7, "updatedUserIds":[I
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v11    # "userId":I
    .local v35, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :goto_747
    :try_start_747
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isNormal()Z

    move-result v4

    if-eqz v4, :cond_74f

    if-nez v6, :cond_750

    :cond_74f
    goto :goto_75a

    :cond_750
    move-object/from16 v13, v17

    move-object/from16 v12, v30

    move-object/from16 v4, v31

    move-object/from16 v8, v33

    goto/16 :goto_882

    .line 2763
    :goto_75a
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isSignature()Z

    move-result v4
    :try_end_75e
    .catchall {:try_start_747 .. :try_end_75e} :catchall_a40

    if-eqz v4, :cond_823

    .line 2764
    :try_start_760
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isPrivileged()Z

    move-result v4
    :try_end_764
    .catchall {:try_start_760 .. :try_end_764} :catchall_802

    if-eqz v4, :cond_792

    move-object/from16 v8, v33

    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v8, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :try_start_768
    invoke-static {v8, v10}, Lcom/android/internal/util/CollectionUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v4
    :try_end_76c
    .catchall {:try_start_768 .. :try_end_76c} :catchall_775

    if-eqz v4, :cond_76f

    goto :goto_794

    :cond_76f
    move-object/from16 v12, v30

    move-object/from16 v4, v31

    goto/16 :goto_829

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_775
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move-object/from16 v24, v3

    move-object/from16 v29, v7

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v30, v35

    move-object/from16 v3, p4

    move-object/from16 v31, v8

    move/from16 v8, p2

    goto/16 :goto_cd5

    .line 2764
    .end local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_792
    move-object/from16 v8, v33

    .line 2766
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_794
    move-object/from16 v4, v31

    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v4, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :try_start_796
    invoke-static {v4, v10}, Lcom/android/internal/util/CollectionUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_7fc

    .line 2768
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isPrivileged()Z

    move-result v12
    :try_end_7a0
    .catchall {:try_start_796 .. :try_end_7a0} :catchall_7df

    if-eqz v12, :cond_7c6

    move-object/from16 v12, v30

    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :try_start_7a4
    invoke-static {v12, v10}, Lcom/android/internal/util/CollectionUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_7d4

    goto :goto_7c8

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_7ab
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move-object/from16 v24, v3

    move-object/from16 v28, v4

    move-object/from16 v29, v7

    move-object/from16 v31, v8

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v30, v35

    move/from16 v8, p2

    move-object/from16 v3, p4

    goto/16 :goto_cd5

    .line 2768
    .end local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_7c6
    move-object/from16 v12, v30

    .line 2770
    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_7c8
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isDevelopment()Z

    move-result v13

    if-nez v13, :cond_7d4

    .line 2771
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isRole()Z

    move-result v13

    if-eqz v13, :cond_829

    .line 2772
    :cond_7d4
    invoke-virtual {v0, v10}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionGranted(Ljava/lang/String;)Z

    move-result v13
    :try_end_7d8
    .catchall {:try_start_7a4 .. :try_end_7d8} :catchall_7ab

    if-nez v13, :cond_7db

    goto :goto_829

    :cond_7db
    move-object/from16 v13, v17

    goto/16 :goto_882

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_7df
    move-exception v0

    move-object/from16 v12, v30

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move-object/from16 v24, v3

    move-object/from16 v28, v4

    move-object/from16 v29, v7

    move-object/from16 v31, v8

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v30, v35

    move/from16 v8, p2

    move-object/from16 v3, p4

    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .line 2766
    .end local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_7fc
    move-object/from16 v12, v30

    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    move-object/from16 v13, v17

    goto/16 :goto_882

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_802
    move-exception v0

    move-object/from16 v12, v30

    move-object/from16 v4, v31

    move-object/from16 v8, v33

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move-object/from16 v24, v3

    move-object/from16 v28, v4

    move-object/from16 v29, v7

    move-object/from16 v31, v8

    move-object/from16 v26, v17

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v30, v35

    move/from16 v8, p2

    move-object/from16 v3, p4

    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .line 2763
    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_823
    move-object/from16 v12, v30

    move-object/from16 v4, v31

    move-object/from16 v8, v33

    .line 2774
    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_829
    :goto_829
    :try_start_829
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isInternal()Z

    move-result v13
    :try_end_82d
    .catchall {:try_start_829 .. :try_end_82d} :catchall_a1d

    if-eqz v13, :cond_8c5

    .line 2775
    :try_start_82f
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isPrivileged()Z

    move-result v13
    :try_end_833
    .catchall {:try_start_82f .. :try_end_833} :catchall_8a8

    if-eqz v13, :cond_83b

    :try_start_835
    invoke-static {v8, v10}, Lcom/android/internal/util/CollectionUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v13
    :try_end_839
    .catchall {:try_start_835 .. :try_end_839} :catchall_7ab

    if-eqz v13, :cond_83c

    :cond_83b
    goto :goto_840

    :cond_83c
    move-object/from16 v13, v17

    goto/16 :goto_8c7

    .line 2777
    :goto_840
    move-object/from16 v13, v17

    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v13, "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :try_start_842
    invoke-static {v13, v10}, Lcom/android/internal/util/CollectionUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_882

    .line 2779
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isPrivileged()Z

    move-result v14

    if-eqz v14, :cond_854

    invoke-static {v12, v10}, Lcom/android/internal/util/CollectionUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_87c

    :cond_854
    goto :goto_870

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_855
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move-object/from16 v24, v3

    move-object/from16 v28, v4

    move-object/from16 v29, v7

    move-object/from16 v31, v8

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v30, v35

    move/from16 v8, p2

    move-object/from16 v3, p4

    goto/16 :goto_cd5

    .line 2781
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :goto_870
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isDevelopment()Z

    move-result v14

    if-nez v14, :cond_87c

    .line 2782
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isRole()Z

    move-result v14

    if-eqz v14, :cond_8c7

    .line 2783
    :cond_87c
    invoke-virtual {v0, v10}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionGranted(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_8c7

    .line 2786
    :cond_882
    :goto_882
    invoke-virtual {v9, v1}, Lcom/android/server/pm/permission/UidPermissionState;->grantPermission(Lcom/android/server/pm/permission/Permission;)Z

    move-result v14
    :try_end_886
    .catchall {:try_start_842 .. :try_end_886} :catchall_855

    if-eqz v14, :cond_899

    .line 2787
    const/16 v22, 0x1

    move-object/from16 v31, v4

    move/from16 v29, v5

    move/from16 v17, v6

    move-object/from16 v33, v8

    move-object v6, v9

    move-object/from16 v5, v35

    move-object/from16 v9, p1

    goto/16 :goto_9ee

    .line 2786
    :cond_899
    move-object/from16 v31, v4

    move/from16 v29, v5

    move/from16 v17, v6

    move-object/from16 v33, v8

    move-object v6, v9

    move-object/from16 v5, v35

    move-object/from16 v9, p1

    goto/16 :goto_9ee

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_8a8
    move-exception v0

    move-object/from16 v13, v17

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move-object/from16 v24, v3

    move-object/from16 v28, v4

    move-object/from16 v29, v7

    move-object/from16 v31, v8

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v30, v35

    move/from16 v8, p2

    move-object/from16 v3, p4

    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .line 2774
    .end local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_8c5
    move-object/from16 v13, v17

    .line 2790
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_8c7
    :goto_8c7
    :try_start_8c7
    sget-boolean v14, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    if-eqz v14, :cond_9d9

    .line 2791
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v14}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionGranted(Ljava/lang/String;)Z

    move-result v14
    :try_end_8d3
    .catchall {:try_start_8c7 .. :try_end_8d3} :catchall_9b8

    .line 2792
    .local v14, "wasGranted":Z
    if-nez v14, :cond_8db

    :try_start_8d5
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->isAppOp()Z

    move-result v15
    :try_end_8d9
    .catchall {:try_start_8d5 .. :try_end_8d9} :catchall_855

    if-eqz v15, :cond_8dc

    :cond_8db
    goto :goto_8eb

    :cond_8dc
    move-object/from16 v31, v4

    move/from16 v29, v5

    move/from16 v17, v6

    move-object/from16 v33, v8

    move-object v6, v9

    move-object/from16 v5, v35

    move-object/from16 v9, p1

    goto/16 :goto_9e6

    .line 2793
    :goto_8eb
    :try_start_8eb
    const-string v15, "PermissionManager"
    :try_end_8ed
    .catchall {:try_start_8eb .. :try_end_8ed} :catchall_9b8

    move-object/from16 v31, v4

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :try_start_8ef
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_8f4
    .catchall {:try_start_8ef .. :try_end_8f4} :catchall_999

    if-eqz v14, :cond_918

    :try_start_8f6
    const-string v17, "Un-granting"
    :try_end_8f8
    .catchall {:try_start_8f6 .. :try_end_8f8} :catchall_8fd

    :goto_8f8
    move/from16 v29, v5

    move-object/from16 v5, v17

    goto :goto_91b

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v5    # "appSupportsRuntimePermissions":Z
    .end local v6    # "shouldGrantNormalPermission":Z
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v14    # "wasGranted":Z
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_8fd
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v9, p1

    move-object/from16 v24, v3

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v30, v35

    move-object/from16 v3, p4

    move-object/from16 v31, v8

    move/from16 v8, p2

    goto/16 :goto_cd5

    .line 2793
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v5    # "appSupportsRuntimePermissions":Z
    .restart local v6    # "shouldGrantNormalPermission":Z
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v14    # "wasGranted":Z
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_918
    :try_start_918
    const-string v17, "Not granting"

    goto :goto_8f8

    .end local v5    # "appSupportsRuntimePermissions":Z
    .local v29, "appSupportsRuntimePermissions":Z
    :goto_91b
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " permission "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " from package "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v40

    .end local v40    # "friendlyName":Ljava/lang/String;
    .local v5, "friendlyName":Ljava/lang/String;
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v40, v5

    .end local v5    # "friendlyName":Ljava/lang/String;
    .restart local v40    # "friendlyName":Ljava/lang/String;
    const-string v5, " (protectionLevel="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2796
    invoke-virtual {v1}, Lcom/android/server/pm/permission/Permission;->getProtectionLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " flags=0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_943
    .catchall {:try_start_918 .. :try_end_943} :catchall_999

    .line 2798
    move/from16 v17, v6

    move-object v6, v9

    move-object/from16 v5, v35

    move-object/from16 v9, p1

    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v5, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v6, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v17, "shouldGrantNormalPermission":Z
    :try_start_94a
    invoke-static {v9, v5}, Lcom/android/server/pm/parsing/PackageInfoUtils;->appInfoFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)I

    move-result v30
    :try_end_94e
    .catchall {:try_start_94a .. :try_end_94e} :catchall_97e

    move-object/from16 v33, v8

    .end local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :try_start_950
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2793
    invoke-static {v15, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_9e6

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v6    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "permName":Ljava/lang/String;
    .end local v11    # "userId":I
    .end local v14    # "wasGranted":Z
    .end local v17    # "shouldGrantNormalPermission":Z
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v29    # "appSupportsRuntimePermissions":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :catchall_965
    move-exception v0

    move-object/from16 v2, p0

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    goto/16 :goto_cd5

    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_97e
    move-exception v0

    move-object/from16 v33, v8

    move-object/from16 v2, p0

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    .end local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .end local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    :catchall_999
    move-exception v0

    move-object/from16 v9, p1

    move-object/from16 v33, v8

    move-object/from16 v5, v35

    move-object/from16 v2, p0

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    .end local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .end local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    :catchall_9b8
    move-exception v0

    move-object/from16 v9, p1

    move-object/from16 v31, v4

    move-object/from16 v33, v8

    move-object/from16 v5, v35

    move-object/from16 v2, p0

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .line 2790
    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "perm":Ljava/lang/String;
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v5, "appSupportsRuntimePermissions":Z
    .local v6, "shouldGrantNormalPermission":Z
    .restart local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "permName":Ljava/lang/String;
    .restart local v11    # "userId":I
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    :cond_9d9
    move-object/from16 v31, v4

    move/from16 v29, v5

    move/from16 v17, v6

    move-object/from16 v33, v8

    move-object v6, v9

    move-object/from16 v5, v35

    move-object/from16 v9, p1

    .line 2803
    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v9    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v5, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v6, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v17    # "shouldGrantNormalPermission":Z
    .restart local v29    # "appSupportsRuntimePermissions":Z
    .restart local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_9e6
    invoke-virtual {v6, v1}, Lcom/android/server/pm/permission/UidPermissionState;->revokePermission(Lcom/android/server/pm/permission/Permission;)Z

    move-result v4

    if-eqz v4, :cond_9ee

    .line 2804
    const/16 v22, 0x1

    .line 2807
    :cond_9ee
    :goto_9ee
    invoke-virtual {v0, v2}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionState(Ljava/lang/String;)Lcom/android/server/pm/permission/PermissionState;

    move-result-object v4

    .line 2808
    .local v4, "origPermState":Lcom/android/server/pm/permission/PermissionState;
    if-eqz v4, :cond_9f9

    invoke-virtual {v4}, Lcom/android/server/pm/permission/PermissionState;->getFlags()I

    move-result v8

    goto :goto_9fa

    :cond_9f9
    const/4 v8, 0x0

    .line 2809
    .local v8, "flags":I
    :goto_9fa
    const v14, 0x3fbff

    invoke-virtual {v6, v1, v14, v8}, Lcom/android/server/pm/permission/UidPermissionState;->updatePermissionFlags(Lcom/android/server/pm/permission/Permission;II)Z
    :try_end_a00
    .catchall {:try_start_950 .. :try_end_a00} :catchall_965

    .line 2810
    nop

    .line 2936
    .end local v1    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "perm":Ljava/lang/String;
    .end local v4    # "origPermState":Lcom/android/server/pm/permission/PermissionState;
    .end local v8    # "flags":I
    .end local v10    # "permName":Ljava/lang/String;
    .end local v17    # "shouldGrantNormalPermission":Z
    .end local v29    # "appSupportsRuntimePermissions":Z
    :goto_a01
    move-object/from16 v8, p0

    move/from16 v10, p2

    move-object v14, v5

    move-object v2, v6

    move v6, v11

    move-object/from16 v30, v12

    move-object/from16 v17, v13

    move-object/from16 v5, v33

    move-object/from16 v1, v34

    move-object/from16 v4, v37

    move-object/from16 v15, v41

    move-object/from16 v13, v42

    move-object/from16 v11, p3

    move-object v12, v7

    move-object/from16 v7, v40

    goto/16 :goto_326

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v6    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v11    # "userId":I
    .end local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .local v4, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v8, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v17, "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    :catchall_a1d
    move-exception v0

    move-object/from16 v9, p1

    move-object/from16 v31, v4

    move-object/from16 v33, v8

    move-object/from16 v13, v17

    move-object/from16 v5, v35

    move-object/from16 v2, p0

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v8    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .end local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    :catchall_a40
    move-exception v0

    move-object/from16 v9, p1

    move-object/from16 v13, v17

    move-object/from16 v12, v30

    move-object/from16 v5, v35

    move-object/from16 v2, p0

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v35    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .end local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v7    # "updatedUserIds":[I
    .end local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .local v14, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v29, "updatedUserIds":[I
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_a61
    move-exception v0

    move-object v5, v14

    move-object/from16 v41, v15

    move-object/from16 v13, v17

    move-object/from16 v7, v29

    move-object/from16 v12, v30

    move-object/from16 v2, p0

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v29    # "updatedUserIds":[I
    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v7    # "updatedUserIds":[I
    .restart local v12    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    goto/16 :goto_cd5

    .end local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v7    # "updatedUserIds":[I
    .end local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .local v12, "updatedUserIds":[I
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_a81
    move-exception v0

    move-object v7, v12

    move-object v5, v14

    move-object/from16 v41, v15

    move-object/from16 v13, v17

    move-object/from16 v12, v30

    move-object/from16 v2, p0

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v7    # "updatedUserIds":[I
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    goto/16 :goto_cd5

    .end local v7    # "updatedUserIds":[I
    .end local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .local v5, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v12, "updatedUserIds":[I
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_aa2
    move-exception v0

    move-object/from16 v33, v5

    move-object v7, v12

    move-object v5, v14

    move-object/from16 v41, v15

    move-object/from16 v13, v17

    move-object/from16 v12, v30

    move-object/from16 v2, p0

    move/from16 v8, p2

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v5, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v7    # "updatedUserIds":[I
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    goto/16 :goto_cd5

    .line 2938
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v2, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v4, "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v5, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v6, "userId":I
    .local v7, "friendlyName":Ljava/lang/String;
    .local v12, "updatedUserIds":[I
    .local v13, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_ac5
    move-object/from16 v37, v4

    move-object/from16 v33, v5

    move v11, v6

    move-object/from16 v40, v7

    move-object v7, v12

    move-object/from16 v42, v13

    move-object v5, v14

    move-object/from16 v41, v15

    move-object/from16 v13, v17

    move-object/from16 v12, v30

    move-object v6, v2

    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v4    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v30    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v5, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v6, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v7, "updatedUserIds":[I
    .restart local v11    # "userId":I
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v13, "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    if-nez v22, :cond_ae1

    move/from16 v8, p2

    if-eqz v8, :cond_ade

    goto :goto_ae3

    :cond_ade
    move-object/from16 v10, v42

    goto :goto_b0d

    :cond_ae1
    move/from16 v8, p2

    .line 2939
    :goto_ae3
    :try_start_ae3
    invoke-interface {v5}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v10, v42

    .end local v42    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .local v10, "userState":Lcom/android/server/pm/permission/UserPermissionState;
    invoke-virtual {v10, v1}, Lcom/android/server/pm/permission/UserPermissionState;->areInstallPermissionsFixed(Ljava/lang/String;)Z

    move-result v1
    :try_end_aed
    .catchall {:try_start_ae3 .. :try_end_aed} :catchall_bcf

    if-nez v1, :cond_b0d

    .line 2940
    :try_start_aef
    invoke-interface {v5}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v1
    :try_end_af3
    .catchall {:try_start_aef .. :try_end_af3} :catchall_af6

    if-eqz v1, :cond_b13

    goto :goto_b0d

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v6    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v11    # "userId":I
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    :catchall_af6
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move/from16 v1, v19

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    goto/16 :goto_cd5

    .line 2940
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v6    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v11    # "userId":I
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    :cond_b0d
    :goto_b0d
    :try_start_b0d
    invoke-interface {v5}, Lcom/android/server/pm/pkg/PackageState;->isUpdatedSystemApp()Z

    move-result v1
    :try_end_b11
    .catchall {:try_start_b0d .. :try_end_b11} :catchall_bcf

    if-eqz v1, :cond_b1c

    .line 2944
    :cond_b13
    :try_start_b13
    invoke-interface {v5}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v14, 0x1

    invoke-virtual {v10, v1, v14}, Lcom/android/server/pm/permission/UserPermissionState;->setInstallPermissionsFixed(Ljava/lang/String;Z)V
    :try_end_b1b
    .catchall {:try_start_b13 .. :try_end_b1b} :catchall_af6

    goto :goto_b1d

    .line 2940
    :cond_b1c
    const/4 v14, 0x1

    .line 2947
    :goto_b1d
    if-eqz v22, :cond_b45

    .line 2948
    const/4 v1, 0x1

    .line 2949
    .end local v19    # "installPermissionsChanged":Z
    .local v1, "installPermissionsChanged":Z
    if-eqz p3, :cond_b41

    if-eqz v8, :cond_b41

    .line 2950
    :try_start_b24
    invoke-static {v7, v11}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v2
    :try_end_b28
    .catchall {:try_start_b24 .. :try_end_b28} :catchall_b2c

    move/from16 v19, v1

    move-object v15, v2

    .end local v7    # "updatedUserIds":[I
    .local v2, "updatedUserIds":[I
    goto :goto_b46

    .line 2959
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v2    # "updatedUserIds":[I
    .end local v6    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v10    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v11    # "userId":I
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .restart local v7    # "updatedUserIds":[I
    :catchall_b2c
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v29, v7

    move-object/from16 v26, v13

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v3, p4

    goto/16 :goto_cd5

    .line 2953
    .restart local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v6    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .restart local v10    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .restart local v11    # "userId":I
    .restart local v22    # "installPermissionsChangedForUser":Z
    .restart local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v40    # "friendlyName":Ljava/lang/String;
    :cond_b41
    move/from16 v19, v1

    move-object v15, v7

    goto :goto_b46

    .line 2947
    .end local v1    # "installPermissionsChanged":Z
    .restart local v19    # "installPermissionsChanged":Z
    :cond_b45
    move-object v15, v7

    .line 2953
    .end local v7    # "updatedUserIds":[I
    .local v15, "updatedUserIds":[I
    :goto_b46
    nop

    .line 2954
    :try_start_b47
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4
    :try_end_b4b
    .catchall {:try_start_b47 .. :try_end_b4b} :catchall_bb8

    .line 2953
    move-object/from16 v1, p0

    move-object/from16 v20, v6

    move/from16 v17, v24

    .end local v6    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v20, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    move-object/from16 v2, v20

    move-object/from16 v24, v3

    move-object v3, v4

    move-object/from16 v28, v31

    move-object/from16 v29, v37

    .end local v31    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v37    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v28, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v29, "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    move-object/from16 v4, v23

    move-object/from16 v30, v5

    move-object/from16 v31, v33

    move-object/from16 v7, v40

    .end local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v40    # "friendlyName":Ljava/lang/String;
    .local v7, "friendlyName":Ljava/lang/String;
    .local v30, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v31, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    move/from16 v5, v27

    move-object/from16 v44, v25

    move/from16 v25, v11

    move-object/from16 v11, v44

    .local v11, "userIds":[I
    .local v25, "userId":I
    move/from16 v6, v25

    move-object/from16 v33, v7

    move-object/from16 v26, v13

    const/4 v13, 0x0

    .end local v7    # "friendlyName":Ljava/lang/String;
    .end local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v26, "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v33, "friendlyName":Ljava/lang/String;
    move-object v7, v15

    :try_start_b72
    invoke-direct/range {v1 .. v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokePermissionsNoLongerImplicitLocked(Lcom/android/server/pm/permission/UidPermissionState;Ljava/lang/String;Ljava/util/Collection;II[I)[I

    move-result-object v7
    :try_end_b76
    .catchall {:try_start_b72 .. :try_end_b76} :catchall_bad

    .line 2956
    .end local v15    # "updatedUserIds":[I
    .local v7, "updatedUserIds":[I
    move-object/from16 v1, p0

    move-object v2, v0

    move-object/from16 v3, v20

    move-object/from16 v4, p1

    move-object/from16 v5, v29

    move/from16 v6, v25

    :try_start_b81
    invoke-direct/range {v1 .. v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->setInitialGrantForNewImplicitPermissionsLocked(Lcom/android/server/pm/permission/UidPermissionState;Lcom/android/server/pm/permission/UidPermissionState;Lcom/android/server/pm/pkg/AndroidPackage;Landroid/util/ArraySet;I[I)[I

    move-result-object v1
    :try_end_b85
    .catchall {:try_start_b81 .. :try_end_b85} :catchall_ba2

    .line 2619
    .end local v0    # "origState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v7    # "updatedUserIds":[I
    .end local v10    # "userState":Lcom/android/server/pm/permission/UserPermissionState;
    .end local v20    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v22    # "installPermissionsChangedForUser":Z
    .end local v25    # "userId":I
    .end local v29    # "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v33    # "friendlyName":Ljava/lang/String;
    .local v1, "updatedUserIds":[I
    add-int/lit8 v0, v21, 0x1

    move v10, v8

    move-object v6, v11

    move-object v13, v12

    move/from16 v2, v17

    move-object/from16 v3, v24

    move-object/from16 v17, v26

    move/from16 v7, v27

    move-object/from16 v4, v28

    move-object/from16 v14, v30

    move-object/from16 v5, v31

    move-object/from16 v12, v32

    move-object/from16 v15, v41

    move-object/from16 v8, p0

    move-object/from16 v11, p3

    goto/16 :goto_183

    .line 2959
    .end local v1    # "updatedUserIds":[I
    .restart local v7    # "updatedUserIds":[I
    :catchall_ba2
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move-object/from16 v29, v7

    move/from16 v1, v19

    goto/16 :goto_cd5

    .end local v7    # "updatedUserIds":[I
    .restart local v15    # "updatedUserIds":[I
    :catchall_bad
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move-object/from16 v29, v15

    move/from16 v1, v19

    goto/16 :goto_cd5

    .end local v11    # "userIds":[I
    .end local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v25, "userIds":[I
    .local v31, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v33, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_bb8
    move-exception v0

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v26, v13

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move-object/from16 v29, v15

    move/from16 v1, v19

    .end local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v25    # "userIds":[I
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v11    # "userIds":[I
    .restart local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v31, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .end local v11    # "userIds":[I
    .end local v15    # "updatedUserIds":[I
    .end local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v7    # "updatedUserIds":[I
    .restart local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v25    # "userIds":[I
    .local v31, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_bcf
    move-exception v0

    move-object/from16 v24, v3

    move-object/from16 v30, v5

    move-object/from16 v26, v13

    move-object/from16 v11, v25

    move-object/from16 v28, v31

    move-object/from16 v31, v33

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move-object/from16 v29, v7

    move/from16 v1, v19

    .end local v5    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v13    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v25    # "userIds":[I
    .end local v33    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v11    # "userIds":[I
    .restart local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v31, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    goto/16 :goto_cd5

    .end local v7    # "updatedUserIds":[I
    .end local v11    # "userIds":[I
    .end local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .local v5, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v12, "updatedUserIds":[I
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v15, "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v25    # "userIds":[I
    .local v30, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v31, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_be6
    move-exception v0

    move-object/from16 v24, v3

    move v8, v10

    move-object v7, v12

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v5

    move-object/from16 v30, v14

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move-object/from16 v29, v7

    move/from16 v1, v19

    .end local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v25    # "userIds":[I
    .restart local v7    # "updatedUserIds":[I
    .restart local v11    # "userIds":[I
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v30, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v31, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    goto/16 :goto_cd5

    .end local v7    # "updatedUserIds":[I
    .end local v11    # "userIds":[I
    .end local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v12, "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v25    # "userIds":[I
    .local v29, "updatedUserIds":[I
    .local v30, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v31, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_c03
    move-exception v0

    move-object/from16 v24, v3

    move v8, v10

    move-object/from16 v32, v12

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v5

    move-object/from16 v30, v14

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move/from16 v1, v19

    .end local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v25    # "userIds":[I
    .restart local v11    # "userIds":[I
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v30, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v31, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    goto/16 :goto_cd5

    .end local v11    # "userIds":[I
    .end local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v29    # "updatedUserIds":[I
    .end local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v1    # "updatedUserIds":[I
    .restart local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v12, "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v25    # "userIds":[I
    .local v30, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v31, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_c1f
    move-exception v0

    move-object/from16 v29, v1

    move-object/from16 v24, v3

    move v8, v10

    move-object/from16 v32, v12

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move-object/from16 v11, v25

    move-object/from16 v12, v30

    move-object/from16 v28, v31

    move-object/from16 v31, v5

    move-object/from16 v30, v14

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move/from16 v1, v19

    .end local v1    # "updatedUserIds":[I
    .end local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v25    # "userIds":[I
    .restart local v11    # "userIds":[I
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v29    # "updatedUserIds":[I
    .local v30, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v31, "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    goto/16 :goto_cd5

    .end local v11    # "userIds":[I
    .end local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v27    # "uidTargetSdkVersion":I
    .end local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v29    # "updatedUserIds":[I
    .end local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v31    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v1    # "updatedUserIds":[I
    .local v4, "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v7, "uidTargetSdkVersion":I
    .local v12, "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .local v13, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v25    # "userIds":[I
    :catchall_c3d
    move-exception v0

    move-object/from16 v24, v3

    move-object/from16 v28, v4

    move-object/from16 v31, v5

    move/from16 v27, v7

    move v8, v10

    move-object/from16 v32, v12

    move-object v12, v13

    move-object/from16 v30, v14

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move-object/from16 v11, v25

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move-object/from16 v29, v1

    move/from16 v1, v19

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v7    # "uidTargetSdkVersion":I
    .end local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v25    # "userIds":[I
    .restart local v11    # "userIds":[I
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v27    # "uidTargetSdkVersion":I
    .restart local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v31    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    goto/16 :goto_cd5

    .end local v11    # "userIds":[I
    .end local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v27    # "uidTargetSdkVersion":I
    .end local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v31    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v6, "userIds":[I
    .restart local v7    # "uidTargetSdkVersion":I
    .local v12, "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_c5c
    move-exception v0

    move-object/from16 v24, v3

    move-object/from16 v28, v4

    move-object/from16 v31, v5

    move-object v11, v6

    move/from16 v27, v7

    move v8, v10

    move-object/from16 v32, v12

    move-object v12, v13

    move-object/from16 v30, v14

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move-object/from16 v29, v1

    move/from16 v1, v19

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v6    # "userIds":[I
    .end local v7    # "uidTargetSdkVersion":I
    .end local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v11    # "userIds":[I
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v27    # "uidTargetSdkVersion":I
    .restart local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v31    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    goto/16 :goto_cd5

    .end local v11    # "userIds":[I
    .end local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v27    # "uidTargetSdkVersion":I
    .end local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v31    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v6    # "userIds":[I
    .restart local v7    # "uidTargetSdkVersion":I
    .local v12, "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :cond_c7a
    move-object/from16 v24, v3

    move-object/from16 v28, v4

    move-object/from16 v31, v5

    move-object v11, v6

    move/from16 v27, v7

    move v8, v10

    move-object/from16 v32, v12

    move-object v12, v13

    move-object/from16 v30, v14

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    const/4 v13, 0x0

    const/4 v14, 0x1

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v6    # "userIds":[I
    .end local v7    # "uidTargetSdkVersion":I
    .end local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v11    # "userIds":[I
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v27    # "uidTargetSdkVersion":I
    .restart local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v31    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    :try_start_c8f
    monitor-exit v24
    :try_end_c90
    .catchall {:try_start_c8f .. :try_end_c90} :catchall_cb0

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2961
    move-object/from16 v2, p0

    invoke-direct {v2, v9, v8, v11, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkIfLegacyStorageOpsNeedToBeUpdated(Lcom/android/server/pm/pkg/AndroidPackage;Z[I[I)[I

    move-result-object v0

    .line 2972
    .end local v1    # "updatedUserIds":[I
    .local v0, "updatedUserIds":[I
    move-object/from16 v3, p4

    if-eqz v3, :cond_caf

    .line 2973
    if-eqz p3, :cond_ca3

    if-eqz v8, :cond_ca3

    if-nez v19, :cond_ca5

    :cond_ca3
    if-eqz v18, :cond_ca7

    :cond_ca5
    move v15, v14

    goto :goto_ca8

    :cond_ca7
    move v15, v13

    .line 2975
    :goto_ca8
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v1

    .line 2973
    invoke-virtual {v3, v0, v15, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onPermissionUpdated([IZI)V

    .line 2977
    :cond_caf
    return-void

    .line 2959
    .end local v0    # "updatedUserIds":[I
    .restart local v1    # "updatedUserIds":[I
    :catchall_cb0
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move-object/from16 v29, v1

    move/from16 v1, v19

    goto :goto_cd5

    .end local v1    # "updatedUserIds":[I
    .end local v11    # "userIds":[I
    .end local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v27    # "uidTargetSdkVersion":I
    .end local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v31    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .end local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v6    # "userIds":[I
    .restart local v7    # "uidTargetSdkVersion":I
    .local v12, "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .restart local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v22, "updatedUserIds":[I
    :catchall_cba
    move-exception v0

    move-object/from16 v24, v3

    move-object/from16 v28, v4

    move-object/from16 v31, v5

    move-object v11, v6

    move/from16 v27, v7

    move-object v2, v8

    move v8, v10

    move-object/from16 v32, v12

    move-object v12, v13

    move-object/from16 v30, v14

    move-object/from16 v41, v15

    move-object/from16 v26, v17

    move-object/from16 v3, p4

    move/from16 v1, v19

    move-object/from16 v29, v22

    .end local v4    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v5    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v6    # "userIds":[I
    .end local v7    # "uidTargetSdkVersion":I
    .end local v13    # "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v14    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v15    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    .end local v17    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v19    # "installPermissionsChanged":Z
    .end local v22    # "updatedUserIds":[I
    .local v1, "installPermissionsChanged":Z
    .restart local v11    # "userIds":[I
    .local v12, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v26    # "shouldGrantInternalPermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v27    # "uidTargetSdkVersion":I
    .restart local v28    # "shouldGrantSignaturePermission":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v29    # "updatedUserIds":[I
    .restart local v30    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v31    # "isPrivilegedPermissionAllowlisted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v32    # "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .restart local v41    # "isPermissionPolicyInitialized":Landroid/util/SparseBooleanArray;
    :goto_cd5
    :try_start_cd5
    monitor-exit v24
    :try_end_cd6
    .catchall {:try_start_cd5 .. :try_end_cd6} :catchall_cda

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    :catchall_cda
    move-exception v0

    goto :goto_cd5
.end method

.method private revokePermissionFromPackageForUser(Ljava/lang/String;Ljava/lang/String;ZILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    .registers 16
    .param p1, "pName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "overridePolicy"    # Z
    .param p4, "userId"    # I
    .param p5, "callback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 4164
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 4165
    const-wide/16 v2, 0x0

    const/16 v4, 0x3e8

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/pm/PackageManagerInternal;->getApplicationInfo(Ljava/lang/String;JII)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 4167
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v0, :cond_15

    iget v1, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v2, 0x17

    if-ge v1, v2, :cond_15

    .line 4169
    return-void

    .line 4172
    :cond_15
    invoke-direct {p0, p1, p2, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_47

    .line 4175
    const/16 v6, 0x3e8

    const/4 v8, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v7, p4

    move-object v9, p5

    :try_start_24
    invoke-direct/range {v2 .. v9}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    :try_end_27
    .catch Ljava/lang/IllegalArgumentException; {:try_start_24 .. :try_end_27} :catch_28

    .line 4188
    goto :goto_47

    .line 4181
    :catch_28
    move-exception v1

    .line 4182
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to revoke "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PermissionManager"

    invoke-static {v3, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4190
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :cond_47
    :goto_47
    return-void
.end method

.method private revokePermissionsNoLongerImplicitLocked(Lcom/android/server/pm/permission/UidPermissionState;Ljava/lang/String;Ljava/util/Collection;II[I)[I
    .registers 23
    .param p1, "ps"    # Lcom/android/server/pm/permission/UidPermissionState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/util/Collection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "uidTargetSdkVersion"    # I
    .param p5, "userId"    # I
    .param p6, "updatedUserIds"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/permission/UidPermissionState;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;II[I)[I"
        }
    .end annotation

    .line 3007
    .local p3, "uidImplicitPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    move-object/from16 v0, p1

    const/16 v1, 0x17

    const/4 v2, 0x0

    move/from16 v3, p4

    if-lt v3, v1, :cond_b

    const/4 v1, 0x1

    goto :goto_c

    :cond_b
    move v1, v2

    .line 3009
    .local v1, "supportsRuntimePermissions":Z
    :goto_c
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/permission/UidPermissionState;->getGrantedPermissions()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object/from16 v5, p6

    .end local p6    # "updatedUserIds":[I
    .local v5, "updatedUserIds":[I
    :goto_16
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_be

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 3010
    .local v6, "permission":Ljava/lang/String;
    move-object/from16 v7, p3

    invoke-interface {v7, v6}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b6

    .line 3011
    move-object/from16 v8, p0

    iget-object v9, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v9, v6}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v9

    .line 3012
    .local v9, "bp":Lcom/android/server/pm/permission/Permission;
    if-eqz v9, :cond_b1

    invoke-virtual {v9}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v10

    if-eqz v10, :cond_b1

    .line 3013
    invoke-virtual {v0, v6}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionFlags(Ljava/lang/String;)I

    move-result v10

    .line 3014
    .local v10, "flags":I
    and-int/lit16 v11, v10, 0x80

    if-eqz v11, :cond_ac

    .line 3015
    const/16 v11, 0x80

    .line 3020
    .local v11, "flagsToRemove":I
    const/4 v12, 0x0

    .line 3021
    .local v12, "preserveGrant":Z
    sget-object v13, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->NEARBY_DEVICES_PERMISSIONS:Ljava/util/List;

    invoke-static {v13, v6}, Lcom/android/internal/util/ArrayUtils;->contains(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result v13

    nop

    if-eqz v13, :cond_60

    .line 3022
    const-string v13, "android.permission.ACCESS_BACKGROUND_LOCATION"

    invoke-virtual {v0, v13}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionGranted(Ljava/lang/String;)Z

    move-result v14

    nop

    if-eqz v14, :cond_60

    .line 3024
    invoke-virtual {v0, v13}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionFlags(Ljava/lang/String;)I

    move-result v13

    and-int/lit16 v13, v13, 0x88

    if-nez v13, :cond_60

    .line 3028
    const/4 v12, 0x1

    .line 3031
    :cond_60
    and-int/lit8 v13, v10, 0x34

    if-nez v13, :cond_a0

    if-eqz v1, :cond_a0

    if-nez v12, :cond_a0

    .line 3034
    invoke-virtual {v0, v9}, Lcom/android/server/pm/permission/UidPermissionState;->revokePermission(Lcom/android/server/pm/permission/Permission;)Z

    move-result v13

    if-eqz v13, :cond_9b

    .line 3035
    sget-boolean v13, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    if-eqz v13, :cond_98

    .line 3036
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Revoking runtime permission "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " for "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v14, p2

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " as it is now requested"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v15, "PermissionManager"

    invoke-static {v15, v13}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9d

    .line 3035
    :cond_98
    move-object/from16 v14, p2

    goto :goto_9d

    .line 3034
    :cond_9b
    move-object/from16 v14, p2

    .line 3042
    :goto_9d
    or-int/lit8 v11, v11, 0x3

    goto :goto_a2

    .line 3031
    :cond_a0
    move-object/from16 v14, p2

    .line 3045
    :goto_a2
    invoke-virtual {v0, v9, v11, v2}, Lcom/android/server/pm/permission/UidPermissionState;->updatePermissionFlags(Lcom/android/server/pm/permission/Permission;II)Z

    .line 3046
    move/from16 v13, p5

    invoke-static {v5, v13}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v5

    goto :goto_bc

    .line 3014
    .end local v11    # "flagsToRemove":I
    .end local v12    # "preserveGrant":Z
    :cond_ac
    move-object/from16 v14, p2

    move/from16 v13, p5

    goto :goto_bc

    .line 3012
    .end local v10    # "flags":I
    :cond_b1
    move-object/from16 v14, p2

    move/from16 v13, p5

    goto :goto_bc

    .line 3010
    .end local v9    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_b6
    move-object/from16 v8, p0

    move-object/from16 v14, p2

    move/from16 v13, p5

    .line 3050
    .end local v6    # "permission":Ljava/lang/String;
    :goto_bc
    goto/16 :goto_16

    .line 3052
    :cond_be
    move-object/from16 v8, p0

    move-object/from16 v14, p2

    move-object/from16 v7, p3

    move/from16 v13, p5

    return-object v5
.end method

.method private revokeRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    .registers 17
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "overridePolicy"    # Z
    .param p4, "callingUid"    # I
    .param p5, "userId"    # I
    .param p6, "reason"    # Ljava/lang/String;
    .param p7, "callback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    .line 1534
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZZIILjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    .line 1536
    return-void
.end method

.method private revokeRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZZIILjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    .registers 25
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "overridePolicy"    # Z
    .param p4, "overrideKill"    # Z
    .param p5, "callingUid"    # I
    .param p6, "userId"    # I
    .param p7, "reason"    # Ljava/lang/String;
    .param p8, "callback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    .line 1548
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p5

    move/from16 v11, p6

    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0, v11}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    if-nez v0, :cond_29

    .line 1549
    const-string v0, "PermissionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No such user:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1550
    return-void

    .line 1553
    :cond_29
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.REVOKE_RUNTIME_PERMISSIONS"

    const-string/jumbo v2, "revokeRuntimePermission"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1557
    const/4 v5, 0x1

    const-string/jumbo v6, "revokeRuntimePermission"

    const/4 v4, 0x1

    move-object/from16 v1, p0

    move/from16 v2, p5

    move/from16 v3, p6

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 1562
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, v8}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v12

    .line 1563
    .local v12, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v12, :cond_60

    .line 1564
    const-string v0, "PermissionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1565
    return-void

    .line 1567
    :cond_60
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    const/4 v1, 0x0

    invoke-virtual {v0, v8, v10, v11, v1}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v0

    if-nez v0, :cond_239

    .line 1573
    iget-object v2, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 1574
    :try_start_6f
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v0, v9}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v0

    .line 1575
    .local v0, "permission":Lcom/android/server/pm/permission/Permission;
    if-eqz v0, :cond_21d

    .line 1578
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRole()Z

    move-result v3

    move v13, v3

    .line 1579
    .end local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    .local v13, "isRolePermission":Z
    monitor-exit v2
    :try_end_7d
    .catchall {:try_start_6f .. :try_end_7d} :catchall_21b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1580
    if-eqz v13, :cond_90

    .line 1582
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    if-eq v10, v0, :cond_8e

    invoke-direct {v7, v10}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mayManageRolePermission(I)Z

    move-result v0

    if-eqz v0, :cond_90

    :cond_8e
    const/4 v1, 0x1

    goto :goto_91

    :cond_90
    nop

    :goto_91
    move v14, v1

    .line 1585
    .local v14, "mayRevokeRolePermission":Z
    iget-object v1, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 1586
    :try_start_98
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v0, v9}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v0

    .line 1587
    .local v0, "bp":Lcom/android/server/pm/permission/Permission;
    if-eqz v0, :cond_1ff

    .line 1591
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v2

    move v15, v2

    .line 1592
    .local v15, "isRuntimePermission":Z
    if-nez v15, :cond_ad

    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isDevelopment()Z

    move-result v2

    if-eqz v2, :cond_ae

    :cond_ad
    goto :goto_fe

    .line 1594
    :cond_ae
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRole()Z

    move-result v2

    if-eqz v2, :cond_d6

    .line 1595
    if-eqz v14, :cond_b7

    goto :goto_fe

    .line 1596
    :cond_b7
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Permission "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is managed by role"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v13    # "isRolePermission":Z
    .end local v14    # "mayRevokeRolePermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "overrideKill":Z
    .end local p5    # "callingUid":I
    .end local p6    # "userId":I
    .end local p7    # "reason":Ljava/lang/String;
    .end local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v2

    .line 1643
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v15    # "isRuntimePermission":Z
    .restart local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v13    # "isRolePermission":Z
    .restart local v14    # "mayRevokeRolePermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "overrideKill":Z
    .restart local p5    # "callingUid":I
    .restart local p6    # "userId":I
    .restart local p7    # "reason":Ljava/lang/String;
    .restart local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :catchall_d3
    move-exception v0

    goto/16 :goto_216

    .line 1599
    .restart local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v15    # "isRuntimePermission":Z
    :cond_d6
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Permission "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " requested by "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1600
    invoke-interface {v12}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is not a changeable permission type"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v13    # "isRolePermission":Z
    .end local v14    # "mayRevokeRolePermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "overrideKill":Z
    .end local p5    # "callingUid":I
    .end local p6    # "userId":I
    .end local p7    # "reason":Ljava/lang/String;
    .end local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v2

    .line 1603
    .restart local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v13    # "isRolePermission":Z
    .restart local v14    # "mayRevokeRolePermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "overrideKill":Z
    .restart local p5    # "callingUid":I
    .restart local p6    # "userId":I
    .restart local p7    # "reason":Ljava/lang/String;
    .restart local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :goto_fe
    invoke-direct {v7, v12, v11}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v2

    .line 1604
    .local v2, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v2, :cond_12b

    .line 1605
    const-string v3, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Missing permissions state for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v12}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " and user "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1607
    monitor-exit v1
    :try_end_127
    .catchall {:try_start_98 .. :try_end_127} :catchall_d3

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1610
    :cond_12b
    :try_start_12b
    invoke-virtual {v2, v9}, Lcom/android/server/pm/permission/UidPermissionState;->hasPermissionState(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_15f

    .line 1611
    invoke-interface {v12}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13c

    goto :goto_15f

    .line 1612
    :cond_13c
    new-instance v3, Ljava/lang/SecurityException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Package "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v12}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " has not requested permission "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v13    # "isRolePermission":Z
    .end local v14    # "mayRevokeRolePermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "overrideKill":Z
    .end local p5    # "callingUid":I
    .end local p6    # "userId":I
    .end local p7    # "reason":Ljava/lang/String;
    .end local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v3

    .line 1620
    .restart local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v13    # "isRolePermission":Z
    .restart local v14    # "mayRevokeRolePermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "overrideKill":Z
    .restart local p5    # "callingUid":I
    .restart local p6    # "userId":I
    .restart local p7    # "reason":Ljava/lang/String;
    .restart local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :cond_15f
    :goto_15f
    invoke-interface {v12}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v3

    const/16 v4, 0x17

    if-ge v3, v4, :cond_172

    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v3

    if-eqz v3, :cond_172

    .line 1621
    monitor-exit v1
    :try_end_16e
    .catchall {:try_start_12b .. :try_end_16e} :catchall_d3

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1624
    :cond_172
    :try_start_172
    invoke-virtual {v2, v9}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionFlags(Ljava/lang/String;)I

    move-result v3

    .line 1626
    .local v3, "flags":I
    and-int/lit8 v4, v3, 0x10

    if-eqz v4, :cond_1a2

    .line 1627
    invoke-static {}, Landroid/os/UserHandle;->getCallingAppId()I

    move-result v4

    const/16 v5, 0x3e8

    if-ne v4, v5, :cond_183

    goto :goto_1a2

    .line 1628
    :cond_183
    new-instance v4, Ljava/lang/SecurityException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Non-System UID cannot revoke system fixed permission "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " for package "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v13    # "isRolePermission":Z
    .end local v14    # "mayRevokeRolePermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "overrideKill":Z
    .end local p5    # "callingUid":I
    .end local p6    # "userId":I
    .end local p7    # "reason":Ljava/lang/String;
    .end local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v4

    .line 1631
    .restart local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v13    # "isRolePermission":Z
    .restart local v14    # "mayRevokeRolePermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "overrideKill":Z
    .restart local p5    # "callingUid":I
    .restart local p6    # "userId":I
    .restart local p7    # "reason":Ljava/lang/String;
    .restart local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :cond_1a2
    :goto_1a2
    if-nez p3, :cond_1a8

    and-int/lit8 v4, v3, 0x4

    if-nez v4, :cond_1a9

    :cond_1a8
    goto :goto_1c8

    .line 1632
    :cond_1a9
    new-instance v4, Ljava/lang/SecurityException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Cannot revoke policy fixed permission "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " for package "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v13    # "isRolePermission":Z
    .end local v14    # "mayRevokeRolePermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "overrideKill":Z
    .end local p5    # "callingUid":I
    .end local p6    # "userId":I
    .end local p7    # "reason":Ljava/lang/String;
    .end local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v4

    .line 1640
    .restart local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v13    # "isRolePermission":Z
    .restart local v14    # "mayRevokeRolePermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "overrideKill":Z
    .restart local p5    # "callingUid":I
    .restart local p6    # "userId":I
    .restart local p7    # "reason":Ljava/lang/String;
    .restart local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :goto_1c8
    invoke-virtual {v2, v0}, Lcom/android/server/pm/permission/UidPermissionState;->revokePermission(Lcom/android/server/pm/permission/Permission;)Z

    move-result v4

    if-nez v4, :cond_1d3

    .line 1641
    monitor-exit v1
    :try_end_1cf
    .catchall {:try_start_172 .. :try_end_1cf} :catchall_d3

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 1640
    :cond_1d3
    nop

    .line 1643
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v3    # "flags":I
    :try_start_1d4
    monitor-exit v1
    :try_end_1d5
    .catchall {:try_start_1d4 .. :try_end_1d5} :catchall_d3

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1645
    if-eqz v15, :cond_1df

    .line 1646
    const/16 v0, 0x4dd

    invoke-direct {v7, v0, v9, v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->logPermission(ILjava/lang/String;Ljava/lang/String;)V

    .line 1650
    :cond_1df
    if-eqz p8, :cond_1fe

    .line 1651
    if-eqz v15, :cond_1f9

    .line 1652
    invoke-interface {v12}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v0

    invoke-static {v11, v0}, Landroid/os/UserHandle;->getUid(II)I

    move-result v2

    move-object/from16 v1, p8

    move/from16 v3, p6

    move-object/from16 v4, p7

    move/from16 v5, p4

    move-object/from16 v6, p2

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onPermissionRevoked(IILjava/lang/String;ZLjava/lang/String;)V

    goto :goto_1fe

    .line 1655
    :cond_1f9
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    invoke-virtual {v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onInstallPermissionRevoked()V

    .line 1658
    :cond_1fe
    :goto_1fe
    return-void

    .line 1588
    .end local v15    # "isRuntimePermission":Z
    .restart local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_1ff
    :try_start_1ff
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown permission: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v13    # "isRolePermission":Z
    .end local v14    # "mayRevokeRolePermission":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "overrideKill":Z
    .end local p5    # "callingUid":I
    .end local p6    # "userId":I
    .end local p7    # "reason":Ljava/lang/String;
    .end local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v2

    .line 1643
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v13    # "isRolePermission":Z
    .restart local v14    # "mayRevokeRolePermission":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "overrideKill":Z
    .restart local p5    # "callingUid":I
    .restart local p6    # "userId":I
    .restart local p7    # "reason":Ljava/lang/String;
    .restart local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :goto_216
    monitor-exit v1
    :try_end_217
    .catchall {:try_start_1ff .. :try_end_217} :catchall_d3

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 1579
    .end local v13    # "isRolePermission":Z
    .end local v14    # "mayRevokeRolePermission":Z
    :catchall_21b
    move-exception v0

    goto :goto_234

    .line 1576
    .local v0, "permission":Lcom/android/server/pm/permission/Permission;
    :cond_21d
    :try_start_21d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown permission: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p3    # "overridePolicy":Z
    .end local p4    # "overrideKill":Z
    .end local p5    # "callingUid":I
    .end local p6    # "userId":I
    .end local p7    # "reason":Ljava/lang/String;
    .end local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v1

    .line 1579
    .end local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    .restart local v12    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p3    # "overridePolicy":Z
    .restart local p4    # "overrideKill":Z
    .restart local p5    # "callingUid":I
    .restart local p6    # "userId":I
    .restart local p7    # "reason":Ljava/lang/String;
    .restart local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :goto_234
    monitor-exit v2
    :try_end_235
    .catchall {:try_start_21d .. :try_end_235} :catchall_21b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 1569
    :cond_239
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private revokeRuntimePermissionsIfGroupChangedInternal(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 24
    .param p1, "newPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "oldPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2173
    move-object/from16 v8, p0

    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v9

    .line 2174
    .local v9, "numOldPackagePermissions":I
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0, v9}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v10, v0

    .line 2177
    .local v10, "oldPermissionNameToGroupName":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_11
    if-ge v0, v9, :cond_35

    .line 2178
    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/pm/pkg/component/ParsedPermission;

    .line 2180
    .local v1, "permission":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    invoke-interface {v1}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getParsedPermissionGroup()Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    move-result-object v2

    if-eqz v2, :cond_32

    .line 2181
    invoke-interface {v1}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v2

    .line 2182
    invoke-interface {v1}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getParsedPermissionGroup()Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getName()Ljava/lang/String;

    move-result-object v3

    .line 2181
    invoke-virtual {v10, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2177
    .end local v1    # "permission":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    :cond_32
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_35
    nop

    .line 2186
    .end local v0    # "i":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v11

    .line 2187
    .local v11, "callingUid":I
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v12

    .line 2188
    .local v12, "numNewPackagePermissions":I
    const/4 v0, 0x0

    move v13, v0

    .local v13, "newPermissionNum":I
    :goto_44
    if-ge v13, v12, :cond_bd

    .line 2190
    nop

    .line 2191
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/android/internal/pm/pkg/component/ParsedPermission;

    .line 2192
    .local v14, "newPermission":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    invoke-static {v14}, Lcom/android/internal/pm/pkg/component/ParsedPermissionUtils;->getProtection(Lcom/android/internal/pm/pkg/component/ParsedPermission;)I

    move-result v15

    .line 2194
    .local v15, "newProtection":I
    and-int/lit8 v0, v15, 0x1

    if-eqz v0, :cond_b4

    .line 2195
    invoke-interface {v14}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v7

    .line 2197
    .local v7, "permissionName":Ljava/lang/String;
    invoke-interface {v14}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getParsedPermissionGroup()Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    move-result-object v0

    if-nez v0, :cond_66

    .line 2198
    const/4 v0, 0x0

    goto :goto_6e

    :cond_66
    invoke-interface {v14}, Lcom/android/internal/pm/pkg/component/ParsedPermission;->getParsedPermissionGroup()Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_6e
    move-object v6, v0

    .line 2199
    .local v6, "newPermissionGroupName":Ljava/lang/String;
    invoke-virtual {v10, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    .line 2202
    .local v5, "oldPermissionGroupName":Ljava/lang/String;
    if-eqz v6, :cond_ab

    .line 2203
    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a2

    .line 2204
    iget-object v0, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v16

    .line 2205
    .local v16, "userIds":[I
    iget-object v4, v8, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    new-instance v3, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda9;

    move-object v0, v3

    move-object/from16 v1, p0

    move-object/from16 v2, v16

    move-object v8, v3

    move-object v3, v7

    move/from16 v17, v9

    move-object v9, v4

    .end local v9    # "numOldPackagePermissions":I
    .local v17, "numOldPackagePermissions":I
    move-object/from16 v4, p1

    move-object/from16 v18, v5

    .end local v5    # "oldPermissionGroupName":Ljava/lang/String;
    .local v18, "oldPermissionGroupName":Ljava/lang/String;
    move-object/from16 v19, v6

    .end local v6    # "newPermissionGroupName":Ljava/lang/String;
    .local v19, "newPermissionGroupName":Ljava/lang/String;
    move-object/from16 v20, v7

    .end local v7    # "permissionName":Ljava/lang/String;
    .local v20, "permissionName":Ljava/lang/String;
    move v7, v11

    invoke-direct/range {v0 .. v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;[ILjava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v9, v8}, Landroid/content/pm/PackageManagerInternal;->forEachPackage(Ljava/util/function/Consumer;)V

    goto :goto_b6

    .line 2203
    .end local v16    # "userIds":[I
    .end local v17    # "numOldPackagePermissions":I
    .end local v18    # "oldPermissionGroupName":Ljava/lang/String;
    .end local v19    # "newPermissionGroupName":Ljava/lang/String;
    .end local v20    # "permissionName":Ljava/lang/String;
    .restart local v5    # "oldPermissionGroupName":Ljava/lang/String;
    .restart local v6    # "newPermissionGroupName":Ljava/lang/String;
    .restart local v7    # "permissionName":Ljava/lang/String;
    .restart local v9    # "numOldPackagePermissions":I
    :cond_a2
    move-object/from16 v18, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move/from16 v17, v9

    .end local v5    # "oldPermissionGroupName":Ljava/lang/String;
    .end local v6    # "newPermissionGroupName":Ljava/lang/String;
    .end local v7    # "permissionName":Ljava/lang/String;
    .end local v9    # "numOldPackagePermissions":I
    .restart local v17    # "numOldPackagePermissions":I
    .restart local v18    # "oldPermissionGroupName":Ljava/lang/String;
    .restart local v19    # "newPermissionGroupName":Ljava/lang/String;
    .restart local v20    # "permissionName":Ljava/lang/String;
    goto :goto_b6

    .line 2202
    .end local v17    # "numOldPackagePermissions":I
    .end local v18    # "oldPermissionGroupName":Ljava/lang/String;
    .end local v19    # "newPermissionGroupName":Ljava/lang/String;
    .end local v20    # "permissionName":Ljava/lang/String;
    .restart local v5    # "oldPermissionGroupName":Ljava/lang/String;
    .restart local v6    # "newPermissionGroupName":Ljava/lang/String;
    .restart local v7    # "permissionName":Ljava/lang/String;
    .restart local v9    # "numOldPackagePermissions":I
    :cond_ab
    move-object/from16 v18, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move/from16 v17, v9

    .end local v5    # "oldPermissionGroupName":Ljava/lang/String;
    .end local v6    # "newPermissionGroupName":Ljava/lang/String;
    .end local v7    # "permissionName":Ljava/lang/String;
    .end local v9    # "numOldPackagePermissions":I
    .restart local v17    # "numOldPackagePermissions":I
    .restart local v18    # "oldPermissionGroupName":Ljava/lang/String;
    .restart local v19    # "newPermissionGroupName":Ljava/lang/String;
    .restart local v20    # "permissionName":Ljava/lang/String;
    goto :goto_b6

    .line 2194
    .end local v17    # "numOldPackagePermissions":I
    .end local v18    # "oldPermissionGroupName":Ljava/lang/String;
    .end local v19    # "newPermissionGroupName":Ljava/lang/String;
    .end local v20    # "permissionName":Ljava/lang/String;
    .restart local v9    # "numOldPackagePermissions":I
    :cond_b4
    move/from16 v17, v9

    .line 2189
    .end local v9    # "numOldPackagePermissions":I
    .end local v14    # "newPermission":Lcom/android/internal/pm/pkg/component/ParsedPermission;
    .end local v15    # "newProtection":I
    .restart local v17    # "numOldPackagePermissions":I
    :goto_b6
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v8, p0

    move/from16 v9, v17

    goto :goto_44

    .line 2188
    .end local v17    # "numOldPackagePermissions":I
    .restart local v9    # "numOldPackagePermissions":I
    :cond_bd
    nop

    .line 2232
    .end local v13    # "newPermissionNum":I
    return-void
.end method

.method private revokeRuntimePermissionsIfPermissionDefinitionChangedInternal(Ljava/util/List;)V
    .registers 15
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2242
    .local p1, "permissionsToRevoke":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v0

    .line 2243
    .local v0, "userIds":[I
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    .line 2244
    .local v7, "numPermissions":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v8

    .line 2246
    .local v8, "callingUid":I
    const/4 v1, 0x0

    move v9, v1

    .local v9, "permNum":I
    :goto_10
    if-ge v9, v7, :cond_5a

    .line 2247
    invoke-interface {p1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Ljava/lang/String;

    .line 2249
    .local v10, "permName":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 2250
    :try_start_1f
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2, v10}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v2

    .line 2251
    .local v2, "bp":Lcom/android/server/pm/permission/Permission;
    if-eqz v2, :cond_33

    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isInternal()Z

    move-result v3

    if-nez v3, :cond_36

    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v3

    if-nez v3, :cond_36

    :cond_33
    goto :goto_4e

    .line 2255
    .end local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    :catchall_34
    move-exception v2

    goto :goto_55

    .line 2254
    .restart local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_36
    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isInternal()Z

    move-result v5

    .line 2255
    .end local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    .local v5, "isInternalPermission":Z
    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_1f .. :try_end_3b} :catchall_34

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2256
    iget-object v11, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    new-instance v12, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda0;

    move-object v1, v12

    move-object v2, p0

    move-object v3, v0

    move-object v4, v10

    move v6, v8

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;[ILjava/lang/String;ZI)V

    invoke-virtual {v11, v12}, Landroid/content/pm/PackageManagerInternal;->forEachPackage(Ljava/util/function/Consumer;)V

    goto :goto_52

    .line 2252
    .end local v5    # "isInternalPermission":Z
    .restart local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    :goto_4e
    :try_start_4e
    monitor-exit v1
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_34

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2246
    .end local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v10    # "permName":Ljava/lang/String;
    :goto_52
    add-int/lit8 v9, v9, 0x1

    goto :goto_10

    .line 2255
    .restart local v10    # "permName":Ljava/lang/String;
    :goto_55
    :try_start_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_34

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2

    .line 2246
    .end local v10    # "permName":Ljava/lang/String;
    :cond_5a
    nop

    .line 2300
    .end local v9    # "permNum":I
    return-void
.end method

.method private revokeSharedUserPermissionsForLeavingPackageInternal(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/util/List;I)V
    .registers 16
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "appId"    # I
    .param p3    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "I",
            "Ljava/util/List<",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ">;I)V"
        }
    .end annotation

    .line 3810
    .local p3, "sharedUserPkgs":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    if-nez p1, :cond_a

    .line 3811
    const-string v0, "PermissionManager"

    const-string v1, "Trying to update info for null package. Just ignoring"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3812
    return-void

    .line 3816
    :cond_a
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 3817
    return-void

    .line 3820
    :cond_11
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3821
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 3820
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManagerInternal;->getDisabledSystemPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 3822
    .local v0, "disabledPs":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v0, :cond_29

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v1

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v2

    if-ne v1, v2, :cond_29

    const/4 v1, 0x1

    goto :goto_2a

    :cond_29
    const/4 v1, 0x0

    .line 3824
    .local v1, "isShadowingSystemPkg":Z
    :goto_2a
    const/4 v2, 0x0

    .line 3826
    .local v2, "shouldKillUid":Z
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_33
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 3828
    .local v4, "eachPerm":Ljava/lang/String;
    const/4 v5, 0x0

    .line 3829
    .local v5, "used":Z
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_44
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    nop

    if-eqz v7, :cond_6e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/pkg/AndroidPackage;

    .line 3830
    .local v7, "sharedUserpkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v7, :cond_6d

    .line 3831
    invoke-interface {v7}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6d

    .line 3832
    invoke-interface {v7}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6d

    .line 3833
    const/4 v5, 0x1

    .line 3834
    goto :goto_6e

    .line 3836
    .end local v7    # "sharedUserpkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_6d
    goto :goto_44

    .line 3837
    :cond_6e
    :goto_6e
    if-eqz v5, :cond_71

    .line 3838
    goto :goto_33

    .line 3843
    :cond_71
    if-eqz v1, :cond_82

    .line 3844
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v6

    invoke-interface {v6}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_82

    .line 3845
    goto :goto_33

    .line 3848
    :cond_82
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v6

    .line 3849
    :try_start_88
    invoke-direct {p0, p2, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(II)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v7

    .line 3850
    .local v7, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v7, :cond_b8

    .line 3851
    const-string v8, "PermissionManager"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Missing permissions state for "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " and user "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3853
    monitor-exit v6
    :try_end_b1
    .catchall {:try_start_88 .. :try_end_b1} :catchall_b6

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto/16 :goto_33

    .line 3866
    .end local v7    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_b6
    move-exception v3

    goto :goto_dd

    .line 3856
    .restart local v7    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_b8
    :try_start_b8
    iget-object v8, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v8, v4}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v8

    .line 3857
    .local v8, "bp":Lcom/android/server/pm/permission/Permission;
    if-nez v8, :cond_c6

    .line 3858
    monitor-exit v6
    :try_end_c1
    .catchall {:try_start_b8 .. :try_end_c1} :catchall_b6

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto/16 :goto_33

    .line 3863
    :cond_c6
    :try_start_c6
    invoke-virtual {v8}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lcom/android/server/pm/permission/UidPermissionState;->removePermissionState(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_d7

    invoke-virtual {v8}, Lcom/android/server/pm/permission/Permission;->hasGids()Z

    move-result v9

    if-eqz v9, :cond_d7

    .line 3864
    const/4 v2, 0x1

    .line 3866
    .end local v7    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v8    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_d7
    monitor-exit v6
    :try_end_d8
    .catchall {:try_start_c6 .. :try_end_d8} :catchall_b6

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 3867
    .end local v4    # "eachPerm":Ljava/lang/String;
    .end local v5    # "used":Z
    goto/16 :goto_33

    .line 3866
    .restart local v4    # "eachPerm":Ljava/lang/String;
    .restart local v5    # "used":Z
    :goto_dd
    :try_start_dd
    monitor-exit v6
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_b6

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3

    .line 3870
    .end local v4    # "eachPerm":Ljava/lang/String;
    .end local v5    # "used":Z
    :cond_e2
    if-eqz v2, :cond_ee

    .line 3871
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mHandler:Landroid/os/Handler;

    new-instance v4, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda13;

    invoke-direct {v4, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda13;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3876
    :cond_ee
    return-void
.end method

.method private revokeStoragePermissionsIfScopeExpandedInternal(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 28
    .param p1, "newPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "oldPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2073
    move-object/from16 v9, p0

    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    const/4 v11, 0x0

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_13

    .line 2074
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    if-ge v0, v1, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    move v0, v11

    :goto_14
    move v12, v0

    .line 2075
    .local v12, "downgradedSdk":Z
    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    if-ge v0, v1, :cond_23

    .line 2076
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    if-lt v0, v1, :cond_23

    const/4 v0, 0x1

    goto :goto_24

    :cond_23
    move v0, v11

    :goto_24
    move v13, v0

    .line 2077
    .local v13, "upgradedSdk":Z
    if-nez v13, :cond_35

    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/AndroidPackage;->isRequestLegacyExternalStorage()Z

    move-result v0

    if-nez v0, :cond_35

    .line 2078
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isRequestLegacyExternalStorage()Z

    move-result v0

    if-eqz v0, :cond_35

    const/4 v0, 0x1

    goto :goto_36

    :cond_35
    move v0, v11

    :goto_36
    move v14, v0

    .line 2080
    .local v14, "newlyRequestsLegacy":Z
    if-nez v14, :cond_3c

    if-nez v12, :cond_3c

    .line 2081
    return-void

    .line 2084
    :cond_3c
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v15

    .line 2085
    .local v15, "callingUid":I
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllUserIds()[I

    move-result-object v8

    array-length v7, v8

    move v6, v11

    :goto_46
    if-ge v6, v7, :cond_16b

    aget v5, v8, v6

    .line 2086
    .local v5, "userId":I
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_52
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_160

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    .line 2087
    .local v4, "permName":Ljava/lang/String;
    nop

    .line 2088
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 2087
    invoke-virtual {v9, v4, v11, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionInfo(Ljava/lang/String;ILjava/lang/String;)Landroid/content/pm/PermissionInfo;

    move-result-object v3

    .line 2089
    .local v3, "permInfo":Landroid/content/pm/PermissionInfo;
    if-nez v3, :cond_6b

    .line 2090
    goto :goto_52

    .line 2092
    :cond_6b
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->STORAGE_PERMISSIONS:Ljava/util/List;

    iget-object v1, v3, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_8e

    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_AURAL_PERMISSIONS:Ljava/util/Set;

    iget-object v1, v3, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    .line 2093
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_8e

    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_VISUAL_PERMISSIONS:Ljava/util/Set;

    iget-object v1, v3, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    .line 2094
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8c

    goto :goto_8e

    :cond_8c
    move v0, v11

    goto :goto_8f

    :cond_8e
    :goto_8e
    const/4 v0, 0x1

    :goto_8f
    move/from16 v17, v0

    .line 2095
    .local v17, "isStorageOrMedia":Z
    if-nez v17, :cond_94

    .line 2096
    goto :goto_52

    .line 2098
    :cond_94
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v3, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    const-string v2, "default:0"

    invoke-virtual {v9, v0, v1, v2, v5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    and-int/lit8 v0, v0, 0x14

    if-eqz v0, :cond_a6

    const/4 v0, 0x1

    goto :goto_a7

    :cond_a6
    move v0, v11

    :goto_a7
    move/from16 v18, v0

    .line 2101
    .local v18, "isSystemOrPolicyFixed":Z
    if-eqz v18, :cond_ac

    .line 2102
    goto :goto_52

    .line 2105
    :cond_ac
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Revoking permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v3, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " from package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2107
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " as either the sdk downgraded "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " or newly requested legacy full storage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "171430330"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 2105
    const v1, 0x534e4554

    invoke-static {v1, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 2112
    :try_start_ef
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v0, v3, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    iget-object v1, v9, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :try_end_f7
    .catch Ljava/lang/IllegalStateException; {:try_start_ef .. :try_end_f7} :catch_11c
    .catch Ljava/lang/SecurityException; {:try_start_ef .. :try_end_f7} :catch_11c

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v1

    move-object/from16 v1, p0

    move-object v10, v3

    .end local v3    # "permInfo":Landroid/content/pm/PermissionInfo;
    .local v10, "permInfo":Landroid/content/pm/PermissionInfo;
    move-object v3, v0

    move-object/from16 v22, v4

    .end local v4    # "permName":Ljava/lang/String;
    .local v22, "permName":Ljava/lang/String;
    move/from16 v4, v19

    move/from16 v19, v5

    .end local v5    # "userId":I
    .local v19, "userId":I
    move v5, v15

    move/from16 v23, v6

    move/from16 v6, v19

    move/from16 v24, v7

    move-object/from16 v7, v20

    move-object/from16 v20, v8

    move-object/from16 v8, v21

    :try_start_114
    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    :try_end_117
    .catch Ljava/lang/IllegalStateException; {:try_start_114 .. :try_end_117} :catch_11a
    .catch Ljava/lang/SecurityException; {:try_start_114 .. :try_end_117} :catch_11a

    .line 2117
    move/from16 v2, v19

    goto :goto_157

    .line 2114
    :catch_11a
    move-exception v0

    goto :goto_128

    .end local v10    # "permInfo":Landroid/content/pm/PermissionInfo;
    .end local v19    # "userId":I
    .end local v22    # "permName":Ljava/lang/String;
    .restart local v3    # "permInfo":Landroid/content/pm/PermissionInfo;
    .restart local v4    # "permName":Ljava/lang/String;
    .restart local v5    # "userId":I
    :catch_11c
    move-exception v0

    move-object v10, v3

    move-object/from16 v22, v4

    move/from16 v19, v5

    move/from16 v23, v6

    move/from16 v24, v7

    move-object/from16 v20, v8

    .line 2115
    .end local v3    # "permInfo":Landroid/content/pm/PermissionInfo;
    .end local v4    # "permName":Ljava/lang/String;
    .end local v5    # "userId":I
    .local v0, "e":Ljava/lang/RuntimeException;
    .restart local v10    # "permInfo":Landroid/content/pm/PermissionInfo;
    .restart local v19    # "userId":I
    .restart local v22    # "permName":Ljava/lang/String;
    :goto_128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unable to revoke "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v10, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2116
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, v19

    .end local v19    # "userId":I
    .local v2, "userId":I
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2115
    const-string v3, "PermissionManager"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2118
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .end local v10    # "permInfo":Landroid/content/pm/PermissionInfo;
    .end local v17    # "isStorageOrMedia":Z
    .end local v18    # "isSystemOrPolicyFixed":Z
    .end local v22    # "permName":Ljava/lang/String;
    :goto_157
    move v5, v2

    move-object/from16 v8, v20

    move/from16 v6, v23

    move/from16 v7, v24

    goto/16 :goto_52

    .line 2086
    .end local v2    # "userId":I
    .restart local v5    # "userId":I
    :cond_160
    move v2, v5

    move/from16 v23, v6

    move/from16 v24, v7

    move-object/from16 v20, v8

    .line 2085
    .end local v5    # "userId":I
    add-int/lit8 v6, v23, 0x1

    goto/16 :goto_46

    .line 2121
    :cond_16b
    return-void
.end method

.method private revokeSystemAlertWindowIfUpgradedPast23(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 15
    .param p1, "newPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "oldPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2134
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    const/16 v1, 0x17

    if-ge v0, v1, :cond_92

    .line 2135
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    if-lt v0, v1, :cond_92

    .line 2136
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    const-string v1, "android.permission.SYSTEM_ALERT_WINDOW"

    .line 2137
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto/16 :goto_92

    .line 2142
    :cond_1c
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 2143
    :try_start_22
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    const-string v2, "android.permission.SYSTEM_ALERT_WINDOW"

    invoke-virtual {v1, v2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v1

    .line 2144
    .local v1, "saw":Lcom/android/server/pm/permission/Permission;
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_22 .. :try_end_2b} :catchall_8c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2145
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 2146
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 2147
    .local v0, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->shouldGrantPermissionByProtectionFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/permission/Permission;Landroid/util/ArraySet;)Z

    move-result v2

    if-nez v2, :cond_8b

    .line 2148
    invoke-direct {p0, p1, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->shouldGrantPermissionBySignature(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/permission/Permission;)Z

    move-result v2

    if-eqz v2, :cond_4a

    goto :goto_8b

    .line 2151
    :cond_4a
    invoke-direct {p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllUserIds()[I

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_50
    if-ge v4, v3, :cond_8a

    aget v11, v2, v4

    .line 2153
    .local v11, "userId":I
    :try_start_54
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "android.permission.SYSTEM_ALERT_WINDOW"

    iget-object v10, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    const/4 v8, 0x0

    move-object v5, p0

    move v9, v11

    invoke-direct/range {v5 .. v10}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokePermissionFromPackageForUser(Ljava/lang/String;Ljava/lang/String;ZILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    :try_end_62
    .catch Ljava/lang/IllegalStateException; {:try_start_54 .. :try_end_62} :catch_63
    .catch Ljava/lang/SecurityException; {:try_start_54 .. :try_end_62} :catch_63

    .line 2159
    goto :goto_87

    .line 2156
    :catch_63
    move-exception v5

    .line 2157
    .local v5, "e":Ljava/lang/RuntimeException;
    const-string v6, "PermissionManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "unable to revoke SYSTEM_ALERT_WINDOW for "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2158
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " user "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2157
    invoke-static {v6, v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2151
    .end local v5    # "e":Ljava/lang/RuntimeException;
    .end local v11    # "userId":I
    :goto_87
    add-int/lit8 v4, v4, 0x1

    goto :goto_50

    .line 2161
    :cond_8a
    return-void

    .line 2149
    :cond_8b
    :goto_8b
    return-void

    .line 2144
    .end local v0    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v1    # "saw":Lcom/android/server/pm/permission/Permission;
    :catchall_8c
    move-exception v1

    :try_start_8d
    monitor-exit v0
    :try_end_8e
    .catchall {:try_start_8d .. :try_end_8e} :catchall_8c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1

    .line 2138
    :cond_92
    :goto_92
    return-void
.end method

.method private revokeUnusedSharedUserPermissionsLocked(Ljava/util/Collection;Lcom/android/server/pm/permission/UidPermissionState;)Z
    .registers 10
    .param p1    # Ljava/util/Collection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uidState"    # Lcom/android/server/pm/permission/UidPermissionState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/android/server/pm/permission/UidPermissionState;",
            ")Z"
        }
    .end annotation

    .line 3882
    .local p1, "uidRequestedPermissions":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 3885
    .local v0, "runtimePermissionChanged":Z
    invoke-virtual {p2}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionStates()Ljava/util/List;

    move-result-object v1

    .line 3886
    .local v1, "permissionStates":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/PermissionState;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 3887
    .local v2, "permissionStatesSize":I
    add-int/lit8 v3, v2, -0x1

    .local v3, "i":I
    :goto_b
    if-ltz v3, :cond_3d

    .line 3888
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/permission/PermissionState;

    .line 3889
    .local v4, "permissionState":Lcom/android/server/pm/permission/PermissionState;
    invoke-virtual {v4}, Lcom/android/server/pm/permission/PermissionState;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3a

    .line 3890
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v4}, Lcom/android/server/pm/permission/PermissionState;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v5

    .line 3891
    .local v5, "bp":Lcom/android/server/pm/permission/Permission;
    if-eqz v5, :cond_3a

    .line 3892
    invoke-virtual {v5}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Lcom/android/server/pm/permission/UidPermissionState;->removePermissionState(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3a

    invoke-virtual {v5}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v6

    if-eqz v6, :cond_3a

    .line 3893
    const/4 v0, 0x1

    .line 3887
    .end local v4    # "permissionState":Lcom/android/server/pm/permission/PermissionState;
    .end local v5    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_3a
    add-int/lit8 v3, v3, -0x1

    goto :goto_b

    :cond_3d
    nop

    .line 3899
    .end local v3    # "i":I
    return v0
.end method

.method private setAllowlistedRestrictedPermissions(Ljava/lang/String;Ljava/util/List;II)Z
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)Z"
        }
    .end annotation

    .line 1251
    .local p2, "permissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1252
    const/4 v0, 0x7

    invoke-static {p3, v0}, Lcom/android/internal/util/Preconditions;->checkFlagsArgument(II)I

    .line 1256
    invoke-static {p3}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_11

    move v0, v2

    goto :goto_12

    :cond_11
    move v0, v1

    :goto_12
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 1257
    int-to-float v0, p4

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 1259
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, p4, :cond_39

    .line 1260
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "setAllowlistedRestrictedPermissions for user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "android.permission.INTERACT_ACROSS_USERS"

    invoke-virtual {v0, v4, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1265
    :cond_39
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    .line 1266
    .local v0, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v0, :cond_42

    .line 1267
    return v1

    .line 1270
    :cond_42
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    .line 1271
    .local v3, "callingUid":I
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 1272
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v5

    .line 1271
    invoke-virtual {v4, p1, v3, v5, v1}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v4

    if-eqz v4, :cond_53

    .line 1273
    return v1

    .line 1276
    :cond_53
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v5, "android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-virtual {v4, v5}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_5e

    move v1, v2

    .line 1279
    .local v1, "isCallerPrivileged":Z
    :cond_5e
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 1280
    invoke-virtual {v4, v0, v3}, Landroid/content/pm/PackageManagerInternal;->isCallerInstallerOfRecord(Lcom/android/server/pm/pkg/AndroidPackage;I)Z

    move-result v4

    .line 1282
    .local v4, "isCallerInstallerOnRecord":Z
    and-int/lit8 v5, p3, 0x1

    if-eqz v5, :cond_6a

    if-eqz v1, :cond_6b

    :cond_6a
    goto :goto_73

    .line 1283
    :cond_6b
    new-instance v2, Ljava/lang/SecurityException;

    const-string v5, "Modifying system allowlist requires android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-direct {v2, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1287
    :goto_73
    and-int/lit8 v5, p3, 0x4

    if-eqz v5, :cond_bf

    .line 1288
    if-nez v1, :cond_7b

    if-eqz v4, :cond_7c

    :cond_7b
    goto :goto_84

    .line 1289
    :cond_7c
    new-instance v2, Ljava/lang/SecurityException;

    const-string v5, "Modifying upgrade allowlist requires being installer on record or android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-direct {v2, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1293
    :goto_84
    nop

    .line 1294
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5, p3, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllowlistedRestrictedPermissions(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v5

    .line 1295
    .local v5, "allowlistedPermissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz p2, :cond_95

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_96

    :cond_95
    goto :goto_b6

    .line 1301
    :cond_96
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v6

    .line 1302
    .local v6, "permissionCount":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_9b
    if-ge v7, v6, :cond_bf

    .line 1303
    if-eqz v5, :cond_a9

    .line 1304
    invoke-interface {p2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_ab

    :cond_a9
    if-eqz v1, :cond_ae

    .line 1302
    :cond_ab
    add-int/lit8 v7, v7, 0x1

    goto :goto_9b

    .line 1306
    :cond_ae
    new-instance v2, Ljava/lang/SecurityException;

    const-string v8, "Adding to upgrade allowlist requiresandroid.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-direct {v2, v8}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1296
    .end local v6    # "permissionCount":I
    .end local v7    # "i":I
    :goto_b6
    if-eqz v5, :cond_be

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_bf

    .line 1297
    :cond_be
    return v2

    .line 1313
    .end local v5    # "allowlistedPermissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_bf
    and-int/lit8 v5, p3, 0x2

    if-eqz v5, :cond_d0

    .line 1314
    if-nez v1, :cond_c7

    if-eqz v4, :cond_c8

    :cond_c7
    goto :goto_d0

    .line 1315
    :cond_c8
    new-instance v2, Ljava/lang/SecurityException;

    const-string v5, "Modifying installer allowlist requires being installer on record or android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-direct {v2, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1321
    :cond_d0
    :goto_d0
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5

    .line 1323
    .local v5, "identity":J
    :try_start_d4
    invoke-direct {p0, v0, p2, p3, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->setAllowlistedRestrictedPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;II)V
    :try_end_d7
    .catchall {:try_start_d4 .. :try_end_d7} :catchall_dc

    .line 1325
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1326
    nop

    .line 1328
    return v2

    .line 1325
    :catchall_dc
    move-exception v2

    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1326
    throw v2
.end method

.method private setAllowlistedRestrictedPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;II)V
    .registers 31
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "allowlistFlags"    # I
    .param p4, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)V"
        }
    .end annotation

    .line 3672
    .local p2, "permissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move/from16 v13, p4

    const/4 v0, 0x0

    .line 3673
    .local v0, "oldGrantedRestrictedPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .line 3674
    .local v1, "updatePermissions":Z
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v14

    .line 3676
    .local v14, "myUid":I
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    move-object v7, v0

    move v8, v1

    .end local v0    # "oldGrantedRestrictedPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v1    # "updatePermissions":Z
    .local v7, "oldGrantedRestrictedPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v8, "updatePermissions":Z
    :goto_18
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_149

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    .line 3678
    .local v9, "permissionName":Ljava/lang/String;
    iget-object v1, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 3679
    :try_start_2b
    iget-object v0, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v0, v9}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v0

    .line 3680
    .local v0, "bp":Lcom/android/server/pm/permission/Permission;
    if-eqz v0, :cond_13b

    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isHardOrSoftRestricted()Z

    move-result v2

    if-nez v2, :cond_3d

    move-object/from16 v25, v9

    goto/16 :goto_13d

    .line 3684
    :cond_3d
    invoke-direct {v10, v11, v13}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v2
    :try_end_41
    .catchall {:try_start_2b .. :try_end_41} :catchall_137

    .line 3685
    .local v2, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v2, :cond_6f

    .line 3686
    :try_start_43
    const-string v3, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Missing permissions state for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " and user "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3688
    monitor-exit v1
    :try_end_66
    .catchall {:try_start_43 .. :try_end_66} :catchall_6a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto :goto_18

    .line 3691
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_6a
    move-exception v0

    move-object/from16 v25, v9

    goto/16 :goto_144

    .line 3690
    .restart local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_6f
    :try_start_6f
    invoke-virtual {v2, v9}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionGranted(Ljava/lang/String;)Z

    move-result v3

    move v0, v3

    .line 3691
    .end local v2    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v0, "isGranted":Z
    monitor-exit v1
    :try_end_75
    .catchall {:try_start_6f .. :try_end_75} :catchall_137

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 3693
    if-eqz v0, :cond_88

    .line 3694
    if-nez v7, :cond_82

    .line 3695
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    move-object v7, v1

    .line 3697
    :cond_82
    invoke-virtual {v7, v9}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    move-object/from16 v16, v7

    goto :goto_8a

    .line 3693
    :cond_88
    move-object/from16 v16, v7

    .line 3700
    .end local v7    # "oldGrantedRestrictedPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v16, "oldGrantedRestrictedPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_8a
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v10, v1, v9, v14, v13}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v7

    .line 3703
    .local v7, "oldFlags":I
    move v1, v7

    .line 3704
    .local v1, "newFlags":I
    const/4 v2, 0x0

    .line 3705
    .local v2, "mask":I
    move/from16 v3, p3

    move/from16 v17, v3

    .line 3706
    .local v17, "allowlistFlagsCopy":I
    :goto_98
    const/4 v3, 0x1

    if-eqz v17, :cond_d8

    .line 3707
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v4

    shl-int/2addr v3, v4

    .line 3708
    .local v3, "flag":I
    not-int v4, v3

    and-int v17, v17, v4

    .line 3709
    packed-switch v3, :pswitch_data_1c6

    :pswitch_a6
    goto :goto_d7

    .line 3720
    :pswitch_a7
    or-int/lit16 v2, v2, 0x2000

    .line 3721
    if-eqz v12, :cond_b4

    invoke-interface {v12, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b4

    .line 3722
    or-int/lit16 v1, v1, 0x2000

    goto :goto_d7

    .line 3724
    :cond_b4
    and-int/lit16 v1, v1, -0x2001

    .line 3727
    goto :goto_d7

    .line 3729
    :pswitch_b7
    or-int/lit16 v2, v2, 0x800

    .line 3730
    if-eqz v12, :cond_c4

    invoke-interface {v12, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c4

    .line 3731
    or-int/lit16 v1, v1, 0x800

    goto :goto_d7

    .line 3733
    :cond_c4
    and-int/lit16 v1, v1, -0x801

    goto :goto_d7

    .line 3711
    :pswitch_c7
    or-int/lit16 v2, v2, 0x1000

    .line 3712
    if-eqz v12, :cond_d4

    invoke-interface {v12, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d4

    .line 3713
    or-int/lit16 v1, v1, 0x1000

    goto :goto_d7

    .line 3715
    :cond_d4
    and-int/lit16 v1, v1, -0x1001

    .line 3718
    nop

    .line 3738
    .end local v3    # "flag":I
    :goto_d7
    goto :goto_98

    .line 3740
    :cond_d8
    if-ne v7, v1, :cond_de

    .line 3741
    move-object/from16 v7, v16

    goto/16 :goto_18

    .line 3744
    :cond_de
    const/16 v18, 0x1

    .line 3746
    .end local v8    # "updatePermissions":Z
    .local v18, "updatePermissions":Z
    and-int/lit16 v4, v7, 0x3800

    const/4 v5, 0x0

    if-eqz v4, :cond_e7

    move v4, v3

    goto :goto_e8

    :cond_e7
    move v4, v5

    :goto_e8
    move/from16 v19, v4

    .line 3748
    .local v19, "wasAllowlisted":Z
    and-int/lit16 v4, v1, 0x3800

    if-eqz v4, :cond_ef

    goto :goto_f0

    :cond_ef
    move v3, v5

    :goto_f0
    move/from16 v20, v3

    .line 3755
    .local v20, "isAllowlisted":Z
    and-int/lit8 v3, v7, 0x4

    if-eqz v3, :cond_fe

    .line 3756
    if-nez v20, :cond_fe

    if-eqz v0, :cond_fe

    .line 3757
    or-int/lit8 v2, v2, 0x4

    .line 3758
    and-int/lit8 v1, v1, -0x5

    .line 3764
    :cond_fe
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v3

    const/16 v4, 0x17

    if-ge v3, v4, :cond_113

    if-nez v19, :cond_113

    if-eqz v20, :cond_113

    .line 3766
    or-int/lit8 v2, v2, 0x40

    .line 3767
    or-int/lit8 v1, v1, 0x40

    move/from16 v21, v1

    move/from16 v22, v2

    goto :goto_117

    .line 3770
    :cond_113
    move/from16 v21, v1

    move/from16 v22, v2

    .end local v1    # "newFlags":I
    .end local v2    # "mask":I
    .local v21, "newFlags":I
    .local v22, "mask":I
    :goto_117
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x0

    const/16 v23, 0x0

    move-object/from16 v1, p0

    move-object v3, v9

    move/from16 v4, v22

    move/from16 v5, v21

    move v6, v14

    move/from16 v24, v7

    .end local v7    # "oldFlags":I
    .local v24, "oldFlags":I
    move/from16 v7, p4

    move-object/from16 v25, v9

    .end local v9    # "permissionName":Ljava/lang/String;
    .local v25, "permissionName":Ljava/lang/String;
    move-object/from16 v9, v23

    invoke-direct/range {v1 .. v9}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updatePermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;IIIIZLcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    .line 3772
    .end local v0    # "isGranted":Z
    .end local v17    # "allowlistFlagsCopy":I
    .end local v19    # "wasAllowlisted":Z
    .end local v20    # "isAllowlisted":Z
    .end local v21    # "newFlags":I
    .end local v22    # "mask":I
    .end local v24    # "oldFlags":I
    .end local v25    # "permissionName":Ljava/lang/String;
    move-object/from16 v7, v16

    move/from16 v8, v18

    goto/16 :goto_18

    .line 3691
    .end local v16    # "oldGrantedRestrictedPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v18    # "updatePermissions":Z
    .local v7, "oldGrantedRestrictedPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v8    # "updatePermissions":Z
    .restart local v9    # "permissionName":Ljava/lang/String;
    :catchall_137
    move-exception v0

    move-object/from16 v25, v9

    .end local v9    # "permissionName":Ljava/lang/String;
    .restart local v25    # "permissionName":Ljava/lang/String;
    goto :goto_144

    .line 3680
    .end local v25    # "permissionName":Ljava/lang/String;
    .local v0, "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v9    # "permissionName":Ljava/lang/String;
    :cond_13b
    move-object/from16 v25, v9

    .line 3681
    .end local v9    # "permissionName":Ljava/lang/String;
    .restart local v25    # "permissionName":Ljava/lang/String;
    :goto_13d
    :try_start_13d
    monitor-exit v1
    :try_end_13e
    .catchall {:try_start_13d .. :try_end_13e} :catchall_143

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto/16 :goto_18

    .line 3691
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    :catchall_143
    move-exception v0

    :goto_144
    :try_start_144
    monitor-exit v1
    :try_end_145
    .catchall {:try_start_144 .. :try_end_145} :catchall_143

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 3774
    .end local v25    # "permissionName":Ljava/lang/String;
    :cond_149
    if-eqz v8, :cond_1c4

    .line 3776
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    const/4 v3, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->restorePermissionState(Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;I)V

    .line 3780
    if-nez v7, :cond_15e

    .line 3781
    return-void

    .line 3784
    :cond_15e
    invoke-virtual {v7}, Landroid/util/ArraySet;->size()I

    move-result v1

    .line 3785
    .local v1, "oldGrantedCount":I
    const/4 v0, 0x0

    move v2, v0

    .local v2, "j":I
    :goto_164
    if-ge v2, v1, :cond_1c4

    .line 3786
    invoke-virtual {v7, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 3789
    .local v3, "permissionName":Ljava/lang/String;
    iget-object v4, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v4

    .line 3790
    :try_start_173
    invoke-direct {v10, v11, v13}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v0

    .line 3791
    .local v0, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v0, :cond_1a2

    .line 3792
    const-string v5, "PermissionManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Missing permissions state for "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " and user "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3794
    monitor-exit v4
    :try_end_19c
    .catchall {:try_start_173 .. :try_end_19c} :catchall_1a0

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto :goto_1bc

    .line 3797
    .end local v0    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_1a0
    move-exception v0

    goto :goto_1bf

    .line 3796
    .restart local v0    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_1a2
    :try_start_1a2
    invoke-virtual {v0, v3}, Lcom/android/server/pm/permission/UidPermissionState;->isPermissionGranted(Ljava/lang/String;)Z

    move-result v5

    move v0, v5

    .line 3797
    .local v0, "isGranted":Z
    monitor-exit v4
    :try_end_1a8
    .catchall {:try_start_1a2 .. :try_end_1a8} :catchall_1a0

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 3798
    if-nez v0, :cond_1bc

    .line 3799
    iget-object v4, v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    .line 3800
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v5

    invoke-static {v13, v5}, Landroid/os/UserHandle;->getUid(II)I

    move-result v5

    .line 3799
    const/4 v6, 0x0

    invoke-virtual {v4, v5, v13, v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onPermissionRevoked(IILjava/lang/String;)V

    .line 3801
    goto :goto_1c4

    .line 3785
    .end local v0    # "isGranted":Z
    .end local v3    # "permissionName":Ljava/lang/String;
    :cond_1bc
    :goto_1bc
    add-int/lit8 v2, v2, 0x1

    goto :goto_164

    .line 3797
    .restart local v3    # "permissionName":Ljava/lang/String;
    :goto_1bf
    :try_start_1bf
    monitor-exit v4
    :try_end_1c0
    .catchall {:try_start_1bf .. :try_end_1c0} :catchall_1a0

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 3805
    .end local v1    # "oldGrantedCount":I
    .end local v2    # "j":I
    .end local v3    # "permissionName":Ljava/lang/String;
    :cond_1c4
    :goto_1c4
    return-void

    nop

    :pswitch_data_1c6
    .packed-switch 0x1
        :pswitch_c7
        :pswitch_b7
        :pswitch_a6
        :pswitch_a7
    .end packed-switch
.end method

.method private setInitialGrantForNewImplicitPermissionsLocked(Lcom/android/server/pm/permission/UidPermissionState;Lcom/android/server/pm/permission/UidPermissionState;Lcom/android/server/pm/pkg/AndroidPackage;Landroid/util/ArraySet;I[I)[I
    .registers 28
    .param p1, "origPs"    # Lcom/android/server/pm/permission/UidPermissionState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "ps"    # Lcom/android/server/pm/permission/UidPermissionState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/util/ArraySet;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "userId"    # I
    .param p6, "updatedUserIds"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/permission/UidPermissionState;",
            "Lcom/android/server/pm/permission/UidPermissionState;",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;I[I)[I"
        }
    .end annotation

    .line 3146
    .local p4, "newImplicitPermissions":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-interface/range {p3 .. p3}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 3147
    .local v2, "pkgName":Ljava/lang/String;
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 3149
    .local v3, "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    nop

    .line 3150
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getSplitPermissionInfos()Ljava/util/List;

    move-result-object v4

    .line 3151
    .local v4, "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    .line 3152
    .local v5, "numSplitPerms":I
    const/4 v6, 0x0

    .local v6, "splitPermNum":I
    :goto_17
    if-ge v6, v5, :cond_4f

    .line 3153
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/permission/PermissionManager$SplitPermissionInfo;

    .line 3155
    .local v7, "spi":Landroid/permission/PermissionManager$SplitPermissionInfo;
    invoke-virtual {v7}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getNewPermissions()Ljava/util/List;

    move-result-object v8

    .line 3156
    .local v8, "newPerms":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    .line 3157
    .local v9, "numNewPerms":I
    const/4 v10, 0x0

    .local v10, "newPermNum":I
    :goto_28
    if-ge v10, v9, :cond_4b

    .line 3158
    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 3160
    .local v11, "newPerm":Ljava/lang/String;
    invoke-virtual {v3, v11}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/util/ArraySet;

    .line 3161
    .local v12, "splitPerms":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    if-nez v12, :cond_41

    .line 3162
    new-instance v13, Landroid/util/ArraySet;

    invoke-direct {v13}, Landroid/util/ArraySet;-><init>()V

    move-object v12, v13

    .line 3163
    invoke-virtual {v3, v11, v12}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3166
    :cond_41
    invoke-virtual {v7}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getSplitPermission()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 3157
    .end local v11    # "newPerm":Ljava/lang/String;
    .end local v12    # "splitPerms":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    add-int/lit8 v10, v10, 0x1

    goto :goto_28

    :cond_4b
    nop

    .line 3152
    .end local v7    # "spi":Landroid/permission/PermissionManager$SplitPermissionInfo;
    .end local v8    # "newPerms":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v9    # "numNewPerms":I
    .end local v10    # "newPermNum":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_17

    :cond_4f
    nop

    .line 3170
    .end local v6    # "splitPermNum":I
    invoke-virtual/range {p4 .. p4}, Landroid/util/ArraySet;->size()I

    move-result v6

    .line 3171
    .local v6, "numNewImplicitPerms":I
    const/4 v7, 0x0

    move v8, v7

    move-object/from16 v7, p6

    .end local p6    # "updatedUserIds":[I
    .local v7, "updatedUserIds":[I
    .local v8, "newImplicitPermNum":I
    :goto_58
    if-ge v8, v6, :cond_17f

    .line 3173
    move-object/from16 v9, p4

    invoke-virtual {v9, v8}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 3174
    .local v10, "newPerm":Ljava/lang/String;
    invoke-virtual {v3, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/util/ArraySet;

    .line 3176
    .local v11, "sourcePerms":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    if-eqz v11, :cond_165

    .line 3177
    iget-object v12, v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v12, v10}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v12

    .line 3178
    .local v12, "bp":Lcom/android/server/pm/permission/Permission;
    if-eqz v12, :cond_148

    .line 3182
    invoke-virtual {v12}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v13

    if-eqz v13, :cond_139

    .line 3184
    const-string v13, "android.permission.ACTIVITY_RECOGNITION"

    invoke-virtual {v10, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    nop

    if-nez v13, :cond_97

    sget-object v13, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_AURAL_PERMISSIONS:Ljava/util/Set;

    .line 3185
    invoke-interface {v13, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    nop

    if-nez v13, :cond_97

    sget-object v13, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->READ_MEDIA_VISUAL_PERMISSIONS:Ljava/util/Set;

    .line 3186
    invoke-interface {v13, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_97

    .line 3187
    const/16 v13, 0x80

    invoke-virtual {v1, v12, v13, v13}, Lcom/android/server/pm/permission/UidPermissionState;->updatePermissionFlags(Lcom/android/server/pm/permission/Permission;II)Z

    .line 3191
    :cond_97
    move/from16 v13, p5

    invoke-static {v7, v13}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v7

    .line 3193
    move-object/from16 v14, p1

    invoke-virtual {v14, v11}, Lcom/android/server/pm/permission/UidPermissionState;->hasPermissionState(Landroid/util/ArraySet;)Z

    move-result v15

    if-nez v15, :cond_12b

    .line 3194
    const/4 v15, 0x0

    .line 3195
    .local v15, "inheritsFromInstallPerm":Z
    const/16 v16, 0x0

    move-object/from16 v17, v3

    move/from16 v3, v16

    .local v3, "sourcePermNum":I
    .local v17, "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    :goto_ac
    move-object/from16 v16, v4

    .end local v4    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .local v16, "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    invoke-virtual {v11}, Landroid/util/ArraySet;->size()I

    move-result v4

    if-ge v3, v4, :cond_f3

    .line 3197
    invoke-virtual {v11, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 3198
    .local v4, "sourcePerm":Ljava/lang/String;
    move/from16 v18, v5

    .end local v5    # "numSplitPerms":I
    .local v18, "numSplitPerms":I
    iget-object v5, v0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v5, v4}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v5

    .line 3199
    .local v5, "sourceBp":Lcom/android/server/pm/permission/Permission;
    if-eqz v5, :cond_d6

    .line 3203
    invoke-virtual {v5}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v19

    if-nez v19, :cond_ce

    .line 3204
    const/4 v15, 0x1

    .line 3205
    move/from16 v20, v6

    goto :goto_f9

    .line 3203
    :cond_ce
    nop

    .line 3196
    .end local v4    # "sourcePerm":Ljava/lang/String;
    .end local v5    # "sourceBp":Lcom/android/server/pm/permission/Permission;
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v4, v16

    move/from16 v5, v18

    goto :goto_ac

    .line 3200
    .restart local v4    # "sourcePerm":Ljava/lang/String;
    .restart local v5    # "sourceBp":Lcom/android/server/pm/permission/Permission;
    :cond_d6
    move/from16 v19, v3

    .end local v3    # "sourcePermNum":I
    .local v19, "sourcePermNum":I
    new-instance v3, Ljava/lang/IllegalStateException;

    move-object/from16 p6, v5

    .end local v5    # "sourceBp":Lcom/android/server/pm/permission/Permission;
    .local p6, "sourceBp":Lcom/android/server/pm/permission/Permission;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v20, v6

    .end local v6    # "numNewImplicitPerms":I
    .local v20, "numNewImplicitPerms":I
    const-string v6, "Unknown source permission in split permission: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 3195
    .end local v4    # "sourcePerm":Ljava/lang/String;
    .end local v18    # "numSplitPerms":I
    .end local v19    # "sourcePermNum":I
    .end local v20    # "numNewImplicitPerms":I
    .end local p6    # "sourceBp":Lcom/android/server/pm/permission/Permission;
    .restart local v3    # "sourcePermNum":I
    .local v5, "numSplitPerms":I
    .restart local v6    # "numNewImplicitPerms":I
    :cond_f3
    move/from16 v19, v3

    move/from16 v18, v5

    move/from16 v20, v6

    .line 3209
    .end local v3    # "sourcePermNum":I
    .end local v5    # "numSplitPerms":I
    .end local v6    # "numNewImplicitPerms":I
    .restart local v18    # "numSplitPerms":I
    .restart local v20    # "numNewImplicitPerms":I
    :goto_f9
    if-nez v15, :cond_133

    .line 3211
    sget-boolean v3, Lcom/android/server/pm/PackageManagerService;->DEBUG_PERMISSIONS:Z

    if-eqz v3, :cond_128

    .line 3212
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " does not inherit from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " as split permission is also new"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PermissionManager"

    invoke-static {v4, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v3, p3

    goto :goto_173

    .line 3211
    :cond_128
    move-object/from16 v3, p3

    goto :goto_173

    .line 3193
    .end local v15    # "inheritsFromInstallPerm":Z
    .end local v16    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .end local v17    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v18    # "numSplitPerms":I
    .end local v20    # "numNewImplicitPerms":I
    .local v3, "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .local v4, "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .restart local v5    # "numSplitPerms":I
    .restart local v6    # "numNewImplicitPerms":I
    :cond_12b
    move-object/from16 v17, v3

    move-object/from16 v16, v4

    move/from16 v18, v5

    move/from16 v20, v6

    .line 3220
    .end local v3    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v4    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .end local v5    # "numSplitPerms":I
    .end local v6    # "numNewImplicitPerms":I
    .restart local v16    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .restart local v17    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .restart local v18    # "numSplitPerms":I
    .restart local v20    # "numNewImplicitPerms":I
    :cond_133
    move-object/from16 v3, p3

    invoke-direct {v0, v11, v10, v1, v3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->inheritPermissionStateToNewImplicitPermissionLocked(Landroid/util/ArraySet;Ljava/lang/String;Lcom/android/server/pm/permission/UidPermissionState;Lcom/android/server/pm/pkg/AndroidPackage;)V

    goto :goto_173

    .line 3182
    .end local v16    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .end local v17    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v18    # "numSplitPerms":I
    .end local v20    # "numNewImplicitPerms":I
    .restart local v3    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .restart local v4    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .restart local v5    # "numSplitPerms":I
    .restart local v6    # "numNewImplicitPerms":I
    :cond_139
    move-object/from16 v14, p1

    move/from16 v13, p5

    move-object/from16 v17, v3

    move-object/from16 v16, v4

    move/from16 v18, v5

    move/from16 v20, v6

    move-object/from16 v3, p3

    .end local v3    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v4    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .end local v5    # "numSplitPerms":I
    .end local v6    # "numNewImplicitPerms":I
    .restart local v16    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .restart local v17    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .restart local v18    # "numSplitPerms":I
    .restart local v20    # "numNewImplicitPerms":I
    goto :goto_173

    .line 3179
    .end local v16    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .end local v17    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v18    # "numSplitPerms":I
    .end local v20    # "numNewImplicitPerms":I
    .restart local v3    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .restart local v4    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .restart local v5    # "numSplitPerms":I
    .restart local v6    # "numNewImplicitPerms":I
    :cond_148
    move-object/from16 v16, v4

    move/from16 v18, v5

    move/from16 v20, v6

    .end local v4    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .end local v5    # "numSplitPerms":I
    .end local v6    # "numNewImplicitPerms":I
    .restart local v16    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .restart local v18    # "numSplitPerms":I
    .restart local v20    # "numNewImplicitPerms":I
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown new permission in split permission: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 3176
    .end local v12    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v16    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .end local v18    # "numSplitPerms":I
    .end local v20    # "numNewImplicitPerms":I
    .restart local v4    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .restart local v5    # "numSplitPerms":I
    .restart local v6    # "numNewImplicitPerms":I
    :cond_165
    move-object/from16 v14, p1

    move/from16 v13, p5

    move-object/from16 v17, v3

    move-object/from16 v16, v4

    move/from16 v18, v5

    move/from16 v20, v6

    move-object/from16 v3, p3

    .line 3172
    .end local v3    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v4    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .end local v5    # "numSplitPerms":I
    .end local v6    # "numNewImplicitPerms":I
    .end local v10    # "newPerm":Ljava/lang/String;
    .end local v11    # "sourcePerms":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .restart local v16    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .restart local v17    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .restart local v18    # "numSplitPerms":I
    .restart local v20    # "numNewImplicitPerms":I
    :goto_173
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v4, v16

    move-object/from16 v3, v17

    move/from16 v5, v18

    move/from16 v6, v20

    goto/16 :goto_58

    .line 3171
    .end local v16    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .end local v17    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v18    # "numSplitPerms":I
    .end local v20    # "numNewImplicitPerms":I
    .restart local v3    # "newToSplitPerms":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .restart local v4    # "permissionList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionManager$SplitPermissionInfo;>;"
    .restart local v5    # "numSplitPerms":I
    .restart local v6    # "numNewImplicitPerms":I
    :cond_17f
    nop

    .line 3226
    .end local v8    # "newImplicitPermNum":I
    return-object v7
.end method

.method private shouldGrantPermissionByProtectionFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/permission/Permission;Landroid/util/ArraySet;)Z
    .registers 14
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkgSetting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "bp"    # Lcom/android/server/pm/permission/Permission;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/util/ArraySet;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            "Lcom/android/server/pm/permission/Permission;",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 3382
    .local p4, "shouldGrantPrivilegedPermissionIfWasGranted":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 3383
    .local v0, "allowed":Z
    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isPrivileged()Z

    move-result v1

    .line 3384
    .local v1, "isPrivilegedPermission":Z
    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isOem()Z

    move-result v2

    .line 3385
    .local v2, "isOemPermission":Z
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_aa

    if-nez v1, :cond_11

    if-eqz v2, :cond_aa

    :cond_11
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v5

    if-eqz v5, :cond_aa

    .line 3386
    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v5

    .line 3389
    .local v5, "permissionName":Ljava/lang/String;
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isUpdatedSystemApp()Z

    move-result v6

    if-eqz v6, :cond_58

    .line 3390
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3391
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/pm/PackageManagerInternal;->getDisabledSystemPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v6

    .line 3392
    .local v6, "disabledPs":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v6, :cond_2f

    const/4 v7, 0x0

    goto :goto_33

    :cond_2f
    invoke-interface {v6}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v7

    .line 3393
    .local v7, "disabledPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_33
    nop

    nop

    if-eqz v7, :cond_57

    if-eqz v1, :cond_3f

    .line 3394
    invoke-interface {v6}, Lcom/android/server/pm/pkg/PackageState;->isPrivileged()Z

    move-result v8

    if-nez v8, :cond_48

    :cond_3f
    if-eqz v2, :cond_57

    .line 3395
    invoke-static {v6, v5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->canGrantOemPermission(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Z

    move-result v8

    nop

    if-eqz v8, :cond_57

    .line 3397
    :cond_48
    invoke-interface {v7}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54

    .line 3398
    const/4 v0, 0x1

    goto :goto_57

    .line 3403
    :cond_54
    invoke-virtual {p4, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 3406
    .end local v6    # "disabledPs":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v7    # "disabledPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_57
    :goto_57
    goto :goto_6c

    .line 3407
    :cond_58
    if-eqz v1, :cond_60

    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isPrivileged()Z

    move-result v6

    if-nez v6, :cond_68

    :cond_60
    if-eqz v2, :cond_6a

    .line 3408
    invoke-static {p2, v5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->canGrantOemPermission(Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6a

    :cond_68
    move v6, v3

    goto :goto_6b

    :cond_6a
    move v6, v4

    :goto_6b
    move v0, v6

    .line 3413
    :goto_6c
    if-eqz v0, :cond_aa

    if-eqz v1, :cond_aa

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isVendorPrivileged()Z

    move-result v6

    if-nez v6, :cond_aa

    .line 3414
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isVendor()Z

    move-result v6

    if-nez v6, :cond_82

    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isOdm()Z

    move-result v6

    if-eqz v6, :cond_aa

    .line 3415
    :cond_82
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Permission "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " cannot be granted to privileged vendor apk "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3416
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " because it isn\'t a \'vendorPrivileged\' permission."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 3415
    const-string v7, "PermissionManager"

    invoke-static {v7, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3418
    const/4 v0, 0x0

    .line 3421
    .end local v5    # "permissionName":Ljava/lang/String;
    :cond_aa
    if-nez v0, :cond_bb

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isPre23()Z

    move-result v5

    if-eqz v5, :cond_bb

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v5

    const/16 v6, 0x17

    if-ge v5, v6, :cond_bb

    .line 3425
    const/4 v0, 0x1

    .line 3430
    :cond_bb
    if-nez v0, :cond_e7

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isInstaller()Z

    move-result v5

    if-eqz v5, :cond_e7

    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3431
    const/4 v6, 0x2

    invoke-virtual {v5, v6, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v5

    .line 3433
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 3431
    invoke-static {v5, v6}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    nop

    if-nez v5, :cond_e6

    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3434
    const/4 v6, 0x7

    invoke-virtual {v5, v6, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v5

    .line 3436
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 3433
    invoke-static {v5, v6}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e7

    .line 3439
    :cond_e6
    const/4 v0, 0x1

    .line 3441
    :cond_e7
    if-nez v0, :cond_101

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isVerifier()Z

    move-result v5

    if-eqz v5, :cond_101

    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3442
    const/4 v6, 0x4

    invoke-virtual {v5, v6, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v5

    .line 3444
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 3442
    invoke-static {v5, v6}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_101

    .line 3447
    const/4 v0, 0x1

    .line 3449
    :cond_101
    if-nez v0, :cond_110

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isPreInstalled()Z

    move-result v5

    if-eqz v5, :cond_110

    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v5

    if-eqz v5, :cond_110

    .line 3451
    const/4 v0, 0x1

    .line 3453
    :cond_110
    if-nez v0, :cond_124

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isKnownSigner()Z

    move-result v5

    if-eqz v5, :cond_124

    .line 3456
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v5

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->getKnownCerts()Ljava/util/Set;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/pm/SigningDetails;->hasAncestorOrSelfWithDigest(Ljava/util/Set;)Z

    move-result v0

    .line 3464
    :cond_124
    if-nez v0, :cond_13d

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isSetup()Z

    move-result v5

    if-eqz v5, :cond_13d

    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3465
    invoke-virtual {v5, v3, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v3

    .line 3467
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 3465
    invoke-static {v3, v5}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13d

    .line 3470
    const/4 v0, 0x1

    .line 3472
    :cond_13d
    if-nez v0, :cond_157

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isSystemTextClassifier()Z

    move-result v3

    if-eqz v3, :cond_157

    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3473
    const/4 v5, 0x6

    invoke-virtual {v3, v5, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v3

    .line 3475
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 3473
    invoke-static {v3, v5}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_157

    .line 3477
    const/4 v0, 0x1

    .line 3479
    :cond_157
    if-nez v0, :cond_172

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isConfigurator()Z

    move-result v3

    if-eqz v3, :cond_172

    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3480
    const/16 v5, 0xa

    invoke-virtual {v3, v5, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v3

    .line 3482
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 3480
    invoke-static {v3, v5}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_172

    .line 3484
    const/4 v0, 0x1

    .line 3486
    :cond_172
    if-nez v0, :cond_18d

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isIncidentReportApprover()Z

    move-result v3

    if-eqz v3, :cond_18d

    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3487
    const/16 v5, 0xb

    invoke-virtual {v3, v5, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v3

    .line 3489
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 3487
    invoke-static {v3, v5}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18d

    .line 3492
    const/4 v0, 0x1

    .line 3494
    :cond_18d
    if-nez v0, :cond_1a8

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isAppPredictor()Z

    move-result v3

    if-eqz v3, :cond_1a8

    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3495
    const/16 v5, 0xc

    invoke-virtual {v3, v5, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v3

    .line 3497
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 3495
    invoke-static {v3, v5}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a8

    .line 3499
    const/4 v0, 0x1

    .line 3501
    :cond_1a8
    if-nez v0, :cond_1c3

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isCompanion()Z

    move-result v3

    if-eqz v3, :cond_1c3

    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3502
    const/16 v5, 0xf

    invoke-virtual {v3, v5, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v3

    .line 3504
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 3502
    invoke-static {v3, v5}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c3

    .line 3506
    const/4 v0, 0x1

    .line 3508
    :cond_1c3
    if-nez v0, :cond_1e8

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isRetailDemo()Z

    move-result v3

    if-eqz v3, :cond_1e8

    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3509
    const/16 v5, 0x10

    invoke-virtual {v3, v5, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v3

    .line 3511
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 3509
    invoke-static {v3, v5}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e8

    .line 3511
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->isProfileOwner(I)Z

    move-result v3

    if-eqz v3, :cond_1e8

    .line 3513
    const/4 v0, 0x1

    .line 3515
    :cond_1e8
    if-nez v0, :cond_203

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isRecents()Z

    move-result v3

    if-eqz v3, :cond_203

    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3516
    const/16 v5, 0x11

    invoke-virtual {v3, v5, v4}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v3

    .line 3518
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 3516
    invoke-static {v3, v4}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_203

    .line 3520
    const/4 v0, 0x1

    .line 3522
    :cond_203
    if-nez v0, :cond_218

    invoke-virtual {p3}, Lcom/android/server/pm/permission/Permission;->isModule()Z

    move-result v3

    if-eqz v3, :cond_218

    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mApexManager:Lcom/android/server/pm/ApexManager;

    .line 3523
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 3522
    invoke-virtual {v3, v4}, Lcom/android/server/pm/ApexManager;->getActiveApexPackageNameContainingPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_218

    .line 3525
    const/4 v0, 0x1

    .line 3527
    :cond_218
    return v0
.end method

.method private shouldGrantPermissionBySignature(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/permission/Permission;)Z
    .registers 10
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "bp"    # Lcom/android/server/pm/permission/Permission;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3355
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->firstOrNull([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 3357
    .local v0, "systemPackageName":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 3358
    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v2

    .line 3368
    .local v2, "systemPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    nop

    .line 3369
    invoke-direct {p0, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getSourcePackageSigningDetails(Lcom/android/server/pm/permission/Permission;)Landroid/content/pm/SigningDetails;

    move-result-object v3

    .line 3370
    .local v3, "sourceSigningDetails":Landroid/content/pm/SigningDetails;
    nop

    .line 3371
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v4

    .line 3370
    const/4 v5, 0x4

    invoke-virtual {v3, v4, v5}, Landroid/content/pm/SigningDetails;->hasCommonSignerWithCapability(Landroid/content/pm/SigningDetails;I)Z

    move-result v4

    if-nez v4, :cond_40

    .line 3373
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v4

    invoke-interface {v2}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/content/pm/SigningDetails;->hasAncestorOrSelf(Landroid/content/pm/SigningDetails;)Z

    move-result v4

    if-nez v4, :cond_40

    .line 3374
    invoke-interface {v2}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v4

    .line 3375
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v6

    .line 3374
    invoke-virtual {v4, v6, v5}, Landroid/content/pm/SigningDetails;->checkCapability(Landroid/content/pm/SigningDetails;I)Z

    move-result v4

    if-eqz v4, :cond_41

    :cond_40
    const/4 v1, 0x1

    .line 3370
    :cond_41
    return v1
.end method

.method private updateAllPermissions(Ljava/lang/String;Z)V
    .registers 11
    .param p1, "volumeUuid"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "fingerprintChanged"    # Z

    .line 3935
    invoke-static {}, Landroid/content/pm/PackageManager;->corkPackageInfoCache()V

    .line 3937
    nop

    .line 3938
    if-eqz p2, :cond_8

    .line 3939
    const/4 v0, 0x6

    goto :goto_9

    .line 3940
    :cond_8
    const/4 v0, 0x0

    :goto_9
    const/4 v1, 0x1

    or-int/2addr v0, v1

    .line 3941
    .local v0, "flags":I
    :try_start_b
    iget-object v7, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p0

    move-object v5, p1

    move v6, v0

    invoke-direct/range {v2 .. v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updatePermissions(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_1a

    .line 3943
    .end local v0    # "flags":I
    invoke-static {}, Landroid/content/pm/PackageManager;->uncorkPackageInfoCache()V

    .line 3944
    nop

    .line 3945
    return-void

    .line 3943
    :catchall_1a
    move-exception v0

    invoke-static {}, Landroid/content/pm/PackageManager;->uncorkPackageInfoCache()V

    .line 3944
    throw v0
.end method

.method private updatePermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;IIIIZLcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    .registers 25
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "flagMask"    # I
    .param p4, "flagValues"    # I
    .param p5, "callingUid"    # I
    .param p6, "userId"    # I
    .param p7, "overridePolicy"    # Z
    .param p8, "callback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    .line 790
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p5

    move/from16 v11, p6

    move-object/from16 v12, p8

    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0, v11}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    if-nez v0, :cond_15

    .line 791
    return-void

    .line 794
    :cond_15
    const-string/jumbo v0, "updatePermissionFlags"

    invoke-direct {v7, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->enforceGrantRevokeRuntimePermissionPermissions(Ljava/lang/String;)V

    .line 796
    const/4 v5, 0x1

    const-string/jumbo v6, "updatePermissionFlags"

    const/4 v4, 0x1

    move-object/from16 v1, p0

    move/from16 v2, p5

    move/from16 v3, p6

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 801
    and-int/lit8 v0, p3, 0x4

    if-eqz v0, :cond_2f

    if-eqz p7, :cond_30

    :cond_2f
    goto :goto_39

    .line 802
    :cond_30
    new-instance v0, Ljava/lang/SecurityException;

    const-string/jumbo v1, "updatePermissionFlags requires android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 807
    :goto_39
    const/16 v0, 0x3e8

    if-eq v10, v0, :cond_50

    .line 808
    and-int/lit8 v0, p3, -0x11

    .line 809
    .end local p3    # "flagMask":I
    .local v0, "flagMask":I
    and-int/lit8 v1, p4, -0x11

    .line 810
    .end local p4    # "flagValues":I
    .local v1, "flagValues":I
    and-int/lit8 v0, v0, -0x21

    .line 811
    and-int/lit8 v1, v1, -0x21

    .line 812
    and-int/lit16 v1, v1, -0x1001

    .line 813
    and-int/lit16 v1, v1, -0x801

    .line 814
    and-int/lit16 v1, v1, -0x2001

    .line 815
    and-int/lit16 v1, v1, -0x4001

    move v2, v1

    move v1, v0

    goto :goto_54

    .line 807
    .end local v0    # "flagMask":I
    .end local v1    # "flagValues":I
    .restart local p3    # "flagMask":I
    .restart local p4    # "flagValues":I
    :cond_50
    move/from16 v1, p3

    move/from16 v2, p4

    .line 818
    .end local p3    # "flagMask":I
    .end local p4    # "flagValues":I
    .local v1, "flagMask":I
    .local v2, "flagValues":I
    :goto_54
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, v8}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v3

    .line 819
    .local v3, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v3, :cond_73

    .line 820
    const-string v0, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown package: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 821
    return-void

    .line 823
    :cond_73
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    const/4 v4, 0x0

    invoke-virtual {v0, v8, v10, v11, v4}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v0

    if-nez v0, :cond_155

    .line 828
    const/4 v0, 0x0

    .line 830
    .local v0, "isRequested":Z
    invoke-interface {v3}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_88

    .line 831
    const/4 v0, 0x1

    .line 833
    :cond_88
    if-nez v0, :cond_b0

    .line 835
    iget-object v5, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 836
    invoke-virtual {v5, v8, v11}, Landroid/content/pm/PackageManagerInternal;->getSharedUserPackagesForPackage(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 837
    .local v5, "sharedUserPackageNames":[Ljava/lang/String;
    array-length v6, v5

    move v13, v4

    :goto_92
    nop

    if-ge v13, v6, :cond_b0

    aget-object v14, v5, v13

    .line 838
    .local v14, "sharedUserPackageName":Ljava/lang/String;
    iget-object v15, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v15, v14}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v15

    .line 840
    .local v15, "sharedUserPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v15, :cond_ac

    .line 841
    invoke-interface {v15}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_ac

    .line 842
    const/4 v0, 0x1

    .line 843
    move v4, v0

    goto :goto_b1

    .line 837
    .end local v14    # "sharedUserPackageName":Ljava/lang/String;
    .end local v15    # "sharedUserPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_ac
    add-int/lit8 v13, v13, 0x1

    const/4 v4, 0x0

    goto :goto_92

    .line 850
    .end local v5    # "sharedUserPackageNames":[Ljava/lang/String;
    :cond_b0
    move v4, v0

    .end local v0    # "isRequested":Z
    .local v4, "isRequested":Z
    :goto_b1
    iget-object v5, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v5

    .line 851
    :try_start_b7
    iget-object v0, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v0, v9}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v0

    .line 852
    .local v0, "bp":Lcom/android/server/pm/permission/Permission;
    if-eqz v0, :cond_139

    .line 856
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v6

    .line 858
    .local v6, "isRuntimePermission":Z
    invoke-direct {v7, v3, v11}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(Lcom/android/server/pm/pkg/AndroidPackage;I)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v13

    .line 859
    .local v13, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v13, :cond_ee

    .line 860
    const-string v14, "PermissionManager"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Missing permissions state for "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " and user "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v14, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 861
    monitor-exit v5
    :try_end_e8
    .catchall {:try_start_b7 .. :try_end_e8} :catchall_ec

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 870
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v6    # "isRuntimePermission":Z
    .end local v13    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_ec
    move-exception v0

    goto :goto_150

    .line 864
    .restart local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v6    # "isRuntimePermission":Z
    .restart local v13    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_ee
    :try_start_ee
    invoke-virtual {v13, v9}, Lcom/android/server/pm/permission/UidPermissionState;->hasPermissionState(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_119

    if-nez v4, :cond_119

    .line 865
    const-string v7, "PermissionManager"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Permission "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " isn\'t requested by package "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v7, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    monitor-exit v5
    :try_end_115
    .catchall {:try_start_ee .. :try_end_115} :catchall_ec

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 869
    :cond_119
    :try_start_119
    invoke-virtual {v13, v0, v1, v2}, Lcom/android/server/pm/permission/UidPermissionState;->updatePermissionFlags(Lcom/android/server/pm/permission/Permission;II)Z

    move-result v7

    move v0, v7

    .line 870
    .end local v13    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .local v0, "permissionUpdated":Z
    monitor-exit v5
    :try_end_11f
    .catchall {:try_start_119 .. :try_end_11f} :catchall_ec

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 872
    if-eqz v0, :cond_138

    if-eqz v12, :cond_138

    .line 875
    if-nez v6, :cond_12c

    .line 876
    invoke-virtual/range {p8 .. p8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onInstallPermissionUpdated()V

    goto :goto_138

    .line 878
    :cond_12c
    filled-new-array/range {p6 .. p6}, [I

    move-result-object v5

    invoke-interface {v3}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v7

    const/4 v13, 0x0

    invoke-virtual {v12, v5, v13, v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onPermissionUpdated([IZI)V

    .line 881
    :cond_138
    :goto_138
    return-void

    .line 853
    .end local v6    # "isRuntimePermission":Z
    .local v0, "bp":Lcom/android/server/pm/permission/Permission;
    :cond_139
    :try_start_139
    new-instance v6, Ljava/lang/IllegalArgumentException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Unknown permission: "

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "flagMask":I
    .end local v2    # "flagValues":I
    .end local v3    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v4    # "isRequested":Z
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permName":Ljava/lang/String;
    .end local p5    # "callingUid":I
    .end local p6    # "userId":I
    .end local p7    # "overridePolicy":Z
    .end local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    throw v6

    .line 870
    .end local v0    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v1    # "flagMask":I
    .restart local v2    # "flagValues":I
    .restart local v3    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v4    # "isRequested":Z
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permName":Ljava/lang/String;
    .restart local p5    # "callingUid":I
    .restart local p6    # "userId":I
    .restart local p7    # "overridePolicy":Z
    .restart local p8    # "callback":Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
    :goto_150
    monitor-exit v5
    :try_end_151
    .catchall {:try_start_139 .. :try_end_151} :catchall_ec

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 825
    .end local v4    # "isRequested":Z
    :cond_155
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown package: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private updatePermissionSourcePackage(Ljava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)Z
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "callback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 4058
    if-nez p1, :cond_4

    .line 4059
    const/4 v0, 0x1

    return v0

    .line 4062
    :cond_4
    const/4 v0, 0x0

    .line 4063
    .local v0, "changed":Z
    const/4 v1, 0x0

    .line 4064
    .local v1, "needsUpdate":Ljava/util/Set;, "Ljava/util/Set<Lcom/android/server/pm/permission/Permission;>;"
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 4065
    :try_start_c
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v3}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissions()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_16
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/permission/Permission;

    .line 4066
    .local v4, "bp":Lcom/android/server/pm/permission/Permission;
    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->isDynamic()Z

    move-result v5

    if-eqz v5, :cond_35

    .line 4067
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v5}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionTrees()Ljava/util/Collection;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/pm/permission/Permission;->updateDynamicPermission(Ljava/util/Collection;)V

    goto :goto_35

    .line 4083
    .end local v4    # "bp":Lcom/android/server/pm/permission/Permission;
    :catchall_32
    move-exception v3

    goto/16 :goto_149

    .line 4069
    .restart local v4    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_35
    :goto_35
    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_40

    .line 4073
    goto :goto_16

    .line 4077
    :cond_40
    const/4 v0, 0x1

    .line 4078
    if-nez v1, :cond_49

    .line 4079
    new-instance v5, Landroid/util/ArraySet;

    invoke-direct {v5}, Landroid/util/ArraySet;-><init>()V

    move-object v1, v5

    .line 4081
    :cond_49
    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4082
    nop

    .end local v4    # "bp":Lcom/android/server/pm/permission/Permission;
    goto :goto_16

    .line 4083
    :cond_4e
    monitor-exit v2
    :try_end_4f
    .catchall {:try_start_c .. :try_end_4f} :catchall_32

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4084
    if-eqz v1, :cond_148

    .line 4085
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v2, p1}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v2

    .line 4086
    .local v2, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    nop

    if-eqz v4, :cond_148

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/permission/Permission;

    .line 4089
    .restart local v4    # "bp":Lcom/android/server/pm/permission/Permission;
    if-eqz v2, :cond_77

    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->hasPermission(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_78

    :cond_77
    goto :goto_d6

    .line 4125
    :cond_78
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 4126
    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v5

    .line 4127
    .local v5, "sourcePkg":Lcom/android/server/pm/pkg/AndroidPackage;
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 4128
    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v6

    .line 4129
    .local v6, "sourcePs":Lcom/android/server/pm/pkg/PackageStateInternal;
    iget-object v7, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v7

    .line 4130
    if-eqz v5, :cond_9d

    if-eqz v6, :cond_9d

    .line 4131
    :try_start_96
    monitor-exit v7
    :try_end_97
    .catchall {:try_start_96 .. :try_end_97} :catchall_9b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    goto :goto_5e

    .line 4136
    :catchall_9b
    move-exception v3

    goto :goto_d1

    .line 4133
    :cond_9d
    :try_start_9d
    const-string v8, "PermissionManager"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Removing dangling permission: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " from package "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4134
    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 4133
    invoke-static {v8, v9}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4135
    iget-object v8, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/android/server/pm/permission/PermissionRegistry;->removePermission(Ljava/lang/String;)V

    .line 4136
    monitor-exit v7
    :try_end_cd
    .catchall {:try_start_9d .. :try_end_cd} :catchall_9b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4137
    .end local v4    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v5    # "sourcePkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v6    # "sourcePs":Lcom/android/server/pm/pkg/PackageStateInternal;
    goto :goto_5e

    .line 4136
    .restart local v4    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v5    # "sourcePkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v6    # "sourcePs":Lcom/android/server/pm/pkg/PackageStateInternal;
    :goto_d1
    :try_start_d1
    monitor-exit v7
    :try_end_d2
    .catchall {:try_start_d1 .. :try_end_d2} :catchall_9b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3

    .line 4090
    .end local v5    # "sourcePkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v6    # "sourcePs":Lcom/android/server/pm/pkg/PackageStateInternal;
    :goto_d6
    invoke-direct {p0, v4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->isPermissionDeclaredByDisabledSystemPkg(Lcom/android/server/pm/permission/Permission;)Z

    move-result v5

    if-nez v5, :cond_12d

    .line 4091
    const-string v5, "PermissionManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Removing permission "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " that used to be declared by "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4092
    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 4091
    invoke-static {v5, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4093
    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v5

    if-eqz v5, :cond_123

    .line 4094
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v5}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v5

    .line 4095
    .local v5, "userIds":[I
    array-length v6, v5

    .line 4096
    .local v6, "numUserIds":I
    const/4 v7, 0x0

    .local v7, "userIdNum":I
    :goto_110
    if-ge v7, v6, :cond_121

    .line 4097
    aget v8, v5, v7

    .line 4098
    .local v8, "userId":I
    iget-object v9, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    new-instance v10, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda3;

    invoke-direct {v10, p0, v4, v8, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;Lcom/android/server/pm/permission/Permission;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    invoke-virtual {v9, v10}, Landroid/content/pm/PackageManagerInternal;->forEachPackage(Ljava/util/function/Consumer;)V

    .line 4096
    .end local v8    # "userId":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_110

    :cond_121
    nop

    .line 4102
    .end local v5    # "userIds":[I
    .end local v6    # "numUserIds":I
    .end local v7    # "userIdNum":I
    goto :goto_12d

    .line 4103
    :cond_123
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    new-instance v6, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0, v4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;Lcom/android/server/pm/permission/Permission;)V

    invoke-virtual {v5, v6}, Landroid/content/pm/PackageManagerInternal;->forEachPackage(Ljava/util/function/Consumer;)V

    .line 4120
    :cond_12d
    :goto_12d
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v5

    .line 4121
    :try_start_133
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v4}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/pm/permission/PermissionRegistry;->removePermission(Ljava/lang/String;)V

    .line 4122
    monitor-exit v5
    :try_end_13d
    .catchall {:try_start_133 .. :try_end_13d} :catchall_142

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4123
    goto/16 :goto_5e

    .line 4122
    :catchall_142
    move-exception v3

    :try_start_143
    monitor-exit v5
    :try_end_144
    .catchall {:try_start_143 .. :try_end_144} :catchall_142

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3

    .line 4139
    .end local v2    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v4    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_148
    return v0

    .line 4083
    :goto_149
    :try_start_149
    monitor-exit v2
    :try_end_14a
    .catchall {:try_start_149 .. :try_end_14a} :catchall_32

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3
.end method

.method private updatePermissionTreeSourcePackage(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;)Z
    .registers 10
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 4212
    if-nez p1, :cond_4

    .line 4213
    const/4 v0, 0x1

    return v0

    .line 4215
    :cond_4
    const/4 v0, 0x0

    .line 4217
    .local v0, "changed":Z
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 4218
    :try_start_b
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionTrees()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 4219
    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/pm/permission/Permission;>;"
    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_66

    .line 4220
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/permission/Permission;

    .line 4221
    .local v3, "bp":Lcom/android/server/pm/permission/Permission;
    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2c

    .line 4225
    goto :goto_15

    .line 4229
    :cond_2c
    const/4 v0, 0x1

    .line 4230
    if-eqz p2, :cond_39

    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->hasPermission(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_65

    :cond_39
    goto :goto_3c

    .line 4236
    .end local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/pm/permission/Permission;>;"
    .end local v3    # "bp":Lcom/android/server/pm/permission/Permission;
    :catchall_3a
    move-exception v2

    goto :goto_6c

    .line 4231
    .restart local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/pm/permission/Permission;>;"
    .restart local v3    # "bp":Lcom/android/server/pm/permission/Permission;
    :goto_3c
    const-string v4, "PermissionManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Removing permission tree "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " that used to be declared by "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4232
    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 4231
    invoke-static {v4, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4233
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 4235
    .end local v3    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_65
    goto :goto_15

    .line 4219
    :cond_66
    nop

    .line 4236
    .end local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/pm/permission/Permission;>;"
    monitor-exit v1
    :try_end_68
    .catchall {:try_start_b .. :try_end_68} :catchall_3a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4237
    return v0

    .line 4236
    :goto_6c
    :try_start_6c
    monitor-exit v1
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_3a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method private updatePermissions(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 10
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 3916
    if-nez p2, :cond_5

    const/4 v0, 0x3

    move v5, v0

    goto :goto_7

    .line 3917
    :cond_5
    const/4 v0, 0x2

    move v5, v0

    :goto_7
    nop

    .line 3918
    .local v5, "flags":I
    nop

    .line 3919
    invoke-static {p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getVolumeUuidForPackage(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    .line 3918
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updatePermissions(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    .line 3920
    return-void
.end method

.method private updatePermissions(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;ILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V
    .registers 23
    .param p1, "changingPkgName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "changingPkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "replaceVolumeUuid"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "flags"    # I
    .param p5, "callback"    # Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 4006
    move-object/from16 v7, p0

    invoke-direct/range {p0 .. p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updatePermissionTreeSourcePackage(Ljava/lang/String;Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v8

    .line 4010
    .local v8, "permissionTreesSourcePackageChanged":Z
    move-object/from16 v9, p1

    move-object/from16 v10, p5

    invoke-direct {v7, v9, v10}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updatePermissionSourcePackage(Ljava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)Z

    move-result v11

    .line 4013
    .local v11, "permissionSourcePackageChanged":Z
    or-int v0, v8, v11

    if-eqz v0, :cond_1d

    .line 4016
    const-string v0, "PermissionManager"

    const-string v1, "Permission ownership changed. Updating all permissions."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4017
    or-int/lit8 v0, p4, 0x1

    move v12, v0

    .end local p4    # "flags":I
    .local v0, "flags":I
    goto :goto_1f

    .line 4013
    .end local v0    # "flags":I
    .restart local p4    # "flags":I
    :cond_1d
    move/from16 v12, p4

    .line 4020
    .end local p4    # "flags":I
    .local v12, "flags":I
    :goto_1f
    const-string/jumbo v0, "restorePermissionState"

    const-wide/32 v13, 0x40000

    invoke-static {v13, v14, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 4022
    and-int/lit8 v0, v12, 0x1

    const/16 v16, 0x1

    if-eqz v0, :cond_4d

    .line 4023
    and-int/lit8 v0, v12, 0x4

    if-eqz v0, :cond_35

    move/from16 v3, v16

    goto :goto_36

    :cond_35
    const/4 v3, 0x0

    .line 4024
    .local v3, "replaceAll":Z
    :goto_36
    iget-object v6, v7, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    new-instance v5, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda11;

    move-object v0, v5

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v4, p3

    move-object v15, v5

    move-object/from16 v5, p1

    move-object v13, v6

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;Ljava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    invoke-virtual {v13, v15}, Landroid/content/pm/PackageManagerInternal;->forEachPackage(Ljava/util/function/Consumer;)V

    .line 4036
    .end local v3    # "replaceAll":Z
    :cond_4d
    if-eqz p2, :cond_73

    .line 4038
    invoke-static/range {p2 .. p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getVolumeUuidForPackage(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v6

    .line 4039
    .local v6, "volumeUuid":Ljava/lang/String;
    and-int/lit8 v0, v12, 0x2

    if-eqz v0, :cond_62

    .line 4040
    move-object/from16 v13, p3

    invoke-static {v13, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_64

    move/from16 v2, v16

    goto :goto_65

    .line 4039
    :cond_62
    move-object/from16 v13, p3

    .line 4040
    :cond_64
    const/4 v2, 0x0

    :goto_65
    nop

    .line 4041
    .local v2, "replace":Z
    const/4 v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v3, p1

    move-object/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->restorePermissionState(Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;I)V

    goto :goto_75

    .line 4036
    .end local v2    # "replace":Z
    .end local v6    # "volumeUuid":Ljava/lang/String;
    :cond_73
    move-object/from16 v13, p3

    .line 4044
    :goto_75
    const-wide/32 v0, 0x40000

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 4045
    return-void
.end method


# virtual methods
.method public addAllowlistedRestrictedPermission(Ljava/lang/String;Ljava/lang/String;II)Z
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "permName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "userId"    # I

    .line 1176
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1178
    invoke-direct {p0, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkExistsAndEnforceCannotModifyImmutablyRestrictedPermission(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 1179
    return v1

    .line 1182
    :cond_b
    nop

    .line 1183
    invoke-virtual {p0, p1, p3, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllowlistedRestrictedPermissions(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    .line 1184
    .local v0, "permissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez v0, :cond_19

    .line 1185
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    move-object v0, v2

    .line 1187
    :cond_19
    invoke-interface {v0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_27

    .line 1188
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1189
    invoke-direct {p0, p1, v0, p3, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->setAllowlistedRestrictedPermissions(Ljava/lang/String;Ljava/util/List;II)Z

    move-result v1

    return v1

    .line 1192
    :cond_27
    return v1
.end method

.method public addOnPermissionsChangeListener(Landroid/permission/IOnPermissionsChangeListener;)V
    .registers 5
    .param p1, "listener"    # Landroid/permission/IOnPermissionsChangeListener;

    .line 1061
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.OBSERVE_GRANT_REVOKE_PERMISSIONS"

    const-string v2, "addOnPermissionsChangeListener"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1065
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mOnPermissionChangeListeners:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;->addListener(Landroid/permission/IOnPermissionsChangeListener;)V

    .line 1066
    return-void
.end method

.method public addPermission(Landroid/content/pm/PermissionInfo;Z)Z
    .registers 13
    .param p1, "info"    # Landroid/content/pm/PermissionInfo;
    .param p2, "async"    # Z

    .line 645
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 646
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManagerInternal;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_8e

    .line 649
    iget v1, p1, Landroid/content/pm/PermissionInfo;->labelRes:I

    if-nez v1, :cond_14

    iget-object v1, p1, Landroid/content/pm/PermissionInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    if-eqz v1, :cond_15

    :cond_14
    goto :goto_1d

    .line 650
    :cond_15
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Label must be specified in permission"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 654
    :goto_1d
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 655
    :try_start_23
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    iget-object v3, p1, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v3, v0}, Lcom/android/server/pm/permission/PermissionRegistry;->enforcePermissionTree(Ljava/lang/String;I)Lcom/android/server/pm/permission/Permission;

    move-result-object v2

    .line 656
    .local v2, "tree":Lcom/android/server/pm/permission/Permission;
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    iget-object v4, p1, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v3

    .line 657
    .local v3, "bp":Lcom/android/server/pm/permission/Permission;
    if-nez v3, :cond_37

    const/4 v4, 0x1

    goto :goto_38

    :cond_37
    const/4 v4, 0x0

    .line 658
    .local v4, "added":Z
    :goto_38
    iget v5, p1, Landroid/content/pm/PermissionInfo;->protectionLevel:I

    invoke-static {v5}, Landroid/content/pm/PermissionInfo;->fixProtectionLevel(I)I

    move-result v5

    .line 659
    .local v5, "fixedLevel":I
    invoke-direct {p0, p1, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->enforcePermissionCapLocked(Landroid/content/pm/PermissionInfo;Lcom/android/server/pm/permission/Permission;)V

    .line 660
    if-eqz v4, :cond_53

    .line 661
    new-instance v6, Lcom/android/server/pm/permission/Permission;

    iget-object v7, p1, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    invoke-direct {v6, v7, v8, v9}, Lcom/android/server/pm/permission/Permission;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    move-object v3, v6

    goto :goto_59

    .line 670
    .end local v2    # "tree":Lcom/android/server/pm/permission/Permission;
    .end local v3    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v4    # "added":Z
    .end local v5    # "fixedLevel":I
    :catchall_51
    move-exception v2

    goto :goto_89

    .line 662
    .restart local v2    # "tree":Lcom/android/server/pm/permission/Permission;
    .restart local v3    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v4    # "added":Z
    .restart local v5    # "fixedLevel":I
    :cond_53
    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->isDynamic()Z

    move-result v6

    if-eqz v6, :cond_70

    .line 666
    :goto_59
    invoke-virtual {v3, v5, p1, v2}, Lcom/android/server/pm/permission/Permission;->addToTree(ILandroid/content/pm/PermissionInfo;Lcom/android/server/pm/permission/Permission;)Z

    move-result v6

    .line 667
    .local v6, "changed":Z
    if-eqz v4, :cond_64

    .line 668
    iget-object v7, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v7, v3}, Lcom/android/server/pm/permission/PermissionRegistry;->addPermission(Lcom/android/server/pm/permission/Permission;)V

    .line 670
    .end local v2    # "tree":Lcom/android/server/pm/permission/Permission;
    .end local v3    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v5    # "fixedLevel":I
    :cond_64
    monitor-exit v1
    :try_end_65
    .catchall {:try_start_23 .. :try_end_65} :catchall_51

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 671
    if-eqz v6, :cond_6f

    .line 672
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, p2}, Landroid/content/pm/PackageManagerInternal;->writeSettings(Z)V

    .line 674
    :cond_6f
    return v4

    .line 663
    .end local v6    # "changed":Z
    .restart local v2    # "tree":Lcom/android/server/pm/permission/Permission;
    .restart local v3    # "bp":Lcom/android/server/pm/permission/Permission;
    .restart local v5    # "fixedLevel":I
    :cond_70
    :try_start_70
    new-instance v6, Ljava/lang/SecurityException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Not allowed to modify non-dynamic permission "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p1, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v0    # "callingUid":I
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .end local p1    # "info":Landroid/content/pm/PermissionInfo;
    .end local p2    # "async":Z
    throw v6

    .line 670
    .end local v2    # "tree":Lcom/android/server/pm/permission/Permission;
    .end local v3    # "bp":Lcom/android/server/pm/permission/Permission;
    .end local v4    # "added":Z
    .end local v5    # "fixedLevel":I
    .restart local v0    # "callingUid":I
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    .restart local p1    # "info":Landroid/content/pm/PermissionInfo;
    .restart local p2    # "async":Z
    :goto_89
    monitor-exit v1
    :try_end_8a
    .catchall {:try_start_70 .. :try_end_8a} :catchall_51

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2

    .line 647
    :cond_8e
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Instant apps can\'t add permissions"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public backupRuntimePermissions(I)[B
    .registers 7
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2000
    int-to-float v0, p1

    const-string/jumbo v1, "userId"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 2001
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 2002
    .local v0, "backup":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<[B>;"
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPermissionControllerManager:Landroid/permission/PermissionControllerManager;

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 2003
    invoke-static {}, Lcom/android/server/PermissionThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda10;

    invoke-direct {v4, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda10;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    .line 2002
    invoke-virtual {v1, v2, v3, v4}, Landroid/permission/PermissionControllerManager;->getRuntimePermissionBackup(Landroid/os/UserHandle;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 2006
    :try_start_21
    sget-wide v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->BACKUP_TIMEOUT_MILLIS:J

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B
    :try_end_2b
    .catch Ljava/lang/InterruptedException; {:try_start_21 .. :try_end_2b} :catch_2c
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_21 .. :try_end_2b} :catch_2c
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_21 .. :try_end_2b} :catch_2c

    return-object v1

    .line 2007
    :catch_2c
    move-exception v1

    .line 2008
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot create permission backup for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PermissionManager"

    invoke-static {v3, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2009
    const/4 v2, 0x0

    return-object v2
.end method

.method public checkPermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "deviceId"    # Ljava/lang/String;
    .param p4, "userId"    # I

    .line 936
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0, p4}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_a

    .line 937
    return v1

    .line 940
    :cond_a
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    .line 941
    .local v0, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v0, :cond_13

    .line 942
    return v1

    .line 944
    :cond_13
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, p2, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkPermissionInternal(Lcom/android/server/pm/pkg/AndroidPackage;ZLjava/lang/String;I)I

    move-result v1

    return v1
.end method

.method public checkUidPermission(ILjava/lang/String;Ljava/lang/String;)I
    .registers 7
    .param p1, "uid"    # I
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "deviceId"    # Ljava/lang/String;

    .line 1007
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 1008
    .local v0, "userId":I
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v1, v0}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v1

    if-nez v1, :cond_e

    .line 1009
    const/4 v1, -0x1

    return v1

    .line 1012
    :cond_e
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManagerInternal;->getPackage(I)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v1

    .line 1013
    .local v1, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-direct {p0, v1, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkUidPermissionInternal(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/lang/String;)I

    move-result v2

    return v2
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 479
    return-void
.end method

.method public getAllAppOpPermissionPackages()Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 5077
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 5078
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    .line 5079
    invoke-virtual {v1}, Lcom/android/server/pm/permission/PermissionRegistry;->getAllAppOpPermissionPackages()Landroid/util/ArrayMap;

    move-result-object v1

    .line 5080
    .local v1, "appOpPermissionPackages":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    .line 5081
    .local v2, "deepClone":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 5082
    .local v3, "appOpPermissionPackagesSize":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_16
    if-ge v4, v3, :cond_32

    .line 5083
    invoke-virtual {v1, v4}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 5084
    .local v5, "appOpPermission":Ljava/lang/String;
    invoke-virtual {v1, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/ArraySet;

    .line 5085
    .local v6, "packageNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    new-instance v7, Landroid/util/ArraySet;

    invoke-direct {v7, v6}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    invoke-interface {v2, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5082
    nop

    .end local v5    # "appOpPermission":Ljava/lang/String;
    .end local v6    # "packageNames":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    .line 5088
    .end local v1    # "appOpPermissionPackages":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v2    # "deepClone":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v3    # "appOpPermissionPackagesSize":I
    .end local v4    # "i":I
    :catchall_30
    move-exception v1

    goto :goto_38

    .line 5082
    .restart local v1    # "appOpPermissionPackages":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .restart local v2    # "deepClone":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .restart local v3    # "appOpPermissionPackagesSize":I
    .restart local v4    # "i":I
    :cond_32
    nop

    .line 5087
    .end local v4    # "i":I
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_6 .. :try_end_34} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v2

    .line 5088
    .end local v1    # "appOpPermissionPackages":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/ArraySet<Ljava/lang/String;>;>;"
    .end local v2    # "deepClone":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v3    # "appOpPermissionPackagesSize":I
    :goto_38
    :try_start_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method public getAllPermissionGroups(I)Ljava/util/List;
    .registers 9
    .param p1, "flags"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/content/pm/PermissionGroupInfo;",
            ">;"
        }
    .end annotation

    .line 520
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 521
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManagerInternal;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 522
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 525
    :cond_11
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 526
    .local v1, "out":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PermissionGroupInfo;>;"
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 527
    :try_start_1c
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v3}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionGroups()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_26
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    .line 528
    .local v4, "pg":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    int-to-long v5, p1

    invoke-static {v4, v5, v6}, Lcom/android/server/pm/parsing/PackageInfoUtils;->generatePermissionGroupInfo(Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;J)Landroid/content/pm/PermissionGroupInfo;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 529
    nop

    .end local v4    # "pg":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    goto :goto_26

    .line 530
    :catchall_3c
    move-exception v3

    goto :goto_4f

    :cond_3e
    monitor-exit v2
    :try_end_3f
    .catchall {:try_start_1c .. :try_end_3f} :catchall_3c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 532
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v2

    .line 533
    .local v2, "callingUserId":I
    new-instance v3, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, v0, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;II)V

    invoke-interface {v1, v3}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 535
    return-object v1

    .line 530
    .end local v2    # "callingUserId":I
    :goto_4f
    :try_start_4f
    monitor-exit v2
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_3c

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3
.end method

.method public getAllPermissionStates(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/Map;
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "deviceId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/permission/PermissionManager$PermissionState;",
            ">;"
        }
    .end annotation

    .line 1019
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method is supported in newer implementation only"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAllPermissionsWithProtection(I)Ljava/util/List;
    .registers 7
    .param p1, "protection"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/content/pm/PermissionInfo;",
            ">;"
        }
    .end annotation

    .line 5213
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5215
    .local v0, "matchingPermissions":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PermissionInfo;>;"
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 5216
    :try_start_b
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissions()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/permission/Permission;

    .line 5217
    .local v3, "permission":Lcom/android/server/pm/permission/Permission;
    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getProtection()I

    move-result v4

    if-ne v4, p1, :cond_32

    .line 5218
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/android/server/pm/permission/Permission;->generatePermissionInfo(I)Landroid/content/pm/PermissionInfo;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_32

    .line 5221
    .end local v3    # "permission":Lcom/android/server/pm/permission/Permission;
    :catchall_30
    move-exception v2

    goto :goto_38

    .line 5220
    :cond_32
    :goto_32
    goto :goto_15

    .line 5221
    :cond_33
    monitor-exit v1
    :try_end_34
    .catchall {:try_start_b .. :try_end_34} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 5223
    return-object v0

    .line 5221
    :goto_38
    :try_start_38
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_30

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method public getAllPermissionsWithProtectionFlags(I)Ljava/util/List;
    .registers 7
    .param p1, "protectionFlags"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/content/pm/PermissionInfo;",
            ">;"
        }
    .end annotation

    .line 5230
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5232
    .local v0, "matchingPermissions":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PermissionInfo;>;"
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 5233
    :try_start_b
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissions()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/permission/Permission;

    .line 5234
    .local v3, "permission":Lcom/android/server/pm/permission/Permission;
    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getProtectionFlags()I

    move-result v4

    and-int/2addr v4, p1

    if-ne v4, p1, :cond_33

    .line 5235
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/android/server/pm/permission/Permission;->generatePermissionInfo(I)Landroid/content/pm/PermissionInfo;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33

    .line 5238
    .end local v3    # "permission":Lcom/android/server/pm/permission/Permission;
    :catchall_31
    move-exception v2

    goto :goto_39

    .line 5237
    :cond_33
    :goto_33
    goto :goto_15

    .line 5238
    :cond_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_b .. :try_end_35} :catchall_31

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 5240
    return-object v0

    .line 5238
    :goto_39
    :try_start_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_31

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method public getAllowlistedRestrictedPermissions(Ljava/lang/String;II)Ljava/util/List;
    .registers 11
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "flags"    # I
    .param p3, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1080
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1081
    const/4 v0, 0x7

    invoke-static {p2, v0}, Lcom/android/internal/util/Preconditions;->checkFlagsArgument(II)I

    .line 1085
    int-to-float v0, p3

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 1087
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, p3, :cond_2a

    .line 1088
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getAllowlistedRestrictedPermissions for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.permission.INTERACT_ACROSS_USERS"

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1093
    :cond_2a
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    .line 1094
    .local v0, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v0, :cond_33

    .line 1095
    return-object v1

    .line 1098
    :cond_33
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 1099
    .local v2, "callingUid":I
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 1100
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v4

    .line 1099
    const/4 v5, 0x0

    invoke-virtual {v3, p1, v2, v4, v5}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v3

    if-eqz v3, :cond_45

    .line 1101
    return-object v1

    .line 1103
    :cond_45
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-virtual {v1, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_50

    const/4 v5, 0x1

    :cond_50
    move v1, v5

    .line 1106
    .local v1, "isCallerPrivileged":Z
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 1107
    invoke-virtual {v3, v0, v2}, Landroid/content/pm/PackageManagerInternal;->isCallerInstallerOfRecord(Lcom/android/server/pm/pkg/AndroidPackage;I)Z

    move-result v3

    .line 1109
    .local v3, "isCallerInstallerOnRecord":Z
    and-int/lit8 v4, p2, 0x1

    if-eqz v4, :cond_5d

    if-eqz v1, :cond_5e

    :cond_5d
    goto :goto_66

    .line 1111
    :cond_5e
    new-instance v4, Ljava/lang/SecurityException;

    const-string v5, "Querying system allowlist requires android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-direct {v4, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 1115
    :goto_66
    and-int/lit8 v4, p2, 0x6

    if-eqz v4, :cond_77

    .line 1117
    if-nez v1, :cond_6e

    if-eqz v3, :cond_6f

    :cond_6e
    goto :goto_77

    .line 1118
    :cond_6f
    new-instance v4, Ljava/lang/SecurityException;

    const-string v5, "Querying upgrade or installer allowlist requires being installer on record or android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-direct {v4, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 1124
    :cond_77
    :goto_77
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    .line 1126
    .local v4, "identity":J
    :try_start_7b
    invoke-direct {p0, v0, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllowlistedRestrictedPermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;II)Ljava/util/List;

    move-result-object v6
    :try_end_7f
    .catchall {:try_start_7b .. :try_end_7f} :catchall_83

    .line 1128
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1126
    return-object v6

    .line 1128
    :catchall_83
    move-exception v6

    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1129
    throw v6
.end method

.method public getAppOpPermissionPackages(Ljava/lang/String;)[Ljava/lang/String;
    .registers 3
    .param p1, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 5180
    const-string/jumbo v0, "permissionName"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5181
    invoke-direct {p0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAppOpPermissionPackagesInternal(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDefaultPermissionGrantFingerprint(I)Ljava/lang/String;
    .registers 3
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 4647
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManagerInternal;->isPermissionUpgradeNeeded(I)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    goto :goto_c

    :cond_a
    sget-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    :goto_c
    return-object v0
.end method

.method public getGidsForUid(I)[I
    .registers 9
    .param p1, "uid"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 5124
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    .line 5125
    .local v0, "appId":I
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 5126
    .local v1, "userId":I
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 5127
    :try_start_e
    invoke-direct {p0, v0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(II)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v3

    .line 5128
    .local v3, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v3, :cond_3b

    .line 5129
    const-string v4, "PermissionManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Missing permissions state for app ID "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " and user ID "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5131
    sget-object v4, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->EMPTY_INT_ARRAY:[I

    monitor-exit v2
    :try_end_35
    .catchall {:try_start_e .. :try_end_35} :catchall_39

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v4

    .line 5134
    .end local v3    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_39
    move-exception v3

    goto :goto_46

    .line 5133
    .restart local v3    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_3b
    :try_start_3b
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mGlobalGids:[I

    invoke-virtual {v3, v4, v1}, Lcom/android/server/pm/permission/UidPermissionState;->computeGids([II)[I

    move-result-object v4

    monitor-exit v2
    :try_end_42
    .catchall {:try_start_3b .. :try_end_42} :catchall_39

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v4

    .line 5134
    .end local v3    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :goto_46
    :try_start_46
    monitor-exit v2
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_39

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3
.end method

.method public getGrantedPermissions(Ljava/lang/String;I)Ljava/util/Set;
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5164
    const-string/jumbo v0, "packageName"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5165
    int-to-float v0, p2

    const-string/jumbo v1, "userId"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 5166
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getGrantedPermissionsInternal(Ljava/lang/String;I)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getInstalledPermissions(Ljava/lang/String;)Ljava/util/Set;
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5149
    const-string/jumbo v0, "packageName"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5150
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 5151
    .local v0, "installedPermissions":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 5152
    :try_start_11
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissions()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/permission/Permission;

    .line 5153
    .local v3, "permission":Lcom/android/server/pm/permission/Permission;
    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 5154
    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    .line 5157
    .end local v3    # "permission":Lcom/android/server/pm/permission/Permission;
    :catchall_39
    move-exception v2

    goto :goto_41

    .line 5156
    :cond_3b
    :goto_3b
    goto :goto_1b

    .line 5157
    :cond_3c
    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_11 .. :try_end_3d} :catchall_39

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 5158
    return-object v0

    .line 5157
    :goto_41
    :try_start_41
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_39

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method public getLegacyPermissionState(I)Lcom/android/server/pm/permission/LegacyPermissionState;
    .registers 19
    .param p1, "appId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 5094
    move-object/from16 v1, p0

    move/from16 v2, p1

    new-instance v0, Lcom/android/server/pm/permission/LegacyPermissionState;

    invoke-direct {v0}, Lcom/android/server/pm/permission/LegacyPermissionState;-><init>()V

    move-object v3, v0

    .line 5095
    .local v3, "legacyState":Lcom/android/server/pm/permission/LegacyPermissionState;
    iget-object v4, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v4

    .line 5096
    :try_start_10
    iget-object v0, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;

    invoke-virtual {v0}, Lcom/android/server/pm/permission/DevicePermissionState;->getUserIds()[I

    move-result-object v0

    .line 5097
    .local v0, "userIds":[I
    array-length v5, v0

    const/4 v6, 0x0

    :goto_18
    if-ge v6, v5, :cond_85

    aget v7, v0, v6

    .line 5098
    .local v7, "userId":I
    invoke-direct {v1, v2, v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getUidStateLocked(II)Lcom/android/server/pm/permission/UidPermissionState;

    move-result-object v8

    .line 5099
    .local v8, "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    if-nez v8, :cond_45

    .line 5100
    const-string v9, "PermissionManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Missing permissions state for app ID "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " and user ID "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5102
    move-object/from16 v16, v0

    goto :goto_7e

    .line 5117
    .end local v0    # "userIds":[I
    .end local v7    # "userId":I
    .end local v8    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :catchall_43
    move-exception v0

    goto :goto_8c

    .line 5105
    .restart local v0    # "userIds":[I
    .restart local v7    # "userId":I
    .restart local v8    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    :cond_45
    invoke-virtual {v8}, Lcom/android/server/pm/permission/UidPermissionState;->getPermissionStates()Ljava/util/List;

    move-result-object v9

    .line 5106
    .local v9, "permissionStates":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/PermissionState;>;"
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    .line 5107
    .local v10, "permissionStatesSize":I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_4e
    if-ge v11, v10, :cond_7c

    .line 5108
    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/pm/permission/PermissionState;

    .line 5110
    .local v12, "permissionState":Lcom/android/server/pm/permission/PermissionState;
    new-instance v13, Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;

    .line 5111
    invoke-virtual {v12}, Lcom/android/server/pm/permission/PermissionState;->getName()Ljava/lang/String;

    move-result-object v14

    .line 5112
    invoke-virtual {v12}, Lcom/android/server/pm/permission/PermissionState;->getPermission()Lcom/android/server/pm/permission/Permission;

    move-result-object v15

    invoke-virtual {v15}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v15

    .line 5113
    move-object/from16 v16, v0

    .end local v0    # "userIds":[I
    .local v16, "userIds":[I
    invoke-virtual {v12}, Lcom/android/server/pm/permission/PermissionState;->isGranted()Z

    move-result v0

    invoke-virtual {v12}, Lcom/android/server/pm/permission/PermissionState;->getFlags()I

    move-result v1

    invoke-direct {v13, v14, v15, v0, v1}, Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;-><init>(Ljava/lang/String;ZZI)V

    move-object v0, v13

    .line 5114
    .local v0, "legacyPermissionState":Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;
    invoke-virtual {v3, v0, v7}, Lcom/android/server/pm/permission/LegacyPermissionState;->putPermissionState(Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;I)V

    .line 5107
    .end local v0    # "legacyPermissionState":Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;
    .end local v12    # "permissionState":Lcom/android/server/pm/permission/PermissionState;
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p0

    move-object/from16 v0, v16

    goto :goto_4e

    .end local v16    # "userIds":[I
    .local v0, "userIds":[I
    :cond_7c
    move-object/from16 v16, v0

    .line 5097
    .end local v0    # "userIds":[I
    .end local v7    # "userId":I
    .end local v8    # "uidState":Lcom/android/server/pm/permission/UidPermissionState;
    .end local v9    # "permissionStates":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/PermissionState;>;"
    .end local v10    # "permissionStatesSize":I
    .end local v11    # "i":I
    .restart local v16    # "userIds":[I
    :goto_7e
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, p0

    move-object/from16 v0, v16

    goto :goto_18

    .end local v16    # "userIds":[I
    .restart local v0    # "userIds":[I
    :cond_85
    move-object/from16 v16, v0

    .line 5117
    .end local v0    # "userIds":[I
    monitor-exit v4
    :try_end_88
    .catchall {:try_start_10 .. :try_end_88} :catchall_43

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 5118
    return-object v3

    .line 5117
    :goto_8c
    :try_start_8c
    monitor-exit v4
    :try_end_8d
    .catchall {:try_start_8c .. :try_end_8d} :catchall_43

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0
.end method

.method public getLegacyPermissions()Ljava/util/List;
    .registers 10
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/pm/permission/LegacyPermission;",
            ">;"
        }
    .end annotation

    .line 5063
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 5064
    :try_start_6
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 5065
    .local v1, "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissions()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/permission/Permission;

    .line 5066
    .local v3, "permission":Lcom/android/server/pm/permission/Permission;
    new-instance v4, Lcom/android/server/pm/permission/LegacyPermission;

    .line 5067
    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v5

    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getType()I

    move-result v6

    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getUid()I

    move-result v7

    .line 5068
    invoke-virtual {v3}, Lcom/android/server/pm/permission/Permission;->getRawGids()[I

    move-result-object v8

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/android/server/pm/permission/LegacyPermission;-><init>(Landroid/content/pm/PermissionInfo;II[I)V

    .line 5069
    .local v4, "legacyPermission":Lcom/android/server/pm/permission/LegacyPermission;
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5070
    nop

    .end local v3    # "permission":Lcom/android/server/pm/permission/Permission;
    .end local v4    # "legacyPermission":Lcom/android/server/pm/permission/LegacyPermission;
    goto :goto_15

    .line 5072
    .end local v1    # "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    :catchall_3b
    move-exception v1

    goto :goto_42

    .line 5071
    .restart local v1    # "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    :cond_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_6 .. :try_end_3e} :catchall_3b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v1

    .line 5072
    .end local v1    # "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    :goto_42
    :try_start_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_3b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method public getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "deviceId"    # Ljava/lang/String;
    .param p4, "userId"    # I

    .line 703
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 704
    .local v0, "callingUid":I
    invoke-direct {p0, p1, p2, v0, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v1

    return v1
.end method

.method public getPermissionGids(Ljava/lang/String;I)[I
    .registers 5
    .param p1, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 5172
    const-string/jumbo v0, "permissionName"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5173
    int-to-float v0, p2

    const-string/jumbo v1, "userId"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 5174
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionGidsInternal(Ljava/lang/String;I)[I

    move-result-object v0

    return-object v0
.end method

.method public getPermissionGroupInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;
    .registers 10
    .param p1, "groupName"    # Ljava/lang/String;
    .param p2, "flags"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 542
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 543
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManagerInternal;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    .line 544
    return-object v2

    .line 548
    :cond_e
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 549
    :try_start_14
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v3, p1}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionGroup(Ljava/lang/String;)Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    move-result-object v3

    .line 550
    .local v3, "permissionGroup":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    if-nez v3, :cond_23

    .line 551
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_21

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v2

    .line 555
    .end local v3    # "permissionGroup":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    :catchall_21
    move-exception v2

    goto :goto_4e

    .line 553
    .restart local v3    # "permissionGroup":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    :cond_23
    int-to-long v4, p2

    :try_start_24
    invoke-static {v3, v4, v5}, Lcom/android/server/pm/parsing/PackageInfoUtils;->generatePermissionGroupInfo(Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;J)Landroid/content/pm/PermissionGroupInfo;

    move-result-object v4

    move-object v3, v4

    .line 555
    .local v3, "permissionGroupInfo":Landroid/content/pm/PermissionGroupInfo;
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_24 .. :try_end_2a} :catchall_21

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 557
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 558
    .local v1, "callingUserId":I
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    iget-object v5, v3, Landroid/content/pm/PermissionGroupInfo;->packageName:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v0, v1, v6}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v4

    if-eqz v4, :cond_4d

    .line 560
    const-string v4, "186113473"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5, p1}, [Ljava/lang/Object;

    move-result-object v4

    const v5, 0x534e4554

    invoke-static {v5, v4}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 561
    return-object v2

    .line 563
    :cond_4d
    return-object v3

    .line 555
    .end local v1    # "callingUserId":I
    .end local v3    # "permissionGroupInfo":Landroid/content/pm/PermissionGroupInfo;
    :goto_4e
    :try_start_4e
    monitor-exit v1
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_21

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method public getPermissionInfo(Ljava/lang/String;ILjava/lang/String;)Landroid/content/pm/PermissionInfo;
    .registers 13
    .param p1, "permName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "flags"    # I
    .param p3, "opPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 570
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 571
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManagerInternal;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    .line 572
    return-object v2

    .line 575
    :cond_e
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, p3}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v1

    .line 576
    .local v1, "opPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-direct {p0, v1, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionInfoCallingTargetSdkVersion(Lcom/android/server/pm/pkg/AndroidPackage;I)I

    move-result v3

    .line 579
    .local v3, "targetSdkVersion":I
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v4

    .line 580
    :try_start_1e
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v5, p1}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v5

    .line 581
    .local v5, "bp":Lcom/android/server/pm/permission/Permission;
    if-nez v5, :cond_2d

    .line 582
    monitor-exit v4
    :try_end_27
    .catchall {:try_start_1e .. :try_end_27} :catchall_2b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v2

    .line 585
    .end local v5    # "bp":Lcom/android/server/pm/permission/Permission;
    :catchall_2b
    move-exception v2

    goto :goto_57

    .line 584
    .restart local v5    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_2d
    :try_start_2d
    invoke-virtual {v5, p2, v3}, Lcom/android/server/pm/permission/Permission;->generatePermissionInfo(II)Landroid/content/pm/PermissionInfo;

    move-result-object v6

    move-object v5, v6

    .line 585
    .local v5, "permissionInfo":Landroid/content/pm/PermissionInfo;
    monitor-exit v4
    :try_end_33
    .catchall {:try_start_2d .. :try_end_33} :catchall_2b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 587
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    .line 588
    .local v4, "callingUserId":I
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    iget-object v7, v5, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v0, v4, v8}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v6

    if-eqz v6, :cond_56

    .line 590
    const-string v6, "183122164"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v6, v7, p1}, [Ljava/lang/Object;

    move-result-object v6

    const v7, 0x534e4554

    invoke-static {v7, v6}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 591
    return-object v2

    .line 593
    :cond_56
    return-object v5

    .line 585
    .end local v4    # "callingUserId":I
    .end local v5    # "permissionInfo":Landroid/content/pm/PermissionInfo;
    :goto_57
    :try_start_57
    monitor-exit v4
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_2b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method public getPermissionTEMP(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;
    .registers 4
    .param p1, "permName"    # Ljava/lang/String;

    .line 5204
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 5205
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_11

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v1

    .line 5206
    :catchall_11
    move-exception v1

    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method public getSplitPermissions()Ljava/util/List;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/permission/SplitPermissionInfoParcelable;",
            ">;"
        }
    .end annotation

    .line 3232
    invoke-direct {p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getSplitPermissionInfos()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Landroid/permission/PermissionManager;->splitPermissionInfoListToParcelableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public grantRuntimePermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "deviceId"    # Ljava/lang/String;
    .param p4, "userId"    # I

    .line 1334
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v7

    .line 1335
    .local v7, "callingUid":I
    nop

    .line 1336
    const-string v0, "android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY"

    invoke-direct {p0, v7, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkUidPermission(ILjava/lang/String;)I

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    :goto_e
    move v3, v0

    goto :goto_12

    :cond_10
    const/4 v0, 0x0

    goto :goto_e

    .line 1339
    .local v3, "overridePolicy":Z
    :goto_12
    iget-object v6, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, v7

    move v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->grantRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    .line 1341
    return-void
.end method

.method public isPermissionRevokedByPolicy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 11
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "deviceId"    # Ljava/lang/String;
    .param p4, "userId"    # I

    .line 1963
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, p4, :cond_1f

    .line 1964
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "isPermissionRevokedByPolicy for user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1969
    :cond_1f
    invoke-direct {p0, p1, p2, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_27

    .line 1970
    return v1

    .line 1973
    :cond_27
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1974
    .local v0, "callingUid":I
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v2, p1, v0, p4, v1}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 1976
    return v1

    .line 1979
    :cond_34
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 1981
    .local v2, "identity":J
    :try_start_38
    invoke-direct {p0, p1, p2, v0, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v4
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_45

    .line 1982
    .local v4, "flags":I
    and-int/lit8 v5, v4, 0x4

    if-eqz v5, :cond_41

    const/4 v1, 0x1

    .line 1984
    :cond_41
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1982
    return v1

    .line 1984
    .end local v4    # "flags":I
    :catchall_45
    move-exception v1

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1985
    throw v1
.end method

.method public isPermissionsReviewRequired(Ljava/lang/String;I)Z
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 5140
    const-string/jumbo v0, "packageName"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5143
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->isPermissionsReviewRequiredInternal(Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public onPackageAdded(Lcom/android/server/pm/pkg/PackageState;ZLcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 5
    .param p1, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "isInstantApp"    # Z
    .param p3, "oldPkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 5253
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5254
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    .line 5255
    .local v0, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5256
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->onPackageAddedInternal(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;ZLcom/android/server/pm/pkg/AndroidPackage;)V

    .line 5257
    return-void
.end method

.method public onPackageInstalled(Lcom/android/server/pm/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;I)V
    .registers 10
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "previousAppId"    # I
    .param p3, "params"    # Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userId"    # I

    .line 5263
    const-string/jumbo v0, "pkg"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5264
    const-string/jumbo v0, "params"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5265
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-gez p4, :cond_13

    if-ne p4, v2, :cond_14

    :cond_13
    goto :goto_16

    :cond_14
    move v3, v1

    goto :goto_17

    :goto_16
    move v3, v0

    :goto_17
    const-string/jumbo v4, "userId"

    invoke-static {v3, v4}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 5267
    if-ne p4, v2, :cond_24

    invoke-direct {p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllUserIds()[I

    move-result-object v0

    goto :goto_28

    .line 5268
    :cond_24
    new-array v0, v0, [I

    aput p4, v0, v1

    :goto_28
    nop

    .line 5269
    .local v0, "userIds":[I
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->onPackageInstalledInternal(Lcom/android/server/pm/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;[I)V

    .line 5270
    return-void
.end method

.method public onPackageRemoved(Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 2
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 5274
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5275
    invoke-direct {p0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->onPackageRemovedInternal(Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 5276
    return-void
.end method

.method public onPackageUninstalled(Ljava/lang/String;ILcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;I)V
    .registers 16
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "appId"    # I
    .param p3, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/android/server/pm/pkg/PackageState;",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "Ljava/util/List<",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ">;I)V"
        }
    .end annotation

    .line 5282
    .local p5, "sharedUserPkgs":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    const-string/jumbo v0, "packageState"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5283
    const-string/jumbo v0, "packageName"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5284
    const-string/jumbo v0, "sharedUserPkgs"

    invoke-static {p5, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5285
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-gez p6, :cond_19

    if-ne p6, v2, :cond_1a

    :cond_19
    goto :goto_1c

    :cond_1a
    move v3, v1

    goto :goto_1d

    :goto_1c
    move v3, v0

    :goto_1d
    const-string/jumbo v4, "userId"

    invoke-static {v3, v4}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 5287
    if-ne p6, v2, :cond_2b

    invoke-direct {p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllUserIds()[I

    move-result-object v0

    move-object v8, v0

    goto :goto_30

    .line 5288
    :cond_2b
    new-array v0, v0, [I

    aput p6, v0, v1

    move-object v8, v0

    :goto_30
    nop

    .line 5289
    .local v8, "userIds":[I
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->onPackageUninstalledInternal(Ljava/lang/String;ILcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;[I)V

    .line 5291
    return-void
.end method

.method public onStorageVolumeMounted(Ljava/lang/String;Z)V
    .registers 3
    .param p1, "volumeUuid"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "fingerprintChanged"    # Z

    .line 5186
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updateAllPermissions(Ljava/lang/String;Z)V

    .line 5187
    return-void
.end method

.method public onSystemReady()V
    .registers 6

    .line 4375
    sget-object v0, Landroid/os/storage/StorageManager;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updateAllPermissions(Ljava/lang/String;Z)V

    .line 4377
    const-class v0, Lcom/android/server/policy/PermissionPolicyInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/policy/PermissionPolicyInternal;

    .line 4379
    .local v0, "permissionPolicyInternal":Lcom/android/server/policy/PermissionPolicyInternal;
    new-instance v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;)V

    invoke-virtual {v0, v1}, Lcom/android/server/policy/PermissionPolicyInternal;->setOnInitializedCallback(Lcom/android/server/policy/PermissionPolicyInternal$OnInitializedCallback;)V

    .line 4384
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 4385
    const/4 v2, 0x1

    :try_start_1d
    iput-boolean v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mSystemReady:Z

    .line 4387
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPrivappPermissionsViolations:Landroid/util/ArraySet;

    if-nez v2, :cond_41

    .line 4391
    monitor-exit v1
    :try_end_24
    .catchall {:try_start_1d .. :try_end_24} :catchall_3f

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4393
    new-instance v1, Landroid/permission/PermissionControllerManager;

    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    .line 4394
    invoke-static {}, Lcom/android/server/PermissionThread;->getHandler()Landroid/os/Handler;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/permission/PermissionControllerManager;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPermissionControllerManager:Landroid/permission/PermissionControllerManager;

    .line 4395
    const-class v1, Lcom/android/server/policy/PermissionPolicyInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/policy/PermissionPolicyInternal;

    iput-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPermissionPolicyInternal:Lcom/android/server/policy/PermissionPolicyInternal;

    return-void

    .line 4391
    :catchall_3f
    move-exception v2

    goto :goto_5a

    .line 4388
    :cond_41
    :try_start_41
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Signature|privileged permissions not in privapp-permissions allowlist: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPrivappPermissionsViolations:Landroid/util/ArraySet;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "permissionPolicyInternal":Lcom/android/server/policy/PermissionPolicyInternal;
    .end local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    throw v2

    .line 4391
    .restart local v0    # "permissionPolicyInternal":Lcom/android/server/policy/PermissionPolicyInternal;
    .restart local p0    # "this":Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
    :goto_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_41 .. :try_end_5b} :catchall_3f

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method public onUserCreated(I)V
    .registers 4
    .param p1, "userId"    # I

    .line 5245
    int-to-float v0, p1

    const-string/jumbo v1, "userId"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 5247
    sget-object v0, Landroid/os/storage/StorageManager;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updateAllPermissions(Ljava/lang/String;Z)V

    .line 5248
    return-void
.end method

.method public onUserRemoved(I)V
    .registers 4
    .param p1, "userId"    # I

    .line 2443
    int-to-float v0, p1

    const-string/jumbo v1, "userId"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 2444
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 2445
    :try_start_d
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/permission/DevicePermissionState;->removeUserState(I)V

    .line 2446
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_17

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2447
    return-void

    .line 2446
    :catchall_17
    move-exception v1

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method public queryPermissionsByGroup(Ljava/lang/String;I)Ljava/util/List;
    .registers 11
    .param p1, "groupName"    # Ljava/lang/String;
    .param p2, "flags"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Landroid/content/pm/PermissionInfo;",
            ">;"
        }
    .end annotation

    .line 613
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 614
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManagerInternal;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    .line 615
    return-object v2

    .line 619
    :cond_e
    new-instance v1, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 620
    .local v1, "out":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PermissionInfo;>;"
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v3

    .line 621
    :try_start_1b
    iget-object v4, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v4, p1}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionGroup(Ljava/lang/String;)Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;

    move-result-object v4

    .line 622
    .local v4, "permissionGroup":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    if-eqz p1, :cond_2c

    if-nez v4, :cond_2c

    .line 623
    monitor-exit v3
    :try_end_26
    .catchall {:try_start_1b .. :try_end_26} :catchall_2a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-object v2

    .line 630
    .end local v4    # "permissionGroup":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    :catchall_2a
    move-exception v2

    goto :goto_75

    .line 625
    .restart local v4    # "permissionGroup":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    :cond_2c
    :try_start_2c
    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v5}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissions()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_36
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_54

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/pm/permission/Permission;

    .line 626
    .local v6, "bp":Lcom/android/server/pm/permission/Permission;
    invoke-virtual {v6}, Lcom/android/server/pm/permission/Permission;->getGroup()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_53

    .line 627
    invoke-virtual {v6, p2}, Lcom/android/server/pm/permission/Permission;->generatePermissionInfo(I)Landroid/content/pm/PermissionInfo;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 629
    .end local v6    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_53
    goto :goto_36

    .line 630
    :cond_54
    monitor-exit v3
    :try_end_55
    .catchall {:try_start_2c .. :try_end_55} :catchall_2a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 632
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    .line 633
    .local v3, "callingUserId":I
    if-eqz v4, :cond_6c

    iget-object v5, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 634
    invoke-interface {v4}, Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 633
    const/4 v7, 0x0

    invoke-virtual {v5, v6, v0, v3, v7}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v5

    if-eqz v5, :cond_6c

    .line 636
    return-object v2

    .line 638
    :cond_6c
    new-instance v2, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0, v3}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;II)V

    invoke-interface {v1, v2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 640
    return-object v1

    .line 630
    .end local v3    # "callingUserId":I
    .end local v4    # "permissionGroup":Lcom/android/internal/pm/pkg/component/ParsedPermissionGroup;
    :goto_75
    :try_start_75
    monitor-exit v3
    :try_end_76
    .catchall {:try_start_75 .. :try_end_76} :catchall_2a

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2
.end method

.method public readLegacyPermissionStateTEMP()V
    .registers 4

    .line 4478
    invoke-direct {p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllUserIds()[I

    move-result-object v0

    .line 4479
    .local v0, "userIds":[I
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    new-instance v2, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;[I)V

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManagerInternal;->forEachPackageState(Ljava/util/function/Consumer;)V

    .line 4507
    return-void
.end method

.method public readLegacyPermissionsTEMP(Lcom/android/server/pm/permission/LegacyPermissionSettings;)V
    .registers 12
    .param p1, "legacyPermissionSettings"    # Lcom/android/server/pm/permission/LegacyPermissionSettings;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4586
    const/4 v0, 0x0

    .local v0, "readPermissionOrPermissionTree":I
    :goto_1
    const/4 v1, 0x2

    if-ge v0, v1, :cond_6e

    .line 4588
    if-nez v0, :cond_b

    .line 4589
    invoke-virtual {p1}, Lcom/android/server/pm/permission/LegacyPermissionSettings;->getPermissions()Ljava/util/List;

    move-result-object v1

    goto :goto_f

    .line 4590
    :cond_b
    invoke-virtual {p1}, Lcom/android/server/pm/permission/LegacyPermissionSettings;->getPermissionTrees()Ljava/util/List;

    move-result-object v1

    :goto_f
    nop

    .line 4591
    .local v1, "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 4592
    :try_start_16
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    .line 4593
    .local v3, "legacyPermissionsSize":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1b
    if-ge v4, v3, :cond_61

    .line 4594
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/permission/LegacyPermission;

    .line 4595
    .local v5, "legacyPermission":Lcom/android/server/pm/permission/LegacyPermission;
    new-instance v6, Lcom/android/server/pm/permission/Permission;

    .line 4596
    invoke-virtual {v5}, Lcom/android/server/pm/permission/LegacyPermission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v7

    invoke-virtual {v5}, Lcom/android/server/pm/permission/LegacyPermission;->getType()I

    move-result v8

    invoke-direct {v6, v7, v8}, Lcom/android/server/pm/permission/Permission;-><init>(Landroid/content/pm/PermissionInfo;I)V

    .line 4597
    .local v6, "permission":Lcom/android/server/pm/permission/Permission;
    if-nez v0, :cond_59

    .line 4603
    iget-object v7, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    .line 4604
    invoke-virtual {v6}, Lcom/android/server/pm/permission/Permission;->getName()Ljava/lang/String;

    move-result-object v8

    .line 4603
    invoke-virtual {v7, v8}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v7

    .line 4605
    .local v7, "configPermission":Lcom/android/server/pm/permission/Permission;
    if-eqz v7, :cond_53

    .line 4606
    invoke-virtual {v7}, Lcom/android/server/pm/permission/Permission;->getType()I

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_53

    .line 4607
    invoke-virtual {v7}, Lcom/android/server/pm/permission/Permission;->getRawGids()[I

    move-result-object v8

    .line 4608
    invoke-virtual {v7}, Lcom/android/server/pm/permission/Permission;->areGidsPerUser()Z

    move-result v9

    .line 4607
    invoke-virtual {v6, v8, v9}, Lcom/android/server/pm/permission/Permission;->setGids([IZ)V

    goto :goto_53

    .line 4615
    .end local v3    # "legacyPermissionsSize":I
    .end local v4    # "i":I
    .end local v5    # "legacyPermission":Lcom/android/server/pm/permission/LegacyPermission;
    .end local v6    # "permission":Lcom/android/server/pm/permission/Permission;
    .end local v7    # "configPermission":Lcom/android/server/pm/permission/Permission;
    :catchall_51
    move-exception v3

    goto :goto_69

    .line 4610
    .restart local v3    # "legacyPermissionsSize":I
    .restart local v4    # "i":I
    .restart local v5    # "legacyPermission":Lcom/android/server/pm/permission/LegacyPermission;
    .restart local v6    # "permission":Lcom/android/server/pm/permission/Permission;
    .restart local v7    # "configPermission":Lcom/android/server/pm/permission/Permission;
    :cond_53
    :goto_53
    iget-object v8, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v8, v6}, Lcom/android/server/pm/permission/PermissionRegistry;->addPermission(Lcom/android/server/pm/permission/Permission;)V

    .line 4611
    .end local v7    # "configPermission":Lcom/android/server/pm/permission/Permission;
    goto :goto_5e

    .line 4612
    :cond_59
    iget-object v7, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v7, v6}, Lcom/android/server/pm/permission/PermissionRegistry;->addPermissionTree(Lcom/android/server/pm/permission/Permission;)V

    .line 4593
    .end local v5    # "legacyPermission":Lcom/android/server/pm/permission/LegacyPermission;
    .end local v6    # "permission":Lcom/android/server/pm/permission/Permission;
    :goto_5e
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_61
    nop

    .line 4615
    .end local v3    # "legacyPermissionsSize":I
    .end local v4    # "i":I
    monitor-exit v2
    :try_end_63
    .catchall {:try_start_16 .. :try_end_63} :catchall_51

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4587
    .end local v1    # "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 4615
    .restart local v1    # "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    :goto_69
    :try_start_69
    monitor-exit v2
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_51

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3

    .line 4586
    .end local v1    # "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    :cond_6e
    nop

    .line 4617
    .end local v0    # "readPermissionOrPermissionTree":I
    return-void
.end method

.method public removeAllowlistedRestrictedPermission(Ljava/lang/String;Ljava/lang/String;II)Z
    .registers 8
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "permName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "userId"    # I

    .line 1233
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1235
    invoke-direct {p0, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkExistsAndEnforceCannotModifyImmutablyRestrictedPermission(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 1236
    return v1

    .line 1239
    :cond_b
    nop

    .line 1240
    invoke-virtual {p0, p1, p3, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getAllowlistedRestrictedPermissions(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    .line 1241
    .local v0, "permissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_1d

    invoke-interface {v0, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 1242
    invoke-direct {p0, p1, v0, p3, p4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->setAllowlistedRestrictedPermissions(Ljava/lang/String;Ljava/util/List;II)Z

    move-result v1

    return v1

    .line 1245
    :cond_1d
    return v1
.end method

.method public removeOnPermissionsChangeListener(Landroid/permission/IOnPermissionsChangeListener;)V
    .registers 4
    .param p1, "listener"    # Landroid/permission/IOnPermissionsChangeListener;

    .line 1070
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManagerInternal;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_12

    .line 1073
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mOnPermissionChangeListeners:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$OnPermissionChangeListeners;->removeListener(Landroid/permission/IOnPermissionsChangeListener;)V

    .line 1074
    return-void

    .line 1071
    :cond_12
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Instant applications don\'t have access to this method"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removePermission(Ljava/lang/String;)V
    .registers 8
    .param p1, "permName"    # Ljava/lang/String;

    .line 679
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 680
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManagerInternal;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5c

    .line 683
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 684
    :try_start_12
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2, p1, v0}, Lcom/android/server/pm/permission/PermissionRegistry;->enforcePermissionTree(Ljava/lang/String;I)Lcom/android/server/pm/permission/Permission;

    .line 685
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v2, p1}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v2

    .line 686
    .local v2, "bp":Lcom/android/server/pm/permission/Permission;
    if-nez v2, :cond_26

    .line 687
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_12 .. :try_end_20} :catchall_24

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 696
    .end local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    :catchall_24
    move-exception v2

    goto :goto_57

    .line 689
    .restart local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    :cond_26
    :try_start_26
    invoke-virtual {v2}, Lcom/android/server/pm/permission/Permission;->isDynamic()Z

    move-result v3

    if-nez v3, :cond_47

    .line 691
    const-string v3, "PermissionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Not allowed to modify non-dynamic permission "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_26 .. :try_end_43} :catchall_24

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 695
    :cond_47
    :try_start_47
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v3, p1}, Lcom/android/server/pm/permission/PermissionRegistry;->removePermission(Ljava/lang/String;)V

    .line 696
    .end local v2    # "bp":Lcom/android/server/pm/permission/Permission;
    monitor-exit v1
    :try_end_4d
    .catchall {:try_start_47 .. :try_end_4d} :catchall_24

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 697
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManagerInternal;->writeSettings(Z)V

    .line 698
    return-void

    .line 696
    :goto_57
    :try_start_57
    monitor-exit v1
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_24

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v2

    .line 681
    :cond_5c
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Instant applications don\'t have access to this method"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public resetRuntimePermissions(Lcom/android/server/pm/pkg/AndroidPackage;I)V
    .registers 5
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 5191
    const-string/jumbo v0, "pkg"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5192
    int-to-float v0, p2

    const-string/jumbo v1, "userId"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 5193
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->resetRuntimePermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;I)V

    .line 5194
    return-void
.end method

.method public resetRuntimePermissionsForUser(I)V
    .registers 4
    .param p1, "userId"    # I

    .line 5198
    int-to-float v0, p1

    const-string/jumbo v1, "userId"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 5199
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->resetRuntimePermissionsInternal(Lcom/android/server/pm/pkg/AndroidPackage;I)V

    .line 5200
    return-void
.end method

.method public restoreDelayedRuntimePermissions(Ljava/lang/String;I)V
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 2046
    const-string/jumbo v0, "packageName"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2047
    int-to-float v0, p2

    const-string/jumbo v1, "userId"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 2048
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 2049
    :try_start_13
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mHasNoDelayedPermBackup:Landroid/util/SparseBooleanArray;

    const/4 v2, 0x0

    invoke-virtual {v1, p2, v2}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 2050
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_21

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return-void

    .line 2052
    :catchall_21
    move-exception v1

    goto :goto_3a

    :cond_23
    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_21

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2053
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPermissionControllerManager:Landroid/permission/PermissionControllerManager;

    .line 2054
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    invoke-static {}, Lcom/android/server/PermissionThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda14;

    invoke-direct {v3, p0, p2}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;I)V

    .line 2053
    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/permission/PermissionControllerManager;->applyStagedRuntimePermissionBackup(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 2062
    return-void

    .line 2052
    :goto_3a
    :try_start_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_21

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method public restoreRuntimePermissions([BI)V
    .registers 5
    .param p1, "backup"    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 2024
    const-string v0, "backup"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2025
    int-to-float v0, p2

    const-string/jumbo v1, "userId"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 2026
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 2027
    :try_start_12
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mHasNoDelayedPermBackup:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 2028
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_12 .. :try_end_18} :catchall_25

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 2029
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPermissionControllerManager:Landroid/permission/PermissionControllerManager;

    .line 2030
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 2029
    invoke-virtual {v0, p1, v1}, Landroid/permission/PermissionControllerManager;->stageAndApplyRuntimePermissionsBackup([BLandroid/os/UserHandle;)V

    .line 2031
    return-void

    .line 2028
    :catchall_25
    move-exception v1

    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method public revokePostNotificationPermissionWithoutKillForTest(Ljava/lang/String;I)V
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 1520
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v9

    .line 1521
    .local v9, "callingUid":I
    nop

    .line 1522
    const-string v0, "android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY"

    invoke-direct {p0, v9, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkUidPermission(ILjava/lang/String;)I

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    :goto_e
    move v3, v0

    goto :goto_12

    :cond_10
    const/4 v0, 0x0

    goto :goto_e

    .line 1524
    .local v3, "overridePolicy":Z
    :goto_12
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.REVOKE_POST_NOTIFICATIONS_WITHOUT_KILL"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1526
    const-string/jumbo v7, "skip permission revoke app kill for notification test"

    iget-object v8, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    const/4 v4, 0x1

    move-object v0, p0

    move-object v1, p1

    move v5, v9

    move v6, p2

    invoke-direct/range {v0 .. v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZZIILjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    .line 1529
    return-void
.end method

.method public revokeRuntimePermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 15
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "deviceId"    # Ljava/lang/String;
    .param p4, "userId"    # I
    .param p5, "reason"    # Ljava/lang/String;

    .line 1508
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v8

    .line 1509
    .local v8, "callingUid":I
    nop

    .line 1510
    const-string v0, "android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY"

    const-string v1, "default:0"

    invoke-virtual {p0, v8, v0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkUidPermission(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    :goto_10
    move v3, v0

    goto :goto_14

    :cond_12
    const/4 v0, 0x0

    goto :goto_10

    .line 1514
    .local v3, "overridePolicy":Z
    :goto_14
    iget-object v7, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, v8

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->revokeRuntimePermissionInternal(Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    .line 1516
    return-void
.end method

.method public setDefaultPermissionGrantFingerprint(Ljava/lang/String;I)V
    .registers 3
    .param p1, "fingerprint"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 4655
    return-void
.end method

.method public shouldShowRequestPermissionRationale(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 22
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "deviceId"    # Ljava/lang/String;
    .param p4, "userId"    # I

    .line 1899
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v5

    .line 1900
    .local v5, "callingUid":I
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, v4, :cond_2a

    .line 1901
    iget-object v0, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v6, "android.permission.INTERACT_ACROSS_USERS_FULL"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "canShowRequestPermissionRationale for user "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1906
    :cond_2a
    iget-object v0, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    .line 1907
    const-wide/32 v6, 0x10000000

    invoke-virtual {v0, v2, v6, v7, v4}, Landroid/content/pm/PackageManagerInternal;->getPackageUid(Ljava/lang/String;JI)I

    move-result v6

    .line 1908
    .local v6, "uid":I
    invoke-static {v5}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    invoke-static {v6}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v7

    const/4 v8, 0x0

    if-eq v0, v7, :cond_3f

    .line 1909
    return v8

    .line 1912
    :cond_3f
    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_46

    .line 1913
    return v8

    .line 1918
    :cond_46
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v9

    .line 1920
    .local v9, "identity":J
    :try_start_4a
    invoke-direct {v1, v2, v3, v5, v4}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->getPermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v0
    :try_end_4e
    .catchall {:try_start_4a .. :try_end_4e} :catchall_d0

    move v7, v0

    .line 1922
    .local v7, "flags":I
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1923
    nop

    .line 1925
    const/16 v11, 0x16

    .line 1929
    .local v11, "fixedFlags":I
    and-int/lit8 v0, v7, 0x16

    if-eqz v0, :cond_5a

    .line 1930
    return v8

    .line 1933
    :cond_5a
    iget-object v12, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v12

    .line 1934
    :try_start_60
    iget-object v0, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v0, v3}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermission(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v0
    :try_end_66
    .catchall {:try_start_60 .. :try_end_66} :catchall_c7

    .line 1935
    .local v0, "permission":Lcom/android/server/pm/permission/Permission;
    if-nez v0, :cond_70

    .line 1936
    :try_start_68
    monitor-exit v12
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_6d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v8

    .line 1942
    .end local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    :catchall_6d
    move-exception v0

    move-wide v15, v9

    goto :goto_c9

    .line 1938
    .restart local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    :cond_70
    :try_start_70
    invoke-virtual {v0}, Lcom/android/server/pm/permission/Permission;->isHardRestricted()Z

    move-result v13
    :try_end_74
    .catchall {:try_start_70 .. :try_end_74} :catchall_c7

    if-eqz v13, :cond_7f

    and-int/lit16 v13, v7, 0x3800

    if-nez v13, :cond_7f

    .line 1940
    :try_start_7a
    monitor-exit v12
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_6d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v8

    .line 1942
    .end local v0    # "permission":Lcom/android/server/pm/permission/Permission;
    :cond_7f
    :try_start_7f
    monitor-exit v12
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_c7

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1944
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v12

    .line 1946
    .local v12, "token":J
    const/4 v14, 0x1

    :try_start_88
    const-string v0, "android.permission.ACCESS_BACKGROUND_LOCATION"

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ab

    iget-object v0, v1, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPlatformCompat:Lcom/android/internal/compat/IPlatformCompat;
    :try_end_92
    .catch Landroid/os/RemoteException; {:try_start_88 .. :try_end_92} :catch_a8
    .catchall {:try_start_88 .. :try_end_92} :catchall_a5

    .line 1947
    move-wide v15, v9

    .end local v9    # "identity":J
    .local v15, "identity":J
    const-wide/32 v8, 0x8c7dff3

    :try_start_96
    invoke-interface {v0, v8, v9, v2, v4}, Lcom/android/internal/compat/IPlatformCompat;->isChangeEnabledByPackageName(JLjava/lang/String;I)Z

    move-result v0
    :try_end_9a
    .catch Landroid/os/RemoteException; {:try_start_96 .. :try_end_9a} :catch_a3
    .catchall {:try_start_96 .. :try_end_9a} :catchall_a1

    if-eqz v0, :cond_ac

    .line 1949
    nop

    .line 1954
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1949
    return v14

    .line 1954
    :catchall_a1
    move-exception v0

    goto :goto_c3

    .line 1951
    :catch_a3
    move-exception v0

    goto :goto_b1

    .line 1954
    .end local v15    # "identity":J
    .restart local v9    # "identity":J
    :catchall_a5
    move-exception v0

    move-wide v15, v9

    .end local v9    # "identity":J
    .restart local v15    # "identity":J
    goto :goto_c3

    .line 1951
    .end local v15    # "identity":J
    .restart local v9    # "identity":J
    :catch_a8
    move-exception v0

    move-wide v15, v9

    .end local v9    # "identity":J
    .restart local v15    # "identity":J
    goto :goto_b1

    .line 1946
    .end local v15    # "identity":J
    .restart local v9    # "identity":J
    :cond_ab
    move-wide v15, v9

    .line 1954
    .end local v9    # "identity":J
    .restart local v15    # "identity":J
    :cond_ac
    nop

    :goto_ad
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1955
    goto :goto_bb

    .line 1951
    :goto_b1
    nop

    .line 1952
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_b2
    const-string v8, "PermissionManager"

    const-string v9, "Unable to check if compatibility change is enabled."

    invoke-static {v8, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b9
    .catchall {:try_start_b2 .. :try_end_b9} :catchall_a1

    .line 1954
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_ad

    .line 1957
    :goto_bb
    and-int/lit8 v0, v7, 0x1

    if-eqz v0, :cond_c1

    move v8, v14

    goto :goto_c2

    :cond_c1
    const/4 v8, 0x0

    :goto_c2
    return v8

    .line 1954
    :goto_c3
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1955
    throw v0

    .line 1942
    .end local v12    # "token":J
    .end local v15    # "identity":J
    .restart local v9    # "identity":J
    :catchall_c7
    move-exception v0

    move-wide v15, v9

    .end local v9    # "identity":J
    .restart local v15    # "identity":J
    :goto_c9
    :try_start_c9
    monitor-exit v12
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_ce

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    :catchall_ce
    move-exception v0

    goto :goto_c9

    .line 1922
    .end local v7    # "flags":I
    .end local v11    # "fixedFlags":I
    .end local v15    # "identity":J
    .restart local v9    # "identity":J
    :catchall_d0
    move-exception v0

    move-wide v15, v9

    move-object v7, v0

    .end local v9    # "identity":J
    .restart local v15    # "identity":J
    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1923
    throw v7
.end method

.method public updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;I)V
    .registers 20
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .param p3, "flagMask"    # I
    .param p4, "flagValues"    # I
    .param p5, "checkAdjustPolicyFlagPermission"    # Z
    .param p6, "deviceId"    # Ljava/lang/String;
    .param p7, "userId"    # I

    .line 746
    move-object v9, p0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v10

    .line 747
    .local v10, "callingUid":I
    const/4 v0, 0x0

    .line 749
    .local v0, "overridePolicy":Z
    const/16 v1, 0x3e8

    if-eq v10, v1, :cond_31

    if-eqz v10, :cond_31

    .line 750
    and-int/lit8 v1, p3, 0x4

    if-eqz v1, :cond_31

    .line 751
    if-eqz p5, :cond_1c

    .line 752
    iget-object v1, v9, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY"

    const-string v3, "Need android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY to change policy flags"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_26

    .line 756
    :cond_1c
    iget-object v1, v9, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v1, v10}, Landroid/content/pm/PackageManagerInternal;->getUidTargetSdkVersion(I)I

    move-result v1

    const/16 v2, 0x1d

    if-ge v1, v2, :cond_29

    .line 764
    :goto_26
    const/4 v0, 0x1

    move v11, v0

    goto :goto_32

    .line 758
    :cond_29
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY needs  to be checked for packages targeting 29 or later when changing policy flags"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 768
    :cond_31
    move v11, v0

    .end local v0    # "overridePolicy":Z
    .local v11, "overridePolicy":Z
    :goto_32
    iget-object v8, v9, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mDefaultPermissionCallback:Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move/from16 v4, p4

    move v5, v10

    move/from16 v6, p7

    move v7, v11

    invoke-direct/range {v0 .. v8}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->updatePermissionFlagsInternal(Ljava/lang/String;Ljava/lang/String;IIIIZLcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;)V

    .line 771
    return-void
.end method

.method public updatePermissionFlagsForAllApps(III)V
    .registers 17
    .param p1, "flagMask"    # I
    .param p2, "flagValues"    # I
    .param p3, "userId"    # I

    .line 890
    move-object v6, p0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v7

    .line 891
    .local v7, "callingUid":I
    iget-object v0, v6, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mUserManagerInt:Lcom/android/server/pm/UserManagerInternal;

    move/from16 v8, p3

    invoke-virtual {v0, v8}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    if-nez v0, :cond_10

    .line 892
    return-void

    .line 895
    :cond_10
    const-string/jumbo v0, "updatePermissionFlagsForAllApps"

    invoke-direct {p0, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->enforceGrantRevokeRuntimePermissionPermissions(Ljava/lang/String;)V

    .line 897
    const/4 v4, 0x1

    const-string/jumbo v5, "updatePermissionFlagsForAllApps"

    const/4 v3, 0x1

    move-object v0, p0

    move v1, v7

    move/from16 v2, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 903
    const/16 v0, 0x3e8

    if-eq v7, v0, :cond_28

    .line 904
    move v4, p1

    goto :goto_2b

    :cond_28
    and-int/lit8 v1, p1, -0x11

    move v4, v1

    .line 905
    .local v4, "effectiveFlagMask":I
    :goto_2b
    if-eq v7, v0, :cond_2f

    .line 906
    move v5, p2

    goto :goto_32

    :cond_2f
    and-int/lit8 v0, p2, -0x11

    move v5, v0

    .line 908
    .local v5, "effectiveFlagValues":I
    :goto_32
    const/4 v9, 0x1

    new-array v10, v9, [Z

    .line 909
    .local v10, "changed":[Z
    iget-object v11, v6, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    new-instance v12, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda1;

    move-object v0, v12

    move-object v1, p0

    move/from16 v2, p3

    move-object v3, v10

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;I[ZII)V

    invoke-virtual {v11, v12}, Landroid/content/pm/PackageManagerInternal;->forEachPackage(Ljava/util/function/Consumer;)V

    .line 924
    const/4 v0, 0x0

    aget-boolean v0, v10, v0

    if-eqz v0, :cond_52

    .line 925
    iget-object v0, v6, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    filled-new-array/range {p3 .. p3}, [I

    move-result-object v1

    invoke-virtual {v0, v1, v9}, Landroid/content/pm/PackageManagerInternal;->writePermissionSettings([IZ)V

    .line 927
    :cond_52
    return-void
.end method

.method public writeLegacyPermissionStateTEMP()V
    .registers 4

    .line 4527
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 4528
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mState:Lcom/android/server/pm/permission/DevicePermissionState;

    invoke-virtual {v1}, Lcom/android/server/pm/permission/DevicePermissionState;->getUserIds()[I

    move-result-object v1

    .line 4529
    .local v1, "userIds":[I
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_1b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4530
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    new-instance v2, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl;[I)V

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManagerInternal;->forEachPackageSetting(Ljava/util/function/Consumer;)V

    .line 4581
    return-void

    .line 4529
    .end local v1    # "userIds":[I
    :catchall_1b
    move-exception v1

    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method public writeLegacyPermissionsTEMP(Lcom/android/server/pm/permission/LegacyPermissionSettings;)V
    .registers 13
    .param p1, "legacyPermissionSettings"    # Lcom/android/server/pm/permission/LegacyPermissionSettings;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4622
    const/4 v0, 0x0

    .local v0, "writePermissionOrPermissionTree":I
    :goto_1
    const/4 v1, 0x2

    if-ge v0, v1, :cond_5c

    .line 4624
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 4625
    .local v1, "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 4626
    if-nez v0, :cond_1a

    .line 4627
    :try_start_11
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v3}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissions()Ljava/util/Collection;

    move-result-object v3

    goto :goto_20

    .line 4635
    :catchall_18
    move-exception v3

    goto :goto_57

    .line 4627
    :cond_1a
    iget-object v3, p0, Lcom/android/server/pm/permission/PermissionManagerServiceImpl;->mRegistry:Lcom/android/server/pm/permission/PermissionRegistry;

    invoke-virtual {v3}, Lcom/android/server/pm/permission/PermissionRegistry;->getPermissionTrees()Ljava/util/Collection;

    move-result-object v3

    :goto_20
    nop

    .line 4628
    .local v3, "permissions":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/android/server/pm/permission/Permission;>;"
    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_25
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    nop

    if-eqz v5, :cond_47

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/permission/Permission;

    .line 4630
    .local v5, "permission":Lcom/android/server/pm/permission/Permission;
    new-instance v6, Lcom/android/server/pm/permission/LegacyPermission;

    .line 4631
    invoke-virtual {v5}, Lcom/android/server/pm/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v7

    invoke-virtual {v5}, Lcom/android/server/pm/permission/Permission;->getType()I

    move-result v8

    sget-object v9, Llibcore/util/EmptyArray;->INT:[I

    const/4 v10, 0x0

    invoke-direct {v6, v7, v8, v10, v9}, Lcom/android/server/pm/permission/LegacyPermission;-><init>(Landroid/content/pm/PermissionInfo;II[I)V

    .line 4633
    .local v6, "legacyPermission":Lcom/android/server/pm/permission/LegacyPermission;
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4634
    nop

    .end local v5    # "permission":Lcom/android/server/pm/permission/Permission;
    .end local v6    # "legacyPermission":Lcom/android/server/pm/permission/LegacyPermission;
    goto :goto_25

    .line 4635
    .end local v3    # "permissions":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/android/server/pm/permission/Permission;>;"
    :cond_47
    monitor-exit v2
    :try_end_48
    .catchall {:try_start_11 .. :try_end_48} :catchall_18

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 4636
    if-nez v0, :cond_51

    .line 4637
    invoke-virtual {p1, v1}, Lcom/android/server/pm/permission/LegacyPermissionSettings;->replacePermissions(Ljava/util/List;)V

    goto :goto_54

    .line 4639
    :cond_51
    invoke-virtual {p1, v1}, Lcom/android/server/pm/permission/LegacyPermissionSettings;->replacePermissionTrees(Ljava/util/List;)V

    .line 4623
    .end local v1    # "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    :goto_54
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 4635
    .restart local v1    # "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    :goto_57
    :try_start_57
    monitor-exit v2
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_18

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v3

    .line 4622
    .end local v1    # "legacyPermissions":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/pm/permission/LegacyPermission;>;"
    :cond_5c
    nop

    .line 4642
    .end local v0    # "writePermissionOrPermissionTree":I
    return-void
.end method
