.class public abstract Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;
.super Landroid/os/Binder;
.source "IPowerHalMgr.java"

# interfaces
.implements Lcom/mediatek/powerhalmgr/IPowerHalMgr;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/powerhalmgr/IPowerHalMgr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_UpdateManagementPkt:I = 0xc

.field static final blacklist TRANSACTION_configBoosterInfo:I = 0x1f

.field static final blacklist TRANSACTION_flushPriorityRules:I = 0x1e

.field static final blacklist TRANSACTION_getCpuCap:I = 0x8

.field static final blacklist TRANSACTION_getCpuRTInfo:I = 0xb

.field static final blacklist TRANSACTION_getGpuCap:I = 0x9

.field static final blacklist TRANSACTION_getGpuRTInfo:I = 0xa

.field static final blacklist TRANSACTION_isDupPacketPredictionStarted:I = 0x11

.field static final blacklist TRANSACTION_mtkCusPowerHint:I = 0x7

.field static final blacklist TRANSACTION_mtkPowerHint:I = 0x19

.field static final blacklist TRANSACTION_perfCusLockHint:I = 0x1a

.field static final blacklist TRANSACTION_perfLockAcquire:I = 0x16

.field static final blacklist TRANSACTION_perfLockRelease:I = 0x17

.field static final blacklist TRANSACTION_querySysInfo:I = 0x18

.field static final blacklist TRANSACTION_registerDuplicatePacketPredictionEvent:I = 0x12

.field static final blacklist TRANSACTION_scnConfig:I = 0x2

.field static final blacklist TRANSACTION_scnDisable:I = 0x5

.field static final blacklist TRANSACTION_scnEnable:I = 0x4

.field static final blacklist TRANSACTION_scnReg:I = 0x1

.field static final blacklist TRANSACTION_scnUltraCfg:I = 0x6

.field static final blacklist TRANSACTION_scnUnreg:I = 0x3

.field static final blacklist TRANSACTION_setForegroundSports:I = 0xd

.field static final blacklist TRANSACTION_setPredictInfo:I = 0x15

.field static final blacklist TRANSACTION_setPriorityByLinkinfo:I = 0x1d

.field static final blacklist TRANSACTION_setPriorityByUid:I = 0x1c

.field static final blacklist TRANSACTION_setSysInfo:I = 0xe

.field static final blacklist TRANSACTION_setSysInfoSync:I = 0x1b

.field static final blacklist TRANSACTION_startDuplicatePacketPrediction:I = 0xf

.field static final blacklist TRANSACTION_stopDuplicatePacketPrediction:I = 0x10

.field static final blacklist TRANSACTION_unregisterDuplicatePacketPredictionEvent:I = 0x13

.field static final blacklist TRANSACTION_updateMultiDuplicatePacketLink:I = 0x14


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 136
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 137
    const-string v0, "com.mediatek.powerhalmgr.IPowerHalMgr"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 138
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/powerhalmgr/IPowerHalMgr;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 145
    if-nez p0, :cond_4

    .line 146
    const/4 v0, 0x0

    return-object v0

    .line 148
    :cond_4
    const-string v0, "com.mediatek.powerhalmgr.IPowerHalMgr"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 149
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    if-eqz v1, :cond_14

    .line 150
    move-object v1, v0

    check-cast v1, Lcom/mediatek/powerhalmgr/IPowerHalMgr;

    return-object v1

    .line 152
    :cond_14
    new-instance v1, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 156
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 24
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 160
    move-object/from16 v7, p0

    move/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    const-string v11, "com.mediatek.powerhalmgr.IPowerHalMgr"

    .line 161
    .local v11, "descriptor":Ljava/lang/String;
    const/4 v12, 0x1

    if-lt v8, v12, :cond_15

    const v0, 0xffffff

    if-gt v8, v0, :cond_15

    .line 162
    invoke-virtual {v9, v11}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 164
    :cond_15
    const v0, 0x5f4e5446

    if-ne v8, v0, :cond_1e

    .line 165
    invoke-virtual {v10, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 166
    return v12

    .line 168
    :cond_1e
    packed-switch v8, :pswitch_data_246

    .line 469
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 460
    :pswitch_26
    sget-object v0, Lcom/mediatek/powerhalmgr/BoosterInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/powerhalmgr/BoosterInfo;

    .line 461
    .local v0, "_arg0":Lcom/mediatek/powerhalmgr/BoosterInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 462
    invoke-virtual {v7, v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->configBoosterInfo(Lcom/mediatek/powerhalmgr/BoosterInfo;)Z

    move-result v1

    .line 463
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 464
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 465
    goto/16 :goto_244

    .line 450
    .end local v0    # "_arg0":Lcom/mediatek/powerhalmgr/BoosterInfo;
    .end local v1    # "_result":Z
    :pswitch_3d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 451
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 452
    invoke-virtual {v7, v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->flushPriorityRules(I)Z

    move-result v1

    .line 453
    .restart local v1    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 454
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 455
    goto/16 :goto_244

    .line 438
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_50
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 440
    .restart local v0    # "_arg0":I
    sget-object v1, Lcom/mediatek/powerhalmgr/DupLinkInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/powerhalmgr/DupLinkInfo;

    .line 441
    .local v1, "_arg1":Lcom/mediatek/powerhalmgr/DupLinkInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 442
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->setPriorityByLinkinfo(ILcom/mediatek/powerhalmgr/DupLinkInfo;)Z

    move-result v2

    .line 443
    .local v2, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 444
    invoke-virtual {v10, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 445
    goto/16 :goto_244

    .line 426
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Lcom/mediatek/powerhalmgr/DupLinkInfo;
    .end local v2    # "_result":Z
    :pswitch_6b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 428
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 429
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 430
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->setPriorityByUid(II)Z

    move-result v2

    .line 431
    .restart local v2    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 432
    invoke-virtual {v10, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 433
    goto/16 :goto_244

    .line 414
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Z
    :pswitch_82
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 416
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 417
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 418
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->setSysInfoSync(ILjava/lang/String;)I

    move-result v2

    .line 419
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 420
    invoke-virtual {v10, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 421
    goto/16 :goto_244

    .line 402
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_result":I
    :pswitch_99
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 404
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 405
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 406
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->perfCusLockHint(II)I

    move-result v2

    .line 407
    .restart local v2    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 408
    invoke-virtual {v10, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 409
    goto/16 :goto_244

    .line 392
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":I
    :pswitch_b0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 394
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 395
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 396
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->mtkPowerHint(II)V

    .line 397
    goto/16 :goto_244

    .line 380
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_c0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 382
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 383
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 384
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->querySysInfo(II)I

    move-result v2

    .line 385
    .restart local v2    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 386
    invoke-virtual {v10, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 387
    goto/16 :goto_244

    .line 372
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":I
    :pswitch_d7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 373
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 374
    invoke-virtual {v7, v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->perfLockRelease(I)V

    .line 375
    goto/16 :goto_244

    .line 358
    .end local v0    # "_arg0":I
    :pswitch_e3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 360
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 362
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 363
    .local v2, "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 364
    invoke-virtual {v7, v0, v1, v2}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->perfLockAcquire(II[I)I

    move-result v3

    .line 365
    .local v3, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 366
    invoke-virtual {v10, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 367
    goto/16 :goto_244

    .line 348
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":[I
    .end local v3    # "_result":I
    :pswitch_fe
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 350
    .local v0, "_arg0":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 351
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 352
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->setPredictInfo(Ljava/lang/String;I)V

    .line 353
    goto/16 :goto_244

    .line 338
    .end local v0    # "_arg0":Ljava/lang/String;
    .end local v1    # "_arg1":I
    :pswitch_10e
    sget-object v0, Lcom/mediatek/powerhalmgr/DupLinkInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mediatek/powerhalmgr/DupLinkInfo;

    .line 339
    .local v0, "_arg0":[Lcom/mediatek/powerhalmgr/DupLinkInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 340
    invoke-virtual {v7, v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->updateMultiDuplicatePacketLink([Lcom/mediatek/powerhalmgr/DupLinkInfo;)Z

    move-result v1

    .line 341
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 342
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 343
    goto/16 :goto_244

    .line 328
    .end local v0    # "_arg0":[Lcom/mediatek/powerhalmgr/DupLinkInfo;
    .end local v1    # "_result":Z
    :pswitch_125
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/IRemoteCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IRemoteCallback;

    move-result-object v0

    .line 329
    .local v0, "_arg0":Landroid/os/IRemoteCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 330
    invoke-virtual {v7, v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->unregisterDuplicatePacketPredictionEvent(Landroid/os/IRemoteCallback;)Z

    move-result v1

    .line 331
    .restart local v1    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 332
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 333
    goto/16 :goto_244

    .line 318
    .end local v0    # "_arg0":Landroid/os/IRemoteCallback;
    .end local v1    # "_result":Z
    :pswitch_13c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/IRemoteCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IRemoteCallback;

    move-result-object v0

    .line 319
    .restart local v0    # "_arg0":Landroid/os/IRemoteCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 320
    invoke-virtual {v7, v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->registerDuplicatePacketPredictionEvent(Landroid/os/IRemoteCallback;)Z

    move-result v1

    .line 321
    .restart local v1    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 322
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 323
    goto/16 :goto_244

    .line 310
    .end local v0    # "_arg0":Landroid/os/IRemoteCallback;
    .end local v1    # "_result":Z
    :pswitch_153
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->isDupPacketPredictionStarted()Z

    move-result v0

    .line 311
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 312
    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 313
    goto/16 :goto_244

    .line 303
    .end local v0    # "_result":Z
    :pswitch_15f
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->stopDuplicatePacketPrediction()Z

    move-result v0

    .line 304
    .restart local v0    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 305
    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 306
    goto/16 :goto_244

    .line 296
    .end local v0    # "_result":Z
    :pswitch_16b
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->startDuplicatePacketPrediction()Z

    move-result v0

    .line 297
    .restart local v0    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 298
    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 299
    goto/16 :goto_244

    .line 287
    .end local v0    # "_result":Z
    :pswitch_177
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 289
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 290
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 291
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->setSysInfo(ILjava/lang/String;)V

    .line 292
    goto/16 :goto_244

    .line 281
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    :pswitch_187
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->setForegroundSports()V

    .line 282
    goto/16 :goto_244

    .line 272
    :pswitch_18c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 274
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 275
    .restart local v1    # "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 276
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->UpdateManagementPkt(ILjava/lang/String;)V

    .line 277
    goto/16 :goto_244

    .line 266
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    :pswitch_19c
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->getCpuRTInfo()V

    .line 267
    goto/16 :goto_244

    .line 261
    :pswitch_1a1
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->getGpuRTInfo()V

    .line 262
    goto/16 :goto_244

    .line 256
    :pswitch_1a6
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->getGpuCap()V

    .line 257
    goto/16 :goto_244

    .line 251
    :pswitch_1ab
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->getCpuCap()V

    .line 252
    goto/16 :goto_244

    .line 242
    :pswitch_1b0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 244
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 245
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 246
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->mtkCusPowerHint(II)V

    .line 247
    goto/16 :goto_244

    .line 224
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_1c0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v13

    .line 226
    .local v13, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v14

    .line 228
    .local v14, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 230
    .local v15, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 232
    .local v16, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 234
    .local v17, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 235
    .local v18, "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 236
    move-object/from16 v0, p0

    move v1, v13

    move v2, v14

    move v3, v15

    move/from16 v4, v16

    move/from16 v5, v17

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->scnUltraCfg(IIIIII)V

    .line 237
    goto :goto_244

    .line 216
    .end local v13    # "_arg0":I
    .end local v14    # "_arg1":I
    .end local v15    # "_arg2":I
    .end local v16    # "_arg3":I
    .end local v17    # "_arg4":I
    .end local v18    # "_arg5":I
    :pswitch_1ea
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 217
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 218
    invoke-virtual {v7, v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->scnDisable(I)V

    .line 219
    goto :goto_244

    .line 206
    .end local v0    # "_arg0":I
    :pswitch_1f5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 208
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 209
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 210
    invoke-virtual {v7, v0, v1}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->scnEnable(II)V

    .line 211
    goto :goto_244

    .line 198
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_204
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 199
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 200
    invoke-virtual {v7, v0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->scnUnreg(I)V

    .line 201
    goto :goto_244

    .line 180
    .end local v0    # "_arg0":I
    :pswitch_20f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v13

    .line 182
    .restart local v13    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v14

    .line 184
    .restart local v14    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 186
    .restart local v15    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 188
    .restart local v16    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 190
    .restart local v17    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 191
    .restart local v18    # "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 192
    move-object/from16 v0, p0

    move v1, v13

    move v2, v14

    move v3, v15

    move/from16 v4, v16

    move/from16 v5, v17

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->scnConfig(IIIIII)V

    .line 193
    goto :goto_244

    .line 172
    .end local v13    # "_arg0":I
    .end local v14    # "_arg1":I
    .end local v15    # "_arg2":I
    .end local v16    # "_arg3":I
    .end local v17    # "_arg4":I
    .end local v18    # "_arg5":I
    :pswitch_239
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/powerhalmgr/IPowerHalMgr$Stub;->scnReg()I

    move-result v0

    .line 173
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 174
    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 175
    nop

    .line 472
    .end local v0    # "_result":I
    :goto_244
    return v12

    nop

    :pswitch_data_246
    .packed-switch 0x1
        :pswitch_239
        :pswitch_20f
        :pswitch_204
        :pswitch_1f5
        :pswitch_1ea
        :pswitch_1c0
        :pswitch_1b0
        :pswitch_1ab
        :pswitch_1a6
        :pswitch_1a1
        :pswitch_19c
        :pswitch_18c
        :pswitch_187
        :pswitch_177
        :pswitch_16b
        :pswitch_15f
        :pswitch_153
        :pswitch_13c
        :pswitch_125
        :pswitch_10e
        :pswitch_fe
        :pswitch_e3
        :pswitch_d7
        :pswitch_c0
        :pswitch_b0
        :pswitch_99
        :pswitch_82
        :pswitch_6b
        :pswitch_50
        :pswitch_3d
        :pswitch_26
    .end packed-switch
.end method
