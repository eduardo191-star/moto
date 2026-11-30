.class Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;
.super Landroid/net/wifi/aware/AttachCallback;
.source "RttRangingDevice.java"


# instance fields
.field private final mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

.field private final mPublishConfig:Landroid/net/wifi/aware/PublishConfig;

.field private final mSubscribeConfig:Landroid/net/wifi/aware/SubscribeConfig;

.field final synthetic this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;


# direct methods
.method constructor <init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;Lcom/android/ranging/rtt/backend/RttRangingParameters;)V
    .registers 6

    .line 460
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-direct {p0}, Landroid/net/wifi/aware/AttachCallback;-><init>()V

    .line 461
    iput-object p2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    .line 463
    sget-object p1, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->PUBLISHER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, p1, :cond_37

    .line 464
    new-instance p1, Landroid/net/wifi/aware/PublishConfig$Builder;

    invoke-direct {p1}, Landroid/net/wifi/aware/PublishConfig$Builder;-><init>()V

    .line 466
    invoke-virtual {p3}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getMatchFilter()[B

    move-result-object p2

    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 465
    invoke-virtual {p1, p2}, Landroid/net/wifi/aware/PublishConfig$Builder;->setMatchFilter(Ljava/util/List;)Landroid/net/wifi/aware/PublishConfig$Builder;

    move-result-object p1

    .line 467
    invoke-virtual {p3}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getServiceName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/net/wifi/aware/PublishConfig$Builder;->setServiceName(Ljava/lang/String;)Landroid/net/wifi/aware/PublishConfig$Builder;

    move-result-object p1

    .line 468
    invoke-virtual {p1, v1}, Landroid/net/wifi/aware/PublishConfig$Builder;->setRangingEnabled(Z)Landroid/net/wifi/aware/PublishConfig$Builder;

    move-result-object p1

    .line 469
    invoke-virtual {p1, v1}, Landroid/net/wifi/aware/PublishConfig$Builder;->setTerminateNotificationEnabled(Z)Landroid/net/wifi/aware/PublishConfig$Builder;

    move-result-object p1

    .line 473
    invoke-virtual {p1}, Landroid/net/wifi/aware/PublishConfig$Builder;->build()Landroid/net/wifi/aware/PublishConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->mPublishConfig:Landroid/net/wifi/aware/PublishConfig;

    .line 474
    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->mSubscribeConfig:Landroid/net/wifi/aware/SubscribeConfig;

    return-void

    .line 475
    :cond_37
    sget-object p1, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->SUBSCRIBER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    if-ne p2, p1, :cond_82

    .line 476
    new-instance p1, Landroid/net/wifi/aware/SubscribeConfig$Builder;

    invoke-direct {p1}, Landroid/net/wifi/aware/SubscribeConfig$Builder;-><init>()V

    .line 478
    invoke-virtual {p3}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getMatchFilter()[B

    move-result-object p2

    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 477
    invoke-virtual {p1, p2}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->setMatchFilter(Ljava/util/List;)Landroid/net/wifi/aware/SubscribeConfig$Builder;

    move-result-object p1

    .line 479
    invoke-virtual {p3}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getServiceName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->setServiceName(Ljava/lang/String;)Landroid/net/wifi/aware/SubscribeConfig$Builder;

    move-result-object p1

    .line 480
    invoke-virtual {p1, v1}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->setTerminateNotificationEnabled(Z)Landroid/net/wifi/aware/SubscribeConfig$Builder;

    move-result-object p1

    .line 482
    invoke-virtual {p3}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->isPeriodicRangingHwFeatureEnabled()Z

    move-result p2

    if-eqz p2, :cond_6a

    .line 484
    invoke-static {p3}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getIntervalMs(Lcom/android/ranging/rtt/backend/RttRangingParameters;)I

    move-result p2

    .line 483
    invoke-virtual {p1, p2}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->setPeriodicRangingInterval(I)Landroid/net/wifi/aware/SubscribeConfig$Builder;

    move-result-object p2

    .line 485
    invoke-virtual {p2, v1}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->setPeriodicRangingEnabled(Z)Landroid/net/wifi/aware/SubscribeConfig$Builder;

    goto :goto_79

    .line 488
    :cond_6a
    invoke-virtual {p3}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getMaxDistanceMm()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->setMaxDistanceMm(I)Landroid/net/wifi/aware/SubscribeConfig$Builder;

    move-result-object p2

    .line 489
    invoke-virtual {p3}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getMinDistanceMm()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->setMinDistanceMm(I)Landroid/net/wifi/aware/SubscribeConfig$Builder;

    .line 491
    :goto_79
    invoke-virtual {p1}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->build()Landroid/net/wifi/aware/SubscribeConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->mSubscribeConfig:Landroid/net/wifi/aware/SubscribeConfig;

    .line 492
    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->mPublishConfig:Landroid/net/wifi/aware/PublishConfig;

    return-void

    .line 494
    :cond_82
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Unknown deviceType"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->mPublishConfig:Landroid/net/wifi/aware/PublishConfig;

    .line 496
    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->mSubscribeConfig:Landroid/net/wifi/aware/SubscribeConfig;

    return-void
.end method


# virtual methods
.method public onAttachFailed()V
    .registers 4

    .line 514
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Wifi Aware attach failed"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 516
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;

    move-result-object v1

    const/4 v2, 0x2

    invoke-interface {v0, v1, v2}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/rtt/backend/RttDevice;I)V

    .line 519
    :cond_21
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->stopRanging()V

    return-void
.end method

.method public onAttached(Landroid/net/wifi/aware/WifiAwareSession;)V
    .registers 5

    .line 502
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAttached, session = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fputmWifiAwareSession(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/WifiAwareSession;)V

    .line 504
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    sget-object v1, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->PUBLISHER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    if-ne v0, v1, :cond_32

    .line 505
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->mPublishConfig:Landroid/net/wifi/aware/PublishConfig;

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$mcreatePublishDiscoverySessionCallback(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/net/wifi/aware/DiscoverySessionCallback;

    move-result-object v1

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmHandler(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p1, v0, v1, p0}, Landroid/net/wifi/aware/WifiAwareSession;->publish(Landroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/DiscoverySessionCallback;Landroid/os/Handler;)V

    return-void

    .line 506
    :cond_32
    sget-object v1, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->SUBSCRIBER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    if-ne v0, v1, :cond_47

    .line 507
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->mSubscribeConfig:Landroid/net/wifi/aware/SubscribeConfig;

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$mcreateSubscribeDiscoverySessionCallback(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/net/wifi/aware/DiscoverySessionCallback;

    move-result-object v1

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;->this$0:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->-$$Nest$fgetmHandler(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p1, v0, v1, p0}, Landroid/net/wifi/aware/WifiAwareSession;->subscribe(Landroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/DiscoverySessionCallback;Landroid/os/Handler;)V

    :cond_47
    return-void
.end method
