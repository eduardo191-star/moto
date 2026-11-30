.class Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;
.super Ljava/lang/Object;
.source "NsdService.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AdvertiserCallback"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/NsdService;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;)V
    .registers 2

    .line 2887
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;-><init>(Landroid/net/connectivity/com/android/server/NsdService;)V

    return-void
.end method

.method private getClientInfoOrLog(I)Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;
    .registers 3

    .line 2923
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmTransactionIdToClientInfoMap(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-nez p0, :cond_21

    .line 2925
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Callback for service %d has no client"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "NsdService"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_21
    return-object p0
.end method

.method private getClientRequestIdOrLog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;I)I
    .registers 3

    .line 2931
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mgetClientRequestId(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;I)I

    move-result p0

    if-gez p0, :cond_19

    .line 2934
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 2933
    const-string p2, "Client request ID not found for service %d"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "NsdService"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_19
    return p0
.end method


# virtual methods
.method public onRegisterServiceFailed(II)V
    .registers 11

    .line 2911
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;->getClientInfoOrLog(I)Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_d

    .line 2914
    :cond_7
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;->getClientRequestIdOrLog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;I)I

    move-result v1

    if-gez v1, :cond_e

    :goto_d
    return-void

    .line 2916
    :cond_e
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    .line 2917
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object p0

    .line 2918
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v5

    .line 2919
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->usingLocalNetworkPermission()Z

    move-result v7

    const/4 v3, 0x0

    move v4, p1

    move v2, p2

    .line 2917
    invoke-virtual/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailed(IIZIJZ)V

    return-void
.end method

.method public onRegisterServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;)V
    .registers 6

    .line 2894
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmServiceLogs(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onRegisterServiceSucceeded: transactionId "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 2895
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;->getClientInfoOrLog(I)Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    move-result-object v0

    if-nez v0, :cond_1e

    goto :goto_24

    .line 2898
    :cond_1e
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;->getClientRequestIdOrLog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;I)I

    move-result p0

    if-gez p0, :cond_25

    :goto_24
    return-void

    .line 2903
    :cond_25
    new-instance p1, Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p1, v1, v2}, Landroid/net/nsd/NsdServiceInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2904
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/net/nsd/NsdServiceInfo;->setHostname(Ljava/lang/String;)V

    .line 2905
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object p2

    invoke-virtual {p2, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    .line 2906
    invoke-virtual {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    return-void
.end method
