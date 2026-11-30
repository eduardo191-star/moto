.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;
.super Ljava/lang/Object;
.source "MdnsRecordRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ServiceRegistration"
.end annotation


# instance fields
.field public final addressRecords:Ljava/util/List;

.field public final allRecords:Ljava/util/List;

.field public exiting:Z

.field public final hostKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

.field private isProbing:Z

.field private final mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

.field public final ptrRecords:Ljava/util/List;

.field public repliedServiceCount:I

.field public sentPacketCount:I

.field public final serviceInfo:Landroid/net/nsd/NsdServiceInfo;

.field public final serviceKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

.field public final srvRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

.field public final txtRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;


# direct methods
.method public static synthetic $r8$lambda$iLsxBIdhOpWBmbI37uNrVWv7Ufg(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->lambda$getFilteredPtrRecords$1(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$rwqAB-N2kXjdSnCoNwcgnEHHdWc(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->lambda$getFilteredAllRecords$0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisProbing(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->isProbing:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAdvertisingOptions(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    return-object p0
.end method

.method constructor <init>([Ljava/lang/String;Landroid/net/nsd/NsdServiceInfo;IILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 16

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v7, p5

    move-object v8, p6

    .line 423
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;-><init>([Ljava/lang/String;Landroid/net/nsd/NsdServiceInfo;IIZZLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-void
.end method

.method constructor <init>([Ljava/lang/String;Landroid/net/nsd/NsdServiceInfo;IIZZLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 38

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 262
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v2, 0x0

    .line 213
    iput v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->repliedServiceCount:I

    .line 218
    iput v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    .line 263
    iput-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    move-object/from16 v3, p7

    .line 264
    iput-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    .line 273
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->getTtl()Ljava/time/Duration;

    move-result-object v3

    if-eqz v3, :cond_24

    .line 275
    invoke-virtual {v3}, Ljava/time/Duration;->toMillis()J

    move-result-wide v4

    .line 276
    invoke-virtual {v3}, Ljava/time/Duration;->toMillis()J

    move-result-wide v6

    :goto_20
    move-wide v13, v4

    move-wide/from16 v20, v6

    goto :goto_2d

    .line 278
    :cond_24
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->-$$Nest$sfgetDEFAULT_NON_NAME_RECORDS_TTL_MILLIS()J

    move-result-wide v4

    .line 279
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->-$$Nest$sfgetDEFAULT_NAME_RECORDS_TTL_MILLIS()J

    move-result-wide v6

    goto :goto_20

    .line 282
    :goto_2d
    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v26

    const/4 v3, 0x1

    if-nez v26, :cond_46

    const/4 v4, 0x2

    .line 285
    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    const-string v5, "local"

    aput-object v5, v4, v3

    goto :goto_48

    :cond_46
    move-object/from16 v4, p1

    .line 287
    :goto_48
    new-instance v5, Ljava/util/ArrayList;

    const/4 v6, 0x5

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 289
    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v27

    if-nez v27, :cond_5e

    .line 291
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->splitServiceType(Landroid/net/nsd/NsdServiceInfo;)[Ljava/lang/String;

    move-result-object v7

    move-object v9, v7

    goto :goto_5f

    :cond_5e
    const/4 v9, 0x0

    :goto_5f
    if-nez v27, :cond_67

    .line 293
    invoke-static {v1, v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->splitFullyQualifiedName(Landroid/net/nsd/NsdServiceInfo;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    move-object v15, v7

    goto :goto_68

    :cond_67
    const/4 v15, 0x0

    :goto_68
    if-nez v27, :cond_13a

    .line 294
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->-$$Nest$smhasSrvRecord(Landroid/net/nsd/NsdServiceInfo;)Z

    move-result v7

    if-eqz v7, :cond_13a

    .line 296
    new-instance v7, Ljava/util/ArrayList;

    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getSubtypes()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    add-int/2addr v8, v3

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v7, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->ptrRecords:Ljava/util/List;

    .line 297
    new-instance v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    move-object v10, v8

    new-instance v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    move-object v12, v10

    const-wide/16 v10, 0x0

    move-object/from16 v16, v12

    const/4 v12, 0x0

    move-object/from16 v6, v16

    invoke-direct/range {v8 .. v15}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;JZJ[Ljava/lang/String;)V

    move-object/from16 v28, v9

    move-object v9, v8

    move-object/from16 v8, v28

    invoke-direct {v6, v1, v9, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 306
    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getSubtypes()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_a3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 307
    iget-object v9, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->ptrRecords:Ljava/util/List;

    new-instance v10, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    new-instance v11, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    .line 310
    invoke-static {v8, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->constructFullSubtype([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    move-object/from16 v16, v8

    move-object v12, v10

    move-object v8, v11

    const-wide/16 v10, 0x0

    move-object/from16 v17, v12

    const/4 v12, 0x0

    move-object/from16 v25, v4

    move-object v2, v9

    move-object/from16 v4, v17

    move-object v9, v7

    move-object/from16 v7, v16

    invoke-direct/range {v8 .. v15}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;JZJ[Ljava/lang/String;)V

    invoke-direct {v4, v1, v8, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    .line 307
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v8, v7

    move-object/from16 v4, v25

    const/4 v2, 0x0

    goto :goto_a3

    :cond_d8
    move-object/from16 v25, v4

    move-object v7, v8

    .line 318
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    move-object v9, v15

    new-instance v15, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    const/16 v23, 0x0

    .line 325
    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v24

    const-wide/16 v17, 0x0

    const/16 v19, 0x1

    const/16 v22, 0x0

    move-object/from16 v16, v9

    invoke-direct/range {v15 .. v25}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;-><init>([Ljava/lang/String;JZJIII[Ljava/lang/String;)V

    move-object v4, v15

    move-object/from16 v15, v16

    const/4 v6, 0x0

    invoke-direct {v2, v1, v4, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    iput-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->srvRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 329
    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    new-instance v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    .line 337
    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getAttributes()Ljava/util/Map;

    move-result-object v9

    move-object/from16 v10, p8

    .line 336
    invoke-static {v9, v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->attrsToTextEntries(Ljava/util/Map;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Ljava/util/List;

    move-result-object v9

    const-wide/16 v10, 0x0

    const/4 v12, 0x1

    move-object/from16 v28, v15

    move-object v15, v9

    move-object/from16 v9, v28

    invoke-direct/range {v8 .. v15}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;-><init>([Ljava/lang/String;JZJLjava/util/List;)V

    move-object/from16 v16, v9

    invoke-direct {v4, v1, v8, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    iput-object v4, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->txtRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 340
    iget-object v6, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->ptrRecords:Ljava/util/List;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 341
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 342
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 344
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    new-instance v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->-$$Nest$sfgetDNS_SD_SERVICE_TYPE()[Ljava/lang/String;

    move-result-object v9

    const/4 v12, 0x0

    move-object v15, v7

    invoke-direct/range {v8 .. v15}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;JZJ[Ljava/lang/String;)V

    invoke-direct {v2, v1, v8, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    goto :goto_147

    :cond_13a
    move-object/from16 v25, v4

    move-object/from16 v16, v15

    .line 354
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->ptrRecords:Ljava/util/List;

    const/4 v2, 0x0

    .line 355
    iput-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->srvRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 356
    iput-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->txtRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    :goto_147
    if-nez v26, :cond_194

    .line 360
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->addressRecords:Ljava/util/List;

    .line 361
    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_160
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18a

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Ljava/net/InetAddress;

    .line 362
    iget-object v12, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->addressRecords:Ljava/util/List;

    new-instance v13, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    move-object v4, v5

    const-wide/16 v5, 0x0

    const/4 v7, 0x1

    move-object v14, v2

    move-object v2, v4

    move-wide/from16 v8, v20

    move-object/from16 v4, v25

    invoke-direct/range {v3 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;-><init>([Ljava/lang/String;JZJLjava/net/InetAddress;)V

    const/4 v6, 0x0

    invoke-direct {v13, v1, v3, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v5, v2

    move-object v2, v14

    goto :goto_160

    :cond_18a
    move-object v14, v2

    move-object v2, v5

    move-wide/from16 v8, v20

    .line 371
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->addressRecords:Ljava/util/List;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_19c

    :cond_194
    move-object v14, v2

    move-object v2, v5

    move-wide/from16 v8, v20

    .line 373
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->addressRecords:Ljava/util/List;

    .line 376
    :goto_19c
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->-$$Nest$smhasKeyRecord(Landroid/net/nsd/NsdServiceInfo;)Z

    move-result v11

    if-eqz v11, :cond_1be

    if-nez v27, :cond_1be

    .line 378
    new-instance v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    const/4 v7, 0x1

    .line 385
    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getPublicKey()[B

    move-result-object v10

    const-wide/16 v5, 0x0

    move-object/from16 v4, v16

    invoke-direct/range {v3 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;-><init>([Ljava/lang/String;JZJ[B)V

    const/4 v6, 0x0

    invoke-direct {v12, v1, v3, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    iput-object v12, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 387
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c0

    .line 389
    :cond_1be
    iput-object v14, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    :goto_1c0
    if-eqz v11, :cond_1de

    if-nez v26, :cond_1de

    .line 392
    new-instance v11, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    const/4 v7, 0x1

    .line 399
    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getPublicKey()[B

    move-result-object v10

    const-wide/16 v5, 0x0

    move-object/from16 v4, v25

    invoke-direct/range {v3 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;-><init>([Ljava/lang/String;JZJ[B)V

    const/4 v6, 0x0

    invoke-direct {v11, v1, v3, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V

    iput-object v11, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->hostKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 401
    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e0

    .line 403
    :cond_1de
    iput-object v14, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->hostKeyRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    .line 406
    :goto_1e0
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->allRecords:Ljava/util/List;

    move/from16 v1, p3

    .line 407
    iput v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->repliedServiceCount:I

    move/from16 v1, p4

    .line 408
    iput v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    move/from16 v1, p6

    .line 409
    iput-boolean v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->isProbing:Z

    move/from16 v1, p5

    .line 410
    iput-boolean v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->exiting:Z

    return-void
.end method

.method private synthetic lambda$getFilteredAllRecords$0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z
    .registers 2

    .line 242
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->skipSubtypeAnnouncements()Z

    move-result p0

    if-eqz p0, :cond_11

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->-$$Nest$smisSubtypePtrRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    return p0

    :cond_11
    :goto_11
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$getFilteredPtrRecords$1(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z
    .registers 2

    .line 251
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->skipSubtypeAnnouncements()Z

    move-result p0

    if-eqz p0, :cond_11

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->-$$Nest$smisSubtypePtrRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    return p0

    :cond_11
    :goto_11
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method getFilteredAllRecords()Ljava/util/List;
    .registers 3

    .line 241
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->allRecords:Ljava/util/List;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->filter(Ljava/util/Collection;Ljava/util/function/Predicate;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method getFilteredPtrRecords()Ljava/util/List;
    .registers 3

    .line 250
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->ptrRecords:Ljava/util/List;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->filter(Ljava/util/Collection;Ljava/util/function/Predicate;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method isActive()Z
    .registers 2

    .line 432
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->exiting:Z

    if-nez v0, :cond_e

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->isOffloadOnly()Z

    move-result p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method setProbing(Z)V
    .registers 2

    .line 428
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->isProbing:Z

    return-void
.end method

.method withSubtypes(Ljava/util/Set;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;
    .registers 12

    .line 230
    new-instance v2, Landroid/net/nsd/NsdServiceInfo;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v2, v0}, Landroid/net/nsd/NsdServiceInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;)V

    .line 231
    invoke-virtual {v2, p1}, Landroid/net/nsd/NsdServiceInfo;->setSubtypes(Ljava/util/Set;)V

    .line 232
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->srvRecord:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServiceHost()[Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->repliedServiceCount:I

    iget v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->sentPacketCount:I

    iget-boolean v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->exiting:Z

    iget-boolean v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->isProbing:Z

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;-><init>([Ljava/lang/String;Landroid/net/nsd/NsdServiceInfo;IIZZLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-object v0
.end method
