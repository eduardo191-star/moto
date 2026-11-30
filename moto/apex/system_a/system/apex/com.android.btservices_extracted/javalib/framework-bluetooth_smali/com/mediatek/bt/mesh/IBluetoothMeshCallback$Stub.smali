.class public abstract Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;
.super Landroid/os/Binder;
.source "IBluetoothMeshCallback.java"

# interfaces
.implements Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_onAdvReport:I = 0x5

.field static final blacklist TRANSACTION_onBearerGattStatus:I = 0x13

.field static final blacklist TRANSACTION_onConfigReset:I = 0x2

.field static final blacklist TRANSACTION_onEvtErrorCode:I = 0x14

.field static final blacklist TRANSACTION_onFriendShipStatus:I = 0x3

.field static final blacklist TRANSACTION_onHeartbeat:I = 0x12

.field static final blacklist TRANSACTION_onIvUpdate:I = 0xf

.field static final blacklist TRANSACTION_onKeyRefresh:I = 0xe

.field static final blacklist TRANSACTION_onMeshEnabled:I = 0x1

.field static final blacklist TRANSACTION_onMsgHandler:I = 0x16

.field static final blacklist TRANSACTION_onOtaEvent:I = 0x4

.field static final blacklist TRANSACTION_onOtaMsgHandler:I = 0x15

.field static final blacklist TRANSACTION_onProvCapabilities:I = 0x8

.field static final blacklist TRANSACTION_onProvDone:I = 0xd

.field static final blacklist TRANSACTION_onProvFactor:I = 0x11

.field static final blacklist TRANSACTION_onProvScanComplete:I = 0x6

.field static final blacklist TRANSACTION_onProvShowOobAuthValue:I = 0xc

.field static final blacklist TRANSACTION_onProvShowOobPublicKey:I = 0xb

.field static final blacklist TRANSACTION_onPublishTimeoutCallback:I = 0x17

.field static final blacklist TRANSACTION_onRequestOobAuthValue:I = 0xa

.field static final blacklist TRANSACTION_onRequestOobPublicKey:I = 0x9

.field static final blacklist TRANSACTION_onScanUnProvDevice:I = 0x7

.field static final blacklist TRANSACTION_onSeqChange:I = 0x10


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 98
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 99
    const-string v0, "com.mediatek.bt.mesh.IBluetoothMeshCallback"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 100
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 107
    if-nez p0, :cond_4

    .line 108
    const/4 v0, 0x0

    return-object v0

    .line 110
    :cond_4
    const-string v0, "com.mediatek.bt.mesh.IBluetoothMeshCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 111
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;

    if-eqz v1, :cond_14

    .line 112
    move-object v1, v0

    check-cast v1, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;

    return-object v1

    .line 114
    :cond_14
    new-instance v1, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 123
    packed-switch p0, :pswitch_data_4a

    .line 219
    const/4 v0, 0x0

    return-object v0

    .line 215
    :pswitch_5
    const-string v0, "onPublishTimeoutCallback"

    return-object v0

    .line 211
    :pswitch_8
    const-string v0, "onMsgHandler"

    return-object v0

    .line 207
    :pswitch_b
    const-string v0, "onOtaMsgHandler"

    return-object v0

    .line 203
    :pswitch_e
    const-string v0, "onEvtErrorCode"

    return-object v0

    .line 199
    :pswitch_11
    const-string v0, "onBearerGattStatus"

    return-object v0

    .line 195
    :pswitch_14
    const-string v0, "onHeartbeat"

    return-object v0

    .line 191
    :pswitch_17
    const-string v0, "onProvFactor"

    return-object v0

    .line 187
    :pswitch_1a
    const-string v0, "onSeqChange"

    return-object v0

    .line 183
    :pswitch_1d
    const-string v0, "onIvUpdate"

    return-object v0

    .line 179
    :pswitch_20
    const-string v0, "onKeyRefresh"

    return-object v0

    .line 175
    :pswitch_23
    const-string v0, "onProvDone"

    return-object v0

    .line 171
    :pswitch_26
    const-string v0, "onProvShowOobAuthValue"

    return-object v0

    .line 167
    :pswitch_29
    const-string v0, "onProvShowOobPublicKey"

    return-object v0

    .line 163
    :pswitch_2c
    const-string v0, "onRequestOobAuthValue"

    return-object v0

    .line 159
    :pswitch_2f
    const-string v0, "onRequestOobPublicKey"

    return-object v0

    .line 155
    :pswitch_32
    const-string v0, "onProvCapabilities"

    return-object v0

    .line 151
    :pswitch_35
    const-string v0, "onScanUnProvDevice"

    return-object v0

    .line 147
    :pswitch_38
    const-string v0, "onProvScanComplete"

    return-object v0

    .line 143
    :pswitch_3b
    const-string v0, "onAdvReport"

    return-object v0

    .line 139
    :pswitch_3e
    const-string v0, "onOtaEvent"

    return-object v0

    .line 135
    :pswitch_41
    const-string v0, "onFriendShipStatus"

    return-object v0

    .line 131
    :pswitch_44
    const-string v0, "onConfigReset"

    return-object v0

    .line 127
    :pswitch_47
    const-string v0, "onMeshEnabled"

    return-object v0

    :pswitch_data_4a
    .packed-switch 0x1
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 118
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 945
    const/16 v0, 0x16

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 226
    invoke-static {p1}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 37
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 230
    move-object/from16 v15, p0

    move/from16 v14, p1

    move-object/from16 v13, p2

    const-string v12, "com.mediatek.bt.mesh.IBluetoothMeshCallback"

    .line 231
    .local v12, "descriptor":Ljava/lang/String;
    const/4 v11, 0x1

    if-lt v14, v11, :cond_13

    const v0, 0xffffff

    if-gt v14, v0, :cond_13

    .line 232
    invoke-virtual {v13, v12}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 234
    :cond_13
    const v0, 0x5f4e5446

    if-ne v14, v0, :cond_1e

    .line 235
    move-object/from16 v10, p3

    invoke-virtual {v10, v12}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 236
    return v11

    .line 238
    :cond_1e
    move-object/from16 v10, p3

    packed-switch v14, :pswitch_data_294

    .line 515
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 507
    :pswitch_28
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 508
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 509
    invoke-virtual {v15, v0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onPublishTimeoutCallback(I)V

    .line 510
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 511
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 496
    .end local v0    # "_arg0":I
    :pswitch_3b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 498
    .restart local v0    # "_arg0":I
    sget-object v1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;

    .line 499
    .local v1, "_arg1":Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 500
    invoke-virtual {v15, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onMsgHandler(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;)V

    .line 501
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 502
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 485
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;
    :pswitch_56
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 487
    .restart local v0    # "_arg0":I
    sget-object v1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;

    .line 488
    .restart local v1    # "_arg1":Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 489
    invoke-virtual {v15, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onOtaMsgHandler(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;)V

    .line 490
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 491
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 476
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;
    :pswitch_71
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 477
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 478
    invoke-virtual {v15, v0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onEvtErrorCode(I)V

    .line 479
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 480
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 465
    .end local v0    # "_arg0":I
    :pswitch_84
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 467
    .local v0, "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 468
    .local v2, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 469
    invoke-virtual {v15, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onBearerGattStatus(JI)V

    .line 470
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 471
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 454
    .end local v0    # "_arg0":J
    .end local v2    # "_arg1":I
    :pswitch_9b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 456
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 457
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 458
    invoke-virtual {v15, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onHeartbeat(II)V

    .line 459
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 460
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 441
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_b2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 443
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 445
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 446
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 447
    invoke-virtual {v15, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onProvFactor(I[II)V

    .line 448
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 449
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 432
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_arg2":I
    :pswitch_cd
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 433
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 434
    invoke-virtual {v15, v0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onSeqChange(I)V

    .line 435
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 436
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 421
    .end local v0    # "_arg0":I
    :pswitch_e0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 423
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 424
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 425
    invoke-virtual {v15, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onIvUpdate(II)V

    .line 426
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 427
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 410
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_f7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 412
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 413
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 414
    invoke-virtual {v15, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onKeyRefresh(II)V

    .line 415
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 416
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 395
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_10e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 397
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 399
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 401
    .local v2, "_arg2":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 402
    .local v3, "_arg3":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 403
    invoke-virtual {v15, v0, v1, v2, v3}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onProvDone(I[IZZ)V

    .line 404
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 405
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 386
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_arg2":Z
    .end local v3    # "_arg3":Z
    :pswitch_12d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 387
    .local v0, "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 388
    invoke-virtual {v15, v0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onProvShowOobAuthValue([I)V

    .line 389
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 390
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 377
    .end local v0    # "_arg0":[I
    :pswitch_140
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 378
    .restart local v0    # "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 379
    invoke-virtual {v15, v0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onProvShowOobPublicKey([I)V

    .line 380
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 381
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 364
    .end local v0    # "_arg0":[I
    :pswitch_153
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 366
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 368
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 369
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 370
    invoke-virtual {v15, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onRequestOobAuthValue(III)V

    .line 371
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 372
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 357
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_16e
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onRequestOobPublicKey()V

    .line 358
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 359
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 335
    :pswitch_17a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 337
    .local v9, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 339
    .local v16, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 341
    .local v17, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 343
    .local v18, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v19

    .line 345
    .local v19, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v20

    .line 347
    .local v20, "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v21

    .line 349
    .local v21, "_arg6":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v22

    .line 350
    .local v22, "_arg7":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 351
    move-object/from16 v0, p0

    move v1, v9

    move/from16 v2, v16

    move/from16 v3, v17

    move/from16 v4, v18

    move/from16 v5, v19

    move/from16 v6, v20

    move/from16 v7, v21

    move/from16 v8, v22

    invoke-virtual/range {v0 .. v8}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onProvCapabilities(IIIIIIII)V

    .line 352
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 353
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 320
    .end local v9    # "_arg0":I
    .end local v16    # "_arg1":I
    .end local v17    # "_arg2":I
    .end local v18    # "_arg3":I
    .end local v19    # "_arg4":I
    .end local v20    # "_arg5":I
    .end local v21    # "_arg6":I
    .end local v22    # "_arg7":I
    :pswitch_1ba
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 322
    .local v0, "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 324
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 326
    .local v2, "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 327
    .local v3, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 328
    invoke-virtual {v15, v0, v1, v2, v3}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onScanUnProvDevice([II[II)V

    .line 329
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 330
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 313
    .end local v0    # "_arg0":[I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":[I
    .end local v3    # "_arg3":I
    :pswitch_1d9
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onProvScanComplete()V

    .line 314
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 315
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 297
    :pswitch_1e5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 299
    .local v6, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v7

    .line 301
    .local v7, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 303
    .local v8, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 305
    .local v9, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v16

    .line 306
    .local v16, "_arg4":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 307
    move-object/from16 v0, p0

    move v1, v6

    move-object v2, v7

    move v3, v8

    move v4, v9

    move-object/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onAdvReport(I[III[I)V

    .line 308
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 309
    move/from16 v30, v11

    move-object/from16 v31, v12

    goto/16 :goto_292

    .line 268
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":[I
    .end local v8    # "_arg2":I
    .end local v9    # "_arg3":I
    .end local v16    # "_arg4":[I
    :pswitch_210
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 270
    .local v16, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 272
    .local v17, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v18

    .line 274
    .local v18, "_arg2":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v20

    .line 276
    .local v20, "_arg3":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v22

    .line 278
    .local v22, "_arg4":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v24

    .line 280
    .local v24, "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v25

    .line 282
    .local v25, "_arg6":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v26

    .line 284
    .local v26, "_arg7":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v27

    .line 286
    .local v27, "_arg8":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v28

    .line 288
    .local v28, "_arg9":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v29

    .line 289
    .local v29, "_arg10":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 290
    move-object/from16 v0, p0

    move/from16 v1, v16

    move/from16 v2, v17

    move-wide/from16 v3, v18

    move-wide/from16 v5, v20

    move-wide/from16 v7, v22

    move/from16 v9, v24

    move/from16 v10, v25

    move/from16 v30, v11

    move/from16 v11, v26

    move-object/from16 v31, v12

    .end local v12    # "descriptor":Ljava/lang/String;
    .local v31, "descriptor":Ljava/lang/String;
    move/from16 v12, v27

    move/from16 v13, v28

    move-object/from16 v14, v29

    invoke-virtual/range {v0 .. v14}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onOtaEvent(IIJJJIIIII[I)V

    .line 291
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 292
    goto :goto_292

    .line 255
    .end local v16    # "_arg0":I
    .end local v17    # "_arg1":I
    .end local v18    # "_arg2":J
    .end local v20    # "_arg3":J
    .end local v22    # "_arg4":J
    .end local v24    # "_arg5":I
    .end local v25    # "_arg6":I
    .end local v26    # "_arg7":I
    .end local v27    # "_arg8":I
    .end local v28    # "_arg9":I
    .end local v29    # "_arg10":[I
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v12    # "descriptor":Ljava/lang/String;
    :pswitch_262
    move/from16 v30, v11

    move-object/from16 v31, v12

    .end local v12    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 257
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 259
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    .line 260
    .local v2, "_arg2":F
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 261
    invoke-virtual {v15, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onFriendShipStatus(IIF)V

    .line 262
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 263
    goto :goto_292

    .line 248
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":F
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v12    # "descriptor":Ljava/lang/String;
    :pswitch_27c
    move/from16 v30, v11

    move-object/from16 v31, v12

    .end local v12    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onConfigReset()V

    .line 249
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 250
    goto :goto_292

    .line 242
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v12    # "descriptor":Ljava/lang/String;
    :pswitch_287
    move/from16 v30, v11

    move-object/from16 v31, v12

    .end local v12    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->onMeshEnabled()V

    .line 243
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 244
    nop

    .line 518
    :goto_292
    return v30

    nop

    :pswitch_data_294
    .packed-switch 0x1
        :pswitch_287
        :pswitch_27c
        :pswitch_262
        :pswitch_210
        :pswitch_1e5
        :pswitch_1d9
        :pswitch_1ba
        :pswitch_17a
        :pswitch_16e
        :pswitch_153
        :pswitch_140
        :pswitch_12d
        :pswitch_10e
        :pswitch_f7
        :pswitch_e0
        :pswitch_cd
        :pswitch_b2
        :pswitch_9b
        :pswitch_84
        :pswitch_71
        :pswitch_56
        :pswitch_3b
        :pswitch_28
    .end packed-switch
.end method
