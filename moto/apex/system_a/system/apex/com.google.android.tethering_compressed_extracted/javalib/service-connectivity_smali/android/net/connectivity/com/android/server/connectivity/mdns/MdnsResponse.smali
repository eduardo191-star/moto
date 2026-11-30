.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;
.super Ljava/lang/Object;
.source "MdnsResponse.java"


# instance fields
.field private inet4AddressRecords:Ljava/util/List;

.field private inet6AddressRecords:Ljava/util/List;

.field private final interfaceIndex:I

.field private lastUpdateTime:J

.field private final network:Landroid/net/Network;

.field private final pointerRecords:Ljava/util/List;

.field private final records:Ljava/util/List;

.field private final serviceName:[Ljava/lang/String;

.field private serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

.field private textRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;


# direct methods
.method public constructor <init>(J[Ljava/lang/String;ILandroid/net/Network;)V
    .registers 6

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->lastUpdateTime:J

    .line 55
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    .line 56
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->pointerRecords:Ljava/util/List;

    .line 57
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet4AddressRecords:Ljava/util/List;

    .line 58
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet6AddressRecords:Ljava/util/List;

    .line 59
    iput p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->interfaceIndex:I

    .line 60
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->network:Landroid/net/Network;

    .line 61
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceName:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V
    .registers 4

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->pointerRecords:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->pointerRecords:Ljava/util/List;

    .line 67
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    .line 68
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->textRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->textRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet4AddressRecords:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet4AddressRecords:Ljava/util/List;

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet6AddressRecords:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet6AddressRecords:Ljava/util/List;

    .line 71
    iget-wide v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->lastUpdateTime:J

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->lastUpdateTime:J

    .line 72
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceName:[Ljava/lang/String;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceName:[Ljava/lang/String;

    .line 73
    iget v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->interfaceIndex:I

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->interfaceIndex:I

    .line 74
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->network:Landroid/net/Network;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->network:Landroid/net/Network;

    return-void
.end method

.method private addOrReplaceRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Ljava/util/List;)Z
    .registers 6

    .line 90
    invoke-interface {p2, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_1c

    .line 93
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->recordsAreSame(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;)Z

    move-result v1

    .line 94
    invoke-interface {p2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 95
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_1c
    const/4 v1, 0x0

    .line 97
    :goto_1d
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    xor-int/lit8 p0, v1, 0x1

    return p0
.end method

.method private recordsAreSame(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;)Z
    .registers 6

    .line 84
    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    :cond_8
    if-eqz p1, :cond_18

    .line 85
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide p0

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v1

    cmp-long p0, p0, v1

    if-nez p0, :cond_17

    goto :goto_18

    :cond_17
    return v0

    :cond_18
    :goto_18
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public declared-synchronized addInet4AddressRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;)Z
    .registers 3

    monitor-enter p0

    .line 222
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet4AddressRecords:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->addOrReplaceRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Ljava/util/List;)Z

    move-result p1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return p1

    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

.method public declared-synchronized addInet6AddressRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;)Z
    .registers 3

    monitor-enter p0

    .line 253
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet6AddressRecords:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->addOrReplaceRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Ljava/util/List;)Z

    move-result p1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return p1

    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

.method public declared-synchronized addPointerRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;)Z
    .registers 4

    monitor-enter p0

    .line 117
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceName:[Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->getPointer()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 121
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->pointerRecords:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->addOrReplaceRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Ljava/util/List;)Z

    move-result p1
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    monitor-exit p0

    return p1

    :catchall_15
    move-exception p1

    goto :goto_1f

    .line 118
    :cond_17
    :try_start_17
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Pointer records for different service names cannot be added"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 121
    :goto_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_15

    throw p1
.end method

.method declared-synchronized clearInet4AddressRecords()V
    .registers 4

    monitor-enter p0

    .line 244
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet4AddressRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    .line 245
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_7

    :catchall_19
    move-exception v0

    goto :goto_22

    .line 247
    :cond_1b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet4AddressRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_19

    .line 248
    monitor-exit p0

    return-void

    :goto_22
    :try_start_22
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_19

    throw v0
.end method

.method declared-synchronized clearInet6AddressRecords()V
    .registers 4

    monitor-enter p0

    .line 290
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet6AddressRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    .line 291
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_7

    :catchall_19
    move-exception v0

    goto :goto_22

    .line 293
    :cond_1b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet6AddressRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_19

    .line 294
    monitor-exit p0

    return-void

    :goto_22
    :try_start_22
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_19

    throw v0
.end method

.method declared-synchronized clearPointerRecords()V
    .registers 2

    monitor-enter p0

    .line 136
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->pointerRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 137
    monitor-exit p0

    return-void

    :catchall_8
    move-exception v0

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw v0
.end method

.method public declared-synchronized dropUnmatchedAddressRecords()Z
    .registers 7

    monitor-enter p0

    .line 312
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_30

    const/4 v1, 0x0

    if-nez v0, :cond_8

    monitor-exit p0

    return v1

    .line 315
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getInet4AddressRecords()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    .line 316
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    .line 317
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServiceHost()[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v3

    .line 316
    invoke-static {v5, v3}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_11

    move v2, v4

    goto :goto_11

    :catchall_30
    move-exception v0

    goto :goto_64

    .line 321
    :cond_32
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getInet6AddressRecords()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3a
    :goto_3a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_58

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    .line 322
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    .line 323
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServiceHost()[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v3

    .line 322
    invoke-static {v5, v3}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3a

    move v2, v4

    goto :goto_3a

    :cond_58
    if-eqz v2, :cond_62

    .line 329
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->clearInet4AddressRecords()V

    .line 330
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->clearInet6AddressRecords()V
    :try_end_60
    .catchall {:try_start_8 .. :try_end_60} :catchall_30

    .line 331
    monitor-exit p0

    return v4

    .line 333
    :cond_62
    monitor-exit p0

    return v1

    :goto_64
    :try_start_64
    monitor-exit p0
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_30

    throw v0
.end method

.method public declared-synchronized getInet4AddressRecords()Ljava/util/List;
    .registers 2

    monitor-enter p0

    .line 228
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet4AddressRecords:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object v0

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method public declared-synchronized getInet6AddressRecords()Ljava/util/List;
    .registers 2

    monitor-enter p0

    .line 274
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet6AddressRecords:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object v0

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method public getInterfaceIndex()I
    .registers 1

    .line 261
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->interfaceIndex:I

    return p0
.end method

.method public getMinRemainingTtl(J)J
    .registers 6

    .line 365
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasServiceRecord()Z

    move-result v0

    const-wide v1, 0x7fffffffffffffffL

    if-nez v0, :cond_c

    return-wide v1

    .line 369
    :cond_c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getRemainingTTL(J)J

    move-result-wide p0

    cmp-long p2, p0, v1

    if-gez p2, :cond_17

    return-wide p0

    :cond_17
    return-wide v1
.end method

.method public getNetwork()Landroid/net/Network;
    .registers 1

    .line 269
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->network:Landroid/net/Network;

    return-object p0
.end method

.method declared-synchronized getNumRecords()I
    .registers 2

    monitor-enter p0

    .line 303
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return v0

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method public declared-synchronized getPointerRecords()Ljava/util/List;
    .registers 3

    monitor-enter p0

    .line 127
    :try_start_1
    new-instance v0, Ljava/util/LinkedList;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->pointerRecords:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-object v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method public getServiceInstanceName()Ljava/lang/String;
    .registers 2

    .line 353
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceName:[Ljava/lang/String;

    array-length v0, p0

    if-lez v0, :cond_9

    const/4 v0, 0x0

    aget-object p0, p0, v0

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method public getServiceName()[Ljava/lang/String;
    .registers 1

    .line 358
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceName:[Ljava/lang/String;

    return-object p0
.end method

.method public declared-synchronized getServiceRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;
    .registers 2

    monitor-enter p0

    .line 190
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public declared-synchronized getSubtypes()Ljava/util/List;
    .registers 4

    monitor-enter p0

    .line 151
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->pointerRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    .line 152
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->getSubtype()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_8

    if-nez v1, :cond_24

    .line 155
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    goto :goto_24

    :catchall_22
    move-exception v0

    goto :goto_2a

    .line 157
    :cond_24
    :goto_24
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_22

    goto :goto_8

    .line 161
    :cond_28
    monitor-exit p0

    return-object v1

    :goto_2a
    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_22

    throw v0
.end method

.method public declared-synchronized getTextRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;
    .registers 2

    monitor-enter p0

    .line 212
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->textRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public hasIdenticalRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;)Z
    .registers 4

    .line 106
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_18

    .line 107
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->recordsAreSame(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public declared-synchronized hasInet4AddressRecord()Z
    .registers 2

    monitor-enter p0

    .line 239
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet4AddressRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_b

    xor-int/lit8 v0, v0, 0x1

    monitor-exit p0

    return v0

    :catchall_b
    move-exception v0

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v0
.end method

.method public declared-synchronized hasInet6AddressRecord()Z
    .registers 2

    monitor-enter p0

    .line 285
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet6AddressRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_b

    xor-int/lit8 v0, v0, 0x1

    monitor-exit p0

    return v0

    :catchall_b
    move-exception v0

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v0
.end method

.method public declared-synchronized hasServiceRecord()Z
    .registers 2

    monitor-enter p0

    .line 194
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_a

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    monitor-exit p0

    return v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method public declared-synchronized hasTextRecord()Z
    .registers 2

    monitor-enter p0

    .line 216
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->textRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_a

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    monitor-exit p0

    return v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method public declared-synchronized isComplete()Z
    .registers 2

    monitor-enter p0

    .line 342
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->textRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet4AddressRecords:Ljava/util/List;

    .line 344
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet6AddressRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_1a

    if-nez v0, :cond_1e

    goto :goto_1c

    :catchall_1a
    move-exception v0

    goto :goto_21

    :cond_1c
    :goto_1c
    const/4 v0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    .line 342
    :goto_1f
    monitor-exit p0

    return v0

    :goto_21
    :try_start_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_1a

    throw v0
.end method

.method public declared-synchronized isGoodbye()Z
    .registers 6

    monitor-enter p0

    .line 381
    :try_start_1
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 382
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 385
    instance-of v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    if-eqz v2, :cond_29

    move-object v2, v1

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    .line 386
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->hasSubtype()Z

    move-result v2

    if-eqz v2, :cond_29

    goto :goto_d

    :catchall_27
    move-exception v0

    goto :goto_39

    .line 390
    :cond_29
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v1
    :try_end_2d
    .catchall {:try_start_1 .. :try_end_2d} :catchall_27

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_d

    .line 391
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 395
    :cond_36
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :goto_39
    :try_start_39
    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_27

    throw v0
.end method

.method public declared-synchronized removeSubtypes()V
    .registers 3

    monitor-enter p0

    .line 166
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->pointerRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 167
    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 168
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    .line 169
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->hasSubtype()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 170
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1d

    goto :goto_7

    :catchall_1d
    move-exception v0

    goto :goto_21

    .line 173
    :cond_1f
    monitor-exit p0

    return-void

    :goto_21
    :try_start_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_1d

    throw v0
.end method

.method public declared-synchronized setServiceRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;)Z
    .registers 5

    monitor-enter p0

    .line 177
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->recordsAreSame(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;)Z

    move-result v0

    .line 178
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    if-eqz v1, :cond_13

    .line 179
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_13

    :catchall_11
    move-exception p1

    goto :goto_20

    .line 181
    :cond_13
    :goto_13
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    if-eqz p1, :cond_1c

    .line 183
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_11

    :cond_1c
    xor-int/lit8 p1, v0, 0x1

    .line 185
    monitor-exit p0

    return p1

    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_11

    throw p1
.end method

.method public declared-synchronized setTextRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;)Z
    .registers 5

    monitor-enter p0

    .line 199
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->textRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->recordsAreSame(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;)Z

    move-result v0

    .line 200
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->textRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    if-eqz v1, :cond_13

    .line 201
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_13

    :catchall_11
    move-exception p1

    goto :goto_20

    .line 203
    :cond_13
    :goto_13
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->textRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    if-eqz p1, :cond_1c

    .line 205
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->records:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_11

    :cond_1c
    xor-int/lit8 p1, v0, 0x1

    .line 207
    monitor-exit p0

    return p1

    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_11

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 440
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "."

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceName:[Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", pointerRecords: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->pointerRecords:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", serviceRecord: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->serviceRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", textRecord: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->textRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", inet4AddressRecords: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet4AddressRecords:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", inet6AddressRecords: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->inet6AddressRecords:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", interfaceIndex: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->interfaceIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", network: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->network:Landroid/net/Network;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", lastUpdateTime: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    .line 449
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->lastUpdateTime:J

    sub-long/2addr v2, v4

    .line 448
    invoke-virtual {v1, v2, v3}, Ljava/time/Instant;->minusMillis(J)Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
