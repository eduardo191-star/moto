.class public abstract Landroid/hardware/gnss/IGnss$Stub;
.super Landroid/os/Binder;
.source "IGnss.java"

# interfaces
.implements Landroid/hardware/gnss/IGnss;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/gnss/IGnss;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/gnss/IGnss$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_close:I = 0x2

.field static final blacklist TRANSACTION_deleteAidingData:I = 0x13

.field static final blacklist TRANSACTION_getExtensionAGnss:I = 0xa

.field static final blacklist TRANSACTION_getExtensionAGnssRil:I = 0xb

.field static final blacklist TRANSACTION_getExtensionGnssAntennaInfo:I = 0x15

.field static final blacklist TRANSACTION_getExtensionGnssBatching:I = 0x7

.field static final blacklist TRANSACTION_getExtensionGnssConfiguration:I = 0x4

.field static final blacklist TRANSACTION_getExtensionGnssDebug:I = 0xc

.field static final blacklist TRANSACTION_getExtensionGnssGeofence:I = 0x8

.field static final blacklist TRANSACTION_getExtensionGnssMeasurement:I = 0x5

.field static final blacklist TRANSACTION_getExtensionGnssNavigationMessage:I = 0x9

.field static final blacklist TRANSACTION_getExtensionGnssPowerIndication:I = 0x6

.field static final blacklist TRANSACTION_getExtensionGnssVisibilityControl:I = 0xd

.field static final blacklist TRANSACTION_getExtensionMeasurementCorrections:I = 0x16

.field static final blacklist TRANSACTION_getExtensionPsds:I = 0x3

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_injectBestLocation:I = 0x12

.field static final blacklist TRANSACTION_injectLocation:I = 0x11

.field static final blacklist TRANSACTION_injectTime:I = 0x10

.field static final blacklist TRANSACTION_setCallback:I = 0x1

.field static final blacklist TRANSACTION_setPositionMode:I = 0x14

.field static final blacklist TRANSACTION_start:I = 0xe

.field static final blacklist TRANSACTION_startNmea:I = 0x19

.field static final blacklist TRANSACTION_startSvStatus:I = 0x17

.field static final blacklist TRANSACTION_stop:I = 0xf

.field static final blacklist TRANSACTION_stopNmea:I = 0x1a

.field static final blacklist TRANSACTION_stopSvStatus:I = 0x18


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 130
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 131
    invoke-virtual {p0}, Landroid/hardware/gnss/IGnss$Stub;->markVintfStability()V

    .line 132
    sget-object v0, Landroid/hardware/gnss/IGnss$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Landroid/hardware/gnss/IGnss$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 133
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/hardware/gnss/IGnss;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 140
    if-nez p0, :cond_4

    .line 141
    const/4 v0, 0x0

    return-object v0

    .line 143
    :cond_4
    sget-object v0, Landroid/hardware/gnss/IGnss$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 144
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/hardware/gnss/IGnss;

    if-eqz v1, :cond_14

    .line 145
    move-object v1, v0

    check-cast v1, Landroid/hardware/gnss/IGnss;

    return-object v1

    .line 147
    :cond_14
    new-instance v1, Landroid/hardware/gnss/IGnss$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/hardware/gnss/IGnss$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 156
    sparse-switch p0, :sswitch_data_5a

    .line 272
    const/4 v0, 0x0

    return-object v0

    .line 264
    :sswitch_5
    const-string v0, "getInterfaceVersion"

    return-object v0

    .line 268
    :sswitch_8
    const-string v0, "getInterfaceHash"

    return-object v0

    .line 260
    :sswitch_b
    const-string v0, "stopNmea"

    return-object v0

    .line 256
    :sswitch_e
    const-string v0, "startNmea"

    return-object v0

    .line 252
    :sswitch_11
    const-string v0, "stopSvStatus"

    return-object v0

    .line 248
    :sswitch_14
    const-string v0, "startSvStatus"

    return-object v0

    .line 244
    :sswitch_17
    const-string v0, "getExtensionMeasurementCorrections"

    return-object v0

    .line 240
    :sswitch_1a
    const-string v0, "getExtensionGnssAntennaInfo"

    return-object v0

    .line 236
    :sswitch_1d
    const-string v0, "setPositionMode"

    return-object v0

    .line 232
    :sswitch_20
    const-string v0, "deleteAidingData"

    return-object v0

    .line 228
    :sswitch_23
    const-string v0, "injectBestLocation"

    return-object v0

    .line 224
    :sswitch_26
    const-string v0, "injectLocation"

    return-object v0

    .line 220
    :sswitch_29
    const-string v0, "injectTime"

    return-object v0

    .line 216
    :sswitch_2c
    const-string v0, "stop"

    return-object v0

    .line 212
    :sswitch_2f
    const-string v0, "start"

    return-object v0

    .line 208
    :sswitch_32
    const-string v0, "getExtensionGnssVisibilityControl"

    return-object v0

    .line 204
    :sswitch_35
    const-string v0, "getExtensionGnssDebug"

    return-object v0

    .line 200
    :sswitch_38
    const-string v0, "getExtensionAGnssRil"

    return-object v0

    .line 196
    :sswitch_3b
    const-string v0, "getExtensionAGnss"

    return-object v0

    .line 192
    :sswitch_3e
    const-string v0, "getExtensionGnssNavigationMessage"

    return-object v0

    .line 188
    :sswitch_41
    const-string v0, "getExtensionGnssGeofence"

    return-object v0

    .line 184
    :sswitch_44
    const-string v0, "getExtensionGnssBatching"

    return-object v0

    .line 180
    :sswitch_47
    const-string v0, "getExtensionGnssPowerIndication"

    return-object v0

    .line 176
    :sswitch_4a
    const-string v0, "getExtensionGnssMeasurement"

    return-object v0

    .line 172
    :sswitch_4d
    const-string v0, "getExtensionGnssConfiguration"

    return-object v0

    .line 168
    :sswitch_50
    const-string v0, "getExtensionPsds"

    return-object v0

    .line 164
    :sswitch_53
    const-string v0, "close"

    return-object v0

    .line 160
    :sswitch_56
    const-string v0, "setCallback"

    return-object v0

    nop

    :sswitch_data_5a
    .sparse-switch
        0x1 -> :sswitch_56
        0x2 -> :sswitch_53
        0x3 -> :sswitch_50
        0x4 -> :sswitch_4d
        0x5 -> :sswitch_4a
        0x6 -> :sswitch_47
        0x7 -> :sswitch_44
        0x8 -> :sswitch_41
        0x9 -> :sswitch_3e
        0xa -> :sswitch_3b
        0xb -> :sswitch_38
        0xc -> :sswitch_35
        0xd -> :sswitch_32
        0xe -> :sswitch_2f
        0xf -> :sswitch_2c
        0x10 -> :sswitch_29
        0x11 -> :sswitch_26
        0x12 -> :sswitch_23
        0x13 -> :sswitch_20
        0x14 -> :sswitch_1d
        0x15 -> :sswitch_1a
        0x16 -> :sswitch_17
        0x17 -> :sswitch_14
        0x18 -> :sswitch_11
        0x19 -> :sswitch_e
        0x1a -> :sswitch_b
        0xfffffe -> :sswitch_8
        0xffffff -> :sswitch_5
    .end sparse-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 151
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 1073
    const v0, 0xfffffe

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 279
    invoke-static {p1}, Landroid/hardware/gnss/IGnss$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 22
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 283
    move-object/from16 v6, p0

    move/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    sget-object v10, Landroid/hardware/gnss/IGnss$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 284
    .local v10, "descriptor":Ljava/lang/String;
    const v0, 0xffffff

    const/4 v11, 0x1

    if-lt v7, v11, :cond_15

    if-gt v7, v0, :cond_15

    .line 285
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 287
    :cond_15
    const v1, 0x5f4e5446

    if-ne v7, v1, :cond_1e

    .line 288
    invoke-virtual {v9, v10}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 289
    return v11

    .line 291
    :cond_1e
    if-ne v7, v0, :cond_2b

    .line 292
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 293
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getInterfaceVersion()I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 294
    return v11

    .line 296
    :cond_2b
    const v0, 0xfffffe

    if-ne v7, v0, :cond_3b

    .line 297
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 298
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 299
    return v11

    .line 301
    :cond_3b
    packed-switch v7, :pswitch_data_186

    .line 496
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 490
    :pswitch_43
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->stopNmea()V

    .line 491
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 492
    goto/16 :goto_185

    .line 484
    :pswitch_4b
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->startNmea()V

    .line 485
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 486
    goto/16 :goto_185

    .line 478
    :pswitch_53
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->stopSvStatus()V

    .line 479
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 480
    goto/16 :goto_185

    .line 472
    :pswitch_5b
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->startSvStatus()V

    .line 473
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 474
    goto/16 :goto_185

    .line 465
    :pswitch_63
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionMeasurementCorrections()Landroid/hardware/gnss/measurement_corrections/IMeasurementCorrectionsInterface;

    move-result-object v0

    .line 466
    .local v0, "_result":Landroid/hardware/gnss/measurement_corrections/IMeasurementCorrectionsInterface;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 467
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 468
    goto/16 :goto_185

    .line 458
    .end local v0    # "_result":Landroid/hardware/gnss/measurement_corrections/IMeasurementCorrectionsInterface;
    :pswitch_6f
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionGnssAntennaInfo()Landroid/hardware/gnss/IGnssAntennaInfo;

    move-result-object v0

    .line 459
    .local v0, "_result":Landroid/hardware/gnss/IGnssAntennaInfo;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 460
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 461
    goto/16 :goto_185

    .line 450
    .end local v0    # "_result":Landroid/hardware/gnss/IGnssAntennaInfo;
    :pswitch_7b
    sget-object v0, Landroid/hardware/gnss/IGnss$PositionModeOptions;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/gnss/IGnss$PositionModeOptions;

    .line 451
    .local v0, "_arg0":Landroid/hardware/gnss/IGnss$PositionModeOptions;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 452
    invoke-virtual {v6, v0}, Landroid/hardware/gnss/IGnss$Stub;->setPositionMode(Landroid/hardware/gnss/IGnss$PositionModeOptions;)V

    .line 453
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 454
    goto/16 :goto_185

    .line 441
    .end local v0    # "_arg0":Landroid/hardware/gnss/IGnss$PositionModeOptions;
    :pswitch_8e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 442
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 443
    invoke-virtual {v6, v0}, Landroid/hardware/gnss/IGnss$Stub;->deleteAidingData(I)V

    .line 444
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 445
    goto/16 :goto_185

    .line 432
    .end local v0    # "_arg0":I
    :pswitch_9d
    sget-object v0, Landroid/hardware/gnss/GnssLocation;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/gnss/GnssLocation;

    .line 433
    .local v0, "_arg0":Landroid/hardware/gnss/GnssLocation;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 434
    invoke-virtual {v6, v0}, Landroid/hardware/gnss/IGnss$Stub;->injectBestLocation(Landroid/hardware/gnss/GnssLocation;)V

    .line 435
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 436
    goto/16 :goto_185

    .line 423
    .end local v0    # "_arg0":Landroid/hardware/gnss/GnssLocation;
    :pswitch_b0
    sget-object v0, Landroid/hardware/gnss/GnssLocation;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/gnss/GnssLocation;

    .line 424
    .restart local v0    # "_arg0":Landroid/hardware/gnss/GnssLocation;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 425
    invoke-virtual {v6, v0}, Landroid/hardware/gnss/IGnss$Stub;->injectLocation(Landroid/hardware/gnss/GnssLocation;)V

    .line 426
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 427
    goto/16 :goto_185

    .line 410
    .end local v0    # "_arg0":Landroid/hardware/gnss/GnssLocation;
    :pswitch_c3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v12

    .line 412
    .local v12, "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v14

    .line 414
    .local v14, "_arg1":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 415
    .local v16, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 416
    move-object/from16 v0, p0

    move-wide v1, v12

    move-wide v3, v14

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Landroid/hardware/gnss/IGnss$Stub;->injectTime(JJI)V

    .line 417
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 418
    goto/16 :goto_185

    .line 403
    .end local v12    # "_arg0":J
    .end local v14    # "_arg1":J
    .end local v16    # "_arg2":I
    :pswitch_e0
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->stop()V

    .line 404
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 405
    goto/16 :goto_185

    .line 397
    :pswitch_e8
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->start()V

    .line 398
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 399
    goto/16 :goto_185

    .line 390
    :pswitch_f0
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionGnssVisibilityControl()Landroid/hardware/gnss/visibility_control/IGnssVisibilityControl;

    move-result-object v0

    .line 391
    .local v0, "_result":Landroid/hardware/gnss/visibility_control/IGnssVisibilityControl;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 392
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 393
    goto/16 :goto_185

    .line 383
    .end local v0    # "_result":Landroid/hardware/gnss/visibility_control/IGnssVisibilityControl;
    :pswitch_fc
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionGnssDebug()Landroid/hardware/gnss/IGnssDebug;

    move-result-object v0

    .line 384
    .local v0, "_result":Landroid/hardware/gnss/IGnssDebug;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 385
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 386
    goto/16 :goto_185

    .line 376
    .end local v0    # "_result":Landroid/hardware/gnss/IGnssDebug;
    :pswitch_108
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionAGnssRil()Landroid/hardware/gnss/IAGnssRil;

    move-result-object v0

    .line 377
    .local v0, "_result":Landroid/hardware/gnss/IAGnssRil;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 378
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 379
    goto/16 :goto_185

    .line 369
    .end local v0    # "_result":Landroid/hardware/gnss/IAGnssRil;
    :pswitch_114
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionAGnss()Landroid/hardware/gnss/IAGnss;

    move-result-object v0

    .line 370
    .local v0, "_result":Landroid/hardware/gnss/IAGnss;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 371
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 372
    goto :goto_185

    .line 362
    .end local v0    # "_result":Landroid/hardware/gnss/IAGnss;
    :pswitch_11f
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionGnssNavigationMessage()Landroid/hardware/gnss/IGnssNavigationMessageInterface;

    move-result-object v0

    .line 363
    .local v0, "_result":Landroid/hardware/gnss/IGnssNavigationMessageInterface;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 364
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 365
    goto :goto_185

    .line 355
    .end local v0    # "_result":Landroid/hardware/gnss/IGnssNavigationMessageInterface;
    :pswitch_12a
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionGnssGeofence()Landroid/hardware/gnss/IGnssGeofence;

    move-result-object v0

    .line 356
    .local v0, "_result":Landroid/hardware/gnss/IGnssGeofence;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 357
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 358
    goto :goto_185

    .line 348
    .end local v0    # "_result":Landroid/hardware/gnss/IGnssGeofence;
    :pswitch_135
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionGnssBatching()Landroid/hardware/gnss/IGnssBatching;

    move-result-object v0

    .line 349
    .local v0, "_result":Landroid/hardware/gnss/IGnssBatching;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 350
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 351
    goto :goto_185

    .line 341
    .end local v0    # "_result":Landroid/hardware/gnss/IGnssBatching;
    :pswitch_140
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionGnssPowerIndication()Landroid/hardware/gnss/IGnssPowerIndication;

    move-result-object v0

    .line 342
    .local v0, "_result":Landroid/hardware/gnss/IGnssPowerIndication;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 343
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 344
    goto :goto_185

    .line 334
    .end local v0    # "_result":Landroid/hardware/gnss/IGnssPowerIndication;
    :pswitch_14b
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionGnssMeasurement()Landroid/hardware/gnss/IGnssMeasurementInterface;

    move-result-object v0

    .line 335
    .local v0, "_result":Landroid/hardware/gnss/IGnssMeasurementInterface;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 336
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 337
    goto :goto_185

    .line 327
    .end local v0    # "_result":Landroid/hardware/gnss/IGnssMeasurementInterface;
    :pswitch_156
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionGnssConfiguration()Landroid/hardware/gnss/IGnssConfiguration;

    move-result-object v0

    .line 328
    .local v0, "_result":Landroid/hardware/gnss/IGnssConfiguration;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 329
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 330
    goto :goto_185

    .line 320
    .end local v0    # "_result":Landroid/hardware/gnss/IGnssConfiguration;
    :pswitch_161
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->getExtensionPsds()Landroid/hardware/gnss/IGnssPsds;

    move-result-object v0

    .line 321
    .local v0, "_result":Landroid/hardware/gnss/IGnssPsds;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 322
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 323
    goto :goto_185

    .line 314
    .end local v0    # "_result":Landroid/hardware/gnss/IGnssPsds;
    :pswitch_16c
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/gnss/IGnss$Stub;->close()V

    .line 315
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 316
    goto :goto_185

    .line 306
    :pswitch_173
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/hardware/gnss/IGnssCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/gnss/IGnssCallback;

    move-result-object v0

    .line 307
    .local v0, "_arg0":Landroid/hardware/gnss/IGnssCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 308
    invoke-virtual {v6, v0}, Landroid/hardware/gnss/IGnss$Stub;->setCallback(Landroid/hardware/gnss/IGnssCallback;)V

    .line 309
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 310
    nop

    .line 499
    .end local v0    # "_arg0":Landroid/hardware/gnss/IGnssCallback;
    :goto_185
    return v11

    :pswitch_data_186
    .packed-switch 0x1
        :pswitch_173
        :pswitch_16c
        :pswitch_161
        :pswitch_156
        :pswitch_14b
        :pswitch_140
        :pswitch_135
        :pswitch_12a
        :pswitch_11f
        :pswitch_114
        :pswitch_108
        :pswitch_fc
        :pswitch_f0
        :pswitch_e8
        :pswitch_e0
        :pswitch_c3
        :pswitch_b0
        :pswitch_9d
        :pswitch_8e
        :pswitch_7b
        :pswitch_6f
        :pswitch_63
        :pswitch_5b
        :pswitch_53
        :pswitch_4b
        :pswitch_43
    .end packed-switch
.end method
