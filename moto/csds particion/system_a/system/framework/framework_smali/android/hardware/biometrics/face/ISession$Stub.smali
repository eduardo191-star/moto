.class public abstract Landroid/hardware/biometrics/face/ISession$Stub;
.super Landroid/os/Binder;
.source "ISession.java"

# interfaces
.implements Landroid/hardware/biometrics/face/ISession;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/biometrics/face/ISession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/biometrics/face/ISession$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_authenticate:I = 0x5

.field static final blacklist TRANSACTION_authenticateWithContext:I = 0xf

.field static final blacklist TRANSACTION_close:I = 0xe

.field static final blacklist TRANSACTION_detectInteraction:I = 0x6

.field static final blacklist TRANSACTION_detectInteractionWithContext:I = 0x11

.field static final blacklist TRANSACTION_enroll:I = 0x4

.field static final blacklist TRANSACTION_enrollWithContext:I = 0x10

.field static final blacklist TRANSACTION_enrollWithOptions:I = 0x13

.field static final blacklist TRANSACTION_enumerateEnrollments:I = 0x7

.field static final blacklist TRANSACTION_generateChallenge:I = 0x1

.field static final blacklist TRANSACTION_getAuthenticatorId:I = 0xb

.field static final blacklist TRANSACTION_getEnrollmentConfig:I = 0x3

.field static final blacklist TRANSACTION_getFeatures:I = 0x9

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_invalidateAuthenticatorId:I = 0xc

.field static final blacklist TRANSACTION_onContextChanged:I = 0x12

.field static final blacklist TRANSACTION_removeEnrollments:I = 0x8

.field static final blacklist TRANSACTION_resetLockout:I = 0xd

.field static final blacklist TRANSACTION_revokeChallenge:I = 0x2

.field static final blacklist TRANSACTION_setFeature:I = 0xa


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 106
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 107
    invoke-virtual {p0}, Landroid/hardware/biometrics/face/ISession$Stub;->markVintfStability()V

    .line 108
    sget-object v0, Landroid/hardware/biometrics/face/ISession$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Landroid/hardware/biometrics/face/ISession$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 109
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/hardware/biometrics/face/ISession;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 116
    if-nez p0, :cond_4

    .line 117
    const/4 v0, 0x0

    return-object v0

    .line 119
    :cond_4
    sget-object v0, Landroid/hardware/biometrics/face/ISession$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 120
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/hardware/biometrics/face/ISession;

    if-eqz v1, :cond_14

    .line 121
    move-object v1, v0

    check-cast v1, Landroid/hardware/biometrics/face/ISession;

    return-object v1

    .line 123
    :cond_14
    new-instance v1, Landroid/hardware/biometrics/face/ISession$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/hardware/biometrics/face/ISession$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 132
    sparse-switch p0, :sswitch_data_4a

    .line 220
    const/4 v0, 0x0

    return-object v0

    .line 212
    :sswitch_5
    const-string v0, "getInterfaceVersion"

    return-object v0

    .line 216
    :sswitch_8
    const-string v0, "getInterfaceHash"

    return-object v0

    .line 208
    :sswitch_b
    const-string v0, "enrollWithOptions"

    return-object v0

    .line 204
    :sswitch_e
    const-string/jumbo v0, "onContextChanged"

    return-object v0

    .line 200
    :sswitch_12
    const-string v0, "detectInteractionWithContext"

    return-object v0

    .line 196
    :sswitch_15
    const-string v0, "enrollWithContext"

    return-object v0

    .line 192
    :sswitch_18
    const-string v0, "authenticateWithContext"

    return-object v0

    .line 188
    :sswitch_1b
    const-string v0, "close"

    return-object v0

    .line 184
    :sswitch_1e
    const-string/jumbo v0, "resetLockout"

    return-object v0

    .line 180
    :sswitch_22
    const-string v0, "invalidateAuthenticatorId"

    return-object v0

    .line 176
    :sswitch_25
    const-string v0, "getAuthenticatorId"

    return-object v0

    .line 172
    :sswitch_28
    const-string/jumbo v0, "setFeature"

    return-object v0

    .line 168
    :sswitch_2c
    const-string v0, "getFeatures"

    return-object v0

    .line 164
    :sswitch_2f
    const-string/jumbo v0, "removeEnrollments"

    return-object v0

    .line 160
    :sswitch_33
    const-string v0, "enumerateEnrollments"

    return-object v0

    .line 156
    :sswitch_36
    const-string v0, "detectInteraction"

    return-object v0

    .line 152
    :sswitch_39
    const-string v0, "authenticate"

    return-object v0

    .line 148
    :sswitch_3c
    const-string v0, "enroll"

    return-object v0

    .line 144
    :sswitch_3f
    const-string v0, "getEnrollmentConfig"

    return-object v0

    .line 140
    :sswitch_42
    const-string/jumbo v0, "revokeChallenge"

    return-object v0

    .line 136
    :sswitch_46
    const-string v0, "generateChallenge"

    return-object v0

    nop

    :sswitch_data_4a
    .sparse-switch
        0x1 -> :sswitch_46
        0x2 -> :sswitch_42
        0x3 -> :sswitch_3f
        0x4 -> :sswitch_3c
        0x5 -> :sswitch_39
        0x6 -> :sswitch_36
        0x7 -> :sswitch_33
        0x8 -> :sswitch_2f
        0x9 -> :sswitch_2c
        0xa -> :sswitch_28
        0xb -> :sswitch_25
        0xc -> :sswitch_22
        0xd -> :sswitch_1e
        0xe -> :sswitch_1b
        0xf -> :sswitch_18
        0x10 -> :sswitch_15
        0x11 -> :sswitch_12
        0x12 -> :sswitch_e
        0x13 -> :sswitch_b
        0xfffffe -> :sswitch_8
        0xffffff -> :sswitch_5
    .end sparse-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 127
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 883
    const v0, 0xfffffe

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 227
    invoke-static {p1}, Landroid/hardware/biometrics/face/ISession$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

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

    .line 231
    move-object/from16 v6, p0

    move/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    sget-object v10, Landroid/hardware/biometrics/face/ISession$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 232
    .local v10, "descriptor":Ljava/lang/String;
    const v0, 0xffffff

    const/4 v11, 0x1

    if-lt v7, v11, :cond_15

    if-gt v7, v0, :cond_15

    .line 233
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 235
    :cond_15
    const v1, 0x5f4e5446

    if-ne v7, v1, :cond_1e

    .line 236
    invoke-virtual {v9, v10}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 237
    return v11

    .line 239
    :cond_1e
    if-ne v7, v0, :cond_2b

    .line 240
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 241
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/biometrics/face/ISession$Stub;->getInterfaceVersion()I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 242
    return v11

    .line 244
    :cond_2b
    const v0, 0xfffffe

    if-ne v7, v0, :cond_3b

    .line 245
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 246
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/biometrics/face/ISession$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 247
    return v11

    .line 249
    :cond_3b
    packed-switch v7, :pswitch_data_1aa

    .line 431
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 422
    :pswitch_43
    sget-object v0, Landroid/hardware/biometrics/face/FaceEnrollOptions;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/biometrics/face/FaceEnrollOptions;

    .line 423
    .local v0, "_arg0":Landroid/hardware/biometrics/face/FaceEnrollOptions;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 424
    invoke-virtual {v6, v0}, Landroid/hardware/biometrics/face/ISession$Stub;->enrollWithOptions(Landroid/hardware/biometrics/face/FaceEnrollOptions;)Landroid/hardware/biometrics/common/ICancellationSignal;

    move-result-object v1

    .line 425
    .local v1, "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 426
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 427
    goto/16 :goto_1a8

    .line 413
    .end local v0    # "_arg0":Landroid/hardware/biometrics/face/FaceEnrollOptions;
    .end local v1    # "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    :pswitch_5a
    sget-object v0, Landroid/hardware/biometrics/common/OperationContext;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/biometrics/common/OperationContext;

    .line 414
    .local v0, "_arg0":Landroid/hardware/biometrics/common/OperationContext;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 415
    invoke-virtual {v6, v0}, Landroid/hardware/biometrics/face/ISession$Stub;->onContextChanged(Landroid/hardware/biometrics/common/OperationContext;)V

    .line 416
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 417
    goto/16 :goto_1a8

    .line 403
    .end local v0    # "_arg0":Landroid/hardware/biometrics/common/OperationContext;
    :pswitch_6d
    sget-object v0, Landroid/hardware/biometrics/common/OperationContext;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/biometrics/common/OperationContext;

    .line 404
    .restart local v0    # "_arg0":Landroid/hardware/biometrics/common/OperationContext;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 405
    invoke-virtual {v6, v0}, Landroid/hardware/biometrics/face/ISession$Stub;->detectInteractionWithContext(Landroid/hardware/biometrics/common/OperationContext;)Landroid/hardware/biometrics/common/ICancellationSignal;

    move-result-object v1

    .line 406
    .restart local v1    # "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 407
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 408
    goto/16 :goto_1a8

    .line 385
    .end local v0    # "_arg0":Landroid/hardware/biometrics/common/OperationContext;
    .end local v1    # "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    :pswitch_84
    sget-object v0, Landroid/hardware/keymaster/HardwareAuthToken;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/hardware/keymaster/HardwareAuthToken;

    .line 387
    .local v12, "_arg0":Landroid/hardware/keymaster/HardwareAuthToken;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readByte()B

    move-result v13

    .line 389
    .local v13, "_arg1":B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v14

    .line 391
    .local v14, "_arg2":[B
    sget-object v0, Landroid/hardware/common/NativeHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/hardware/common/NativeHandle;

    .line 393
    .local v15, "_arg3":Landroid/hardware/common/NativeHandle;
    sget-object v0, Landroid/hardware/biometrics/common/OperationContext;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Landroid/hardware/biometrics/common/OperationContext;

    .line 394
    .local v16, "_arg4":Landroid/hardware/biometrics/common/OperationContext;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 395
    move-object/from16 v0, p0

    move-object v1, v12

    move v2, v13

    move-object v3, v14

    move-object v4, v15

    move-object/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Landroid/hardware/biometrics/face/ISession$Stub;->enrollWithContext(Landroid/hardware/keymaster/HardwareAuthToken;B[BLandroid/hardware/common/NativeHandle;Landroid/hardware/biometrics/common/OperationContext;)Landroid/hardware/biometrics/common/ICancellationSignal;

    move-result-object v0

    .line 396
    .local v0, "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 397
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 398
    goto/16 :goto_1a8

    .line 373
    .end local v0    # "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    .end local v12    # "_arg0":Landroid/hardware/keymaster/HardwareAuthToken;
    .end local v13    # "_arg1":B
    .end local v14    # "_arg2":[B
    .end local v15    # "_arg3":Landroid/hardware/common/NativeHandle;
    .end local v16    # "_arg4":Landroid/hardware/biometrics/common/OperationContext;
    :pswitch_bf
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 375
    .local v0, "_arg0":J
    sget-object v2, Landroid/hardware/biometrics/common/OperationContext;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/biometrics/common/OperationContext;

    .line 376
    .local v2, "_arg1":Landroid/hardware/biometrics/common/OperationContext;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 377
    invoke-virtual {v6, v0, v1, v2}, Landroid/hardware/biometrics/face/ISession$Stub;->authenticateWithContext(JLandroid/hardware/biometrics/common/OperationContext;)Landroid/hardware/biometrics/common/ICancellationSignal;

    move-result-object v3

    .line 378
    .local v3, "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 379
    invoke-virtual {v9, v3}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 380
    goto/16 :goto_1a8

    .line 366
    .end local v0    # "_arg0":J
    .end local v2    # "_arg1":Landroid/hardware/biometrics/common/OperationContext;
    .end local v3    # "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    :pswitch_da
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/biometrics/face/ISession$Stub;->close()V

    .line 367
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 368
    goto/16 :goto_1a8

    .line 358
    :pswitch_e2
    sget-object v0, Landroid/hardware/keymaster/HardwareAuthToken;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/keymaster/HardwareAuthToken;

    .line 359
    .local v0, "_arg0":Landroid/hardware/keymaster/HardwareAuthToken;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 360
    invoke-virtual {v6, v0}, Landroid/hardware/biometrics/face/ISession$Stub;->resetLockout(Landroid/hardware/keymaster/HardwareAuthToken;)V

    .line 361
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 362
    goto/16 :goto_1a8

    .line 351
    .end local v0    # "_arg0":Landroid/hardware/keymaster/HardwareAuthToken;
    :pswitch_f5
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/biometrics/face/ISession$Stub;->invalidateAuthenticatorId()V

    .line 352
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 353
    goto/16 :goto_1a8

    .line 345
    :pswitch_fd
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/biometrics/face/ISession$Stub;->getAuthenticatorId()V

    .line 346
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 347
    goto/16 :goto_1a8

    .line 333
    :pswitch_105
    sget-object v0, Landroid/hardware/keymaster/HardwareAuthToken;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/keymaster/HardwareAuthToken;

    .line 335
    .restart local v0    # "_arg0":Landroid/hardware/keymaster/HardwareAuthToken;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readByte()B

    move-result v1

    .line 337
    .local v1, "_arg1":B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 338
    .local v2, "_arg2":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 339
    invoke-virtual {v6, v0, v1, v2}, Landroid/hardware/biometrics/face/ISession$Stub;->setFeature(Landroid/hardware/keymaster/HardwareAuthToken;BZ)V

    .line 340
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 341
    goto/16 :goto_1a8

    .line 326
    .end local v0    # "_arg0":Landroid/hardware/keymaster/HardwareAuthToken;
    .end local v1    # "_arg1":B
    .end local v2    # "_arg2":Z
    :pswitch_120
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/biometrics/face/ISession$Stub;->getFeatures()V

    .line 327
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 328
    goto/16 :goto_1a8

    .line 318
    :pswitch_128
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 319
    .local v0, "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 320
    invoke-virtual {v6, v0}, Landroid/hardware/biometrics/face/ISession$Stub;->removeEnrollments([I)V

    .line 321
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 322
    goto/16 :goto_1a8

    .line 311
    .end local v0    # "_arg0":[I
    :pswitch_137
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/biometrics/face/ISession$Stub;->enumerateEnrollments()V

    .line 312
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 313
    goto :goto_1a8

    .line 304
    :pswitch_13e
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/biometrics/face/ISession$Stub;->detectInteraction()Landroid/hardware/biometrics/common/ICancellationSignal;

    move-result-object v0

    .line 305
    .local v0, "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 306
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 307
    goto :goto_1a8

    .line 295
    .end local v0    # "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    :pswitch_149
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 296
    .local v0, "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 297
    invoke-virtual {v6, v0, v1}, Landroid/hardware/biometrics/face/ISession$Stub;->authenticate(J)Landroid/hardware/biometrics/common/ICancellationSignal;

    move-result-object v2

    .line 298
    .local v2, "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 299
    invoke-virtual {v9, v2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 300
    goto :goto_1a8

    .line 279
    .end local v0    # "_arg0":J
    .end local v2    # "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    :pswitch_15b
    sget-object v0, Landroid/hardware/keymaster/HardwareAuthToken;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/keymaster/HardwareAuthToken;

    .line 281
    .local v0, "_arg0":Landroid/hardware/keymaster/HardwareAuthToken;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readByte()B

    move-result v1

    .line 283
    .restart local v1    # "_arg1":B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 285
    .local v2, "_arg2":[B
    sget-object v3, Landroid/hardware/common/NativeHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/common/NativeHandle;

    .line 286
    .local v3, "_arg3":Landroid/hardware/common/NativeHandle;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 287
    invoke-virtual {v6, v0, v1, v2, v3}, Landroid/hardware/biometrics/face/ISession$Stub;->enroll(Landroid/hardware/keymaster/HardwareAuthToken;B[BLandroid/hardware/common/NativeHandle;)Landroid/hardware/biometrics/common/ICancellationSignal;

    move-result-object v4

    .line 288
    .local v4, "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 289
    invoke-virtual {v9, v4}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 290
    goto :goto_1a8

    .line 269
    .end local v0    # "_arg0":Landroid/hardware/keymaster/HardwareAuthToken;
    .end local v1    # "_arg1":B
    .end local v2    # "_arg2":[B
    .end local v3    # "_arg3":Landroid/hardware/common/NativeHandle;
    .end local v4    # "_result":Landroid/hardware/biometrics/common/ICancellationSignal;
    :pswitch_181
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readByte()B

    move-result v0

    .line 270
    .local v0, "_arg0":B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 271
    invoke-virtual {v6, v0}, Landroid/hardware/biometrics/face/ISession$Stub;->getEnrollmentConfig(B)[Landroid/hardware/biometrics/face/EnrollmentStageConfig;

    move-result-object v1

    .line 272
    .local v1, "_result":[Landroid/hardware/biometrics/face/EnrollmentStageConfig;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 273
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 274
    goto :goto_1a8

    .line 260
    .end local v0    # "_arg0":B
    .end local v1    # "_result":[Landroid/hardware/biometrics/face/EnrollmentStageConfig;
    :pswitch_193
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 261
    .local v0, "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 262
    invoke-virtual {v6, v0, v1}, Landroid/hardware/biometrics/face/ISession$Stub;->revokeChallenge(J)V

    .line 263
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 264
    goto :goto_1a8

    .line 253
    .end local v0    # "_arg0":J
    :pswitch_1a1
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/biometrics/face/ISession$Stub;->generateChallenge()V

    .line 254
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 255
    nop

    .line 434
    :goto_1a8
    return v11

    nop

    :pswitch_data_1aa
    .packed-switch 0x1
        :pswitch_1a1
        :pswitch_193
        :pswitch_181
        :pswitch_15b
        :pswitch_149
        :pswitch_13e
        :pswitch_137
        :pswitch_128
        :pswitch_120
        :pswitch_105
        :pswitch_fd
        :pswitch_f5
        :pswitch_e2
        :pswitch_da
        :pswitch_bf
        :pswitch_84
        :pswitch_6d
        :pswitch_5a
        :pswitch_43
    .end packed-switch
.end method
