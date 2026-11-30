.class Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;
.super Ljava/lang/Object;
.source "ChreDiscoveryProvider.java"

# interfaces
.implements Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/provider/ChreDiscoveryProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChreCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;


# direct methods
.method public static synthetic $r8$lambda$jV63WIAVE76p642EALd4RfscBI0(Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;Landroid/nearby/NearbyDeviceParcelable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->lambda$onMessageFromNanoApp$0(Landroid/nearby/NearbyDeviceParcelable;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)V
    .registers 2

    .line 248
    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Lcom/android/server/nearby/provider/ChreDiscoveryProvider-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;-><init>(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)V

    return-void
.end method

.method private addDataElementsToPresenceDevice(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;Landroid/nearby/PresenceDevice$Builder;)V
    .registers 6

    .line 392
    invoke-virtual {p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->hasValueLength()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->getValueLength()I

    move-result v0

    goto :goto_13

    .line 393
    :cond_b
    invoke-virtual {p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->getValue()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->size()I

    move-result v0

    .line 394
    :goto_13
    invoke-virtual {p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->getKey()I

    move-result v1

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_58

    .line 404
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-static {p0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->-$$Nest$fgetmNearbyConfiguration(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Lcom/android/server/nearby/NearbyConfiguration;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/nearby/NearbyConfiguration;->isTestAppSupported()Z

    move-result p0

    if-eqz p0, :cond_41

    .line 405
    invoke-static {v1}, Landroid/nearby/DataElement;->isTestDeType(I)Z

    move-result p0

    if-eqz p0, :cond_41

    .line 406
    new-instance p0, Landroid/nearby/DataElement;

    .line 408
    invoke-virtual {p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->getValue()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object p1

    invoke-virtual {p1, v2, v0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->substring(II)Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object p1

    invoke-direct {p0, v1, p1}, Landroid/nearby/DataElement;-><init>(I[B)V

    .line 406
    invoke-virtual {p2, p0}, Landroid/nearby/PresenceDevice$Builder;->addExtendedProperty(Landroid/nearby/DataElement;)Landroid/nearby/PresenceDevice$Builder;

    :cond_41
    return-void

    .line 399
    :pswitch_42
    new-instance p0, Landroid/nearby/DataElement;

    .line 401
    invoke-virtual {p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->getValue()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object p1

    invoke-virtual {p1, v2, v0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->substring(II)Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object p1

    invoke-direct {p0, v1, p1}, Landroid/nearby/DataElement;-><init>(I[B)V

    .line 399
    invoke-virtual {p2, p0}, Landroid/nearby/PresenceDevice$Builder;->addExtendedProperty(Landroid/nearby/DataElement;)Landroid/nearby/PresenceDevice$Builder;

    return-void

    nop

    :pswitch_data_58
    .packed-switch 0x9
        :pswitch_42
        :pswitch_42
        :pswitch_42
    .end packed-switch
.end method

.method private synthetic lambda$onMessageFromNanoApp$0(Landroid/nearby/NearbyDeviceParcelable;)V
    .registers 2

    .line 382
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mListener:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;

    invoke-interface {p0, p1}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;->onNearbyDeviceDiscovered(Landroid/nearby/NearbyDeviceParcelable;)V

    return-void
.end method


# virtual methods
.method public onHubReset()V
    .registers 2

    .line 267
    const-string p0, "NearbyService"

    const-string v0, "CHRE reset."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onMessageFromNanoApp(Landroid/hardware/location/NanoAppMessage;)V
    .registers 16

    .line 278
    invoke-virtual {p1}, Landroid/hardware/location/NanoAppMessage;->getNanoAppId()J

    move-result-wide v0

    const-wide v2, 0x476f6f676c001031L    # 1.3057659520462519E36

    cmp-long v0, v0, v2

    const-string v1, "NearbyService"

    if-eqz v0, :cond_15

    .line 279
    const-string p0, "Received message from unknown nano app."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 282
    :cond_15
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    iget-object v0, v0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mListener:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;

    if-nez v0, :cond_21

    .line 283
    const-string p0, "the listener is not set in ChreDiscoveryProvider."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 286
    :cond_21
    invoke-virtual {p1}, Landroid/hardware/location/NanoAppMessage;->getMessageType()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1ba

    .line 289
    :try_start_28
    invoke-virtual {p1}, Landroid/hardware/location/NanoAppMessage;->getMessageBody()[B

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->parseFrom([B)Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;

    move-result-object p1

    .line 290
    invoke-virtual {p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResults;->getResultList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_38
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1ba

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;

    const/4 v2, 0x1

    .line 293
    new-array v3, v2, [B

    const/4 v4, 0x0

    aput-byte v2, v3, v4

    .line 294
    new-array v5, v2, [B

    aput-byte v2, v5, v4

    .line 295
    new-array v6, v2, [B

    aput-byte v2, v6, v4

    .line 296
    new-array v7, v2, [B

    aput-byte v2, v7, v4

    .line 297
    new-array v8, v2, [B

    aput-byte v2, v8, v4

    .line 298
    new-array v9, v2, [B

    aput-byte v2, v9, v4

    .line 299
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->hasPublicCredential()Z

    move-result v10

    if-eqz v10, :cond_9b

    .line 301
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getPublicCredential()Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    move-result-object v5

    .line 302
    invoke-virtual {v5}, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->getSecretId()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/connectivity/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v6

    .line 303
    invoke-virtual {v5}, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->getAuthenticityKey()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/connectivity/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v7

    .line 304
    invoke-virtual {v5}, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->getPublicKey()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/connectivity/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v8

    .line 305
    invoke-virtual {v5}, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->getEncryptedMetadata()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v9

    invoke-virtual {v9}, Landroid/net/connectivity/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v9

    .line 307
    invoke-virtual {v5}, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->getEncryptedMetadataTag()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/connectivity/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v5

    move-object v13, v9

    move-object v9, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v13

    goto :goto_9b

    :catch_97
    move-exception v0

    move-object p0, v0

    goto/16 :goto_1ad

    .line 309
    :cond_9b
    :goto_9b
    new-instance v10, Landroid/nearby/PresenceDevice$Builder;

    .line 311
    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->hashCode()I

    move-result v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11, v3, v5, v8}, Landroid/nearby/PresenceDevice$Builder;-><init>(Ljava/lang/String;[B[B[B)V

    .line 315
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getRssi()I

    move-result v3

    invoke-virtual {v10, v3}, Landroid/nearby/PresenceDevice$Builder;->setRssi(I)Landroid/nearby/PresenceDevice$Builder;

    move-result-object v3

    .line 316
    invoke-virtual {v3, v2}, Landroid/nearby/PresenceDevice$Builder;->addMedium(I)Landroid/nearby/PresenceDevice$Builder;

    move-result-object v10

    .line 319
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getDataElementList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_bc
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_cc

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    .line 320
    invoke-direct {p0, v11, v10}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->addDataElementsToPresenceDevice(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;Landroid/nearby/PresenceDevice$Builder;)V

    goto :goto_bc

    .line 323
    :cond_cc
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->hasBluetoothAddress()Z

    move-result v3

    if-eqz v3, :cond_e4

    .line 324
    new-instance v3, Landroid/nearby/DataElement;

    .line 327
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getBluetoothAddress()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v11

    invoke-virtual {v11}, Landroid/net/connectivity/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v11

    const/16 v12, 0x65

    invoke-direct {v3, v12, v11}, Landroid/nearby/DataElement;-><init>(I[B)V

    .line 324
    invoke-virtual {v10, v3}, Landroid/nearby/PresenceDevice$Builder;->addExtendedProperty(Landroid/nearby/DataElement;)Landroid/nearby/PresenceDevice$Builder;

    .line 330
    :cond_e4
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->hasTxPower()Z

    move-result v3

    if-eqz v3, :cond_fc

    .line 331
    new-instance v3, Landroid/nearby/DataElement;

    .line 334
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getTxPower()I

    move-result v11

    int-to-byte v11, v11

    new-array v12, v2, [B

    aput-byte v11, v12, v4

    const/4 v11, 0x5

    invoke-direct {v3, v11, v12}, Landroid/nearby/DataElement;-><init>(I[B)V

    .line 331
    invoke-virtual {v10, v3}, Landroid/nearby/PresenceDevice$Builder;->addExtendedProperty(Landroid/nearby/DataElement;)Landroid/nearby/PresenceDevice$Builder;

    .line 337
    :cond_fc
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->hasBleServiceData()Z

    move-result v3

    if-eqz v3, :cond_125

    .line 342
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getBleServiceData()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/google/protobuf/ByteString;->byteAt(I)B

    move-result v3

    .line 341
    invoke-static {v3}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v3

    .line 343
    new-instance v11, Landroid/nearby/DataElement;

    .line 346
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getBleServiceData()Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v12

    add-int/2addr v3, v2

    .line 347
    invoke-virtual {v12, v2, v3}, Landroid/net/connectivity/com/google/protobuf/ByteString;->substring(II)Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/connectivity/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v3

    const/16 v12, 0x64

    invoke-direct {v11, v12, v3}, Landroid/nearby/DataElement;-><init>(I[B)V

    .line 343
    invoke-virtual {v10, v11}, Landroid/nearby/PresenceDevice$Builder;->addExtendedProperty(Landroid/nearby/DataElement;)Landroid/nearby/PresenceDevice$Builder;

    .line 350
    :cond_125
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->hasIntent()Z

    move-result v3

    if-eqz v3, :cond_13d

    .line 351
    new-instance v3, Landroid/nearby/DataElement;

    .line 354
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getIntent()I

    move-result v11

    int-to-byte v11, v11

    new-array v12, v2, [B

    aput-byte v11, v12, v4

    const/4 v4, 0x6

    invoke-direct {v3, v4, v12}, Landroid/nearby/DataElement;-><init>(I[B)V

    .line 351
    invoke-virtual {v10, v3}, Landroid/nearby/PresenceDevice$Builder;->addExtendedProperty(Landroid/nearby/DataElement;)Landroid/nearby/PresenceDevice$Builder;

    .line 356
    :cond_13d
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->hasTimestampNs()Z

    move-result v3

    if-eqz v3, :cond_14e

    .line 359
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getTimestampNs()J

    move-result-wide v3

    const-wide/32 v11, 0xf4240

    .line 358
    div-long/2addr v3, v11

    invoke-virtual {v10, v3, v4}, Landroid/nearby/PresenceDevice$Builder;->setDiscoveryTimestampMillis(J)Landroid/nearby/PresenceDevice$Builder;

    .line 361
    :cond_14e
    new-instance v3, Landroid/nearby/PublicCredential$Builder;

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    invoke-direct/range {v3 .. v8}, Landroid/nearby/PublicCredential$Builder;-><init>([B[B[B[B[B)V

    .line 368
    invoke-virtual {v3}, Landroid/nearby/PublicCredential$Builder;->build()Landroid/nearby/PublicCredential;

    move-result-object v3

    .line 370
    new-instance v5, Landroid/nearby/NearbyDeviceParcelable$Builder;

    invoke-direct {v5}, Landroid/nearby/NearbyDeviceParcelable$Builder;-><init>()V

    .line 372
    invoke-static {v4}, Ljava/util/Arrays;->hashCode([B)I

    move-result v4

    int-to-long v6, v4

    invoke-virtual {v5, v6, v7}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setDeviceId(J)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v4

    const/4 v5, 0x2

    .line 373
    invoke-virtual {v4, v5}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setScanType(I)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v4

    .line 374
    invoke-virtual {v4, v2}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setMedium(I)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v2

    .line 375
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getTxPower()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setTxPower(I)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v2

    .line 376
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getRssi()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setRssi(I)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v2

    .line 377
    invoke-virtual {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;->getIntent()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setAction(I)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v0

    .line 378
    invoke-virtual {v0, v3}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setPublicCredential(Landroid/nearby/PublicCredential;)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v0

    .line 379
    invoke-virtual {v10}, Landroid/nearby/PresenceDevice$Builder;->build()Landroid/nearby/PresenceDevice;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setPresenceDevice(Landroid/nearby/PresenceDevice;)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v0

    .line 380
    invoke-virtual {v0, v8}, Landroid/nearby/NearbyDeviceParcelable$Builder;->setEncryptionKeyTag([B)Landroid/nearby/NearbyDeviceParcelable$Builder;

    move-result-object v0

    .line 381
    invoke-virtual {v0}, Landroid/nearby/NearbyDeviceParcelable$Builder;->build()Landroid/nearby/NearbyDeviceParcelable;

    move-result-object v0

    .line 382
    iget-object v2, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    iget-object v2, v2, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;Landroid/nearby/NearbyDeviceParcelable;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_1ab
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_1ab} :catch_97

    goto/16 :goto_38

    .line 385
    :goto_1ad
    const-string p1, "Failed to decode the filter result %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1ba
    return-void
.end method

.method public onNanoAppRestart(J)V
    .registers 3

    .line 273
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "CHRE NanoApp 0x%x restart."

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "NearbyService"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public started(Z)V
    .registers 5

    if-eqz p1, :cond_4d

    .line 253
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    monitor-enter p1

    .line 254
    :try_start_5
    const-string v0, "NearbyService"

    const-string v1, "CHRE communication started"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-static {v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->-$$Nest$fgetmIntentFilter(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Landroid/content/IntentFilter;

    move-result-object v0

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 256
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-static {v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->-$$Nest$fgetmIntentFilter(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Landroid/content/IntentFilter;

    move-result-object v0

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 257
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-static {v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->-$$Nest$fgetmIntentFilter(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Landroid/content/IntentFilter;

    move-result-object v0

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 258
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-static {v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->-$$Nest$fgetmContext(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-static {v1}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->-$$Nest$fgetmScreenBroadcastReceiver(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Landroid/content/BroadcastReceiver;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-static {v2}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->-$$Nest$fgetmIntentFilter(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)Landroid/content/IntentFilter;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 259
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$ChreCallback;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->-$$Nest$fputmChreStarted(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Z)V

    .line 260
    monitor-exit p1

    return-void

    :catchall_4a
    move-exception p0

    monitor-exit p1
    :try_end_4c
    .catchall {:try_start_5 .. :try_end_4c} :catchall_4a

    throw p0

    :cond_4d
    return-void
.end method
