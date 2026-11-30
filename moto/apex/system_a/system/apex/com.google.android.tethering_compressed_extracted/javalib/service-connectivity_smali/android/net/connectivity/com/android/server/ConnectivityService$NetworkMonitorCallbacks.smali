.class Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;
.super Landroid/net/connectivity/android/net/INetworkMonitorCallbacks$Stub;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkMonitorCallbacks"
.end annotation


# instance fields
.field private final mNai:Landroid/net/connectivity/com/android/server/connectivity/AutodestructReference;

.field private final mNetId:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 3

    .line 5629
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/INetworkMonitorCallbacks$Stub;-><init>()V

    .line 5630
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNetId:I

    .line 5631
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/AutodestructReference;

    invoke-direct {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AutodestructReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNai:Landroid/net/connectivity/com/android/server/connectivity/AutodestructReference;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 5742
    const-string p0, "2e60807fa23098f6369114c498c0ceaeaccfab70"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/16 p0, 0x18

    return p0
.end method

.method public hideProvisioningNotification()V
    .registers 5

    .line 5726
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object v1

    const/4 v2, 0x0

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNetId:I

    const/16 v3, 0x2b

    invoke-virtual {v1, v3, v2, p0}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public notifyCaptivePortalDataChanged(Landroid/net/CaptivePortalData;)V
    .registers 6

    .line 5697
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object v1

    const/4 v2, 0x0

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNetId:I

    const/16 v3, 0x2e

    invoke-virtual {v1, v3, v2, p0, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public notifyDataStallSuspected(Landroid/net/connectivity/android/net/DataStallReportParcelable;)V
    .registers 3

    .line 5732
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNetId:I

    invoke-static {v0, p1, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mnotifyDataStallSuspected(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/android/net/DataStallReportParcelable;I)V

    return-void
.end method

.method public notifyNetworkTested(ILjava/lang/String;)V
    .registers 3

    .line 5645
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Deprecated notifyNetworkTested called: no action taken"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifyNetworkTestedWithExtras(Landroid/net/connectivity/android/net/NetworkTestResultParcelable;)V
    .registers 10

    .line 5652
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object v0

    iget v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNetId:I

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;

    iget v3, p1, Landroid/net/connectivity/android/net/NetworkTestResultParcelable;->result:I

    iget-wide v4, p1, Landroid/net/connectivity/android/net/NetworkTestResultParcelable;->timestampMillis:J

    iget-object v6, p1, Landroid/net/connectivity/android/net/NetworkTestResultParcelable;->redirectUrl:Ljava/lang/String;

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;-><init>(IIJLjava/lang/String;Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V

    const/16 v3, 0x29

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v2, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 5657
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 5660
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNetId:I

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetNetworkAgentInfoForNetId(Landroid/net/connectivity/com/android/server/ConnectivityService;I)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v5

    if-nez v5, :cond_2f

    return-void

    .line 5666
    :cond_2f
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p1, Landroid/net/connectivity/android/net/NetworkTestResultParcelable;->result:I

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mnetworkMonitorValidationResultToConnDiagsValidationResult(Landroid/net/connectivity/com/android/server/ConnectivityService;I)I

    move-result v0

    .line 5669
    new-instance v6, Landroid/os/PersistableBundle;

    invoke-direct {v6}, Landroid/os/PersistableBundle;-><init>()V

    .line 5670
    const-string v1, "networkValidationResult"

    invoke-virtual {v6, v1, v0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 5671
    const-string v0, "networkProbesSucceeded"

    iget v1, p1, Landroid/net/connectivity/android/net/NetworkTestResultParcelable;->probesSucceeded:I

    invoke-virtual {v6, v0, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 5672
    const-string v0, "networkProbesAttempted"

    iget v1, p1, Landroid/net/connectivity/android/net/NetworkTestResultParcelable;->probesAttempted:I

    invoke-virtual {v6, v0, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 5674
    new-instance v2, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;

    iget-wide v3, p1, Landroid/net/connectivity/android/net/NetworkTestResultParcelable;->timestampMillis:J

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;-><init>(JLandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/os/PersistableBundle;Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V

    .line 5676
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/ConnectivityService;->mConnectivityDiagnosticsHandler:Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;

    const/4 v0, 0x3

    invoke-virtual {p1, v0, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 5678
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService;->mConnectivityDiagnosticsHandler:Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public notifyPrivateDnsConfigResolved(Landroid/net/connectivity/android/net/PrivateDnsConfigParcel;)V
    .registers 6

    .line 5683
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object v1

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNetId:I

    .line 5685
    invoke-static {p1}, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->fromParcel(Landroid/net/connectivity/android/net/PrivateDnsConfigParcel;)Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    move-result-object p1

    const/16 v2, 0x2a

    const/4 v3, 0x0

    .line 5683
    invoke-virtual {v1, v2, v3, p0, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public notifyProbeStatusChanged(II)V
    .registers 6

    .line 5690
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object v1

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNetId:I

    new-instance v2, Landroid/util/Pair;

    .line 5692
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {v2, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p1, 0x2d

    const/4 p2, 0x0

    .line 5690
    invoke-virtual {v1, p1, p2, p0, v2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public onNetworkMonitorCreated(Landroid/net/connectivity/android/net/INetworkMonitor;)V
    .registers 5

    .line 5636
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v1

    new-instance v2, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNai:Landroid/net/connectivity/com/android/server/connectivity/AutodestructReference;

    .line 5637
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/AutodestructReference;->getAndDestroy()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {v2, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0x12

    .line 5636
    invoke-virtual {v1, p0, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public showProvisioningNotification(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 5704
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 5705
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 5709
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p1

    .line 5711
    :try_start_c
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const/high16 v3, 0x4000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0
    :try_end_19
    .catchall {:try_start_c .. :try_end_19} :catchall_35

    .line 5717
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 5719
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object p1

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmTrackerHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;

    move-result-object p2

    const/4 v1, 0x1

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkMonitorCallbacks;->mNetId:I

    const/16 v2, 0x2b

    invoke-virtual {p2, v2, v1, p0, v0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_35
    move-exception p0

    .line 5717
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 5718
    throw p0
.end method
