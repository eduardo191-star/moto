.class public abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;
.super Ljava/lang/Object;
.source "MdnsUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;
    }
.end annotation


# direct methods
.method public static synthetic $r8$lambda$-8FtEhExM5bBL3VBMAnjQu2Ad00(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 410
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$pySZgoWz1bXfl9WYiWzrar5Cbi0(Ljava/util/List;Ljava/lang/String;)Z
    .registers 3

    .line 409
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/List;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public static attrsToTextEntries(Ljava/util/Map;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Ljava/util/List;
    .registers 5

    .line 577
    new-instance v0, Ljava/util/ArrayList;

    .line 578
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v1

    if-nez v1, :cond_a

    const/4 v1, 0x1

    goto :goto_e

    :cond_a
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v1

    :goto_e
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 579
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->avoidAdvertisingEmptyTxtRecords()Z

    move-result p1

    if-eqz p1, :cond_2a

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p1

    if-nez p1, :cond_2a

    .line 582
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    const-string p1, ""

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->VALUE_NONE:[B

    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;-><init>(Ljava/lang/String;[B)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 586
    :cond_2a
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_32
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_53

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 587
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-direct {v1, v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;-><init>(Ljava/lang/String;[B)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_32

    :cond_53
    return-object v0
.end method

.method public static buildMdnsServiceInfoFromResponse(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;[Ljava/lang/String;JLandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;
    .registers 22

    .line 340
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasServiceRecord()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    .line 341
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServiceHost()[Ljava/lang/String;

    move-result-object v0

    .line 342
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServicePort()I

    move-result v2

    move-object v7, v0

    :goto_18
    move v8, v2

    goto :goto_1d

    :cond_1a
    const/4 v2, 0x0

    move-object v7, v1

    goto :goto_18

    .line 345
    :goto_1d
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 346
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 347
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasInet4AddressRecord()Z

    move-result v0

    if-eqz v0, :cond_51

    .line 348
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getInet4AddressRecords()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    .line 349
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->getInet4Address()Ljava/net/Inet4Address;

    move-result-object v2

    if-nez v2, :cond_49

    move-object v2, v1

    goto :goto_4d

    .line 350
    :cond_49
    invoke-virtual {v2}, Ljava/net/Inet4Address;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    :goto_4d
    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_35

    .line 353
    :cond_51
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasInet6AddressRecord()Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 354
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getInet6AddressRecords()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    .line 355
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->getInet6Address()Ljava/net/Inet6Address;

    move-result-object v2

    if-nez v2, :cond_73

    move-object v2, v1

    goto :goto_77

    .line 356
    :cond_73
    invoke-virtual {v2}, Ljava/net/Inet6Address;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    :goto_77
    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    .line 359
    :cond_7b
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_b8

    .line 365
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasTextRecord()Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 366
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getTextRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->getEntries()Ljava/util/List;

    move-result-object v1

    :cond_8f
    move-object v11, v1

    .line 368
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    .line 370
    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    .line 373
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getSubtypes()Ljava/util/List;

    move-result-object v6

    .line 379
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getInterfaceIndex()I

    move-result v12

    .line 380
    invoke-virtual/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getNetwork()Landroid/net/Network;

    move-result-object v13

    move-object/from16 v1, p0

    move-wide/from16 v14, p2

    .line 381
    invoke-virtual {v1, v14, v15}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getMinRemainingTtl(J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/time/Instant;->plusMillis(J)Ljava/time/Instant;

    move-result-object v14

    .line 382
    invoke-virtual/range {p4 .. p4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getCreationCapabilitiesBits()J

    move-result-wide v15

    move-object/from16 v5, p1

    invoke-direct/range {v3 .. v16}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/util/List;[Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/util/List;ILandroid/net/Network;Ljava/time/Instant;J)V

    return-object v3

    .line 361
    :cond_b8
    const-string v0, "mDNS response must have non-null service instance name"

    invoke-static {v0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static checkAllPacketsWithSameAddress(Ljava/util/List;)Z
    .registers 5

    .line 313
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const/4 v0, 0x0

    .line 318
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/DatagramPacket;

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getSocketAddress()Ljava/net/SocketAddress;

    move-result-object v2

    check-cast v2, Ljava/net/InetSocketAddress;

    invoke-virtual {v2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    .line 319
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/DatagramPacket;

    .line 320
    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getSocketAddress()Ljava/net/SocketAddress;

    move-result-object v3

    check-cast v3, Ljava/net/InetSocketAddress;

    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    return v0

    :cond_3a
    return v1
.end method

.method public static constructFullSubtype([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 294
    const-string v0, "_sub"

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    const-class v0, Ljava/lang/String;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->prependArray(Ljava/lang/Class;[Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static convertNsdServiceInfoToMdnsResponse(Landroid/net/nsd/NsdServiceInfo;ZLandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;JLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;
    .registers 27

    .line 459
    invoke-virtual/range {p0 .. p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_fe

    .line 460
    invoke-virtual/range {p0 .. p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_fe

    .line 468
    invoke-virtual/range {p0 .. p0}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 469
    invoke-virtual/range {p0 .. p0}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\."

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    :cond_25
    move-object v12, v1

    .line 472
    invoke-static/range {p0 .. p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->splitServiceType(Landroid/net/nsd/NsdServiceInfo;)[Ljava/lang/String;

    move-result-object v1

    move-object/from16 v13, p0

    .line 474
    invoke-static {v13, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->splitFullyQualifiedName(Landroid/net/nsd/NsdServiceInfo;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 476
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 477
    invoke-virtual/range {p2 .. p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getInterfaceIndex()I

    move-result v6

    invoke-virtual/range {p2 .. p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getNetwork()Landroid/net/Network;

    move-result-object v7

    move-object v5, v3

    move-wide/from16 v3, p3

    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;-><init>(J[Ljava/lang/String;ILandroid/net/Network;)V

    move-object v14, v2

    move-object v3, v5

    if-eqz p1, :cond_48

    const-wide/16 v4, 0x0

    :goto_46
    move-wide v7, v4

    goto :goto_4e

    :cond_48
    const-wide v4, 0xffffffffL

    goto :goto_46

    .line 485
    :goto_4e
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    const/4 v4, 0x1

    move-wide v5, v7

    move-object v7, v3

    move-wide/from16 v2, p3

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;JZJ[Ljava/lang/String;)V

    move-object v3, v7

    move-wide v7, v5

    invoke-virtual {v14, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->addPointerRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;)Z

    .line 492
    invoke-virtual {v13}, Landroid/net/nsd/NsdServiceInfo;->getSubtypes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_65
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_85

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 493
    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    .line 494
    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->constructFullSubtype([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x1

    move-object v9, v3

    move-object v3, v2

    move-object v2, v4

    move-wide/from16 v4, p3

    invoke-direct/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;JZJ[Ljava/lang/String;)V

    move-object v3, v9

    .line 493
    invoke-virtual {v14, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->addPointerRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;)Z

    goto :goto_65

    .line 501
    :cond_85
    invoke-virtual {v13}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_9f

    const/4 v0, 0x2

    .line 504
    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v13}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "local"

    aput-object v2, v0, v1

    goto :goto_a1

    .line 505
    :cond_9f
    new-array v0, v1, [Ljava/lang/String;

    .line 507
    :goto_a1
    array-length v1, v0

    if-lez v1, :cond_fc

    .line 508
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    const/4 v10, 0x0

    .line 513
    invoke-virtual {v13}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v11

    const/4 v6, 0x1

    const/4 v9, 0x0

    move-wide/from16 v4, p3

    invoke-direct/range {v2 .. v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;-><init>([Ljava/lang/String;JZJIII[Ljava/lang/String;)V

    .line 515
    invoke-virtual {v14, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->setServiceRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;)Z

    .line 517
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    .line 522
    invoke-virtual {v13}, Landroid/net/nsd/NsdServiceInfo;->getAttributes()Ljava/util/Map;

    move-result-object v1

    move-object/from16 v4, p5

    .line 521
    invoke-static {v1, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->attrsToTextEntries(Ljava/util/Map;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Ljava/util/List;

    move-result-object v9

    move-wide/from16 v4, p3

    invoke-direct/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;-><init>([Ljava/lang/String;JZJLjava/util/List;)V

    .line 523
    invoke-virtual {v14, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->setTextRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;)Z

    .line 525
    invoke-virtual {v13}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_fc

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Ljava/net/InetAddress;

    .line 526
    new-instance v13, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    const/16 v17, 0x1

    move-wide/from16 v15, p3

    move-wide/from16 v18, v7

    move-object v2, v14

    move-object v14, v0

    invoke-direct/range {v13 .. v20}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;-><init>([Ljava/lang/String;JZJLjava/net/InetAddress;)V

    move-object/from16 v0, v20

    .line 531
    instance-of v0, v0, Ljava/net/Inet6Address;

    if-eqz v0, :cond_f6

    .line 532
    invoke-virtual {v2, v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->addInet6AddressRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;)Z

    goto :goto_f9

    .line 534
    :cond_f6
    invoke-virtual {v2, v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->addInet4AddressRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;)Z

    :goto_f9
    move-object v0, v14

    move-object v14, v2

    goto :goto_d1

    :cond_fc
    move-object v2, v14

    return-object v2

    :cond_fe
    return-object v1
.end method

.method public static createOffloadServiceInfoFromDiscoveryOffload(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;J)Landroid/net/nsd/OffloadServiceInfo;
    .registers 11

    .line 432
    new-instance v0, Landroid/net/nsd/OffloadServiceInfo;

    new-instance v1, Landroid/net/nsd/OffloadServiceInfo$Key;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceType:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroid/net/nsd/OffloadServiceInfo$Key;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->subtypes:Ljava/util/List;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->hostname:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-wide v6, p1

    invoke-direct/range {v0 .. v7}, Landroid/net/nsd/OffloadServiceInfo;-><init>(Landroid/net/nsd/OffloadServiceInfo$Key;Ljava/util/List;Ljava/lang/String;[BIJ)V

    return-object v0
.end method

.method public static createQueryDatagramPackets([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/net/InetSocketAddress;)Ljava/util/List;
    .registers 8

    .line 263
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_5
    if-eqz p1, :cond_27

    .line 267
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->writePossibleMdnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)Landroid/util/Pair;

    move-result-object p1

    .line 268
    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    .line 269
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v2, 0x0

    .line 270
    invoke-static {p0, v2, p1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 271
    new-instance v3, Ljava/net/DatagramPacket;

    array-length v4, p1

    invoke-direct {v3, p1, v2, v4, p2}, Ljava/net/DatagramPacket;-><init>([BIILjava/net/SocketAddress;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object p1, v1

    goto :goto_5

    :cond_27
    return-object v0
.end method

.method public static createRawDnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)[B
    .registers 3

    .line 175
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;-><init>([B)V

    .line 176
    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->writeMdnsPacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)V

    .line 178
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getWritePosition()I

    move-result p1

    const/4 v0, 0x0

    .line 179
    invoke-static {p0, v0, p1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static isAnyNetworkMatched(Landroid/net/Network;Ljava/util/Set;)Z
    .registers 2

    if-nez p0, :cond_9

    .line 119
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 121
    :cond_9
    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isNetworkMatched(Landroid/net/Network;Landroid/net/Network;)Z
    .registers 2

    if-eqz p0, :cond_b

    .line 112
    invoke-virtual {p0, p1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method public static isRecordRenewalNeeded(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;J)Z
    .registers 7

    .line 283
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1b

    .line 284
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getRemainingTTL(J)J

    move-result-wide p1

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getTtl()J

    move-result-wide v0

    const-wide/16 v2, 0x2

    div-long/2addr v0, v2

    cmp-long p0, p1, v0

    if-gtz p0, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method public static newSet()Ljava/util/Set;
    .registers 1

    .line 102
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    return-object v0
.end method

.method public static responseMatchesInstanceNameAndSubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Ljava/lang/String;Ljava/util/Collection;)Z
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_11

    .line 401
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_11

    :cond_f
    move p1, v1

    goto :goto_12

    :cond_11
    :goto_11
    move p1, v0

    .line 405
    :goto_12
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getSubtypes()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_1b

    .line 406
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_1f

    :cond_1b
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getSubtypes()Ljava/util/List;

    move-result-object p0

    .line 407
    :goto_1f
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v2

    if-eqz v2, :cond_33

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;)V

    .line 408
    invoke-static {p2, v2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/Collection;Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_31

    goto :goto_33

    :cond_31
    move p0, v1

    goto :goto_34

    :cond_33
    :goto_33
    move p0, v0

    :goto_34
    if-eqz p1, :cond_39

    if-eqz p0, :cond_39

    return v0

    :cond_39
    return v1
.end method

.method public static splitFullyQualifiedName(Landroid/net/nsd/NsdServiceInfo;[Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 566
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 565
    const-class v0, Ljava/lang/String;

    invoke-static {v0, p1, p0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->prependArray(Ljava/lang/Class;[Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static splitServiceType(Landroid/net/nsd/NsdServiceInfo;)[Ljava/lang/String;
    .registers 3

    .line 551
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\."

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 552
    const-string v0, "local"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    invoke-static {v1, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->appendArray(Ljava/lang/Class;[Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static truncateServiceName(Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 130
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v1, p1, 0x4

    if-gt v0, v1, :cond_9

    return-object p0

    .line 132
    :cond_9
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 133
    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v1

    .line 134
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 138
    invoke-static {p0}, Ljava/nio/CharBuffer;->wrap(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;

    move-result-object p0

    const/4 v2, 0x1

    invoke-virtual {v1, p0, p1, v2}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;Z)Ljava/nio/charset/CoderResult;

    .line 139
    new-instance p0, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    invoke-direct {p0, v1, v2, p1, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object p0
.end method

.method public static typeEqualsOrIsSubtype([Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 5

    .line 91
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_20

    array-length v0, p1

    array-length v2, p0

    add-int/lit8 v2, v2, 0x2

    if-ne v0, v2, :cond_1e

    aget-object v0, p1, v1

    const-string v2, "_sub"

    .line 93
    invoke-static {v0, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 94
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->labelsAreSuffix([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1e

    goto :goto_20

    :cond_1e
    const/4 p0, 0x0

    return p0

    :cond_20
    :goto_20
    return v1
.end method

.method public static writeMdnsPacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)V
    .registers 6

    .line 147
    iget v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->transactionId:I

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 148
    iget v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->flags:I

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 149
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 150
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 151
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->authorityRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 152
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->additionalRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 154
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 156
    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->writeHeaderFields(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V

    goto :goto_34

    .line 158
    :cond_44
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 159
    invoke-virtual {v1, p0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->write(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;J)V

    goto :goto_4a

    .line 161
    :cond_5c
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->authorityRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_62
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_72

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 162
    invoke-virtual {v1, p0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->write(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;J)V

    goto :goto_62

    .line 164
    :cond_72
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->additionalRecords:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_78
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_88

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 165
    invoke-virtual {v0, p0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->write(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;J)V

    goto :goto_78

    :cond_88
    return-void
.end method

.method private static writePossibleMdnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)Landroid/util/Pair;
    .registers 14

    .line 198
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;-><init>([B)V

    .line 199
    iget p0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->transactionId:I

    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 201
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getWritePosition()I

    move-result p0

    const/4 v2, 0x0

    .line 202
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 203
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 204
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 205
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 206
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 210
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getWritePosition()I

    move-result v3

    .line 212
    :try_start_22
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_28} :catch_65

    move v4, v2

    :goto_29
    :try_start_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_42

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 214
    invoke-virtual {v5, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->writeHeaderFields(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V

    add-int/lit8 v4, v4, 0x1

    .line 216
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getWritePosition()I

    move-result v3

    goto :goto_29

    :catch_3f
    move-exception v0

    move v5, v2

    goto :goto_68

    .line 218
    :cond_42
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_48} :catch_3f

    move v5, v2

    :goto_49
    :try_start_49
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_63

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    const-wide/16 v7, 0x0

    .line 219
    invoke-virtual {v6, v1, v7, v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->write(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;J)V

    add-int/lit8 v5, v5, 0x1

    .line 221
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getWritePosition()I

    move-result v3
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_60} :catch_61

    goto :goto_49

    :catch_61
    move-exception v0

    goto :goto_68

    :cond_63
    const/4 v0, 0x0

    goto :goto_93

    :catch_65
    move-exception v0

    move v4, v2

    move v5, v4

    :goto_68
    if-nez v4, :cond_6e

    if-eqz v5, :cond_6d

    goto :goto_6e

    .line 228
    :cond_6d
    throw v0

    .line 232
    :cond_6e
    :goto_6e
    invoke-virtual {v1, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->rewind(I)V

    .line 233
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->clearRewind()V

    .line 235
    new-instance v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    iget v7, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->flags:I

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    .line 237
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .line 236
    invoke-interface {v0, v4, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v8

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    .line 239
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .line 238
    invoke-interface {v0, v5, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v9

    .line 240
    sget-object v10, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    move-object v11, v10

    .line 241
    invoke-direct/range {v6 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;-><init>(ILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    move-object v0, v6

    .line 244
    :goto_93
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->getWritePosition()I

    move-result v3

    .line 245
    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->rewind(I)V

    .line 246
    iget p0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->flags:I

    if-nez v0, :cond_9f

    goto :goto_a1

    :cond_9f
    const/16 v2, 0x200

    :goto_a1
    or-int/2addr p0, v2

    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 247
    invoke-virtual {v1, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 248
    invoke-virtual {v1, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 249
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->unrewind()V

    .line 251
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method
