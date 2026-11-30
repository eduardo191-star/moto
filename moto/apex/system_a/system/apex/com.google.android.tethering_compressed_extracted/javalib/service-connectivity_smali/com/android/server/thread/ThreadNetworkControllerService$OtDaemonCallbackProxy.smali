.class final Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;
.super Lcom/android/server/thread/openthread/IOtDaemonCallback$Stub;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "OtDaemonCallbackProxy"
.end annotation


# instance fields
.field private mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

.field private final mOpDatasetCallbacks:Ljava/util/Map;

.field private mPendingDataset:Landroid/net/thread/PendingOperationalDataset;

.field private mState:Lcom/android/server/thread/openthread/OtDaemonState;

.field private final mStateCallbacks:Ljava/util/Map;

.field final synthetic this$0:Lcom/android/server/thread/ThreadNetworkControllerService;


# direct methods
.method public static synthetic $r8$lambda$9HTH28xMmwh8Roou85UVu1xH_RU(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IStateCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->lambda$registerStateCallback$1(Landroid/net/connectivity/android/net/thread/IStateCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ISwxLo7h_3ZL5uUsutGy5cKyP3E(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IStateCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->lambda$registerStateCallback$0(Landroid/net/connectivity/android/net/thread/IStateCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Rdjxsl_VZKVnMTj7PuYXUfA_YzY(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Lcom/android/server/thread/openthread/OtDaemonState;J)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->lambda$onStateChanged$4(Lcom/android/server/thread/openthread/OtDaemonState;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$SS2SZZikumTwmDBagUB4LS5w77g(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Lcom/android/server/thread/openthread/BackboneRouterState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->lambda$onBackboneRouterStateChanged$6(Lcom/android/server/thread/openthread/BackboneRouterState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TzcJwjMSGY68nrw9QsEs5StTVFs(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->lambda$registerDatasetCallback$3(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kDudTtiuZJi0-1blP-B6acFosNc(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->lambda$onPrefixChanged$7(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$svcNQ_3WNJHti4bjOznI_g7W6bg(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->lambda$registerDatasetCallback$2(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tjzNViKmIw54Yv-666Rw-5FFfw8(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->lambda$onAddressChanged$5(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActiveDataset(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;)Landroid/net/thread/ActiveOperationalDataset;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    return-object p0
.end method

.method private constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 2

    .line 1837
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-direct {p0}, Lcom/android/server/thread/openthread/IOtDaemonCallback$Stub;-><init>()V

    .line 1838
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    .line 1839
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mOpDatasetCallbacks:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadNetworkControllerService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    return-void
.end method

.method private static isEphemeralKeyStateChanged(Lcom/android/server/thread/openthread/OtDaemonState;Lcom/android/server/thread/openthread/OtDaemonState;)Z
    .registers 7

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 2088
    :cond_4
    iget v1, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyState:I

    iget v2, p1, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyState:I

    if-eq v1, v2, :cond_b

    return v0

    :cond_b
    const/4 v2, 0x0

    if-nez v1, :cond_f

    return v2

    .line 2090
    :cond_f
    iget-object v1, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyPasscode:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyPasscode:Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    iget-wide v3, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyLifetimeMillis:J

    iget-wide p0, p1, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyLifetimeMillis:J

    cmp-long p0, v3, p0

    if-eqz p0, :cond_22

    goto :goto_23

    :cond_22
    return v2

    :cond_23
    :goto_23
    return v0
.end method

.method private synthetic lambda$onAddressChanged$5(Ljava/util/List;)V
    .registers 2

    .line 2137
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mhandleAddressChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/util/List;)V

    return-void
.end method

.method private synthetic lambda$onBackboneRouterStateChanged$6(Lcom/android/server/thread/openthread/BackboneRouterState;)V
    .registers 2

    .line 2142
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mhandleMulticastForwardingChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/openthread/BackboneRouterState;)V

    return-void
.end method

.method private synthetic lambda$onPrefixChanged$7(Ljava/util/List;)V
    .registers 2

    .line 2147
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mhandlePrefixChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/util/List;)V

    return-void
.end method

.method private synthetic lambda$onStateChanged$4(Lcom/android/server/thread/openthread/OtDaemonState;J)V
    .registers 4

    .line 1971
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->onStateChangedInternal(Lcom/android/server/thread/openthread/OtDaemonState;J)V

    return-void
.end method

.method private synthetic lambda$registerDatasetCallback$2(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 2

    .line 1888
    invoke-virtual {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->unregisterDatasetCallback(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    return-void
.end method

.method private synthetic lambda$registerDatasetCallback$3(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 4

    .line 1888
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmHandler(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$registerStateCallback$0(Landroid/net/connectivity/android/net/thread/IStateCallback;)V
    .registers 2

    .line 1854
    invoke-virtual {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->unregisterStateCallback(Landroid/net/connectivity/android/net/thread/IStateCallback;)V

    return-void
.end method

.method private synthetic lambda$registerStateCallback$1(Landroid/net/connectivity/android/net/thread/IStateCallback;)V
    .registers 4

    .line 1854
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmHandler(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IStateCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private onActiveOperationalDatasetChanged(Landroid/net/thread/ActiveOperationalDataset;J)V
    .registers 8

    .line 2096
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 2097
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    .line 2099
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Current Active Operational Dataset changed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 2104
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v1, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mhandleActiveDatasetChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ActiveOperationalDataset;)V

    .line 2107
    :cond_31
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mOpDatasetCallbacks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_3b
    :goto_3b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_60

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_56

    .line 2108
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    iget-wide v2, v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->id:J

    cmp-long v2, v2, p2

    if-eqz v2, :cond_56

    goto :goto_3b

    .line 2112
    :cond_56
    :try_start_56
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;

    invoke-interface {v1, p1}, Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;->onActiveOperationalDatasetChanged(Landroid/net/thread/ActiveOperationalDataset;)V
    :try_end_5f
    .catch Landroid/os/RemoteException; {:try_start_56 .. :try_end_5f} :catch_3b

    goto :goto_3b

    :cond_60
    return-void
.end method

.method private onDeviceRoleChanged(IJ)V
    .registers 8

    .line 2023
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 2024
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mState:Lcom/android/server/thread/openthread/OtDaemonState;

    if-eqz v0, :cond_10

    iget v0, v0, Lcom/android/server/thread/openthread/OtDaemonState;->deviceRole:I

    if-eq v0, p1, :cond_e

    goto :goto_10

    :cond_e
    const/4 v0, 0x0

    goto :goto_11

    :cond_10
    :goto_10
    const/4 v0, 0x1

    :goto_11
    if-eqz v0, :cond_18

    .line 2026
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v1, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mhandleDeviceRoleChanged(Lcom/android/server/thread/ThreadNetworkControllerService;I)V

    .line 2029
    :cond_18
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_22
    :goto_22
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-nez v0, :cond_3d

    .line 2030
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    iget-wide v2, v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->id:J

    cmp-long v2, v2, p2

    if-eqz v2, :cond_3d

    goto :goto_22

    .line 2034
    :cond_3d
    :try_start_3d
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/thread/IStateCallback;

    invoke-interface {v1, p1}, Landroid/net/connectivity/android/net/thread/IStateCallback;->onDeviceRoleChanged(I)V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_3d .. :try_end_46} :catch_22

    goto :goto_22

    :cond_47
    return-void
.end method

.method private onEphemeralKeyStateChanged(Lcom/android/server/thread/openthread/OtDaemonState;J)V
    .registers 10

    .line 2058
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 2059
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mState:Lcom/android/server/thread/openthread/OtDaemonState;

    invoke-static {v0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->isEphemeralKeyStateChanged(Lcom/android/server/thread/openthread/OtDaemonState;Lcom/android/server/thread/openthread/OtDaemonState;)Z

    move-result v0

    .line 2061
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_15
    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-nez v0, :cond_30

    .line 2062
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    iget-wide v2, v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->id:J

    cmp-long v2, v2, p2

    if-eqz v2, :cond_30

    goto :goto_15

    .line 2066
    :cond_30
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    iget-boolean v2, v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->hasThreadPrivilegedPermission:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_3e

    .line 2067
    iget-object v2, p1, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyPasscode:Ljava/lang/String;

    goto :goto_3f

    :cond_3e
    move-object v2, v3

    .line 2069
    :goto_3f
    iget v4, p1, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyState:I

    if-nez v4, :cond_44

    goto :goto_45

    :cond_44
    move-object v3, v2

    .line 2074
    :goto_45
    :try_start_45
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/thread/IStateCallback;

    iget v2, p1, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyState:I

    iget-wide v4, p1, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyLifetimeMillis:J

    .line 2075
    invoke-interface {v1, v2, v3, v4, v5}, Landroid/net/connectivity/android/net/thread/IStateCallback;->onEphemeralKeyStateChanged(ILjava/lang/String;J)V
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_45 .. :try_end_52} :catch_15

    goto :goto_15

    :cond_53
    return-void
.end method

.method private onInterfaceStateChanged(Z)V
    .registers 3

    .line 2016
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 2017
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mState:Lcom/android/server/thread/openthread/OtDaemonState;

    if-eqz v0, :cond_f

    iget-boolean v0, v0, Lcom/android/server/thread/openthread/OtDaemonState;->isInterfaceUp:Z

    if-eq v0, p1, :cond_e

    goto :goto_f

    :cond_e
    return-void

    .line 2018
    :cond_f
    :goto_f
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mhandleThreadInterfaceStateChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Z)V

    return-void
.end method

.method private onPartitionIdChanged(JJ)V
    .registers 9

    .line 2042
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 2043
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mState:Lcom/android/server/thread/openthread/OtDaemonState;

    if-eqz v0, :cond_12

    iget-wide v0, v0, Lcom/android/server/thread/openthread/OtDaemonState;->partitionId:J

    cmp-long v0, v0, p1

    if-eqz v0, :cond_10

    goto :goto_12

    :cond_10
    const/4 v0, 0x0

    goto :goto_13

    :cond_12
    :goto_12
    const/4 v0, 0x1

    .line 2045
    :goto_13
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_1d
    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-nez v0, :cond_38

    .line 2046
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    iget-wide v2, v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->id:J

    cmp-long v2, v2, p3

    if-eqz v2, :cond_38

    goto :goto_1d

    .line 2050
    :cond_38
    :try_start_38
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/thread/IStateCallback;

    invoke-interface {v1, p1, p2}, Landroid/net/connectivity/android/net/thread/IStateCallback;->onPartitionIdChanged(J)V
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_38 .. :try_end_41} :catch_1d

    goto :goto_1d

    :cond_42
    return-void
.end method

.method private onPendingOperationalDatasetChanged(Landroid/net/thread/PendingOperationalDataset;J)V
    .registers 8

    .line 2121
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 2122
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mPendingDataset:Landroid/net/thread/PendingOperationalDataset;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 2123
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mOpDatasetCallbacks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_15
    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_30

    .line 2124
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    iget-wide v2, v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->id:J

    cmp-long v2, v2, p2

    if-eqz v2, :cond_30

    goto :goto_15

    .line 2128
    :cond_30
    :try_start_30
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;

    invoke-interface {v1, p1}, Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;->onPendingOperationalDatasetChanged(Landroid/net/thread/PendingOperationalDataset;)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_39} :catch_15

    goto :goto_15

    :cond_3a
    return-void
.end method

.method private onStateChangedInternal(Lcom/android/server/thread/openthread/OtDaemonState;J)V
    .registers 8

    .line 1975
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 1977
    iget-boolean v0, p1, Lcom/android/server/thread/openthread/OtDaemonState;->isInterfaceUp:Z

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->onInterfaceStateChanged(Z)V

    .line 1978
    iget v0, p1, Lcom/android/server/thread/openthread/OtDaemonState;->deviceRole:I

    invoke-direct {p0, v0, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->onDeviceRoleChanged(IJ)V

    .line 1979
    iget-wide v0, p1, Lcom/android/server/thread/openthread/OtDaemonState;->partitionId:J

    invoke-direct {p0, v0, v1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->onPartitionIdChanged(JJ)V

    .line 1980
    iget v0, p1, Lcom/android/server/thread/openthread/OtDaemonState;->threadEnabled:I

    invoke-direct {p0, v0, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->onThreadEnabledChanged(IJ)V

    .line 1981
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->onEphemeralKeyStateChanged(Lcom/android/server/thread/openthread/OtDaemonState;J)V

    .line 1982
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mState:Lcom/android/server/thread/openthread/OtDaemonState;

    const/4 v0, 0x0

    .line 1986
    :try_start_1f
    iget-object v1, p1, Lcom/android/server/thread/openthread/OtDaemonState;->activeDatasetTlvs:[B

    array-length v2, v1

    if-eqz v2, :cond_2b

    .line 1988
    invoke-static {v1}, Landroid/net/thread/ActiveOperationalDataset;->fromThreadTlvs([B)Landroid/net/thread/ActiveOperationalDataset;

    move-result-object v1

    goto :goto_2c

    :catch_29
    move-exception v1

    goto :goto_32

    :cond_2b
    move-object v1, v0

    .line 1992
    :goto_2c
    invoke-direct {p0, v1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->onActiveOperationalDatasetChanged(Landroid/net/thread/ActiveOperationalDataset;J)V

    .line 1993
    iput-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;
    :try_end_31
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f .. :try_end_31} :catch_29

    goto :goto_3b

    .line 1996
    :goto_32
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v2

    const-string v3, "Invalid Active Operational Dataset from OpenThread"

    invoke-virtual {v2, v3, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2001
    :goto_3b
    :try_start_3b
    iget-object p1, p1, Lcom/android/server/thread/openthread/OtDaemonState;->pendingDatasetTlvs:[B

    array-length v1, p1

    if-eqz v1, :cond_44

    .line 2003
    invoke-static {p1}, Landroid/net/thread/PendingOperationalDataset;->fromThreadTlvs([B)Landroid/net/thread/PendingOperationalDataset;

    move-result-object v0

    .line 2007
    :cond_44
    invoke-direct {p0, v0, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->onPendingOperationalDatasetChanged(Landroid/net/thread/PendingOperationalDataset;J)V

    .line 2008
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mPendingDataset:Landroid/net/thread/PendingOperationalDataset;
    :try_end_49
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3b .. :try_end_49} :catch_4a

    goto :goto_54

    :catch_4a
    move-exception p0

    .line 2011
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    const-string p2, "Invalid Pending Operational Dataset from OpenThread"

    invoke-virtual {p1, p2, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_54
    return-void
.end method

.method private onThreadEnabledChanged(IJ)V
    .registers 8

    .line 1941
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 1942
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mState:Lcom/android/server/thread/openthread/OtDaemonState;

    if-eqz v0, :cond_10

    iget v0, v0, Lcom/android/server/thread/openthread/OtDaemonState;->threadEnabled:I

    if-eq v0, p1, :cond_e

    goto :goto_10

    :cond_e
    const/4 v0, 0x0

    goto :goto_11

    :cond_10
    :goto_10
    const/4 v0, 0x1

    .line 1944
    :goto_11
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_1b
    :goto_1b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-nez v0, :cond_36

    .line 1945
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    iget-wide v2, v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->id:J

    cmp-long v2, v2, p2

    if-eqz v2, :cond_36

    goto :goto_1b

    .line 1949
    :cond_36
    :try_start_36
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/thread/IStateCallback;

    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->otStateToAndroidState(I)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/net/connectivity/android/net/thread/IStateCallback;->onThreadEnableStateChanged(I)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_43} :catch_1b

    goto :goto_1b

    :cond_44
    return-void
.end method

.method private static otStateToAndroidState(I)I
    .registers 2

    if-eqz p0, :cond_11

    const/4 v0, 0x1

    if-eq p0, v0, :cond_10

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    return v0

    .line 1965
    :cond_9
    const-string v0, "Unknown ot state "

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_10
    return v0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public onAddressChanged(Ljava/util/List;)V
    .registers 4

    .line 2137
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmHandler(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onBackboneRouterStateChanged(Lcom/android/server/thread/openthread/BackboneRouterState;)V
    .registers 4

    .line 2142
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmHandler(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Lcom/android/server/thread/openthread/BackboneRouterState;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onOtDaemonDied()V
    .registers 4

    .line 1915
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 1916
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mState:Lcom/android/server/thread/openthread/OtDaemonState;

    if-nez v0, :cond_a

    goto :goto_15

    .line 1920
    :cond_a
    iget v0, v0, Lcom/android/server/thread/openthread/OtDaemonState;->deviceRole:I

    const/4 v1, 0x0

    .line 1921
    iput-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mState:Lcom/android/server/thread/openthread/OtDaemonState;

    .line 1924
    invoke-static {v0}, Landroid/net/thread/ThreadNetworkController;->isAttached(I)Z

    move-result v0

    if-nez v0, :cond_16

    :goto_15
    return-void

    .line 1929
    :cond_16
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mhandleDeviceRoleChanged(Lcom/android/server/thread/ThreadNetworkControllerService;I)V

    .line 1930
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_26
    :goto_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/android/net/thread/IStateCallback;

    .line 1932
    :try_start_32
    invoke-interface {v2, v1}, Landroid/net/connectivity/android/net/thread/IStateCallback;->onDeviceRoleChanged(I)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_35} :catch_26

    goto :goto_26

    .line 1937
    :cond_36
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$smnewInfraLinkStateBuilder()Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fputmInfraLinkState(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/openthread/InfraLinkState;)V

    return-void
.end method

.method public onPrefixChanged(Ljava/util/List;)V
    .registers 4

    .line 2147
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmHandler(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStateChanged(Lcom/android/server/thread/openthread/OtDaemonState;J)V
    .registers 6

    .line 1971
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmHandler(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Lcom/android/server/thread/openthread/OtDaemonState;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public registerDatasetCallback(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 6

    .line 1881
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 1882
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mOpDatasetCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    .line 1887
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    .line 1889
    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;-><init>(Landroid/os/IBinder$DeathRecipient;Z)V

    .line 1891
    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mOpDatasetCallbacks:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1893
    :try_start_1d
    invoke-interface {p1}, Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v0, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_25} :catch_26

    goto :goto_2b

    .line 1895
    :catch_26
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mOpDatasetCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1899
    :goto_2b
    :try_start_2b
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mgetOtDaemon(Lcom/android/server/thread/ThreadNetworkControllerService;)Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object p1

    iget-wide v0, v1, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->id:J

    invoke-interface {p1, p0, v0, v1}, Lcom/android/server/thread/openthread/IOtDaemon;->registerStateCallback(Lcom/android/server/thread/openthread/IOtDaemonCallback;J)V
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_36} :catch_37
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_2b .. :try_end_36} :catch_37

    goto :goto_41

    :catch_37
    move-exception p0

    .line 1901
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    const-string v0, "otDaemon.registerStateCallback failed"

    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_41
    return-void

    .line 1883
    :cond_42
    const-string p0, "Registering the same IOperationalDatasetCallback twice"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public registerStateCallback(Landroid/net/connectivity/android/net/thread/IStateCallback;Z)V
    .registers 6

    .line 1848
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 1849
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    .line 1853
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;Landroid/net/connectivity/android/net/thread/IStateCallback;)V

    .line 1855
    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    invoke-direct {v1, v0, p2}, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;-><init>(Landroid/os/IBinder$DeathRecipient;Z)V

    .line 1857
    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1859
    :try_start_1c
    invoke-interface {p1}, Landroid/net/connectivity/android/net/thread/IStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p2

    const/4 v2, 0x0

    invoke-interface {p2, v0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_24} :catch_25

    goto :goto_2a

    .line 1861
    :catch_25
    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1866
    :goto_2a
    :try_start_2a
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mgetOtDaemon(Lcom/android/server/thread/ThreadNetworkControllerService;)Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object p1

    iget-wide v0, v1, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->id:J

    invoke-interface {p1, p0, v0, v1}, Lcom/android/server/thread/openthread/IOtDaemon;->registerStateCallback(Lcom/android/server/thread/openthread/IOtDaemonCallback;J)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_35} :catch_36
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_2a .. :try_end_35} :catch_36

    goto :goto_40

    :catch_36
    move-exception p0

    .line 1868
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    const-string p2, "otDaemon.registerStateCallback failed"

    invoke-virtual {p1, p2, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_40
    return-void

    .line 1850
    :cond_41
    const-string p0, "Registering the same IStateCallback twice"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public unregisterDatasetCallback(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 3

    .line 1906
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 1907
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mOpDatasetCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    return-void

    .line 1910
    :cond_e
    invoke-interface {p1}, Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mOpDatasetCallbacks:Ljava/util/Map;

    .line 1911
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->deathRecipient:Landroid/os/IBinder$DeathRecipient;

    const/4 p1, 0x0

    invoke-interface {v0, p0, p1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    return-void
.end method

.method public unregisterStateCallback(Landroid/net/connectivity/android/net/thread/IStateCallback;)V
    .registers 3

    .line 1873
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 1874
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    return-void

    .line 1877
    :cond_e
    invoke-interface {p1}, Landroid/net/connectivity/android/net/thread/IStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->mStateCallbacks:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->deathRecipient:Landroid/os/IBinder$DeathRecipient;

    const/4 p1, 0x0

    invoke-interface {v0, p0, p1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    return-void
.end method
