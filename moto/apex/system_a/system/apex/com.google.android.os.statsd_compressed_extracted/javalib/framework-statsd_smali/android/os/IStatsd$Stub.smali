.class public abstract Landroid/os/IStatsd$Stub;
.super Landroid/os/Binder;
.source "IStatsd.java"

# interfaces
.implements Landroid/os/IStatsd;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/IStatsd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/IStatsd$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_addConfiguration:I = 0xd

.field static final blacklist TRANSACTION_addConfigurationFd:I = 0x23

.field static final blacklist TRANSACTION_addSubscription:I = 0x1f

.field static final blacklist TRANSACTION_allPullersFromBootRegistered:I = 0x15

.field static final blacklist TRANSACTION_bootCompleted:I = 0x2

.field static final blacklist TRANSACTION_flushSubscription:I = 0x21

.field static final blacklist TRANSACTION_getData:I = 0xb

.field static final blacklist TRANSACTION_getDataFd:I = 0x22

.field static final blacklist TRANSACTION_getMetadata:I = 0xc

.field static final blacklist TRANSACTION_getRegisteredExperimentIds:I = 0x1a

.field static final blacklist TRANSACTION_informAlarmForSubscriberTriggeringFired:I = 0x6

.field static final blacklist TRANSACTION_informAllUidData:I = 0x8

.field static final blacklist TRANSACTION_informAnomalyAlarmFired:I = 0x4

.field static final blacklist TRANSACTION_informDeviceShutdown:I = 0x7

.field static final blacklist TRANSACTION_informOnePackage:I = 0x9

.field static final blacklist TRANSACTION_informOnePackageRemoved:I = 0xa

.field static final blacklist TRANSACTION_informPollAlarmFired:I = 0x5

.field static final blacklist TRANSACTION_querySql:I = 0x1c

.field static final blacklist TRANSACTION_registerNativePullAtomCallback:I = 0x17

.field static final blacklist TRANSACTION_registerPullAtomCallback:I = 0x16

.field static final blacklist TRANSACTION_removeActiveConfigsChangedOperation:I = 0x11

.field static final blacklist TRANSACTION_removeConfiguration:I = 0x12

.field static final blacklist TRANSACTION_removeDataFetchOperation:I = 0xf

.field static final blacklist TRANSACTION_removeRestrictedMetricsChangedOperation:I = 0x1e

.field static final blacklist TRANSACTION_removeSubscription:I = 0x20

.field static final blacklist TRANSACTION_setActiveConfigsChangedOperation:I = 0x10

.field static final blacklist TRANSACTION_setBroadcastSubscriber:I = 0x13

.field static final blacklist TRANSACTION_setDataFetchOperation:I = 0xe

.field static final blacklist TRANSACTION_setRestrictedMetricsChangedOperation:I = 0x1d

.field static final blacklist TRANSACTION_statsCompanionReady:I = 0x3

.field static final blacklist TRANSACTION_systemRunning:I = 0x1

.field static final blacklist TRANSACTION_unregisterNativePullAtomCallback:I = 0x19

.field static final blacklist TRANSACTION_unregisterPullAtomCallback:I = 0x18

.field static final blacklist TRANSACTION_unsetBroadcastSubscriber:I = 0x14

.field static final blacklist TRANSACTION_updateProperties:I = 0x1b


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 330
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 331
    const-string v0, "android.os.IStatsd"

    invoke-virtual {p0, p0, v0}, Landroid/os/IStatsd$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 332
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/os/IStatsd;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 339
    if-nez p0, :cond_4

    .line 340
    const/4 v0, 0x0

    return-object v0

    .line 342
    :cond_4
    const-string v0, "android.os.IStatsd"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 343
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/os/IStatsd;

    if-eqz v1, :cond_14

    .line 344
    move-object v1, v0

    check-cast v1, Landroid/os/IStatsd;

    return-object v1

    .line 346
    :cond_14
    new-instance v1, Landroid/os/IStatsd$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/os/IStatsd$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 355
    packed-switch p0, :pswitch_data_6e

    .line 499
    const/4 v0, 0x0

    return-object v0

    .line 495
    :pswitch_5
    const-string v0, "addConfigurationFd"

    return-object v0

    .line 491
    :pswitch_8
    const-string v0, "getDataFd"

    return-object v0

    .line 487
    :pswitch_b
    const-string v0, "flushSubscription"

    return-object v0

    .line 483
    :pswitch_e
    const-string v0, "removeSubscription"

    return-object v0

    .line 479
    :pswitch_11
    const-string v0, "addSubscription"

    return-object v0

    .line 475
    :pswitch_14
    const-string v0, "removeRestrictedMetricsChangedOperation"

    return-object v0

    .line 471
    :pswitch_17
    const-string v0, "setRestrictedMetricsChangedOperation"

    return-object v0

    .line 467
    :pswitch_1a
    const-string v0, "querySql"

    return-object v0

    .line 463
    :pswitch_1d
    const-string v0, "updateProperties"

    return-object v0

    .line 459
    :pswitch_20
    const-string v0, "getRegisteredExperimentIds"

    return-object v0

    .line 455
    :pswitch_23
    const-string v0, "unregisterNativePullAtomCallback"

    return-object v0

    .line 451
    :pswitch_26
    const-string v0, "unregisterPullAtomCallback"

    return-object v0

    .line 447
    :pswitch_29
    const-string v0, "registerNativePullAtomCallback"

    return-object v0

    .line 443
    :pswitch_2c
    const-string v0, "registerPullAtomCallback"

    return-object v0

    .line 439
    :pswitch_2f
    const-string v0, "allPullersFromBootRegistered"

    return-object v0

    .line 435
    :pswitch_32
    const-string v0, "unsetBroadcastSubscriber"

    return-object v0

    .line 431
    :pswitch_35
    const-string v0, "setBroadcastSubscriber"

    return-object v0

    .line 427
    :pswitch_38
    const-string v0, "removeConfiguration"

    return-object v0

    .line 423
    :pswitch_3b
    const-string v0, "removeActiveConfigsChangedOperation"

    return-object v0

    .line 419
    :pswitch_3e
    const-string v0, "setActiveConfigsChangedOperation"

    return-object v0

    .line 415
    :pswitch_41
    const-string v0, "removeDataFetchOperation"

    return-object v0

    .line 411
    :pswitch_44
    const-string v0, "setDataFetchOperation"

    return-object v0

    .line 407
    :pswitch_47
    const-string v0, "addConfiguration"

    return-object v0

    .line 403
    :pswitch_4a
    const-string v0, "getMetadata"

    return-object v0

    .line 399
    :pswitch_4d
    const-string v0, "getData"

    return-object v0

    .line 395
    :pswitch_50
    const-string v0, "informOnePackageRemoved"

    return-object v0

    .line 391
    :pswitch_53
    const-string v0, "informOnePackage"

    return-object v0

    .line 387
    :pswitch_56
    const-string v0, "informAllUidData"

    return-object v0

    .line 383
    :pswitch_59
    const-string v0, "informDeviceShutdown"

    return-object v0

    .line 379
    :pswitch_5c
    const-string v0, "informAlarmForSubscriberTriggeringFired"

    return-object v0

    .line 375
    :pswitch_5f
    const-string v0, "informPollAlarmFired"

    return-object v0

    .line 371
    :pswitch_62
    const-string v0, "informAnomalyAlarmFired"

    return-object v0

    .line 367
    :pswitch_65
    const-string v0, "statsCompanionReady"

    return-object v0

    .line 363
    :pswitch_68
    const-string v0, "bootCompleted"

    return-object v0

    .line 359
    :pswitch_6b
    const-string v0, "systemRunning"

    return-object v0

    :pswitch_data_6e
    .packed-switch 0x1
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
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

    .line 350
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 1633
    const/16 v0, 0x22

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 506
    invoke-static {p1}, Landroid/os/IStatsd$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 18
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 510
    move-object v9, p2

    move-object/from16 v10, p3

    const-string v11, "android.os.IStatsd"

    .line 511
    .local v11, "descriptor":Ljava/lang/String;
    const/4 v12, 0x1

    if-lt p1, v12, :cond_10

    const v1, 0xffffff

    if-gt p1, v1, :cond_10

    .line 512
    invoke-virtual {p2, v11}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 514
    :cond_10
    const v1, 0x5f4e5446

    if-ne p1, v1, :cond_19

    .line 515
    invoke-virtual {v10, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 516
    return v12

    .line 518
    :cond_19
    packed-switch p1, :pswitch_data_268

    .line 860
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 850
    :pswitch_21
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 852
    .local v1, "_arg0":J
    sget-object v3, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelFileDescriptor;

    .line 854
    .local v3, "_arg1":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 855
    .local v4, "_arg2":I
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/os/IStatsd$Stub;->addConfigurationFd(JLandroid/os/ParcelFileDescriptor;I)V

    .line 856
    goto/16 :goto_266

    .line 839
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Landroid/os/ParcelFileDescriptor;
    .end local v4    # "_arg2":I
    :pswitch_36
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 841
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 843
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/ParcelFileDescriptor;

    .line 844
    .local v4, "_arg2":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/os/IStatsd$Stub;->getDataFd(JILandroid/os/ParcelFileDescriptor;)V

    .line 845
    goto/16 :goto_266

    .line 832
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/ParcelFileDescriptor;
    :pswitch_4b
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/os/IStatsSubscriptionCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IStatsSubscriptionCallback;

    move-result-object v1

    .line 833
    .local v1, "_arg0":Landroid/os/IStatsSubscriptionCallback;
    invoke-virtual {p0, v1}, Landroid/os/IStatsd$Stub;->flushSubscription(Landroid/os/IStatsSubscriptionCallback;)V

    .line 834
    goto/16 :goto_266

    .line 825
    .end local v1    # "_arg0":Landroid/os/IStatsSubscriptionCallback;
    :pswitch_58
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/os/IStatsSubscriptionCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IStatsSubscriptionCallback;

    move-result-object v1

    .line 826
    .restart local v1    # "_arg0":Landroid/os/IStatsSubscriptionCallback;
    invoke-virtual {p0, v1}, Landroid/os/IStatsd$Stub;->removeSubscription(Landroid/os/IStatsSubscriptionCallback;)V

    .line 827
    goto/16 :goto_266

    .line 816
    .end local v1    # "_arg0":Landroid/os/IStatsSubscriptionCallback;
    :pswitch_65
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 818
    .local v1, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/os/IStatsSubscriptionCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IStatsSubscriptionCallback;

    move-result-object v2

    .line 819
    .local v2, "_arg1":Landroid/os/IStatsSubscriptionCallback;
    invoke-virtual {p0, v1, v2}, Landroid/os/IStatsd$Stub;->addSubscription([BLandroid/os/IStatsSubscriptionCallback;)V

    .line 820
    goto/16 :goto_266

    .line 804
    .end local v1    # "_arg0":[B
    .end local v2    # "_arg1":Landroid/os/IStatsSubscriptionCallback;
    :pswitch_76
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 806
    .local v1, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 808
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 809
    .local v4, "_arg2":I
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/os/IStatsd$Stub;->removeRestrictedMetricsChangedOperation(JLjava/lang/String;I)V

    .line 810
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 811
    goto/16 :goto_266

    .line 789
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":I
    :pswitch_8a
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 791
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 793
    .restart local v3    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/os/IPendingIntentRef$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPendingIntentRef;

    move-result-object v4

    .line 795
    .local v4, "_arg2":Landroid/os/IPendingIntentRef;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 796
    .local v5, "_arg3":I
    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/os/IStatsd$Stub;->setRestrictedMetricsChangedOperation(JLjava/lang/String;Landroid/os/IPendingIntentRef;I)[J

    move-result-object v6

    .line 797
    .local v6, "_result":[J
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 798
    invoke-virtual {v10, v6}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 799
    goto/16 :goto_266

    .line 770
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Landroid/os/IPendingIntentRef;
    .end local v5    # "_arg3":I
    .end local v6    # "_result":[J
    :pswitch_ab
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 772
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 774
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 776
    .local v3, "_arg2":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/IStatsQueryCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IStatsQueryCallback;

    move-result-object v4

    .line 778
    .local v4, "_arg3":Landroid/os/IStatsQueryCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    .line 780
    .local v5, "_arg4":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 782
    .local v7, "_arg5":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 783
    .local v8, "_arg6":I
    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Landroid/os/IStatsd$Stub;->querySql(Ljava/lang/String;I[BLandroid/os/IStatsQueryCallback;JLjava/lang/String;I)V

    .line 784
    goto/16 :goto_266

    .line 763
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":[B
    .end local v4    # "_arg3":Landroid/os/IStatsQueryCallback;
    .end local v5    # "_arg4":J
    .end local v7    # "_arg5":Ljava/lang/String;
    .end local v8    # "_arg6":I
    :pswitch_d1
    sget-object v1, Landroid/util/PropertyParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/util/PropertyParcel;

    .line 764
    .local v1, "_arg0":[Landroid/util/PropertyParcel;
    invoke-virtual {p0, v1}, Landroid/os/IStatsd$Stub;->updateProperties([Landroid/util/PropertyParcel;)V

    .line 765
    goto/16 :goto_266

    .line 755
    .end local v1    # "_arg0":[Landroid/util/PropertyParcel;
    :pswitch_de
    invoke-virtual {p0}, Landroid/os/IStatsd$Stub;->getRegisteredExperimentIds()[J

    move-result-object v1

    .line 756
    .local v1, "_result":[J
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 757
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 758
    goto/16 :goto_266

    .line 749
    .end local v1    # "_result":[J
    :pswitch_ea
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 750
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/os/IStatsd$Stub;->unregisterNativePullAtomCallback(I)V

    .line 751
    goto/16 :goto_266

    .line 740
    .end local v1    # "_arg0":I
    :pswitch_f3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 742
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 743
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/os/IStatsd$Stub;->unregisterPullAtomCallback(II)V

    .line 744
    goto/16 :goto_266

    .line 725
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_100
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 727
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 729
    .local v2, "_arg1":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    .line 731
    .local v4, "_arg2":J
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v6

    .line 733
    .local v6, "_arg3":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v7

    invoke-static {v7}, Landroid/os/IPullAtomCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPullAtomCallback;

    move-result-object v7

    .line 734
    .local v7, "_arg4":Landroid/os/IPullAtomCallback;
    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Landroid/os/IStatsd$Stub;->registerNativePullAtomCallback(IJJ[ILandroid/os/IPullAtomCallback;)V

    .line 735
    goto/16 :goto_266

    .line 708
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":J
    .end local v4    # "_arg2":J
    .end local v6    # "_arg3":[I
    .end local v7    # "_arg4":Landroid/os/IPullAtomCallback;
    :pswitch_11e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 710
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 712
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 714
    .local v3, "_arg2":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    .line 716
    .local v5, "_arg3":J
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v7

    .line 718
    .local v7, "_arg4":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/IPullAtomCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPullAtomCallback;

    move-result-object v8

    .line 719
    .local v8, "_arg5":Landroid/os/IPullAtomCallback;
    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Landroid/os/IStatsd$Stub;->registerPullAtomCallback(IIJJ[ILandroid/os/IPullAtomCallback;)V

    .line 720
    goto/16 :goto_266

    .line 702
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":J
    .end local v5    # "_arg3":J
    .end local v7    # "_arg4":[I
    .end local v8    # "_arg5":Landroid/os/IPullAtomCallback;
    :pswitch_140
    invoke-virtual {p0}, Landroid/os/IStatsd$Stub;->allPullersFromBootRegistered()V

    .line 703
    goto/16 :goto_266

    .line 691
    :pswitch_145
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 693
    .local v1, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 695
    .local v3, "_arg1":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 696
    .local v5, "_arg2":I
    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/os/IStatsd$Stub;->unsetBroadcastSubscriber(JJI)V

    .line 697
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 698
    goto/16 :goto_266

    .line 677
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":J
    .end local v5    # "_arg2":I
    :pswitch_15a
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 679
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 681
    .restart local v3    # "_arg1":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/IPendingIntentRef$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPendingIntentRef;

    move-result-object v5

    .line 683
    .local v5, "_arg2":Landroid/os/IPendingIntentRef;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 684
    .local v6, "_arg3":I
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/os/IStatsd$Stub;->setBroadcastSubscriber(JJLandroid/os/IPendingIntentRef;I)V

    .line 685
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 686
    goto/16 :goto_266

    .line 667
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":J
    .end local v5    # "_arg2":Landroid/os/IPendingIntentRef;
    .end local v6    # "_arg3":I
    :pswitch_177
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 669
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 670
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/IStatsd$Stub;->removeConfiguration(JI)V

    .line 671
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 672
    goto/16 :goto_266

    .line 659
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":I
    :pswitch_187
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 660
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/os/IStatsd$Stub;->removeActiveConfigsChangedOperation(I)V

    .line 661
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 662
    goto/16 :goto_266

    .line 648
    .end local v1    # "_arg0":I
    :pswitch_193
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/os/IPendingIntentRef$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPendingIntentRef;

    move-result-object v1

    .line 650
    .local v1, "_arg0":Landroid/os/IPendingIntentRef;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 651
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/os/IStatsd$Stub;->setActiveConfigsChangedOperation(Landroid/os/IPendingIntentRef;I)[J

    move-result-object v3

    .line 652
    .local v3, "_result":[J
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 653
    invoke-virtual {v10, v3}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 654
    goto/16 :goto_266

    .line 638
    .end local v1    # "_arg0":Landroid/os/IPendingIntentRef;
    .end local v2    # "_arg1":I
    .end local v3    # "_result":[J
    :pswitch_1ab
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 640
    .local v1, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 641
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/IStatsd$Stub;->removeDataFetchOperation(JI)V

    .line 642
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 643
    goto/16 :goto_266

    .line 626
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":I
    :pswitch_1bb
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 628
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/os/IPendingIntentRef$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPendingIntentRef;

    move-result-object v3

    .line 630
    .local v3, "_arg1":Landroid/os/IPendingIntentRef;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 631
    .local v4, "_arg2":I
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/os/IStatsd$Stub;->setDataFetchOperation(JLandroid/os/IPendingIntentRef;I)V

    .line 632
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 633
    goto/16 :goto_266

    .line 614
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Landroid/os/IPendingIntentRef;
    .end local v4    # "_arg2":I
    :pswitch_1d3
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 616
    .restart local v1    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 618
    .local v3, "_arg1":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 619
    .restart local v4    # "_arg2":I
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/os/IStatsd$Stub;->addConfiguration(J[BI)V

    .line 620
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 621
    goto/16 :goto_266

    .line 606
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":[B
    .end local v4    # "_arg2":I
    :pswitch_1e7
    invoke-virtual {p0}, Landroid/os/IStatsd$Stub;->getMetadata()[B

    move-result-object v1

    .line 607
    .local v1, "_result":[B
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 608
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 609
    goto/16 :goto_266

    .line 596
    .end local v1    # "_result":[B
    :pswitch_1f3
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 598
    .local v1, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 599
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/IStatsd$Stub;->getData(JI)[B

    move-result-object v4

    .line 600
    .local v4, "_result":[B
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 601
    invoke-virtual {v10, v4}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 602
    goto :goto_266

    .line 587
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":I
    .end local v4    # "_result":[B
    :pswitch_206
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 589
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 590
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/os/IStatsd$Stub;->informOnePackageRemoved(Ljava/lang/String;I)V

    .line 591
    goto :goto_266

    .line 570
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    :pswitch_212
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 572
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 574
    .restart local v2    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 576
    .local v3, "_arg2":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 578
    .local v5, "_arg3":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 580
    .local v6, "_arg4":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v7

    .line 581
    .local v7, "_arg5":[B
    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Landroid/os/IStatsd$Stub;->informOnePackage(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;[B)V

    .line 582
    goto :goto_266

    .line 563
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":J
    .end local v5    # "_arg3":Ljava/lang/String;
    .end local v6    # "_arg4":Ljava/lang/String;
    .end local v7    # "_arg5":[B
    :pswitch_22f
    sget-object v1, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/ParcelFileDescriptor;

    .line 564
    .local v1, "_arg0":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p0, v1}, Landroid/os/IStatsd$Stub;->informAllUidData(Landroid/os/ParcelFileDescriptor;)V

    .line 565
    goto :goto_266

    .line 556
    .end local v1    # "_arg0":Landroid/os/ParcelFileDescriptor;
    :pswitch_23b
    invoke-virtual {p0}, Landroid/os/IStatsd$Stub;->informDeviceShutdown()V

    .line 557
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 558
    goto :goto_266

    .line 550
    :pswitch_242
    invoke-virtual {p0}, Landroid/os/IStatsd$Stub;->informAlarmForSubscriberTriggeringFired()V

    .line 551
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 552
    goto :goto_266

    .line 544
    :pswitch_249
    invoke-virtual {p0}, Landroid/os/IStatsd$Stub;->informPollAlarmFired()V

    .line 545
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 546
    goto :goto_266

    .line 538
    :pswitch_250
    invoke-virtual {p0}, Landroid/os/IStatsd$Stub;->informAnomalyAlarmFired()V

    .line 539
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 540
    goto :goto_266

    .line 532
    :pswitch_257
    invoke-virtual {p0}, Landroid/os/IStatsd$Stub;->statsCompanionReady()V

    .line 533
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 534
    goto :goto_266

    .line 527
    :pswitch_25e
    invoke-virtual {p0}, Landroid/os/IStatsd$Stub;->bootCompleted()V

    .line 528
    goto :goto_266

    .line 522
    :pswitch_262
    invoke-virtual {p0}, Landroid/os/IStatsd$Stub;->systemRunning()V

    .line 523
    nop

    .line 863
    :goto_266
    return v12

    nop

    :pswitch_data_268
    .packed-switch 0x1
        :pswitch_262
        :pswitch_25e
        :pswitch_257
        :pswitch_250
        :pswitch_249
        :pswitch_242
        :pswitch_23b
        :pswitch_22f
        :pswitch_212
        :pswitch_206
        :pswitch_1f3
        :pswitch_1e7
        :pswitch_1d3
        :pswitch_1bb
        :pswitch_1ab
        :pswitch_193
        :pswitch_187
        :pswitch_177
        :pswitch_15a
        :pswitch_145
        :pswitch_140
        :pswitch_11e
        :pswitch_100
        :pswitch_f3
        :pswitch_ea
        :pswitch_de
        :pswitch_d1
        :pswitch_ab
        :pswitch_8a
        :pswitch_76
        :pswitch_65
        :pswitch_58
        :pswitch_4b
        :pswitch_36
        :pswitch_21
    .end packed-switch
.end method
