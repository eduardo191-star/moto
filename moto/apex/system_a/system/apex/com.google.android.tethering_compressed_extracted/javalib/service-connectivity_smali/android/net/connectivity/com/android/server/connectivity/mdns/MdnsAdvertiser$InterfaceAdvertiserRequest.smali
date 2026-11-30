.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;
.super Ljava/lang/Object;
.source "MdnsAdvertiser.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InterfaceAdvertiserRequest"
.end annotation


# instance fields
.field private final mAdvertisers:Landroid/util/ArrayMap;

.field private final mPendingRegistrations:Landroid/util/SparseArray;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/Network;)V
    .registers 4

    .line 445
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 439
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    .line 441
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    .line 446
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmSocketProvider(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    move-result-object p1

    invoke-virtual {p1, p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->requestSocket(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V

    return-void
.end method


# virtual methods
.method addService(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    .registers 7

    .line 577
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x0

    .line 578
    :goto_6
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_36

    .line 580
    :try_start_e
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    .line 581
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v2

    .line 582
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getAdvertisingOptions()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    move-result-object v3

    .line 581
    invoke-virtual {v1, p1, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->addService(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;)V

    .line 583
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v2, v1, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mmaybeStartOrUpdateOffload(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    :try_end_26
    .catch Landroid/net/connectivity/com/android/server/connectivity/mdns/NameConflictException; {:try_start_e .. :try_end_26} :catch_27

    goto :goto_33

    :catch_27
    move-exception v1

    .line 585
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v2

    const-string v3, "Name conflict adding services that should have unique names"

    invoke-virtual {v2, v3, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_36
    return-void
.end method

.method getConflictingRegistrationDueToHost(Landroid/net/nsd/NsdServiceInfo;I)I
    .registers 9

    .line 548
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_c

    return v1

    :cond_c
    const/4 v0, 0x0

    .line 551
    :goto_d
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_60

    .line 552
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    .line 553
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v3

    .line 554
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    .line 555
    iget v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mClientUid:I

    if-eq p2, v2, :cond_3a

    .line 557
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v5

    .line 556
    invoke-static {v2, v5}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3a

    goto :goto_5c

    .line 560
    :cond_3a
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5d

    .line 561
    invoke-virtual {v3}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5d

    .line 563
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v3

    .line 562
    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5d

    :goto_5c
    return v4

    :cond_5d
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_60
    return v1
.end method

.method getConflictingRegistrationDueToService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)I
    .registers 8

    .line 520
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_c

    return v1

    :cond_c
    const/4 v0, 0x0

    .line 523
    :goto_d
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_50

    .line 525
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p2, :cond_1e

    goto :goto_4d

    .line 528
    :cond_1e
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v2

    .line 529
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4d

    .line 530
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v3

    .line 531
    invoke-virtual {v2}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v2

    .line 530
    invoke-static {v3, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 532
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p0

    return p0

    :cond_4d
    :goto_4d
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_50
    return v1
.end method

.method getSentPacketCount(I)I
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 626
    :goto_2
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v0, v2, :cond_1a

    .line 627
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-virtual {v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->getSentPacketCount(I)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1a
    return v1
.end method

.method getServiceRepliedRequestsCount(I)I
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 618
    :goto_2
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v0, v2, :cond_1a

    .line 619
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-virtual {v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->getServiceRepliedRequestsCount(I)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1a
    return v1
.end method

.method hasHostConflict(Landroid/net/nsd/NsdServiceInfo;I)Z
    .registers 3

    .line 514
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->getConflictingRegistrationDueToHost(Landroid/net/nsd/NsdServiceInfo;I)I

    move-result p0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method hasRegistration(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)Z
    .registers 2

    .line 495
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->indexOfValue(Ljava/lang/Object;)I

    move-result p0

    if-ltz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method hasServiceConflict(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)Z
    .registers 3

    .line 504
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->getConflictingRegistrationDueToService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)I

    move-result p0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public onAddressesChanged(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;)V
    .registers 9

    .line 670
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {p1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    if-nez p1, :cond_b

    goto :goto_6b

    .line 674
    :cond_b
    invoke-virtual {p1, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->updateAddresses(Ljava/util/List;)V

    .line 676
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$misMdnsReplyOffloadEnabled(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Z

    move-result p2

    if-eqz p2, :cond_6b

    .line 678
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->getSocketInterfaceName()Ljava/lang/String;

    move-result-object p2

    .line 679
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmInterfaceOffloadServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Ljava/util/Map;

    move-result-object p3

    .line 680
    invoke-interface {p3, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_29

    goto :goto_6b

    .line 684
    :cond_29
    new-instance v0, Ljava/util/ArrayList;

    .line 685
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 686
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_36
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;

    .line 687
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;

    iget v3, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mServiceId:I

    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mOffloadServiceInfo:Landroid/net/nsd/OffloadServiceInfo;

    .line 690
    invoke-virtual {p1, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->getRawOffloadPayload(I)[B

    move-result-object v4

    .line 689
    invoke-virtual {v1, v4}, Landroid/net/nsd/OffloadServiceInfo;->withOffloadPayload([B)Landroid/net/nsd/OffloadServiceInfo;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;-><init>(ILandroid/net/nsd/OffloadServiceInfo;)V

    .line 692
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 693
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmOffloadCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    move-result-object v1

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mOffloadServiceInfo:Landroid/net/nsd/OffloadServiceInfo;

    invoke-interface {v1, p2, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;->onOffloadStartOrUpdate(Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;)V

    goto :goto_36

    .line 696
    :cond_62
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmInterfaceOffloadServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6b
    :goto_6b
    return-void
.end method

.method onAdvertiserDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Z)Z
    .registers 5

    .line 459
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    if-eqz p1, :cond_1f

    if-nez p2, :cond_1f

    .line 460
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    .line 461
    invoke-virtual {p2}, Landroid/util/SparseArray;->size()I

    move-result p2

    if-lez p2, :cond_1f

    .line 462
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p2

    const-string v0, "unexpected onAdvertiserDestroyed() when there are pending registrations"

    invoke-virtual {p2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V

    .line 466
    :cond_1f
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$misMdnsOffloadEnabled(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Z

    move-result p2

    if-eqz p2, :cond_57

    if-eqz p1, :cond_57

    .line 467
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->getSocketInterfaceName()Ljava/lang/String;

    move-result-object p1

    .line 470
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmInterfaceOffloadServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Ljava/util/Map;

    move-result-object p2

    .line 471
    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    if-eqz p2, :cond_57

    .line 474
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_57

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;

    .line 475
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmOffloadCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    move-result-object v1

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mOffloadServiceInfo:Landroid/net/nsd/OffloadServiceInfo;

    invoke-interface {v1, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;->onOffloadStop(Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;)V

    goto :goto_3f

    .line 481
    :cond_57
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result p1

    if-nez p1, :cond_72

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-nez p1, :cond_72

    .line 485
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmSocketProvider(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->unrequestSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V

    const/4 p0, 0x1

    return p0

    :cond_72
    const/4 p0, 0x0

    return p0
.end method

.method public onInterfaceDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
    .registers 3

    .line 663
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {p1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    if-eqz p1, :cond_10

    .line 664
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    const/4 p1, 0x1

    invoke-static {p0, p2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mdestroyAdvertiser(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Z)V

    :cond_10
    return-void
.end method

.method public onSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;)V
    .registers 13

    .line 636
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmAllAdvertisers(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/util/ArrayMap;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    if-nez p1, :cond_57

    .line 638
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;

    move-result-object v0

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmLooper(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/os/Looper;

    move-result-object v3

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmPacketCreationBuffer(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)[B

    move-result-object v4

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmInterfaceAdvertiserCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

    move-result-object v5

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmDeviceHostName(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)[Ljava/lang/String;

    move-result-object v6

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    .line 640
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->getInterface()Ljava/net/NetworkInterface;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v7

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmMdnsFeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-result-object v8

    move-object v1, p2

    move-object v2, p3

    .line 638
    invoke-virtual/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;->makeAdvertiser(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;Landroid/os/Looper;[BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;[Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    move-result-object p1

    .line 642
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmAllAdvertisers(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/util/ArrayMap;

    move-result-object p2

    invoke-virtual {p2, v1, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 643
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->start()V

    goto :goto_58

    :cond_57
    move-object v1, p2

    .line 645
    :goto_58
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {p2, v1, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x0

    .line 646
    :goto_5e
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result p3

    if-ge p2, p3, :cond_95

    .line 647
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {p3, p2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    .line 649
    :try_start_6e
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v0

    .line 650
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v1

    .line 651
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getAdvertisingOptions()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    move-result-object v2

    .line 650
    invoke-virtual {p1, v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->addService(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;)V

    .line 652
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v1, p1, v0, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mmaybeStartOrUpdateOffload(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    :try_end_84
    .catch Landroid/net/connectivity/com/android/server/connectivity/mdns/NameConflictException; {:try_start_6e .. :try_end_84} :catch_85

    goto :goto_92

    :catch_85
    move-exception v0

    move-object p3, v0

    .line 654
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    const-string v1, "Name conflict adding services that should have unique names"

    invoke-virtual {v0, v1, p3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_92
    add-int/lit8 p2, p2, 0x1

    goto :goto_5e

    :cond_95
    return-void
.end method

.method removeService(I)V
    .registers 5

    .line 605
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    const/4 v0, 0x0

    .line 606
    :goto_6
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_2d

    .line 607
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    .line 608
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->removeService(I)V

    .line 610
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$misMdnsOffloadEnabled(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 611
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->getSocketInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mmaybeSendOffloadStop(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Ljava/lang/String;I)V

    :cond_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_2d
    return-void
.end method

.method updateService(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    .registers 6

    .line 596
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mPendingRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x0

    .line 597
    :goto_6
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 598
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->mAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    .line 599
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/nsd/NsdServiceInfo;->getSubtypes()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->updateService(ILjava/util/Set;)V

    .line 600
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v2, v1, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->-$$Nest$mmaybeStartOrUpdateOffload(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_29
    return-void
.end method
