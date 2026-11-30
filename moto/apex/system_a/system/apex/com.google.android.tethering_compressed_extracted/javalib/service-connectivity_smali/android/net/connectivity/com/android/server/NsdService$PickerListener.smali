.class Landroid/net/connectivity/com/android/server/NsdService$PickerListener;
.super Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PickerListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/NsdService$PickerListener$PendingCallback;
    }
.end annotation


# instance fields
.field private final mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

.field private final mConnector:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdPickerConnector$Stub;

.field private mIsUnregistered:Z

.field private final mPendingServiceCallbacks:Ljava/util/ArrayList;

.field private mServiceReceiver:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/NsdService;


# direct methods
.method public static synthetic $r8$lambda$JaMRveXp8GYlREvUelozjUV6v8M(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->lambda$onServiceNameDiscovered$0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$vu1TwfalG64T3lqdd2RMGuMioXQ(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->lambda$onServiceNameRemoved$1(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleServiceSelected(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;Landroid/net/nsd/NsdServiceInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->handleServiceSelected(Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleSetServiceReceiver(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->handleSetServiceReceiver(Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/String;Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V
    .registers 6

    .line 455
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    .line 456
    invoke-direct {p0, p2, p3, p4}, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;-><init>(IILjava/lang/String;)V

    .line 423
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mPendingServiceCallbacks:Ljava/util/ArrayList;

    const/4 p1, 0x0

    .line 436
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mIsUnregistered:Z

    .line 438
    new-instance p1, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;-><init>(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mConnector:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdPickerConnector$Stub;

    .line 457
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/String;Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;-><init>(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/String;Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    return-void
.end method

.method private getAppName()Ljava/lang/String;
    .registers 6

    .line 474
    const-string v0, ""

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 476
    :try_start_c
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmPackageName(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v3

    .line 478
    invoke-static {v3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    const/4 v4, 0x0

    .line 476
    invoke-virtual {v1, v2, v4, v3}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0
    :try_end_21
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_c .. :try_end_21} :catch_2d

    .line 483
    invoke-virtual {v1, p0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_2c

    .line 484
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2c
    return-object v0

    .line 480
    :catch_2d
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmServiceLogs(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to find app name for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmPackageName(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-object v0
.end method

.method private getRequest()Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;
    .registers 2

    .line 607
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    return-object p0
.end method

.method private handleServiceNameDiscoveredOrRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V
    .registers 5

    .line 525
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mServiceReceiver:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;

    if-nez v0, :cond_f

    .line 526
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mPendingServiceCallbacks:Ljava/util/ArrayList;

    new-instance v0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$PendingCallback;

    invoke-direct {v0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$PendingCallback;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 530
    :cond_f
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    invoke-static {v0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mbuildNsdServiceInfoFromMdnsEvent(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object p1

    if-nez p1, :cond_1a

    return-void

    .line 540
    :cond_1a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mServiceReceiver:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;

    const/4 v0, 0x4

    if-ne p2, v0, :cond_23

    .line 538
    :try_start_1f
    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;->onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V

    return-void

    .line 540
    :cond_23
    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;->onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_26} :catch_27

    return-void

    .line 543
    :catch_27
    const-string p0, "NsdService"

    const-string p1, "Could not send service to picker: picker may be closed"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleServiceSelected(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 6

    .line 580
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->getRequest()Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    move-result-object v0

    if-nez v0, :cond_e

    .line 582
    const-string p0, "NsdService"

    const-string p1, "Client request unregistered, ignoring selected service"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 587
    :cond_e
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Service selected for request "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V

    .line 591
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    iget v2, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    invoke-virtual {v1, v2, p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->tryNotifyServiceFound(ILandroid/net/nsd/NsdServiceInfo;)V

    .line 593
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    iget v1, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    iget v2, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mTransactionId:I

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    invoke-static {p1, v0, v1, v2, v3}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mstopDiscoveryManagerRequest(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 594
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    invoke-virtual {p1, p0, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onStopDiscoverySucceeded(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    return-void
.end method

.method private handleSetServiceReceiver(Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V
    .registers 6

    .line 567
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mIsUnregistered:Z

    if-eqz v0, :cond_8

    .line 569
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->sendCancellationToPicker(Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V

    return-void

    .line 572
    :cond_8
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mServiceReceiver:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;

    .line 573
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mPendingServiceCallbacks:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_11
    if-ge v1, v0, :cond_23

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$PendingCallback;

    .line 574
    iget-object v3, v2, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$PendingCallback;->mServiceInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    iget v2, v2, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$PendingCallback;->mEventCode:I

    invoke-direct {p0, v3, v2}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->handleServiceNameDiscoveredOrRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V

    goto :goto_11

    .line 576
    :cond_23
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mPendingServiceCallbacks:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method private synthetic lambda$onServiceNameDiscovered$0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x4

    .line 500
    invoke-direct {p0, p1, v1, p2, v0}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->recordEventMetric(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;IZI)V

    .line 502
    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->handleServiceNameDiscoveredOrRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V

    return-void
.end method

.method private synthetic lambda$onServiceNameRemoved$1(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x5

    .line 510
    invoke-direct {p0, p1, v1, v0, p2}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->recordEventMetric(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;IZI)V

    .line 512
    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->handleServiceNameDiscoveredOrRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V

    return-void
.end method

.method private recordEventMetric(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;IZI)V
    .registers 6

    .line 549
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->getRequest()Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    move-result-object p0

    if-nez p0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x4

    if-ne p2, v0, :cond_18

    if-eqz p3, :cond_10

    const/4 p2, 0x1

    .line 558
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->setServiceFromCache(Z)V

    .line 560
    :cond_10
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getServiceInstanceName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->onServiceFound(Ljava/lang/String;)V

    return-void

    .line 562
    :cond_18
    invoke-virtual {p0, p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->onServiceLost(I)V

    return-void
.end method

.method private sendCancellationToPicker(Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V
    .registers 5

    .line 599
    const-string v0, "Picker cancelled for request "

    :try_start_2
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V

    .line 600
    invoke-interface {p1}, Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;->onCancelled()V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_18} :catch_19

    return-void

    .line 602
    :catch_19
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mClientInfo:Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    const-string p1, "Could not send cancellation to picker: picker may be closed"

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onDiscoveryQuerySent(Ljava/util/List;I)V
    .registers 5

    .line 519
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object p1

    iget p2, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mTransactionId:I

    new-instance v0, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;

    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;-><init>(I)V

    const/16 p0, 0x17

    const/16 v1, 0x3e8

    invoke-virtual {p1, p0, p2, v1, v0}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onServiceNameDiscovered(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V
    .registers 5

    .line 499
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServiceNameRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V
    .registers 5

    .line 509
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method onUnregistered()V
    .registers 2

    const/4 v0, 0x1

    .line 489
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mIsUnregistered:Z

    .line 490
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mServiceReceiver:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;

    if-eqz v0, :cond_a

    .line 492
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->sendCancellationToPicker(Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V

    :cond_a
    return-void
.end method

.method startPicker()V
    .registers 5

    .line 461
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 462
    const-string v1, "com.android.connectivity.resources.action.NSD_PICKER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10400000

    .line 463
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 464
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->getConnectivityResourcesPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 465
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 466
    const-string v2, "connector"

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->mConnector:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdPickerConnector$Stub;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 467
    const-string v2, "app_name"

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->getAppName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 469
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/content/Context;

    move-result-object p0

    sget-object v1, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 613
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->getListenedServiceType()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "PickerListener: serviceType=%s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
