.class public abstract Lcom/tms/nfc/ITmsNfcAdapter$Stub;
.super Landroid/os/Binder;
.source "ITmsNfcAdapter.java"

# interfaces
.implements Lcom/tms/nfc/ITmsNfcAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tms/nfc/ITmsNfcAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tms/nfc/ITmsNfcAdapter$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_changeRfParams:I = 0x14

.field static final TRANSACTION_doReadT4tData:I = 0x17

.field static final TRANSACTION_doWriteT4tData:I = 0x16

.field static final TRANSACTION_enableT4tContactlessWrite:I = 0x1a

.field static final TRANSACTION_enableT4tNfceeRoute:I = 0x18

.field static final TRANSACTION_getActiveSecureElementList:I = 0x15

.field static final TRANSACTION_getDefaultUserRoutes:I = 0x2

.field static final TRANSACTION_getFeatureState:I = 0x21

.field static final TRANSACTION_getHciAdapterService:I = 0xc

.field static final TRANSACTION_getM1RawDataModeState:I = 0x12

.field static final TRANSACTION_getMwVersion:I = 0x9

.field static final TRANSACTION_getNfcFwVersion:I = 0xf

.field static final TRANSACTION_getNfcModelName:I = 0xe

.field static final TRANSACTION_getNfccSerialNumber:I = 0xd

.field static final TRANSACTION_getRfListenMask:I = 0x6

.field static final TRANSACTION_getRfPollMask:I = 0xb

.field static final TRANSACTION_isM1RawDataModeEnabled:I = 0x11

.field static final TRANSACTION_isSilentFieldDetectEnabled:I = 0x1f

.field static final TRANSACTION_sendNciCommand:I = 0x7

.field static final TRANSACTION_sendT4tRawApdu:I = 0x19

.field static final TRANSACTION_setAllDefaultUserRoutes:I = 0x3

.field static final TRANSACTION_setConfig:I = 0x8

.field static final TRANSACTION_setDefaultUserRoutes:I = 0x1

.field static final TRANSACTION_setFeatureState:I = 0x20

.field static final TRANSACTION_setForceSAK:I = 0x1b

.field static final TRANSACTION_setHceTypeAConfig:I = 0x1c

.field static final TRANSACTION_setM1RawDataModeEnable:I = 0x10

.field static final TRANSACTION_setM1RawDataModeTimeInterval:I = 0x13

.field static final TRANSACTION_setRfListenMask:I = 0x5

.field static final TRANSACTION_setRfPollMask:I = 0xa

.field static final TRANSACTION_setSkipTagSelect:I = 0x4

.field static final TRANSACTION_startSilentFieldDetectMode:I = 0x1d

.field static final TRANSACTION_stopSilentFieldDetectMode:I = 0x1e


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 150
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 151
    const-string v0, "com.tms.nfc.ITmsNfcAdapter"

    invoke-virtual {p0, p0, v0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 152
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/tms/nfc/ITmsNfcAdapter;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 159
    if-nez p0, :cond_4

    .line 160
    const/4 v0, 0x0

    return-object v0

    .line 162
    :cond_4
    const-string v0, "com.tms.nfc.ITmsNfcAdapter"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 163
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/tms/nfc/ITmsNfcAdapter;

    if-eqz v1, :cond_14

    .line 164
    move-object v1, v0

    check-cast v1, Lcom/tms/nfc/ITmsNfcAdapter;

    return-object v1

    .line 166
    :cond_14
    new-instance v1, Lcom/tms/nfc/ITmsNfcAdapter$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 170
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 12
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 174
    const-string v0, "com.tms.nfc.ITmsNfcAdapter"

    .line 175
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 176
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 178
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 179
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 180
    return v1

    .line 182
    :cond_16
    packed-switch p1, :pswitch_data_25c

    .line 497
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 488
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 489
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 490
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getFeatureState(Ljava/lang/String;)I

    move-result v3

    .line 491
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 492
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 493
    goto/16 :goto_25a

    .line 472
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":I
    :pswitch_31
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 474
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 476
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v4

    .line 478
    .local v4, "_arg2":Z
    sget-object v5, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Bundle;

    .line 479
    .local v5, "_arg3":Landroid/os/Bundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 480
    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setFeatureState(Ljava/lang/String;IZLandroid/os/Bundle;)I

    move-result v6

    .line 481
    .local v6, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 482
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 483
    goto/16 :goto_25a

    .line 464
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Z
    .end local v5    # "_arg3":Landroid/os/Bundle;
    .end local v6    # "_result":I
    :pswitch_54
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->isSilentFieldDetectEnabled()Z

    move-result v2

    .line 465
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 466
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 467
    goto/16 :goto_25a

    .line 457
    .end local v2    # "_result":Z
    :pswitch_60
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->stopSilentFieldDetectMode()Z

    move-result v2

    .line 458
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 459
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 460
    goto/16 :goto_25a

    .line 448
    .end local v2    # "_result":Z
    :pswitch_6c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 449
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 450
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->startSilentFieldDetectMode(I)Z

    move-result v3

    .line 451
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 452
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 453
    goto/16 :goto_25a

    .line 432
    .end local v2    # "_arg0":I
    .end local v3    # "_result":Z
    :pswitch_7f
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 434
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 436
    .local v3, "_arg1":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 438
    .local v4, "_arg2":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 439
    .local v5, "_arg3":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 440
    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setHceTypeAConfig(Z[B[B[B)Z

    move-result v6

    .line 441
    .local v6, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 442
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 443
    goto/16 :goto_25a

    .line 420
    .end local v2    # "_arg0":Z
    .end local v3    # "_arg1":[B
    .end local v4    # "_arg2":[B
    .end local v5    # "_arg3":[B
    .end local v6    # "_result":Z
    :pswitch_9e
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 422
    .restart local v2    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v3

    .line 423
    .local v3, "_arg1":B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 424
    invoke-virtual {p0, v2, v3}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setForceSAK(ZB)Z

    move-result v4

    .line 425
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 426
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 427
    goto/16 :goto_25a

    .line 410
    .end local v2    # "_arg0":Z
    .end local v3    # "_arg1":B
    .end local v4    # "_result":Z
    :pswitch_b5
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 411
    .restart local v2    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 412
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->enableT4tContactlessWrite(Z)Z

    move-result v3

    .line 413
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 414
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 415
    goto/16 :goto_25a

    .line 398
    .end local v2    # "_arg0":Z
    .end local v3    # "_result":Z
    :pswitch_c8
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 400
    .local v2, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 401
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 402
    invoke-virtual {p0, v2, v3}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->sendT4tRawApdu([BI)[B

    move-result-object v4

    .line 403
    .local v4, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 404
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 405
    goto/16 :goto_25a

    .line 388
    .end local v2    # "_arg0":[B
    .end local v3    # "_arg1":I
    .end local v4    # "_result":[B
    :pswitch_df
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 389
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 390
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->enableT4tNfceeRoute(Z)Z

    move-result v3

    .line 391
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 392
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 393
    goto/16 :goto_25a

    .line 378
    .end local v2    # "_arg0":Z
    .end local v3    # "_result":Z
    :pswitch_f2
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 379
    .local v2, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 380
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->doReadT4tData([B)[B

    move-result-object v3

    .line 381
    .local v3, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 382
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 383
    goto/16 :goto_25a

    .line 364
    .end local v2    # "_arg0":[B
    .end local v3    # "_result":[B
    :pswitch_105
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 366
    .restart local v2    # "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 368
    .local v3, "_arg1":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 369
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 370
    invoke-virtual {p0, v2, v3, v4}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->doWriteT4tData([B[BI)I

    move-result v5

    .line 371
    .local v5, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 372
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 373
    goto/16 :goto_25a

    .line 356
    .end local v2    # "_arg0":[B
    .end local v3    # "_arg1":[B
    .end local v4    # "_arg2":I
    .end local v5    # "_result":I
    :pswitch_120
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getActiveSecureElementList()[I

    move-result-object v2

    .line 357
    .local v2, "_result":[I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 358
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 359
    goto/16 :goto_25a

    .line 345
    .end local v2    # "_result":[I
    :pswitch_12c
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 347
    .local v2, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 348
    .local v3, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 349
    invoke-virtual {p0, v2, v3}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->changeRfParams([BZ)I

    move-result v4

    .line 350
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 351
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 352
    goto/16 :goto_25a

    .line 335
    .end local v2    # "_arg0":[B
    .end local v3    # "_arg1":Z
    .end local v4    # "_result":I
    :pswitch_143
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 336
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 337
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setM1RawDataModeTimeInterval(I)Z

    move-result v3

    .line 338
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 339
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 340
    goto/16 :goto_25a

    .line 327
    .end local v2    # "_arg0":I
    .end local v3    # "_result":Z
    :pswitch_156
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getM1RawDataModeState()I

    move-result v2

    .line 328
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 329
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 330
    goto/16 :goto_25a

    .line 320
    .end local v2    # "_result":I
    :pswitch_162
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->isM1RawDataModeEnabled()Z

    move-result v2

    .line 321
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 322
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 323
    goto/16 :goto_25a

    .line 309
    .end local v2    # "_result":Z
    :pswitch_16e
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 311
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lcom/tms/nfc/IM1RawDataModeCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/tms/nfc/IM1RawDataModeCallback;

    move-result-object v3

    .line 312
    .local v3, "_arg1":Lcom/tms/nfc/IM1RawDataModeCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 313
    invoke-virtual {p0, v2, v3}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setM1RawDataModeEnable(ZLcom/tms/nfc/IM1RawDataModeCallback;)Z

    move-result v4

    .line 314
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 315
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 316
    goto/16 :goto_25a

    .line 301
    .end local v2    # "_arg0":Z
    .end local v3    # "_arg1":Lcom/tms/nfc/IM1RawDataModeCallback;
    .end local v4    # "_result":Z
    :pswitch_189
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getNfcFwVersion()Ljava/lang/String;

    move-result-object v2

    .line 302
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 303
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 304
    goto/16 :goto_25a

    .line 294
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_195
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getNfcModelName()Ljava/lang/String;

    move-result-object v2

    .line 295
    .restart local v2    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 296
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 297
    goto/16 :goto_25a

    .line 287
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_1a1
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getNfccSerialNumber()[B

    move-result-object v2

    .line 288
    .local v2, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 289
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 290
    goto/16 :goto_25a

    .line 280
    .end local v2    # "_result":[B
    :pswitch_1ad
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getHciAdapterService()Landroid/os/IBinder;

    move-result-object v2

    .line 281
    .local v2, "_result":Landroid/os/IBinder;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 282
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 283
    goto/16 :goto_25a

    .line 273
    .end local v2    # "_result":Landroid/os/IBinder;
    :pswitch_1b9
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getRfPollMask()I

    move-result v2

    .line 274
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 275
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 276
    goto/16 :goto_25a

    .line 265
    .end local v2    # "_result":I
    :pswitch_1c5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 266
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 267
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setRfPollMask(I)V

    .line 268
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 269
    goto/16 :goto_25a

    .line 257
    .end local v2    # "_arg0":I
    :pswitch_1d4
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getMwVersion()Ljava/lang/String;

    move-result-object v2

    .line 258
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 259
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 260
    goto/16 :goto_25a

    .line 248
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_1e0
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 249
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 250
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setConfig(Ljava/lang/String;)I

    move-result v3

    .line 251
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 252
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 253
    goto :goto_25a

    .line 238
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":I
    :pswitch_1f2
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 239
    .local v2, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 240
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->sendNciCommand([B)[B

    move-result-object v3

    .line 241
    .local v3, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 242
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 243
    goto :goto_25a

    .line 230
    .end local v2    # "_arg0":[B
    .end local v3    # "_result":[B
    :pswitch_204
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getRfListenMask()I

    move-result v2

    .line 231
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 232
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 233
    goto :goto_25a

    .line 222
    .end local v2    # "_result":I
    :pswitch_20f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 223
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 224
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setRfListenMask(I)V

    .line 225
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 226
    goto :goto_25a

    .line 213
    .end local v2    # "_arg0":I
    :pswitch_21d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 214
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 215
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setSkipTagSelect(I)V

    .line 216
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 217
    goto :goto_25a

    .line 204
    .end local v2    # "_arg0":I
    :pswitch_22b
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 205
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 206
    invoke-virtual {p0, v2}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setAllDefaultUserRoutes(Ljava/lang/String;)V

    .line 207
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 208
    goto :goto_25a

    .line 196
    .end local v2    # "_arg0":Ljava/lang/String;
    :pswitch_239
    invoke-virtual {p0}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->getDefaultUserRoutes()Ljava/util/Map;

    move-result-object v2

    .line 197
    .local v2, "_result":Ljava/util/Map;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 198
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 199
    goto :goto_25a

    .line 187
    .end local v2    # "_result":Ljava/util/Map;
    :pswitch_244
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 188
    .local v2, "cl":Ljava/lang/ClassLoader;
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;)Ljava/util/HashMap;

    move-result-object v3

    .line 189
    .local v3, "_arg0":Ljava/util/Map;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 190
    invoke-virtual {p0, v3}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->setDefaultUserRoutes(Ljava/util/Map;)V

    .line 191
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 192
    nop

    .line 500
    .end local v2    # "cl":Ljava/lang/ClassLoader;
    .end local v3    # "_arg0":Ljava/util/Map;
    :goto_25a
    return v1

    nop

    :pswitch_data_25c
    .packed-switch 0x1
        :pswitch_244
        :pswitch_239
        :pswitch_22b
        :pswitch_21d
        :pswitch_20f
        :pswitch_204
        :pswitch_1f2
        :pswitch_1e0
        :pswitch_1d4
        :pswitch_1c5
        :pswitch_1b9
        :pswitch_1ad
        :pswitch_1a1
        :pswitch_195
        :pswitch_189
        :pswitch_16e
        :pswitch_162
        :pswitch_156
        :pswitch_143
        :pswitch_12c
        :pswitch_120
        :pswitch_105
        :pswitch_f2
        :pswitch_df
        :pswitch_c8
        :pswitch_b5
        :pswitch_9e
        :pswitch_7f
        :pswitch_6c
        :pswitch_60
        :pswitch_54
        :pswitch_31
        :pswitch_1e
    .end packed-switch
.end method
