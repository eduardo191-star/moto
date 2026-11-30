.class public abstract Landroid/os/IStatsManagerService$Stub;
.super Landroid/os/Binder;
.source "IStatsManagerService.java"

# interfaces
.implements Landroid/os/IStatsManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/IStatsManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/IStatsManagerService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_addConfiguration:I = 0xa

.field static final blacklist TRANSACTION_addConfigurationFd:I = 0x12

.field static final blacklist TRANSACTION_getData:I = 0x9

.field static final blacklist TRANSACTION_getDataFd:I = 0x11

.field static final blacklist TRANSACTION_getMetadata:I = 0x8

.field static final blacklist TRANSACTION_getRegisteredExperimentIds:I = 0x7

.field static final blacklist TRANSACTION_querySql:I = 0xe

.field static final blacklist TRANSACTION_registerPullAtomCallback:I = 0xc

.field static final blacklist TRANSACTION_removeActiveConfigsChangedOperation:I = 0x4

.field static final blacklist TRANSACTION_removeConfiguration:I = 0xb

.field static final blacklist TRANSACTION_removeDataFetchOperation:I = 0x2

.field static final blacklist TRANSACTION_removeRestrictedMetricsChangedOperation:I = 0x10

.field static final blacklist TRANSACTION_setActiveConfigsChangedOperation:I = 0x3

.field static final blacklist TRANSACTION_setBroadcastSubscriber:I = 0x5

.field static final blacklist TRANSACTION_setDataFetchOperation:I = 0x1

.field static final blacklist TRANSACTION_setRestrictedMetricsChangedOperation:I = 0xf

.field static final blacklist TRANSACTION_unregisterPullAtomCallback:I = 0xd

.field static final blacklist TRANSACTION_unsetBroadcastSubscriber:I = 0x6


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 199
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 200
    const-string v0, "android.os.IStatsManagerService"

    invoke-virtual {p0, p0, v0}, Landroid/os/IStatsManagerService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 201
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/os/IStatsManagerService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 208
    if-nez p0, :cond_4

    .line 209
    const/4 v0, 0x0

    return-object v0

    .line 211
    :cond_4
    const-string v0, "android.os.IStatsManagerService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 212
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/os/IStatsManagerService;

    if-eqz v1, :cond_14

    .line 213
    move-object v1, v0

    check-cast v1, Landroid/os/IStatsManagerService;

    return-object v1

    .line 215
    :cond_14
    new-instance v1, Landroid/os/IStatsManagerService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/os/IStatsManagerService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 224
    packed-switch p0, :pswitch_data_3c

    .line 300
    const/4 v0, 0x0

    return-object v0

    .line 296
    :pswitch_5
    const-string v0, "addConfigurationFd"

    return-object v0

    .line 292
    :pswitch_8
    const-string v0, "getDataFd"

    return-object v0

    .line 288
    :pswitch_b
    const-string v0, "removeRestrictedMetricsChangedOperation"

    return-object v0

    .line 284
    :pswitch_e
    const-string v0, "setRestrictedMetricsChangedOperation"

    return-object v0

    .line 280
    :pswitch_11
    const-string v0, "querySql"

    return-object v0

    .line 276
    :pswitch_14
    const-string v0, "unregisterPullAtomCallback"

    return-object v0

    .line 272
    :pswitch_17
    const-string v0, "registerPullAtomCallback"

    return-object v0

    .line 268
    :pswitch_1a
    const-string v0, "removeConfiguration"

    return-object v0

    .line 264
    :pswitch_1d
    const-string v0, "addConfiguration"

    return-object v0

    .line 260
    :pswitch_20
    const-string v0, "getData"

    return-object v0

    .line 256
    :pswitch_23
    const-string v0, "getMetadata"

    return-object v0

    .line 252
    :pswitch_26
    const-string v0, "getRegisteredExperimentIds"

    return-object v0

    .line 248
    :pswitch_29
    const-string v0, "unsetBroadcastSubscriber"

    return-object v0

    .line 244
    :pswitch_2c
    const-string v0, "setBroadcastSubscriber"

    return-object v0

    .line 240
    :pswitch_2f
    const-string v0, "removeActiveConfigsChangedOperation"

    return-object v0

    .line 236
    :pswitch_32
    const-string v0, "setActiveConfigsChangedOperation"

    return-object v0

    .line 232
    :pswitch_35
    const-string v0, "removeDataFetchOperation"

    return-object v0

    .line 228
    :pswitch_38
    const-string v0, "setDataFetchOperation"

    return-object v0

    nop

    :pswitch_data_3c
    .packed-switch 0x1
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

    .line 219
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 972
    const/16 v0, 0x11

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 307
    invoke-static {p1}, Landroid/os/IStatsManagerService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 16
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 311
    move-object v8, p3

    const-string v9, "android.os.IStatsManagerService"

    .line 312
    .local v9, "descriptor":Ljava/lang/String;
    const/4 v10, 0x1

    if-lt p1, v10, :cond_e

    const v1, 0xffffff

    if-gt p1, v1, :cond_e

    .line 313
    invoke-virtual {p2, v9}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 315
    :cond_e
    const v1, 0x5f4e5446

    if-ne p1, v1, :cond_17

    .line 316
    invoke-virtual {p3, v9}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 317
    return v10

    .line 319
    :cond_17
    packed-switch p1, :pswitch_data_18c

    .line 523
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 513
    :pswitch_1f
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 515
    .local v1, "_arg0":J
    sget-object v3, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelFileDescriptor;

    .line 517
    .local v3, "_arg1":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 518
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/os/IStatsManagerService$Stub;->addConfigurationFd(JLandroid/os/ParcelFileDescriptor;Ljava/lang/String;)V

    .line 519
    goto/16 :goto_18b

    .line 502
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Landroid/os/ParcelFileDescriptor;
    .end local v4    # "_arg2":Ljava/lang/String;
    :pswitch_34
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 504
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 506
    .local v3, "_arg1":Ljava/lang/String;
    sget-object v4, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/ParcelFileDescriptor;

    .line 507
    .local v4, "_arg2":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/os/IStatsManagerService$Stub;->getDataFd(JLjava/lang/String;Landroid/os/ParcelFileDescriptor;)V

    .line 508
    goto/16 :goto_18b

    .line 492
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Landroid/os/ParcelFileDescriptor;
    :pswitch_49
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 494
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 495
    .restart local v3    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/IStatsManagerService$Stub;->removeRestrictedMetricsChangedOperation(JLjava/lang/String;)V

    .line 496
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 497
    goto/16 :goto_18b

    .line 479
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_59
    sget-object v1, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    .line 481
    .local v1, "_arg0":Landroid/app/PendingIntent;
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 483
    .local v2, "_arg1":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 484
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/os/IStatsManagerService$Stub;->setRestrictedMetricsChangedOperation(Landroid/app/PendingIntent;JLjava/lang/String;)[J

    move-result-object v5

    .line 485
    .local v5, "_result":[J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 486
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 487
    goto/16 :goto_18b

    .line 462
    .end local v1    # "_arg0":Landroid/app/PendingIntent;
    .end local v2    # "_arg1":J
    .end local v4    # "_arg2":Ljava/lang/String;
    .end local v5    # "_result":[J
    :pswitch_75
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 464
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 466
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 468
    .local v3, "_arg2":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/os/IStatsQueryCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IStatsQueryCallback;

    move-result-object v4

    .line 470
    .local v4, "_arg3":Landroid/os/IStatsQueryCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    .line 472
    .local v5, "_arg4":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 473
    .local v7, "_arg5":Ljava/lang/String;
    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Landroid/os/IStatsManagerService$Stub;->querySql(Ljava/lang/String;I[BLandroid/os/IStatsQueryCallback;JLjava/lang/String;)V

    .line 474
    goto/16 :goto_18b

    .line 455
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":[B
    .end local v4    # "_arg3":Landroid/os/IStatsQueryCallback;
    .end local v5    # "_arg4":J
    .end local v7    # "_arg5":Ljava/lang/String;
    :pswitch_97
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 456
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/os/IStatsManagerService$Stub;->unregisterPullAtomCallback(I)V

    .line 457
    goto/16 :goto_18b

    .line 440
    .end local v1    # "_arg0":I
    :pswitch_a0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 442
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 444
    .local v2, "_arg1":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    .line 446
    .local v4, "_arg2":J
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v6

    .line 448
    .local v6, "_arg3":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v7

    invoke-static {v7}, Landroid/os/IPullAtomCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPullAtomCallback;

    move-result-object v7

    .line 449
    .local v7, "_arg4":Landroid/os/IPullAtomCallback;
    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Landroid/os/IStatsManagerService$Stub;->registerPullAtomCallback(IJJ[ILandroid/os/IPullAtomCallback;)V

    .line 450
    goto/16 :goto_18b

    .line 430
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":J
    .end local v4    # "_arg2":J
    .end local v6    # "_arg3":[I
    .end local v7    # "_arg4":Landroid/os/IPullAtomCallback;
    :pswitch_be
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 432
    .local v1, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 433
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/IStatsManagerService$Stub;->removeConfiguration(JLjava/lang/String;)V

    .line 434
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 435
    goto/16 :goto_18b

    .line 418
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_ce
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 420
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 422
    .local v3, "_arg1":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 423
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/os/IStatsManagerService$Stub;->addConfiguration(J[BLjava/lang/String;)V

    .line 424
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 425
    goto/16 :goto_18b

    .line 407
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":[B
    .end local v4    # "_arg2":Ljava/lang/String;
    :pswitch_e2
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 409
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 410
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/IStatsManagerService$Stub;->getData(JLjava/lang/String;)[B

    move-result-object v4

    .line 411
    .local v4, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 412
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 413
    goto/16 :goto_18b

    .line 398
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_result":[B
    :pswitch_f6
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 399
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/os/IStatsManagerService$Stub;->getMetadata(Ljava/lang/String;)[B

    move-result-object v2

    .line 400
    .local v2, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 401
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 402
    goto/16 :goto_18b

    .line 390
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":[B
    :pswitch_106
    invoke-virtual {p0}, Landroid/os/IStatsManagerService$Stub;->getRegisteredExperimentIds()[J

    move-result-object v1

    .line 391
    .local v1, "_result":[J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 392
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 393
    goto/16 :goto_18b

    .line 379
    .end local v1    # "_result":[J
    :pswitch_112
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 381
    .local v1, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 383
    .local v3, "_arg1":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 384
    .local v5, "_arg2":Ljava/lang/String;
    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/os/IStatsManagerService$Stub;->unsetBroadcastSubscriber(JJLjava/lang/String;)V

    .line 385
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 386
    goto :goto_18b

    .line 365
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":J
    .end local v5    # "_arg2":Ljava/lang/String;
    :pswitch_126
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 367
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 369
    .restart local v3    # "_arg1":J
    sget-object v0, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/app/PendingIntent;

    .line 371
    .local v5, "_arg2":Landroid/app/PendingIntent;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 372
    .local v6, "_arg3":Ljava/lang/String;
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/os/IStatsManagerService$Stub;->setBroadcastSubscriber(JJLandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 373
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 374
    goto :goto_18b

    .line 357
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":J
    .end local v5    # "_arg2":Landroid/app/PendingIntent;
    .end local v6    # "_arg3":Ljava/lang/String;
    :pswitch_143
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 358
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/os/IStatsManagerService$Stub;->removeActiveConfigsChangedOperation(Ljava/lang/String;)V

    .line 359
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 360
    goto :goto_18b

    .line 346
    .end local v1    # "_arg0":Ljava/lang/String;
    :pswitch_14e
    sget-object v1, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    .line 348
    .local v1, "_arg0":Landroid/app/PendingIntent;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 349
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/os/IStatsManagerService$Stub;->setActiveConfigsChangedOperation(Landroid/app/PendingIntent;Ljava/lang/String;)[J

    move-result-object v3

    .line 350
    .local v3, "_result":[J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 351
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 352
    goto :goto_18b

    .line 336
    .end local v1    # "_arg0":Landroid/app/PendingIntent;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":[J
    :pswitch_165
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 338
    .local v1, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 339
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/IStatsManagerService$Stub;->removeDataFetchOperation(JLjava/lang/String;)V

    .line 340
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 341
    goto :goto_18b

    .line 324
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_174
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 326
    .restart local v1    # "_arg0":J
    sget-object v3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/PendingIntent;

    .line 328
    .local v3, "_arg1":Landroid/app/PendingIntent;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 329
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/os/IStatsManagerService$Stub;->setDataFetchOperation(JLandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 330
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 331
    nop

    .line 526
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Landroid/app/PendingIntent;
    .end local v4    # "_arg2":Ljava/lang/String;
    :goto_18b
    return v10

    :pswitch_data_18c
    .packed-switch 0x1
        :pswitch_174
        :pswitch_165
        :pswitch_14e
        :pswitch_143
        :pswitch_126
        :pswitch_112
        :pswitch_106
        :pswitch_f6
        :pswitch_e2
        :pswitch_ce
        :pswitch_be
        :pswitch_a0
        :pswitch_97
        :pswitch_75
        :pswitch_59
        :pswitch_49
        :pswitch_34
        :pswitch_1f
    .end packed-switch
.end method
