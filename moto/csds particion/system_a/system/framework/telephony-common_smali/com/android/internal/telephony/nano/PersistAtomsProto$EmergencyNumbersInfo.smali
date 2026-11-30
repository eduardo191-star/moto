.class public final Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;
.super Lcom/android/internal/telephony/protobuf/nano/ExtendableMessageNano;
.source "PersistAtomsProto.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo$CallRoute;,
        Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo$Source;,
        Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo$ServiceCategory;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/internal/telephony/protobuf/nano/ExtendableMessageNano<",
        "Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile blacklist _emptyArray:[Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;


# instance fields
.field public blacklist assetVersion:I

.field public blacklist countryIso:Ljava/lang/String;

.field public blacklist isDbVersionIgnored:Z

.field public blacklist mnc:Ljava/lang/String;

.field public blacklist number:Ljava/lang/String;

.field public blacklist otaVersion:I

.field public blacklist route:I

.field public blacklist serviceCategories:[I

.field public blacklist sources:[I

.field public blacklist urns:[Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 8348
    invoke-direct {p0}, Lcom/android/internal/telephony/protobuf/nano/ExtendableMessageNano;-><init>()V

    .line 8349
    invoke-virtual {p0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->clear()Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    return-void
.end method

.method public static blacklist emptyArray()[Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;
    .registers 2

    .line 8307
    sget-object v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->_emptyArray:[Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    if-nez v0, :cond_17

    .line 8308
    sget-object v0, Lcom/android/internal/telephony/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 8310
    :try_start_7
    sget-object v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->_emptyArray:[Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 8311
    new-array v1, v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    sput-object v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->_emptyArray:[Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 8313
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 8315
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->_emptyArray:[Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    return-object v0
.end method

.method public static blacklist parseFrom(Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;)Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8721
    new-instance v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    invoke-direct {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;-><init>()V

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->mergeFrom(Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;)Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist parseFrom([B)Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/protobuf/nano/InvalidProtocolBufferNanoException;
        }
    .end annotation

    .line 8715
    new-instance v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    invoke-direct {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;-><init>()V

    invoke-static {v0, p0}, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->mergeFrom(Lcom/android/internal/telephony/protobuf/nano/MessageNano;[B)Lcom/android/internal/telephony/protobuf/nano/MessageNano;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    return-object p0
.end method


# virtual methods
.method public blacklist clear()Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;
    .registers 3

    const/4 v0, 0x0

    .line 8353
    iput-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->isDbVersionIgnored:Z

    .line 8354
    iput v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->assetVersion:I

    .line 8355
    iput v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->otaVersion:I

    .line 8356
    const-string v1, ""

    iput-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->number:Ljava/lang/String;

    .line 8357
    iput-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->countryIso:Ljava/lang/String;

    .line 8358
    iput-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->mnc:Ljava/lang/String;

    .line 8359
    iput v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->route:I

    .line 8360
    sget-object v0, Lcom/android/internal/telephony/protobuf/nano/WireFormatNano;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    iput-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->urns:[Ljava/lang/String;

    .line 8361
    sget-object v0, Lcom/android/internal/telephony/protobuf/nano/WireFormatNano;->EMPTY_INT_ARRAY:[I

    iput-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->serviceCategories:[I

    .line 8362
    iput-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->sources:[I

    const/4 v0, 0x0

    .line 8363
    iput-object v0, p0, Lcom/android/internal/telephony/protobuf/nano/ExtendableMessageNano;->unknownFieldData:Lcom/android/internal/telephony/protobuf/nano/FieldArray;

    const/4 v0, -0x1

    .line 8364
    iput v0, p0, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected blacklist computeSerializedSize()I
    .registers 8

    .line 8415
    invoke-super {p0}, Lcom/android/internal/telephony/protobuf/nano/ExtendableMessageNano;->computeSerializedSize()I

    move-result v0

    .line 8416
    iget-boolean v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->isDbVersionIgnored:Z

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 8418
    invoke-static {v2, v1}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 8420
    :cond_e
    iget v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->assetVersion:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 8422
    invoke-static {v2, v1}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8424
    :cond_18
    iget v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->otaVersion:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 8426
    invoke-static {v2, v1}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8428
    :cond_22
    iget-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->number:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_34

    const/4 v1, 0x4

    .line 8429
    iget-object v3, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->number:Ljava/lang/String;

    .line 8430
    invoke-static {v1, v3}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 8432
    :cond_34
    iget-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->countryIso:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    const/4 v1, 0x5

    .line 8433
    iget-object v3, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->countryIso:Ljava/lang/String;

    .line 8434
    invoke-static {v1, v3}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 8436
    :cond_44
    iget-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->mnc:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_54

    const/4 v1, 0x6

    .line 8437
    iget-object v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->mnc:Ljava/lang/String;

    .line 8438
    invoke-static {v1, v2}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 8440
    :cond_54
    iget v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->route:I

    if-eqz v1, :cond_5e

    const/4 v2, 0x7

    .line 8442
    invoke-static {v2, v1}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8444
    :cond_5e
    iget-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->urns:[Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_7e

    array-length v1, v1

    if-lez v1, :cond_7e

    move v1, v2

    move v3, v1

    move v4, v3

    .line 8447
    :goto_69
    iget-object v5, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->urns:[Ljava/lang/String;

    array-length v6, v5

    if-ge v1, v6, :cond_7c

    .line 8448
    aget-object v5, v5, v1

    if-eqz v5, :cond_79

    add-int/lit8 v4, v4, 0x1

    .line 8452
    invoke-static {v5}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v3, v5

    :cond_79
    add-int/lit8 v1, v1, 0x1

    goto :goto_69

    :cond_7c
    add-int/2addr v0, v3

    add-int/2addr v0, v4

    .line 8458
    :cond_7e
    iget-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->serviceCategories:[I

    if-eqz v1, :cond_99

    array-length v1, v1

    if-lez v1, :cond_99

    move v1, v2

    move v3, v1

    .line 8460
    :goto_87
    iget-object v4, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->serviceCategories:[I

    array-length v5, v4

    if-ge v1, v5, :cond_96

    .line 8461
    aget v4, v4, v1

    .line 8463
    invoke-static {v4}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->computeInt32SizeNoTag(I)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_87

    :cond_96
    add-int/2addr v0, v3

    .line 8466
    array-length v1, v4

    add-int/2addr v0, v1

    .line 8468
    :cond_99
    iget-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->sources:[I

    if-eqz v1, :cond_b3

    array-length v1, v1

    if-lez v1, :cond_b3

    move v1, v2

    .line 8470
    :goto_a1
    iget-object v3, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->sources:[I

    array-length v4, v3

    if-ge v2, v4, :cond_b0

    .line 8471
    aget v3, v3, v2

    .line 8473
    invoke-static {v3}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->computeInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_a1

    :cond_b0
    add-int/2addr v0, v1

    .line 8476
    array-length p0, v3

    add-int/2addr v0, p0

    :cond_b3
    return v0
.end method

.method public blacklist mergeFrom(Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;)Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8486
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readTag()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    sparse-switch v0, :sswitch_data_1b6

    .line 8491
    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/protobuf/nano/ExtendableMessageNano;->storeUnknownField(Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 8669
    :sswitch_13
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readRawVarint32()I

    move-result v0

    .line 8670
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->pushLimit(I)I

    move-result v0

    .line 8673
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->getPosition()I

    move-result v6

    move v7, v5

    .line 8674
    :goto_20
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->getBytesUntilLimit()I

    move-result v8

    if-lez v8, :cond_38

    .line 8675
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readInt32()I

    move-result v8

    if-eqz v8, :cond_35

    if-eq v8, v4, :cond_35

    if-eq v8, v3, :cond_35

    if-eq v8, v2, :cond_35

    if-eq v8, v1, :cond_35

    goto :goto_20

    :cond_35
    add-int/lit8 v7, v7, 0x1

    goto :goto_20

    :cond_38
    if-eqz v7, :cond_69

    .line 8686
    invoke-virtual {p1, v6}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->rewindToPosition(I)V

    .line 8687
    iget-object v6, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->sources:[I

    if-nez v6, :cond_43

    move v8, v5

    goto :goto_44

    :cond_43
    array-length v8, v6

    :goto_44
    add-int/2addr v7, v8

    .line 8688
    new-array v7, v7, [I

    if-eqz v8, :cond_4c

    .line 8690
    invoke-static {v6, v5, v7, v5, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 8692
    :cond_4c
    :goto_4c
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->getBytesUntilLimit()I

    move-result v5

    if-lez v5, :cond_67

    .line 8693
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readInt32()I

    move-result v5

    if-eqz v5, :cond_61

    if-eq v5, v4, :cond_61

    if-eq v5, v3, :cond_61

    if-eq v5, v2, :cond_61

    if-eq v5, v1, :cond_61

    goto :goto_4c

    :cond_61
    add-int/lit8 v6, v8, 0x1

    .line 8700
    aput v5, v7, v8

    move v8, v6

    goto :goto_4c

    .line 8704
    :cond_67
    iput-object v7, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->sources:[I

    .line 8706
    :cond_69
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->popLimit(I)V

    goto :goto_0

    :sswitch_6d
    const/16 v0, 0x50

    .line 8635
    invoke-static {p1, v0}, Lcom/android/internal/telephony/protobuf/nano/WireFormatNano;->getRepeatedFieldArrayLength(Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;I)I

    move-result v0

    .line 8636
    new-array v6, v0, [I

    move v7, v5

    move v8, v7

    :goto_77
    if-ge v7, v0, :cond_95

    if-eqz v7, :cond_7e

    .line 8640
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readTag()I

    .line 8642
    :cond_7e
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readInt32()I

    move-result v9

    if-eqz v9, :cond_8d

    if-eq v9, v4, :cond_8d

    if-eq v9, v3, :cond_8d

    if-eq v9, v2, :cond_8d

    if-eq v9, v1, :cond_8d

    goto :goto_92

    :cond_8d
    add-int/lit8 v10, v8, 0x1

    .line 8649
    aput v9, v6, v8

    move v8, v10

    :goto_92
    add-int/lit8 v7, v7, 0x1

    goto :goto_77

    :cond_95
    if-eqz v8, :cond_0

    .line 8654
    iget-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->sources:[I

    if-nez v1, :cond_9d

    move v2, v5

    goto :goto_9e

    :cond_9d
    array-length v2, v1

    :goto_9e
    if-nez v2, :cond_a6

    if-ne v8, v0, :cond_a6

    .line 8656
    iput-object v6, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->sources:[I

    goto/16 :goto_0

    :cond_a6
    add-int v0, v2, v8

    .line 8658
    new-array v0, v0, [I

    if-eqz v2, :cond_af

    .line 8660
    invoke-static {v1, v5, v0, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 8662
    :cond_af
    invoke-static {v6, v5, v0, v2, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 8663
    iput-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->sources:[I

    goto/16 :goto_0

    .line 8587
    :sswitch_b6
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readRawVarint32()I

    move-result v0

    .line 8588
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->pushLimit(I)I

    move-result v0

    .line 8591
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->getPosition()I

    move-result v1

    move v2, v5

    .line 8592
    :goto_c3
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->getBytesUntilLimit()I

    move-result v3

    if-lez v3, :cond_d4

    .line 8593
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readInt32()I

    move-result v3

    packed-switch v3, :pswitch_data_1ec

    goto :goto_c3

    :pswitch_d1
    add-int/lit8 v2, v2, 0x1

    goto :goto_c3

    :cond_d4
    if-eqz v2, :cond_fe

    .line 8607
    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->rewindToPosition(I)V

    .line 8608
    iget-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->serviceCategories:[I

    if-nez v1, :cond_df

    move v3, v5

    goto :goto_e0

    :cond_df
    array-length v3, v1

    :goto_e0
    add-int/2addr v2, v3

    .line 8609
    new-array v2, v2, [I

    if-eqz v3, :cond_e8

    .line 8611
    invoke-static {v1, v5, v2, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 8613
    :cond_e8
    :goto_e8
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->getBytesUntilLimit()I

    move-result v1

    if-lez v1, :cond_fc

    .line 8614
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readInt32()I

    move-result v1

    packed-switch v1, :pswitch_data_200

    goto :goto_e8

    :pswitch_f6
    add-int/lit8 v4, v3, 0x1

    .line 8624
    aput v1, v2, v3

    move v3, v4

    goto :goto_e8

    .line 8628
    :cond_fc
    iput-object v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->serviceCategories:[I

    .line 8630
    :cond_fe
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->popLimit(I)V

    goto/16 :goto_0

    :sswitch_103
    const/16 v0, 0x48

    .line 8550
    invoke-static {p1, v0}, Lcom/android/internal/telephony/protobuf/nano/WireFormatNano;->getRepeatedFieldArrayLength(Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;I)I

    move-result v0

    .line 8551
    new-array v1, v0, [I

    move v2, v5

    move v3, v2

    :goto_10d
    if-ge v2, v0, :cond_124

    if-eqz v2, :cond_114

    .line 8555
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readTag()I

    .line 8557
    :cond_114
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readInt32()I

    move-result v4

    packed-switch v4, :pswitch_data_214

    goto :goto_121

    :pswitch_11c
    add-int/lit8 v6, v3, 0x1

    .line 8567
    aput v4, v1, v3

    move v3, v6

    :goto_121
    add-int/lit8 v2, v2, 0x1

    goto :goto_10d

    :cond_124
    if-eqz v3, :cond_0

    .line 8572
    iget-object v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->serviceCategories:[I

    if-nez v2, :cond_12c

    move v4, v5

    goto :goto_12d

    :cond_12c
    array-length v4, v2

    :goto_12d
    if-nez v4, :cond_135

    if-ne v3, v0, :cond_135

    .line 8574
    iput-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->serviceCategories:[I

    goto/16 :goto_0

    :cond_135
    add-int v0, v4, v3

    .line 8576
    new-array v0, v0, [I

    if-eqz v4, :cond_13e

    .line 8578
    invoke-static {v2, v5, v0, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 8580
    :cond_13e
    invoke-static {v1, v5, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 8581
    iput-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->serviceCategories:[I

    goto/16 :goto_0

    :sswitch_145
    const/16 v0, 0x42

    .line 8533
    invoke-static {p1, v0}, Lcom/android/internal/telephony/protobuf/nano/WireFormatNano;->getRepeatedFieldArrayLength(Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;I)I

    move-result v0

    .line 8534
    iget-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->urns:[Ljava/lang/String;

    if-nez v1, :cond_151

    move v2, v5

    goto :goto_152

    :cond_151
    array-length v2, v1

    :goto_152
    add-int/2addr v0, v2

    .line 8535
    new-array v3, v0, [Ljava/lang/String;

    if-eqz v2, :cond_15a

    .line 8537
    invoke-static {v1, v5, v3, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_15a
    :goto_15a
    add-int/lit8 v1, v0, -0x1

    if-ge v2, v1, :cond_16a

    .line 8540
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v2

    .line 8541
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readTag()I

    add-int/lit8 v2, v2, 0x1

    goto :goto_15a

    .line 8544
    :cond_16a
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v2

    .line 8545
    iput-object v3, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->urns:[Ljava/lang/String;

    goto/16 :goto_0

    .line 8521
    :sswitch_174
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readInt32()I

    move-result v0

    if-eqz v0, :cond_180

    if-eq v0, v4, :cond_180

    if-eq v0, v3, :cond_180

    goto/16 :goto_0

    .line 8526
    :cond_180
    iput v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->route:I

    goto/16 :goto_0

    .line 8517
    :sswitch_184
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->mnc:Ljava/lang/String;

    goto/16 :goto_0

    .line 8513
    :sswitch_18c
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->countryIso:Ljava/lang/String;

    goto/16 :goto_0

    .line 8509
    :sswitch_194
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->number:Ljava/lang/String;

    goto/16 :goto_0

    .line 8505
    :sswitch_19c
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readInt32()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->otaVersion:I

    goto/16 :goto_0

    .line 8501
    :sswitch_1a4
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readInt32()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->assetVersion:I

    goto/16 :goto_0

    .line 8497
    :sswitch_1ac
    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->isDbVersionIgnored:Z

    goto/16 :goto_0

    :sswitch_1b4
    return-object p0

    nop

    :sswitch_data_1b6
    .sparse-switch
        0x0 -> :sswitch_1b4
        0x8 -> :sswitch_1ac
        0x10 -> :sswitch_1a4
        0x18 -> :sswitch_19c
        0x22 -> :sswitch_194
        0x2a -> :sswitch_18c
        0x32 -> :sswitch_184
        0x38 -> :sswitch_174
        0x42 -> :sswitch_145
        0x48 -> :sswitch_103
        0x4a -> :sswitch_b6
        0x50 -> :sswitch_6d
        0x52 -> :sswitch_13
    .end sparse-switch

    :pswitch_data_1ec
    .packed-switch 0x0
        :pswitch_d1
        :pswitch_d1
        :pswitch_d1
        :pswitch_d1
        :pswitch_d1
        :pswitch_d1
        :pswitch_d1
        :pswitch_d1
    .end packed-switch

    :pswitch_data_200
    .packed-switch 0x0
        :pswitch_f6
        :pswitch_f6
        :pswitch_f6
        :pswitch_f6
        :pswitch_f6
        :pswitch_f6
        :pswitch_f6
        :pswitch_f6
    .end packed-switch

    :pswitch_data_214
    .packed-switch 0x0
        :pswitch_11c
        :pswitch_11c
        :pswitch_11c
        :pswitch_11c
        :pswitch_11c
        :pswitch_11c
        :pswitch_11c
        :pswitch_11c
    .end packed-switch
.end method

.method public bridge synthetic blacklist mergeFrom(Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;)Lcom/android/internal/telephony/protobuf/nano/MessageNano;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8273
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->mergeFrom(Lcom/android/internal/telephony/protobuf/nano/CodedInputByteBufferNano;)Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;

    move-result-object p0

    return-object p0
.end method

.method public blacklist writeTo(Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8371
    iget-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->isDbVersionIgnored:Z

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 8372
    invoke-virtual {p1, v1, v0}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 8374
    :cond_8
    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->assetVersion:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 8375
    invoke-virtual {p1, v1, v0}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8377
    :cond_10
    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->otaVersion:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 8378
    invoke-virtual {p1, v1, v0}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8380
    :cond_18
    iget-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->number:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    const/4 v0, 0x4

    .line 8381
    iget-object v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->number:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->writeString(ILjava/lang/String;)V

    .line 8383
    :cond_28
    iget-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->countryIso:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    const/4 v0, 0x5

    .line 8384
    iget-object v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->countryIso:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->writeString(ILjava/lang/String;)V

    .line 8386
    :cond_36
    iget-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->mnc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_44

    const/4 v0, 0x6

    .line 8387
    iget-object v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->mnc:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->writeString(ILjava/lang/String;)V

    .line 8389
    :cond_44
    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->route:I

    if-eqz v0, :cond_4c

    const/4 v1, 0x7

    .line 8390
    invoke-virtual {p1, v1, v0}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8392
    :cond_4c
    iget-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->urns:[Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_66

    array-length v0, v0

    if-lez v0, :cond_66

    move v0, v1

    .line 8393
    :goto_55
    iget-object v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->urns:[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_66

    .line 8394
    aget-object v2, v2, v0

    if-eqz v2, :cond_63

    const/16 v3, 0x8

    .line 8396
    invoke-virtual {p1, v3, v2}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->writeString(ILjava/lang/String;)V

    :cond_63
    add-int/lit8 v0, v0, 0x1

    goto :goto_55

    .line 8400
    :cond_66
    iget-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->serviceCategories:[I

    if-eqz v0, :cond_7d

    array-length v0, v0

    if-lez v0, :cond_7d

    move v0, v1

    .line 8401
    :goto_6e
    iget-object v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->serviceCategories:[I

    array-length v3, v2

    if-ge v0, v3, :cond_7d

    const/16 v3, 0x9

    .line 8402
    aget v2, v2, v0

    invoke-virtual {p1, v3, v2}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6e

    .line 8405
    :cond_7d
    iget-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->sources:[I

    if-eqz v0, :cond_93

    array-length v0, v0

    if-lez v0, :cond_93

    .line 8406
    :goto_84
    iget-object v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$EmergencyNumbersInfo;->sources:[I

    array-length v2, v0

    if-ge v1, v2, :cond_93

    const/16 v2, 0xa

    .line 8407
    aget v0, v0, v1

    invoke-virtual {p1, v2, v0}, Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_84

    .line 8410
    :cond_93
    invoke-super {p0, p1}, Lcom/android/internal/telephony/protobuf/nano/ExtendableMessageNano;->writeTo(Lcom/android/internal/telephony/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
