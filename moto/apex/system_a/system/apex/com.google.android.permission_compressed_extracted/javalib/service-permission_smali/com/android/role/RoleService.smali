.class public Lcom/android/role/RoleService;
.super Lcom/android/server/SystemService;
.source "RoleService.java"

# interfaces
.implements Lcom/android/role/RoleUserState$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/role/RoleService$Local;,
        Lcom/android/role/RoleService$Stub;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DEFAULT_APPLICATION_ROLES:[Ljava/lang/String;

.field private static final GRANT_DEFAULT_ROLES_INTERVAL_MILLIS:J = 0x3e8L

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final TEST_ROLES:[Ljava/lang/String;

.field private static final TRACE_TAG:Ljava/lang/String;


# instance fields
.field private final mAppOpsManager:Landroid/app/AppOpsManager;

.field private mBypassingRoleQualification:Z

.field private final mControllers:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/role/RoleController;",
            ">;"
        }
    .end annotation
.end field

.field private final mGrantDefaultRolesThrottledRunnables:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/permission/util/ThrottledRunnable;",
            ">;"
        }
    .end annotation
.end field

.field private final mListenerHandler:Landroid/os/Handler;

.field private final mListeners:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/os/RemoteCallbackList<",
            "Landroid/app/role/IOnRoleHoldersChangedListener;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mPlatformHelper:Lcom/android/server/role/RoleServicePlatformHelper;

.field private final mUserStates:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/role/RoleUserState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$K0qBHx_gNAo5wxk3NJY5FvqRllE(Lcom/android/role/RoleUserState;Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;Ljava/lang/Boolean;)V
    .registers 4

    .line 382
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_e

    .line 383
    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->setPackagesHash(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 384
    invoke-virtual {p2, p0}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->complete(Ljava/lang/Object;)Z

    return-void

    .line 386
    :cond_e
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    invoke-virtual {p2, p0}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$Om9nm5NZdlenn0zIVGjSzULpLvU(Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;Landroid/os/Bundle;)V
    .registers 2

    if-eqz p1, :cond_7

    const/4 p1, 0x0

    .line 596
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->complete(Ljava/lang/Object;)Z

    return-void

    .line 598
    :cond_7
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$PAH6lzjfuReNcyfHpsrmoWJSw4A(Lcom/android/role/RoleService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->lambda$maybeGrantDefaultRolesAsync$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$QqOLC-f6yQNMe4kLabWtc9_KdAk(Lcom/android/role/RoleService;Ljava/lang/String;II)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/role/RoleService;->setActiveUserForRoleFromController(Ljava/lang/String;II)V

    return-void
.end method

.method public static synthetic $r8$lambda$YsuVG-Ll3jVwrjf40poDXWVnguc(Lcom/android/role/RoleService;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/role/RoleService;->lambda$onRoleHoldersChanged$2(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAppOpsManager(Lcom/android/role/RoleService;)Landroid/app/AppOpsManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/role/RoleService;->mAppOpsManager:Landroid/app/AppOpsManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBypassingRoleQualification(Lcom/android/role/RoleService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/role/RoleService;->mBypassingRoleQualification:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/role/RoleService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/role/RoleService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserStates(Lcom/android/role/RoleService;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/role/RoleService;->mUserStates:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmBypassingRoleQualification(Lcom/android/role/RoleService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/role/RoleService;->mBypassingRoleQualification:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceProfileGroupExclusiveRole(Lcom/android/role/RoleService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->enforceProfileGroupExclusiveRole(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetListeners(Lcom/android/role/RoleService;I)Landroid/os/RemoteCallbackList;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->getListeners(I)Landroid/os/RemoteCallbackList;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetOrCreateController(Lcom/android/role/RoleService;I)Lcom/android/role/RoleController;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->getOrCreateController(I)Lcom/android/role/RoleController;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetOrCreateListeners(Lcom/android/role/RoleService;I)Landroid/os/RemoteCallbackList;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->getOrCreateListeners(I)Landroid/os/RemoteCallbackList;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->getOrCreateUserState(I)Lcom/android/role/RoleUserState;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mmaybeGrantDefaultRolesAsync(Lcom/android/role/RoleService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->maybeGrantDefaultRolesAsync(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monRemoveUser(Lcom/android/role/RoleService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->onRemoveUser(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetActiveUserForRoleAsUserInternal(Lcom/android/role/RoleService;Ljava/lang/String;IIZI)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/role/RoleService;->setActiveUserForRoleAsUserInternal(Ljava/lang/String;IIZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_APPLICATION_ROLES()[Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/role/RoleService;->DEFAULT_APPLICATION_ROLES:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetLOG_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTEST_ROLES()[Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/role/RoleService;->TEST_ROLES:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTRACE_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/role/RoleService;->TRACE_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smisProfileGroupExclusiveRole(Ljava/lang/String;Landroid/content/Context;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/role/RoleService;->isProfileGroupExclusiveRole(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 104
    const-class v0, Lcom/android/role/RoleService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    .line 105
    const-class v0, Lcom/android/role/RoleService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/role/RoleService;->TRACE_TAG:Ljava/lang/String;

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 115
    const-string v1, "android.app.role.ASSISTANT"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    const-string v1, "android.app.role.BROWSER"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    const-string v1, "android.app.role.CALL_REDIRECTION"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    const-string v1, "android.app.role.CALL_SCREENING"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    const-string v1, "android.app.role.DIALER"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    const-string v1, "android.app.role.HOME"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    const-string v1, "android.app.role.SMS"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v1

    if-eqz v1, :cond_43

    .line 123
    const-string v1, "android.app.role.WALLET"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    :cond_43
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v1

    const-string v2, "android.app.role.RESERVED_FOR_TESTING_PROFILE_GROUP_EXCLUSIVITY"

    if-eqz v1, :cond_4e

    .line 126
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    :cond_4e
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->canManageDefaultNotesRolePackage()Z

    move-result v1

    if-eqz v1, :cond_59

    .line 130
    const-string v1, "android.app.role.NOTES"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_59
    const/4 v1, 0x0

    .line 132
    new-array v3, v1, [Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    sput-object v0, Lcom/android/role/RoleService;->DEFAULT_APPLICATION_ROLES:[Ljava/lang/String;

    .line 138
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v0

    if-eqz v0, :cond_71

    .line 139
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/role/RoleService;->TEST_ROLES:[Ljava/lang/String;

    return-void

    .line 142
    :cond_71
    new-array v0, v1, [Ljava/lang/String;

    sput-object v0, Lcom/android/role/RoleService;->TEST_ROLES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 192
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 149
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/role/RoleService;->mLock:Ljava/lang/Object;

    .line 158
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/role/RoleService;->mUserStates:Landroid/util/SparseArray;

    .line 165
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/role/RoleService;->mControllers:Landroid/util/SparseArray;

    .line 172
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/role/RoleService;->mListeners:Landroid/util/SparseArray;

    .line 178
    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/role/RoleService;->mListenerHandler:Landroid/os/Handler;

    .line 186
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/role/RoleService;->mGrantDefaultRolesThrottledRunnables:Landroid/util/SparseArray;

    .line 194
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 195
    new-instance v0, Lcom/android/role/RoleService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/role/RoleService$$ExternalSyntheticLambda3;-><init>(Lcom/android/role/RoleService;)V

    sput-object v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->sSetActiveUserForRoleMethod:Lcom/android/role/controller/service/RoleControllerServiceImpl$SetActiveUserForRoleMethod;

    .line 199
    :cond_39
    const-class v0, Lcom/android/server/role/RoleServicePlatformHelper;

    invoke-static {v0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/role/RoleServicePlatformHelper;

    iput-object v0, p0, Lcom/android/role/RoleService;->mPlatformHelper:Lcom/android/server/role/RoleServicePlatformHelper;

    .line 201
    invoke-static {p1}, Landroid/app/role/RoleControllerManager;->initializeRemoteServiceComponentName(Landroid/content/Context;)V

    .line 203
    const-class v0, Landroid/app/AppOpsManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AppOpsManager;

    iput-object p1, p0, Lcom/android/role/RoleService;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 205
    new-instance p1, Lcom/android/role/RoleService$Local;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/role/RoleService$Local;-><init>(Lcom/android/role/RoleService;Lcom/android/role/RoleService-IA;)V

    const-class v0, Lcom/android/role/RoleManagerLocal;

    invoke-static {v0, p1}, Lcom/android/server/LocalManagerRegistry;->addManager(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 207
    invoke-direct {p0}, Lcom/android/role/RoleService;->registerUserRemovedReceiver()V

    return-void
.end method

.method private enforceProfileGroupExclusiveRole(Ljava/lang/String;)V
    .registers 3

    .line 526
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 527
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/role/RoleService;->isProfileGroupExclusiveRole(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not a profile-group exclusive role"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    return-void
.end method

.method private getLegacyFallbackDisabledRolesSync(I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 322
    new-instance v0, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;-><init>()V

    .line 323
    new-instance v1, Lcom/android/role/RemoteRoleController;

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcom/android/role/RemoteRoleController;-><init>(Landroid/os/UserHandle;Landroid/content/Context;)V

    .line 324
    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object p0

    new-instance v2, Lcom/android/role/RoleService$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lcom/android/role/RoleService$$ExternalSyntheticLambda4;-><init>(Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;)V

    invoke-interface {v1, p0, v2}, Lcom/android/role/RoleController;->getLegacyFallbackDisabledRoles(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 326
    :try_start_1e
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1e

    invoke-virtual {v0, v1, v2, p0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_28
    .catch Ljava/lang/InterruptedException; {:try_start_1e .. :try_end_28} :catch_29
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1e .. :try_end_28} :catch_29
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_1e .. :try_end_28} :catch_29

    return-object p0

    :catch_29
    move-exception p0

    .line 328
    sget-object v0, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to get the legacy role fallback disabled state for user "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private getListeners(I)Landroid/os/RemoteCallbackList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/os/RemoteCallbackList<",
            "Landroid/app/role/IOnRoleHoldersChangedListener;",
            ">;"
        }
    .end annotation

    .line 425
    iget-object v0, p0, Lcom/android/role/RoleService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 426
    :try_start_3
    iget-object p0, p0, Lcom/android/role/RoleService;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/RemoteCallbackList;

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    .line 427
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method private getOrCreateController(I)Lcom/android/role/RoleController;
    .registers 6

    .line 407
    iget-object v0, p0, Lcom/android/role/RoleService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 408
    :try_start_3
    iget-object v1, p0, Lcom/android/role/RoleService;->mControllers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/role/RoleController;

    if-nez v1, :cond_35

    .line 410
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 411
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 412
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->systemServerRoleControllerEnabled()Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 413
    new-instance v3, Lcom/android/role/LocalRoleController;

    invoke-direct {v3, v1, v2}, Lcom/android/role/LocalRoleController;-><init>(Landroid/os/UserHandle;Landroid/content/Context;)V

    :goto_26
    move-object v1, v3

    goto :goto_30

    :catchall_28
    move-exception p0

    goto :goto_37

    .line 415
    :cond_2a
    new-instance v3, Lcom/android/role/RemoteRoleController;

    invoke-direct {v3, v1, v2}, Lcom/android/role/RemoteRoleController;-><init>(Landroid/os/UserHandle;Landroid/content/Context;)V

    goto :goto_26

    .line 417
    :goto_30
    iget-object p0, p0, Lcom/android/role/RoleService;->mControllers:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 419
    :cond_35
    monitor-exit v0

    return-object v1

    .line 420
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_28

    throw p0
.end method

.method private getOrCreateListeners(I)Landroid/os/RemoteCallbackList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/os/RemoteCallbackList<",
            "Landroid/app/role/IOnRoleHoldersChangedListener;",
            ">;"
        }
    .end annotation

    .line 433
    iget-object v0, p0, Lcom/android/role/RoleService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 434
    :try_start_3
    iget-object v1, p0, Lcom/android/role/RoleService;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/RemoteCallbackList;

    if-nez v1, :cond_1a

    .line 436
    new-instance v1, Landroid/os/RemoteCallbackList;

    invoke-direct {v1}, Landroid/os/RemoteCallbackList;-><init>()V

    .line 437
    iget-object p0, p0, Lcom/android/role/RoleService;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1a

    :catchall_18
    move-exception p0

    goto :goto_1c

    .line 439
    :cond_1a
    :goto_1a
    monitor-exit v0

    return-object v1

    .line 440
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_18

    throw p0
.end method

.method private getOrCreateUserState(I)Lcom/android/role/RoleUserState;
    .registers 6

    .line 394
    iget-object v0, p0, Lcom/android/role/RoleService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 395
    :try_start_3
    iget-object v1, p0, Lcom/android/role/RoleService;->mUserStates:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/role/RoleUserState;

    if-nez v1, :cond_1e

    .line 397
    new-instance v1, Lcom/android/role/RoleUserState;

    iget-object v2, p0, Lcom/android/role/RoleService;->mPlatformHelper:Lcom/android/server/role/RoleServicePlatformHelper;

    iget-boolean v3, p0, Lcom/android/role/RoleService;->mBypassingRoleQualification:Z

    invoke-direct {v1, p1, v2, p0, v3}, Lcom/android/role/RoleUserState;-><init>(ILcom/android/server/role/RoleServicePlatformHelper;Lcom/android/role/RoleUserState$Callback;Z)V

    .line 399
    iget-object p0, p0, Lcom/android/role/RoleService;->mUserStates:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1e

    :catchall_1c
    move-exception p0

    goto :goto_20

    .line 401
    :cond_1e
    :goto_1e
    monitor-exit v0

    return-object v1

    .line 402
    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1c

    throw p0
.end method

.method private static isProfileGroupExclusiveRole(Ljava/lang/String;Landroid/content/Context;)Z
    .registers 4

    .line 539
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 542
    :cond_8
    invoke-static {p1}, Lcom/android/role/controller/model/Roles;->get(Landroid/content/Context;)Landroid/util/ArrayMap;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/role/controller/model/Role;

    if-eqz p0, :cond_1d

    .line 543
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getExclusivity()I

    move-result p0

    const/4 p1, 0x2

    if-ne p0, p1, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    return v1
.end method

.method private synthetic lambda$maybeGrantDefaultRolesAsync$0(I)V
    .registers 2

    .line 351
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->maybeGrantDefaultRolesInternal(I)Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    return-void
.end method

.method private synthetic lambda$onRoleHoldersChanged$2(Ljava/lang/String;I)V
    .registers 3

    .line 489
    invoke-direct {p0, p1, p2}, Lcom/android/role/RoleService;->notifyRoleHoldersChanged(Ljava/lang/String;I)V

    return-void
.end method

.method private maybeGrantDefaultRolesAsync(I)V
    .registers 8

    .line 346
    iget-object v0, p0, Lcom/android/role/RoleService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 347
    :try_start_3
    iget-object v1, p0, Lcom/android/role/RoleService;->mGrantDefaultRolesThrottledRunnables:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/permission/util/ThrottledRunnable;

    if-nez v1, :cond_25

    .line 349
    new-instance v1, Lcom/android/permission/util/ThrottledRunnable;

    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/android/role/RoleService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Lcom/android/role/RoleService$$ExternalSyntheticLambda0;-><init>(Lcom/android/role/RoleService;I)V

    const-wide/16 v4, 0x3e8

    invoke-direct {v1, v2, v4, v5, v3}, Lcom/android/permission/util/ThrottledRunnable;-><init>(Landroid/os/Handler;JLjava/lang/Runnable;)V

    .line 352
    iget-object p0, p0, Lcom/android/role/RoleService;->mGrantDefaultRolesThrottledRunnables:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_2a

    .line 354
    :cond_25
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_23

    .line 355
    invoke-virtual {v1}, Lcom/android/permission/util/ThrottledRunnable;->run()V

    return-void

    .line 354
    :goto_2a
    :try_start_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_23

    throw p0
.end method

.method private maybeGrantDefaultRolesInternal(I)Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;"
        }
    .end annotation

    .line 361
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_28

    .line 362
    sget-object p0, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "User "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not exist"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    invoke-static {v1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->completedFuture(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    move-result-object p0

    return-object p0

    .line 366
    :cond_28
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->getOrCreateUserState(I)Lcom/android/role/RoleUserState;

    move-result-object v0

    .line 367
    invoke-virtual {v0}, Lcom/android/role/RoleUserState;->getPackagesHash()Ljava/lang/String;

    move-result-object v2

    .line 368
    iget-object v3, p0, Lcom/android/role/RoleService;->mPlatformHelper:Lcom/android/server/role/RoleServicePlatformHelper;

    invoke-interface {v3, p1}, Lcom/android/server/role/RoleServicePlatformHelper;->computePackageStateHash(I)Ljava/lang/String;

    move-result-object v3

    .line 369
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 374
    invoke-static {v1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->completedFuture(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    move-result-object p0

    return-object p0

    .line 378
    :cond_41
    sget-object v1, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Granting default roles..."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    new-instance v1, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-direct {v1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;-><init>()V

    .line 380
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->getOrCreateController(I)Lcom/android/role/RoleController;

    move-result-object p0

    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object p1

    new-instance v2, Lcom/android/role/RoleService$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, v3, v1}, Lcom/android/role/RoleService$$ExternalSyntheticLambda1;-><init>(Lcom/android/role/RoleUserState;Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;)V

    invoke-interface {p0, p1, v2}, Lcom/android/role/RoleController;->grantDefaultRoles(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    return-object v1
.end method

.method private maybeGrantDefaultRolesSync(I)V
    .registers 5

    .line 336
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->maybeGrantDefaultRolesInternal(I)Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    move-result-object p0

    .line 338
    :try_start_4
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1e

    invoke-virtual {p0, v1, v2, v0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_b} :catch_c
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_b} :catch_c
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 340
    sget-object v0, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to grant default roles for user "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private notifyRoleHoldersChanged(Ljava/lang/String;I)V
    .registers 4

    .line 494
    invoke-direct {p0, p2}, Lcom/android/role/RoleService;->getListeners(I)Landroid/os/RemoteCallbackList;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 496
    invoke-direct {p0, v0, p1, p2}, Lcom/android/role/RoleService;->notifyRoleHoldersChangedForListeners(Landroid/os/RemoteCallbackList;Ljava/lang/String;I)V

    .line 499
    :cond_9
    sget v0, Landroid/permission/internal/compat/UserHandleCompat;->USER_ALL:I

    invoke-direct {p0, v0}, Lcom/android/role/RoleService;->getListeners(I)Landroid/os/RemoteCallbackList;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 502
    invoke-direct {p0, v0, p1, p2}, Lcom/android/role/RoleService;->notifyRoleHoldersChangedForListeners(Landroid/os/RemoteCallbackList;Ljava/lang/String;I)V

    :cond_14
    return-void
.end method

.method private notifyRoleHoldersChangedForListeners(Landroid/os/RemoteCallbackList;Ljava/lang/String;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/RemoteCallbackList<",
            "Landroid/app/role/IOnRoleHoldersChangedListener;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 510
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result p0

    const/4 v0, 0x0

    :goto_5
    if-ge v0, p0, :cond_22

    .line 513
    :try_start_7
    invoke-virtual {p1, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Landroid/app/role/IOnRoleHoldersChangedListener;
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_11

    .line 515
    :try_start_d
    invoke-interface {v1, p2, p3}, Landroid/app/role/IOnRoleHoldersChangedListener;->onRoleHoldersChanged(Ljava/lang/String;I)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_10} :catch_13
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    goto :goto_1b

    :catchall_11
    move-exception p0

    goto :goto_1e

    :catch_13
    move-exception v1

    .line 517
    :try_start_14
    sget-object v2, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Error calling OnRoleHoldersChangedListener"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1b
    .catchall {:try_start_14 .. :try_end_1b} :catchall_11

    :goto_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 521
    :goto_1e
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 522
    throw p0

    .line 521
    :cond_22
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onRemoveUser(I)V
    .registers 13

    .line 447
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/permission/util/UserUtils;->getProfileParentIdOrSelf(ILandroid/content/Context;)I

    move-result v3

    .line 449
    iget-object v1, p0, Lcom/android/role/RoleService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 450
    :try_start_b
    iget-object v0, p0, Lcom/android/role/RoleService;->mGrantDefaultRolesThrottledRunnables:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 451
    iget-object v0, p0, Lcom/android/role/RoleService;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 452
    iget-object v2, p0, Lcom/android/role/RoleService;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 453
    iget-object v2, p0, Lcom/android/role/RoleService;->mControllers:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 454
    iget-object v2, p0, Lcom/android/role/RoleService;->mUserStates:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/android/role/RoleUserState;

    .line 455
    iget-object v2, p0, Lcom/android/role/RoleService;->mUserStates:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 457
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v2

    if-eqz v2, :cond_49

    if-eq p1, v3, :cond_49

    .line 458
    iget-object v2, p0, Lcom/android/role/RoleService;->mUserStates:Landroid/util/SparseArray;

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/role/RoleUserState;

    .line 459
    invoke-virtual {v2, p1}, Lcom/android/role/RoleUserState;->getActiveRolesForUser(I)Ljava/util/List;

    move-result-object v2

    :goto_44
    move-object v8, v2

    goto :goto_4b

    :catchall_46
    move-exception v0

    move-object p0, v0

    goto :goto_a1

    :cond_49
    const/4 v2, 0x0

    goto :goto_44

    .line 461
    :goto_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_b .. :try_end_4c} :catchall_46

    .line 462
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v1

    if-eqz v1, :cond_96

    if-eq p1, v3, :cond_96

    .line 463
    invoke-static {v8}, Lcom/android/permission/util/CollectionUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_96

    .line 464
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    const/4 v1, 0x0

    move v10, v1

    :goto_60
    if-ge v10, v9, :cond_96

    .line 466
    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 470
    sget-object v1, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "User "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " removed, falling back to profile parent "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " for role "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    const/4 v5, 0x1

    move v6, v3

    move-object v1, p0

    .line 474
    invoke-direct/range {v1 .. v6}, Lcom/android/role/RoleService;->setActiveUserForRoleAsUserInternal(Ljava/lang/String;IIZI)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_60

    :cond_96
    if-eqz v0, :cond_9b

    .line 480
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->kill()V

    :cond_9b
    if-eqz v7, :cond_a0

    .line 483
    invoke-virtual {v7}, Lcom/android/role/RoleUserState;->destroy()V

    :cond_a0
    return-void

    .line 461
    :goto_a1
    :try_start_a1
    monitor-exit v1
    :try_end_a2
    .catchall {:try_start_a1 .. :try_end_a2} :catchall_46

    throw p0
.end method

.method private registerUserRemovedReceiver()V
    .registers 4

    .line 212
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 213
    const-string v1, "android.intent.action.USER_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 214
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/android/role/RoleService$1;

    invoke-direct {v2, p0}, Lcom/android/role/RoleService$1;-><init>(Lcom/android/role/RoleService;)V

    const/4 p0, 0x0

    invoke-virtual {v1, v2, v0, p0, p0}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private setActiveUserForRoleAsUserInternal(Ljava/lang/String;IIZI)V
    .registers 13

    .line 554
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v0

    const-string v1, "setActiveUserForRoleAsUser not available"

    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 556
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->enforceProfileGroupExclusiveRole(Ljava/lang/String;)V

    .line 558
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p5, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    const-string v1, " does not exist"

    const-string v2, "user "

    if-nez v0, :cond_2f

    .line 559
    sget-object p0, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 562
    :cond_2f
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4e

    .line 563
    sget-object p0, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 566
    :cond_4e
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isPrivateProfile(ILandroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 567
    sget-object p0, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Cannot set private profile "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " as active user for role"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 571
    :cond_71
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p5, v0, v1}, Lcom/android/permission/util/UserUtils;->getUserProfiles(ILandroid/content/Context;Z)Ljava/util/List;

    move-result-object v0

    .line 572
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "User "

    if-nez v1, :cond_a0

    .line 573
    sget-object p0, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " is not in the same profile-group as "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 578
    :cond_a0
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p5, v1}, Lcom/android/permission/util/UserUtils;->getProfileParentIdOrSelf(ILandroid/content/Context;)I

    move-result p5

    .line 579
    invoke-direct {p0, p5}, Lcom/android/role/RoleService;->getOrCreateUserState(I)Lcom/android/role/RoleUserState;

    move-result-object p5

    .line 581
    invoke-virtual {p5, p1, p2}, Lcom/android/role/RoleUserState;->setActiveUserForRole(Ljava/lang/String;I)Z

    move-result p5

    if-nez p5, :cond_c9

    .line 582
    sget-object p0, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " is already the active user for role"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 586
    :cond_c9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p5

    const/4 v1, 0x0

    :goto_ce
    if-ge v1, p5, :cond_114

    .line 588
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2

    if-nez p4, :cond_df

    if-ne v2, p2, :cond_df

    goto :goto_111

    .line 592
    :cond_df
    new-instance v3, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-direct {v3}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;-><init>()V

    .line 593
    new-instance v4, Landroid/os/RemoteCallback;

    new-instance v5, Lcom/android/role/RoleService$$ExternalSyntheticLambda5;

    invoke-direct {v5, v3}, Lcom/android/role/RoleService$$ExternalSyntheticLambda5;-><init>(Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;)V

    invoke-direct {v4, v5}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 601
    invoke-direct {p0, v2}, Lcom/android/role/RoleService;->getOrCreateController(I)Lcom/android/role/RoleController;

    move-result-object v5

    .line 602
    invoke-interface {v5, p1, p3, v4}, Lcom/android/role/RoleController;->onClearRoleHolders(Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    .line 604
    :try_start_f5
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x5

    invoke-virtual {v3, v5, v6, v4}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_fc
    .catch Ljava/lang/InterruptedException; {:try_start_f5 .. :try_end_fc} :catch_fd
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f5 .. :try_end_fc} :catch_fd
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_f5 .. :try_end_fc} :catch_fd

    goto :goto_111

    :catch_fd
    move-exception v3

    .line 606
    sget-object v4, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Exception while clearing role holders for non-active user: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_111
    add-int/lit8 v1, v1, 0x1

    goto :goto_ce

    :cond_114
    return-void
.end method

.method private setActiveUserForRoleFromController(Ljava/lang/String;II)V
    .registers 10

    const/4 v4, 0x0

    move v5, p2

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 548
    invoke-direct/range {v0 .. v5}, Lcom/android/role/RoleService;->setActiveUserForRoleAsUserInternal(Ljava/lang/String;IIZI)V

    return-void
.end method

.method private upgradeLegacyFallbackEnabledRolesIfNeeded(Lcom/android/server/SystemService$TargetUser;)V
    .registers 5

    .line 307
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    .line 308
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->getOrCreateUserState(I)Lcom/android/role/RoleUserState;

    move-result-object v0

    .line 309
    invoke-virtual {v0}, Lcom/android/role/RoleUserState;->isVersionUpgradeNeeded()Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_19

    .line 312
    :cond_13
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->getLegacyFallbackDisabledRolesSync(I)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_1a

    :goto_19
    return-void

    .line 316
    :cond_1a
    sget-object p1, Lcom/android/role/RoleService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received legacy fallback disabled roles: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    invoke-virtual {v0, p0}, Lcom/android/role/RoleUserState;->upgradeVersion(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public onRoleHoldersChanged(Ljava/lang/String;I)V
    .registers 5

    .line 489
    iget-object v0, p0, Lcom/android/role/RoleService;->mListenerHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/role/RoleService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/role/RoleService$$ExternalSyntheticLambda2;-><init>(Lcom/android/role/RoleService;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStart()V
    .registers 6

    .line 228
    new-instance v0, Lcom/android/role/RoleService$Stub;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/role/RoleService$Stub;-><init>(Lcom/android/role/RoleService;Lcom/android/role/RoleService-IA;)V

    const-string v2, "role"

    invoke-virtual {p0, v2, v0}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 230
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 231
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 232
    const-string v3, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 233
    const-string v3, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 234
    const-string v3, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 235
    const-string v3, "package"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    const/16 v3, 0x3e8

    .line 236
    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 237
    new-instance v4, Lcom/android/role/RoleService$2;

    invoke-direct {v4, p0}, Lcom/android/role/RoleService$2;-><init>(Lcom/android/role/RoleService;)V

    invoke-virtual {v0, v4, v2, v1, v1}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 254
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    if-eqz v2, :cond_6c

    .line 255
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 256
    const-string v4, "android.app.action.DEVICE_OWNER_CHANGED"

    invoke-virtual {v2, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 258
    const-string v4, "android.app.action.PROFILE_OWNER_CHANGED"

    invoke-virtual {v2, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 260
    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 261
    new-instance v3, Lcom/android/role/RoleService$3;

    invoke-direct {v3, p0}, Lcom/android/role/RoleService$3;-><init>(Lcom/android/role/RoleService;)V

    invoke-virtual {v0, v3, v2, v1, v1}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 273
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "device_demo_mode"

    .line 274
    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    new-instance v3, Lcom/android/role/RoleService$4;

    .line 275
    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v4

    invoke-direct {v3, p0, v4, v0}, Lcom/android/role/RoleService$4;-><init>(Lcom/android/role/RoleService;Landroid/os/Handler;Landroid/content/Context;)V

    const/4 p0, 0x0

    .line 273
    invoke-virtual {v1, v2, p0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :cond_6c
    return-void
.end method

.method public onUserStarting(Lcom/android/server/SystemService$TargetUser;)V
    .registers 4

    .line 294
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/role/RoleService;->TRACE_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_onUserStarting"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 296
    :try_start_16
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->systemServerRoleControllerEnabled()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 297
    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->upgradeLegacyFallbackEnabledRolesIfNeeded(Lcom/android/server/SystemService$TargetUser;)V

    .line 300
    :cond_25
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/role/RoleService;->maybeGrantDefaultRolesSync(I)V
    :try_end_30
    .catchall {:try_start_16 .. :try_end_30} :catchall_34

    .line 302
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_34
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 303
    throw p0
.end method
