.class Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RedactionPermissionChecker"
.end annotation


# instance fields
.field private final mCallingAttributionTag:Ljava/lang/String;

.field private final mCallingPackageName:Ljava/lang/String;

.field private final mCallingPid:I

.field private final mCallingUid:I

.field private mHasLocalMacAddressPermission:Ljava/lang/Boolean;

.field private mHasLocationPermission:Ljava/lang/Boolean;

.field private mHasSettingsPermission:Ljava/lang/Boolean;

.field private mHasThreadNetworkPrivilegedPermission:Ljava/lang/Boolean;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method static bridge synthetic -$$Nest$mhasThreadNetworkPrivilegedPermission(Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->hasThreadNetworkPrivilegedPermission()Z

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;IILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 3257
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 3251
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasLocationPermission:Ljava/lang/Boolean;

    .line 3252
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasLocalMacAddressPermission:Ljava/lang/Boolean;

    .line 3253
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasSettingsPermission:Ljava/lang/Boolean;

    .line 3254
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasThreadNetworkPrivilegedPermission:Ljava/lang/Boolean;

    .line 3258
    iput p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingPid:I

    .line 3259
    iput p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingUid:I

    .line 3260
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingPackageName:Ljava/lang/String;

    .line 3261
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingAttributionTag:Ljava/lang/String;

    return-void
.end method

.method private hasLocationPermissionInternal()Z
    .registers 7

    .line 3265
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3267
    :try_start_4
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmLocationPermissionChecker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingPackageName:Ljava/lang/String;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingAttributionTag:Ljava/lang/String;

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingUid:I

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, p0, v5}, Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;->checkLocationPermission(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Z

    move-result p0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_19

    .line 3271
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_19
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3272
    throw p0
.end method

.method private hasThreadNetworkPrivilegedPermission()Z
    .registers 4

    .line 3321
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasThreadNetworkPrivilegedPermission:Ljava/lang/Boolean;

    if-nez v0, :cond_14

    .line 3323
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingPid:I

    iget v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingUid:I

    .line 3324
    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhasThreadNetworkPrivilegedPermission(Landroid/net/connectivity/com/android/server/ConnectivityService;II)Z

    move-result v0

    .line 3323
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasThreadNetworkPrivilegedPermission:Ljava/lang/Boolean;

    .line 3326
    :cond_14
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasThreadNetworkPrivilegedPermission:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public hasLocalMacAddressPermission()Z
    .registers 4

    .line 3293
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasLocalMacAddressPermission:Ljava/lang/Boolean;

    if-nez v0, :cond_14

    .line 3295
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingPid:I

    iget v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingUid:I

    .line 3296
    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhasLocalMacAddressPermission(Landroid/net/connectivity/com/android/server/ConnectivityService;II)Z

    move-result v0

    .line 3295
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasLocalMacAddressPermission:Ljava/lang/Boolean;

    .line 3298
    :cond_14
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasLocalMacAddressPermission:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public hasLocationPermission()Z
    .registers 2

    .line 3280
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasLocationPermission:Ljava/lang/Boolean;

    if-nez v0, :cond_e

    .line 3282
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->hasLocationPermissionInternal()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasLocationPermission:Ljava/lang/Boolean;

    .line 3284
    :cond_e
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasLocationPermission:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public hasSettingsPermission()Z
    .registers 4

    .line 3307
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasSettingsPermission:Ljava/lang/Boolean;

    if-nez v0, :cond_14

    .line 3309
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingPid:I

    iget v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mCallingUid:I

    .line 3310
    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhasSettingsPermission(Landroid/net/connectivity/com/android/server/ConnectivityService;II)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasSettingsPermission:Ljava/lang/Boolean;

    .line 3312
    :cond_14
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$RedactionPermissionChecker;->mHasSettingsPermission:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
