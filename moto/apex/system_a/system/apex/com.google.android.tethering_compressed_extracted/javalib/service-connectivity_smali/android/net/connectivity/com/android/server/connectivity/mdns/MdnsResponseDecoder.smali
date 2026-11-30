.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;
.super Ljava/lang/Object;
.source "MdnsResponseDecoder.java"


# instance fields
.field private final clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

.field private final serviceType:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;[Ljava/lang/String;)V
    .registers 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 47
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->serviceType:[Ljava/lang/String;

    return-void
.end method

.method private static assignInetRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;)Z
    .registers 3

    .line 278
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->getInet4Address()Ljava/net/Inet4Address;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 279
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->addInet4AddressRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;)Z

    move-result p0

    return p0

    .line 280
    :cond_b
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->getInet6Address()Ljava/net/Inet6Address;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 281
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->addInet6AddressRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;)Z

    move-result p0

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static findResponseWithPointer(Ljava/util/List;[Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;
    .registers 4

    if-eqz p0, :cond_1d

    .line 53
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 54
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceName()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-object v0

    :cond_1d
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findResponsesWithHostName(Ljava/util/List;[Ljava/lang/String;)Ljava/util/List;
    .registers 6

    if-eqz p0, :cond_40

    .line 288
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_40

    .line 293
    :cond_9
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_e
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 294
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    move-result-object v3

    if-nez v3, :cond_21

    goto :goto_e

    .line 298
    :cond_21
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServiceHost()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    if-nez v1, :cond_36

    .line 300
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 302
    :cond_36
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_3a
    if-nez v1, :cond_3f

    .line 305
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    :cond_3f
    return-object v1

    .line 289
    :cond_40
    :goto_40
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method public static parseResponse([BILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;
    .registers 7

    .line 91
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;-><init>([BILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    .line 95
    :try_start_5
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result p0

    .line 96
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result p1

    const p2, 0xf80f

    and-int/2addr p2, p1

    const v1, 0x8000

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p2, v1, :cond_2e

    .line 102
    invoke-static {v0, p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->parseRecordsSection(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;II)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    move-result-object p0

    .line 103
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p1, v3, :cond_25

    return-object p0

    .line 104
    :cond_25
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const-string p1, "Response has no answers"

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 98
    :cond_2e
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const-string p1, "Not a response"

    invoke-direct {p0, v3, p1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p0
    :try_end_36
    .catch Ljava/io/EOFException; {:try_start_5 .. :try_end_36} :catch_36

    :catch_36
    move-exception p0

    .line 110
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/16 p2, 0xc

    const-string v0, "Reached the end of the mDNS response unexpectedly."

    invoke-direct {p1, p2, v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method public augmentResponses(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/util/Collection;ILandroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/util/Pair;
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    .line 135
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    .line 136
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iget-object v5, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v4, v5

    iget-object v5, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->authorityRecords:Ljava/util/List;

    .line 137
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v4, v5

    iget-object v5, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->additionalRecords:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v4, v5

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 138
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 139
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->authorityRecords:Ljava/util/List;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 140
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->additionalRecords:Ljava/util/List;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 142
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->newSet()Ljava/util/Set;

    move-result-object v1

    .line 143
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface/range {p2 .. p2}, Ljava/util/Collection;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 144
    new-instance v5, Landroid/util/ArrayMap;

    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    .line 145
    invoke-interface/range {p2 .. p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_63

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 146
    new-instance v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-direct {v8, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    .line 147
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 148
    invoke-virtual {v5, v8, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4b

    .line 174
    :cond_63
    iget-object v6, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v8

    .line 175
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v13, 0x0

    move v7, v13

    :goto_6f
    if-ge v7, v6, :cond_b3

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v14, v7, 0x1

    check-cast v10, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 176
    instance-of v7, v10, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    if-eqz v7, :cond_b1

    .line 177
    invoke-virtual {v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v7

    .line 178
    iget-object v11, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->serviceType:[Ljava/lang/String;

    if-eqz v11, :cond_8b

    invoke-static {v11, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->typeEqualsOrIsSubtype([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b1

    .line 180
    :cond_8b
    move-object v15, v10

    check-cast v15, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    .line 184
    invoke-virtual {v15}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->getPointer()[Ljava/lang/String;

    move-result-object v7

    .line 183
    invoke-static {v4, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->findResponseWithPointer(Ljava/util/List;[Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    move-result-object v7

    if-nez v7, :cond_a8

    .line 186
    new-instance v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-virtual {v15}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->getPointer()[Ljava/lang/String;

    move-result-object v10

    move/from16 v11, p3

    move-object/from16 v12, p4

    invoke-direct/range {v7 .. v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;-><init>(J[Ljava/lang/String;ILandroid/net/Network;)V

    .line 188
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 190
    :cond_a8
    invoke-virtual {v7, v15}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->addPointerRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;)Z

    move-result v10

    if-eqz v10, :cond_b1

    .line 191
    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_b1
    move v7, v14

    goto :goto_6f

    .line 198
    :cond_b3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    move v6, v13

    :cond_b8
    :goto_b8
    if-ge v6, v0, :cond_f9

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 199
    instance-of v8, v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    if-eqz v8, :cond_df

    .line 200
    check-cast v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    .line 201
    invoke-virtual {v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->findResponseWithPointer(Ljava/util/List;[Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    move-result-object v8

    if-eqz v8, :cond_b8

    .line 202
    invoke-virtual {v8, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->setServiceRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;)Z

    move-result v7

    if-eqz v7, :cond_b8

    .line 203
    invoke-virtual {v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->dropUnmatchedAddressRecords()Z

    .line 204
    invoke-interface {v1, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b8

    .line 206
    :cond_df
    instance-of v8, v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    if-eqz v8, :cond_b8

    .line 207
    check-cast v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    .line 208
    invoke-virtual {v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->findResponseWithPointer(Ljava/util/List;[Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    move-result-object v8

    if-eqz v8, :cond_b8

    .line 209
    invoke-virtual {v8, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->setTextRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;)Z

    move-result v7

    if-eqz v7, :cond_b8

    .line 210
    invoke-interface {v1, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b8

    .line 217
    :cond_f9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 218
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    move v7, v13

    :cond_103
    if-ge v7, v6, :cond_152

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 219
    instance-of v9, v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    if-eqz v9, :cond_103

    .line 220
    check-cast v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    .line 221
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 223
    invoke-virtual {v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->findResponsesWithHostName(Ljava/util/List;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    .line 224
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_122
    :goto_122
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_103

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 234
    invoke-virtual {v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getCacheFlush()Z

    move-result v11

    if-eqz v11, :cond_122

    .line 235
    iget-boolean v11, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsCacheFlushPerAddressTypeEnabled:Z

    if-eqz v11, :cond_13f

    .line 236
    invoke-virtual {v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getType()I

    move-result v11

    const/4 v12, 0x1

    if-ne v11, v12, :cond_142

    .line 237
    :cond_13f
    invoke-virtual {v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->clearInet4AddressRecords()V

    .line 239
    :cond_142
    iget-boolean v11, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsCacheFlushPerAddressTypeEnabled:Z

    if-eqz v11, :cond_14e

    .line 240
    invoke-virtual {v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getType()I

    move-result v11

    const/16 v12, 0x1c

    if-ne v11, v12, :cond_122

    .line 241
    :cond_14e
    invoke-virtual {v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->clearInet6AddressRecords()V

    goto :goto_122

    .line 249
    :cond_152
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, v13

    :cond_157
    if-ge v3, v2, :cond_191

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v3, v3, 0x1

    check-cast v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    .line 251
    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->findResponsesWithHostName(Ljava/util/List;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 252
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_16d
    :goto_16d
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_157

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 253
    invoke-static {v8, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->assignInetRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;)Z

    move-result v9

    if-eqz v9, :cond_16d

    .line 254
    invoke-virtual {v5, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    if-eqz v9, :cond_18d

    .line 256
    invoke-virtual {v9, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasIdenticalRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;)Z

    move-result v9

    if-nez v9, :cond_16d

    .line 257
    :cond_18d
    invoke-interface {v1, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_16d

    .line 265
    :cond_191
    :goto_191
    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v0

    if-ge v13, v0, :cond_1b3

    .line 266
    invoke-virtual {v5, v13}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 267
    invoke-virtual {v5, v13}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 268
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getNumRecords()I

    move-result v3

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getNumRecords()I

    move-result v2

    if-eq v3, v2, :cond_1b0

    .line 269
    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1b0
    add-int/lit8 v13, v13, 0x1

    goto :goto_191

    .line 273
    :cond_1b3
    invoke-static {v1, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method
