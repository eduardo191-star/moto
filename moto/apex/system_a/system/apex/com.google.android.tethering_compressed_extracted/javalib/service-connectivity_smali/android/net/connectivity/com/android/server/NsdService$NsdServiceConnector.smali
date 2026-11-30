.class Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;
.super Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;
.source "NsdService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NsdServiceConnector"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/NsdService;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;)V
    .registers 2

    .line 3047
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;-><init>(Landroid/net/connectivity/com/android/server/NsdService;)V

    return-void
.end method

.method private static checkOffloadEnginePermission(Landroid/content/Context;)V
    .registers 5

    .line 3158
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 3162
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, "android.permission.MAINLINE_NETWORK_STACK"

    const-string v2, "android.permission.NETWORK_SETTINGS"

    const-string v3, "android.permission.NETWORK_STACK"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3165
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 3167
    sget-object v1, Landroid/net/connectivity/com/android/networkstack/apishim/ConstantsShim;->REGISTER_NSD_OFFLOAD_ENGINE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 3168
    :cond_25
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 3171
    const-string v1, "android.permission.DEVICE_POWER"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_30
    :goto_30
    const/4 v1, 0x0

    .line 3174
    new-array v1, v1, [Ljava/lang/String;

    .line 3175
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 3174
    invoke-static {p0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->hasAnyPermissionOf(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_40

    return-void

    .line 3178
    :cond_40
    new-instance p0, Ljava/lang/SecurityException;

    const-string v1, ", "

    .line 3179
    invoke-static {v1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    .line 3178
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Requires one of the following permissions: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3179
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 3159
    :cond_5f
    const-string p0, "API is not available in before API level 33"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 3124
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v1

    const/16 v2, 0x16

    invoke-virtual {v1, v2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public discoverServices(ILandroid/net/nsd/DiscoveryRequest;)V
    .registers 5

    .line 3078
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;

    invoke-direct {v1, p0, p2}, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/DiscoveryRequest;)V

    const/4 p0, 0x1

    const/4 p2, 0x0

    invoke-virtual {v0, p0, p2, p1, v1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public injectOffloadEngineResponse(Landroid/net/nsd/NsdServiceInfo;ZLjava/lang/String;)V
    .registers 6

    .line 3151
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->checkOffloadEnginePermission(Landroid/content/Context;)V

    .line 3152
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object p0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;

    invoke-direct {v1, p1, p2, p3}, Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;-><init>(Landroid/net/nsd/NsdServiceInfo;ZLjava/lang/String;)V

    const/16 p1, 0x23

    .line 3153
    invoke-virtual {p0, p1, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 3152
    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public registerOffloadEngine(Ljava/lang/String;Landroid/net/connectivity/android/net/nsd/IOffloadEngine;JJ)V
    .registers 17

    .line 3132
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->checkOffloadEnginePermission(Landroid/content/Context;)V

    .line 3133
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3134
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3135
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v1

    new-instance v2, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;

    move-object v9, p0

    move-object v4, p1

    move-object v3, p2

    move-wide v5, p3

    move-wide v7, p5

    invoke-direct/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;-><init>(Landroid/net/connectivity/android/net/nsd/IOffloadEngine;Ljava/lang/String;JJLandroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;)V

    const/16 p0, 0x21

    .line 3136
    invoke-virtual {v1, p0, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 3135
    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public registerService(ILandroid/net/nsd/AdvertisingRequest;)V
    .registers 6

    .line 3053
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->getCallingUid()I

    move-result v1

    invoke-static {}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->getCallingPid()I

    move-result v2

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mcheckDataDeliveryPermissions(Landroid/net/connectivity/com/android/server/NsdService;II)I

    move-result v0

    if-eqz v0, :cond_28

    .line 3056
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->getCallingUid()I

    move-result v1

    invoke-static {}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->getCallingPid()I

    move-result v2

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhasFallbackPermission(Landroid/net/connectivity/com/android/server/NsdService;II)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x1

    goto :goto_29

    .line 3059
    :cond_22
    const-string p0, "Missing local network permission"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :cond_28
    const/4 v0, 0x0

    .line 3062
    :goto_29
    invoke-virtual {p2}, Landroid/net/nsd/AdvertisingRequest;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v1

    invoke-static {v1}, Landroid/net/nsd/NsdManager;->checkServiceInfoForRegistration(Landroid/net/nsd/NsdServiceInfo;)V

    .line 3063
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v1

    new-instance v2, Landroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;

    invoke-direct {v2, p0, p2}, Landroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/AdvertisingRequest;)V

    const/16 p0, 0x9

    invoke-virtual {v1, p0, v0, p1, v2}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public registerServiceInfoCallback(ILandroid/net/nsd/NsdServiceInfo;)V
    .registers 5

    .line 3104
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    invoke-direct {v1, p0, p2}, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/NsdServiceInfo;)V

    const/16 p0, 0x1b

    const/4 p2, 0x0

    invoke-virtual {v0, p0, p2, p1, v1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public resolveService(ILandroid/net/nsd/NsdServiceInfo;)V
    .registers 5

    .line 3091
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    invoke-direct {v1, p0, p2}, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/NsdServiceInfo;)V

    const/16 p0, 0xf

    const/4 p2, 0x0

    invoke-virtual {v0, p0, p2, p1, v1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public startDaemon()V
    .registers 5

    .line 3118
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v1

    new-instance v2, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/NsdServiceInfo;)V

    const/16 p0, 0x13

    invoke-virtual {v1, p0, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public stopDiscovery(I)V
    .registers 5

    .line 3085
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/NsdServiceInfo;)V

    const/4 p0, 0x6

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2, p1, v1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public stopResolution(I)V
    .registers 5

    .line 3098
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/NsdServiceInfo;)V

    const/16 p0, 0x18

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2, p1, v1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public unregisterOffloadEngine(Landroid/net/connectivity/android/net/nsd/IOffloadEngine;)V
    .registers 4

    .line 3143
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->checkOffloadEnginePermission(Landroid/content/Context;)V

    .line 3144
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3145
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object p0

    const/16 v1, 0x22

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public unregisterService(I)V
    .registers 5

    .line 3071
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/NsdServiceInfo;)V

    const/16 p0, 0xc

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2, p1, v1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public unregisterServiceInfoCallback(I)V
    .registers 5

    .line 3111
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/NsdServiceInfo;)V

    const/16 p0, 0x1f

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2, p1, v1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method
