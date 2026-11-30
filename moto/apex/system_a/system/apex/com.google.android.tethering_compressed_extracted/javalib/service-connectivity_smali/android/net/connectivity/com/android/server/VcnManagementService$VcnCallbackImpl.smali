.class Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;
.super Ljava/lang/Object;
.source "VcnManagementService.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/VcnManagementService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VcnCallbackImpl"
.end annotation


# instance fields
.field private final mSubGroup:Landroid/os/ParcelUuid;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;


# direct methods
.method public static synthetic $r8$lambda$ti-v9jJqzVOWg-wSi8r1iAQZVp4(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->lambda$onGatewayConnectionError$0(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;)V
    .registers 3

    .line 1498
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1499
    const-string p1, "Missing subGroup"

    invoke-static {p2, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p1, p2

    check-cast p1, Landroid/os/ParcelUuid;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->mSubGroup:Landroid/os/ParcelUuid;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/VcnManagementService-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;)V

    return-void
.end method

.method private synthetic lambda$onGatewayConnectionError$0(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1535
    :try_start_0
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->mCallback:Landroid/net/vcn/IVcnStatusCallback;

    invoke-interface {p1, p2, p3, p4, p5}, Landroid/net/vcn/IVcnStatusCallback;->onGatewayConnectionError(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p1

    .line 1541
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    const-string p2, "VcnStatusCallback threw on VCN status change"

    invoke-static {p0, p2, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/VcnManagementService;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public onGatewayConnectionError(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 15

    .line 1524
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmLock(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 1526
    :try_start_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmVcns(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;

    move-result-object v0

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->mSubGroup:Landroid/os/ParcelUuid;

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 1527
    monitor-exit v1

    return-void

    :catchall_17
    move-exception v0

    move-object p0, v0

    goto :goto_5a

    .line 1531
    :cond_1a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmRegisteredStatusCallbacks(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_58

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;

    .line 1532
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->mSubGroup:Landroid/os/ParcelUuid;

    invoke-static {v2, v5, v3}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$misCallbackPermissioned(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;Landroid/os/ParcelUuid;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 1533
    new-instance v3, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl$$ExternalSyntheticLambda0;

    move-object v4, p0

    move-object v6, p1

    move v7, p2

    move-object v8, p3

    move-object v9, p4

    invoke-direct/range {v3 .. v9}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    goto :goto_52

    :cond_4d
    move-object v4, p0

    move-object v6, p1

    move v7, p2

    move-object v8, p3

    move-object v9, p4

    :goto_52
    move-object p0, v4

    move-object p1, v6

    move p2, v7

    move-object p3, v8

    move-object p4, v9

    goto :goto_28

    .line 1546
    :cond_58
    monitor-exit v1

    return-void

    :goto_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_7 .. :try_end_5b} :catchall_17

    throw p0
.end method

.method public onSafeModeStatusChanged(Z)V
    .registers 5

    .line 1504
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmLock(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1506
    :try_start_7
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmVcns(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->mSubGroup:Landroid/os/ParcelUuid;

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 1507
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    goto :goto_2c

    :cond_19
    if-eqz p1, :cond_1d

    const/4 p1, 0x3

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x2

    .line 1513
    :goto_1e
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mnotifyAllPolicyListenersLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;)V

    .line 1514
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;->mSubGroup:Landroid/os/ParcelUuid;

    invoke-static {v1, p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mnotifyAllPermissionedStatusCallbacksLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;I)V

    .line 1515
    monitor-exit v0

    return-void

    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_17

    throw p0
.end method
