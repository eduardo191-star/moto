.class public abstract Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;
.super Landroid/os/Binder;
.source "IVirtualHal.java"

# interfaces
.implements Landroid/hardware/biometrics/fingerprint/IVirtualHal;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/biometrics/fingerprint/IVirtualHal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_resetConfigurations:I = 0x16

.field static final blacklist TRANSACTION_setAuthenticatorId:I = 0x4

.field static final blacklist TRANSACTION_setChallenge:I = 0x5

.field static final blacklist TRANSACTION_setControlIllumination:I = 0x1f

.field static final blacklist TRANSACTION_setDetectInteraction:I = 0x1d

.field static final blacklist TRANSACTION_setDisplayTouch:I = 0x1e

.field static final blacklist TRANSACTION_setEnrollmentHit:I = 0x2

.field static final blacklist TRANSACTION_setEnrollments:I = 0x1

.field static final blacklist TRANSACTION_setLockout:I = 0x11

.field static final blacklist TRANSACTION_setLockoutEnable:I = 0x12

.field static final blacklist TRANSACTION_setLockoutPermanentThreshold:I = 0x15

.field static final blacklist TRANSACTION_setLockoutTimedDuration:I = 0x14

.field static final blacklist TRANSACTION_setLockoutTimedThreshold:I = 0x13

.field static final blacklist TRANSACTION_setMaxEnrollmentPerUser:I = 0x1a

.field static final blacklist TRANSACTION_setNavigationGuesture:I = 0x1c

.field static final blacklist TRANSACTION_setNextEnrollment:I = 0x3

.field static final blacklist TRANSACTION_setOperationAuthenticateAcquired:I = 0xa

.field static final blacklist TRANSACTION_setOperationAuthenticateDuration:I = 0x8

.field static final blacklist TRANSACTION_setOperationAuthenticateError:I = 0x9

.field static final blacklist TRANSACTION_setOperationAuthenticateFails:I = 0x6

.field static final blacklist TRANSACTION_setOperationAuthenticateLatency:I = 0x7

.field static final blacklist TRANSACTION_setOperationDetectInteractionAcquired:I = 0x10

.field static final blacklist TRANSACTION_setOperationDetectInteractionDuration:I = 0xf

.field static final blacklist TRANSACTION_setOperationDetectInteractionError:I = 0xe

.field static final blacklist TRANSACTION_setOperationDetectInteractionLatency:I = 0xd

.field static final blacklist TRANSACTION_setOperationEnrollError:I = 0xb

.field static final blacklist TRANSACTION_setOperationEnrollLatency:I = 0xc

.field static final blacklist TRANSACTION_setSensorId:I = 0x18

.field static final blacklist TRANSACTION_setSensorLocation:I = 0x1b

.field static final blacklist TRANSACTION_setSensorStrength:I = 0x19

.field static final blacklist TRANSACTION_setType:I = 0x17


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 358
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 359
    invoke-virtual {p0}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->markVintfStability()V

    .line 360
    sget-object v0, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 361
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/hardware/biometrics/fingerprint/IVirtualHal;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 368
    if-nez p0, :cond_4

    .line 369
    const/4 v0, 0x0

    return-object v0

    .line 371
    :cond_4
    sget-object v0, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 372
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/hardware/biometrics/fingerprint/IVirtualHal;

    if-eqz v1, :cond_14

    .line 373
    move-object v1, v0

    check-cast v1, Landroid/hardware/biometrics/fingerprint/IVirtualHal;

    return-object v1

    .line 375
    :cond_14
    new-instance v1, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 384
    sparse-switch p0, :sswitch_data_88

    .line 520
    const/4 v0, 0x0

    return-object v0

    .line 512
    :sswitch_5
    const-string v0, "getInterfaceVersion"

    return-object v0

    .line 516
    :sswitch_8
    const-string v0, "getInterfaceHash"

    return-object v0

    .line 508
    :sswitch_b
    const-string/jumbo v0, "setControlIllumination"

    return-object v0

    .line 504
    :sswitch_f
    const-string/jumbo v0, "setDisplayTouch"

    return-object v0

    .line 500
    :sswitch_13
    const-string/jumbo v0, "setDetectInteraction"

    return-object v0

    .line 496
    :sswitch_17
    const-string/jumbo v0, "setNavigationGuesture"

    return-object v0

    .line 492
    :sswitch_1b
    const-string/jumbo v0, "setSensorLocation"

    return-object v0

    .line 488
    :sswitch_1f
    const-string/jumbo v0, "setMaxEnrollmentPerUser"

    return-object v0

    .line 484
    :sswitch_23
    const-string/jumbo v0, "setSensorStrength"

    return-object v0

    .line 480
    :sswitch_27
    const-string/jumbo v0, "setSensorId"

    return-object v0

    .line 476
    :sswitch_2b
    const-string/jumbo v0, "setType"

    return-object v0

    .line 472
    :sswitch_2f
    const-string/jumbo v0, "resetConfigurations"

    return-object v0

    .line 468
    :sswitch_33
    const-string/jumbo v0, "setLockoutPermanentThreshold"

    return-object v0

    .line 464
    :sswitch_37
    const-string/jumbo v0, "setLockoutTimedDuration"

    return-object v0

    .line 460
    :sswitch_3b
    const-string/jumbo v0, "setLockoutTimedThreshold"

    return-object v0

    .line 456
    :sswitch_3f
    const-string/jumbo v0, "setLockoutEnable"

    return-object v0

    .line 452
    :sswitch_43
    const-string/jumbo v0, "setLockout"

    return-object v0

    .line 448
    :sswitch_47
    const-string/jumbo v0, "setOperationDetectInteractionAcquired"

    return-object v0

    .line 444
    :sswitch_4b
    const-string/jumbo v0, "setOperationDetectInteractionDuration"

    return-object v0

    .line 440
    :sswitch_4f
    const-string/jumbo v0, "setOperationDetectInteractionError"

    return-object v0

    .line 436
    :sswitch_53
    const-string/jumbo v0, "setOperationDetectInteractionLatency"

    return-object v0

    .line 432
    :sswitch_57
    const-string/jumbo v0, "setOperationEnrollLatency"

    return-object v0

    .line 428
    :sswitch_5b
    const-string/jumbo v0, "setOperationEnrollError"

    return-object v0

    .line 424
    :sswitch_5f
    const-string/jumbo v0, "setOperationAuthenticateAcquired"

    return-object v0

    .line 420
    :sswitch_63
    const-string/jumbo v0, "setOperationAuthenticateError"

    return-object v0

    .line 416
    :sswitch_67
    const-string/jumbo v0, "setOperationAuthenticateDuration"

    return-object v0

    .line 412
    :sswitch_6b
    const-string/jumbo v0, "setOperationAuthenticateLatency"

    return-object v0

    .line 408
    :sswitch_6f
    const-string/jumbo v0, "setOperationAuthenticateFails"

    return-object v0

    .line 404
    :sswitch_73
    const-string/jumbo v0, "setChallenge"

    return-object v0

    .line 400
    :sswitch_77
    const-string/jumbo v0, "setAuthenticatorId"

    return-object v0

    .line 396
    :sswitch_7b
    const-string/jumbo v0, "setNextEnrollment"

    return-object v0

    .line 392
    :sswitch_7f
    const-string/jumbo v0, "setEnrollmentHit"

    return-object v0

    .line 388
    :sswitch_83
    const-string/jumbo v0, "setEnrollments"

    return-object v0

    nop

    :sswitch_data_88
    .sparse-switch
        0x1 -> :sswitch_83
        0x2 -> :sswitch_7f
        0x3 -> :sswitch_7b
        0x4 -> :sswitch_77
        0x5 -> :sswitch_73
        0x6 -> :sswitch_6f
        0x7 -> :sswitch_6b
        0x8 -> :sswitch_67
        0x9 -> :sswitch_63
        0xa -> :sswitch_5f
        0xb -> :sswitch_5b
        0xc -> :sswitch_57
        0xd -> :sswitch_53
        0xe -> :sswitch_4f
        0xf -> :sswitch_4b
        0x10 -> :sswitch_47
        0x11 -> :sswitch_43
        0x12 -> :sswitch_3f
        0x13 -> :sswitch_3b
        0x14 -> :sswitch_37
        0x15 -> :sswitch_33
        0x16 -> :sswitch_2f
        0x17 -> :sswitch_2b
        0x18 -> :sswitch_27
        0x19 -> :sswitch_23
        0x1a -> :sswitch_1f
        0x1b -> :sswitch_1b
        0x1c -> :sswitch_17
        0x1d -> :sswitch_13
        0x1e -> :sswitch_f
        0x1f -> :sswitch_b
        0xfffffe -> :sswitch_8
        0xffffff -> :sswitch_5
    .end sparse-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 379
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 1581
    const v0, 0xfffffe

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 527
    invoke-static {p1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 10
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 531
    sget-object v0, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 532
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 533
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 535
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 536
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 537
    return v2

    .line 539
    :cond_16
    if-ne p1, v1, :cond_23

    .line 540
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 541
    invoke-virtual {p0}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 542
    return v2

    .line 544
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 545
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 546
    invoke-virtual {p0}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 547
    return v2

    .line 549
    :cond_33
    packed-switch p1, :pswitch_data_1b0

    .line 798
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 791
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 792
    .local v1, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 793
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setControlIllumination(Z)V

    .line 794
    goto/16 :goto_1ae

    .line 783
    .end local v1    # "_arg0":Z
    :pswitch_47
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 784
    .restart local v1    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 785
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setDisplayTouch(Z)V

    .line 786
    goto/16 :goto_1ae

    .line 775
    .end local v1    # "_arg0":Z
    :pswitch_53
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 776
    .restart local v1    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 777
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setDetectInteraction(Z)V

    .line 778
    goto/16 :goto_1ae

    .line 767
    .end local v1    # "_arg0":Z
    :pswitch_5f
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 768
    .restart local v1    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 769
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setNavigationGuesture(Z)V

    .line 770
    goto/16 :goto_1ae

    .line 759
    .end local v1    # "_arg0":Z
    :pswitch_6b
    sget-object v1, Landroid/hardware/biometrics/fingerprint/SensorLocation;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/biometrics/fingerprint/SensorLocation;

    .line 760
    .local v1, "_arg0":Landroid/hardware/biometrics/fingerprint/SensorLocation;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 761
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setSensorLocation(Landroid/hardware/biometrics/fingerprint/SensorLocation;)V

    .line 762
    goto/16 :goto_1ae

    .line 751
    .end local v1    # "_arg0":Landroid/hardware/biometrics/fingerprint/SensorLocation;
    :pswitch_7b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 752
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 753
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setMaxEnrollmentPerUser(I)V

    .line 754
    goto/16 :goto_1ae

    .line 743
    .end local v1    # "_arg0":I
    :pswitch_87
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v1

    .line 744
    .local v1, "_arg0":B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 745
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setSensorStrength(B)V

    .line 746
    goto/16 :goto_1ae

    .line 735
    .end local v1    # "_arg0":B
    :pswitch_93
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 736
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 737
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setSensorId(I)V

    .line 738
    goto/16 :goto_1ae

    .line 727
    .end local v1    # "_arg0":I
    :pswitch_9f
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v1

    .line 728
    .local v1, "_arg0":B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 729
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setType(B)V

    .line 730
    goto/16 :goto_1ae

    .line 721
    .end local v1    # "_arg0":B
    :pswitch_ab
    invoke-virtual {p0}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->resetConfigurations()V

    .line 722
    goto/16 :goto_1ae

    .line 714
    :pswitch_b0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 715
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 716
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setLockoutPermanentThreshold(I)V

    .line 717
    goto/16 :goto_1ae

    .line 706
    .end local v1    # "_arg0":I
    :pswitch_bc
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 707
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 708
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setLockoutTimedDuration(I)V

    .line 709
    goto/16 :goto_1ae

    .line 698
    .end local v1    # "_arg0":I
    :pswitch_c8
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 699
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 700
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setLockoutTimedThreshold(I)V

    .line 701
    goto/16 :goto_1ae

    .line 690
    .end local v1    # "_arg0":I
    :pswitch_d4
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 691
    .local v1, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 692
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setLockoutEnable(Z)V

    .line 693
    goto/16 :goto_1ae

    .line 682
    .end local v1    # "_arg0":Z
    :pswitch_e0
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 683
    .restart local v1    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 684
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setLockout(Z)V

    .line 685
    goto/16 :goto_1ae

    .line 674
    .end local v1    # "_arg0":Z
    :pswitch_ec
    sget-object v1, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;

    .line 675
    .local v1, "_arg0":[Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 676
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationDetectInteractionAcquired([Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;)V

    .line 677
    goto/16 :goto_1ae

    .line 666
    .end local v1    # "_arg0":[Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;
    :pswitch_fc
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 667
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 668
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationDetectInteractionDuration(I)V

    .line 669
    goto/16 :goto_1ae

    .line 658
    .end local v1    # "_arg0":I
    :pswitch_108
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 659
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 660
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationDetectInteractionError(I)V

    .line 661
    goto/16 :goto_1ae

    .line 650
    .end local v1    # "_arg0":I
    :pswitch_114
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 651
    .local v1, "_arg0":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 652
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationDetectInteractionLatency([I)V

    .line 653
    goto/16 :goto_1ae

    .line 642
    .end local v1    # "_arg0":[I
    :pswitch_120
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 643
    .restart local v1    # "_arg0":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 644
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationEnrollLatency([I)V

    .line 645
    goto/16 :goto_1ae

    .line 634
    .end local v1    # "_arg0":[I
    :pswitch_12c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 635
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 636
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationEnrollError(I)V

    .line 637
    goto/16 :goto_1ae

    .line 626
    .end local v1    # "_arg0":I
    :pswitch_138
    sget-object v1, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;

    .line 627
    .local v1, "_arg0":[Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 628
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationAuthenticateAcquired([Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;)V

    .line 629
    goto :goto_1ae

    .line 618
    .end local v1    # "_arg0":[Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;
    :pswitch_147
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 619
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 620
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationAuthenticateError(I)V

    .line 621
    goto :goto_1ae

    .line 610
    .end local v1    # "_arg0":I
    :pswitch_152
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 611
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 612
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationAuthenticateDuration(I)V

    .line 613
    goto :goto_1ae

    .line 602
    .end local v1    # "_arg0":I
    :pswitch_15d
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 603
    .local v1, "_arg0":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 604
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationAuthenticateLatency([I)V

    .line 605
    goto :goto_1ae

    .line 594
    .end local v1    # "_arg0":[I
    :pswitch_168
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 595
    .local v1, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 596
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setOperationAuthenticateFails(Z)V

    .line 597
    goto :goto_1ae

    .line 586
    .end local v1    # "_arg0":Z
    :pswitch_173
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 587
    .local v3, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 588
    invoke-virtual {p0, v3, v4}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setChallenge(J)V

    .line 589
    goto :goto_1ae

    .line 578
    .end local v3    # "_arg0":J
    :pswitch_17e
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 579
    .restart local v3    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 580
    invoke-virtual {p0, v3, v4}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setAuthenticatorId(J)V

    .line 581
    goto :goto_1ae

    .line 570
    .end local v3    # "_arg0":J
    :pswitch_189
    sget-object v1, Landroid/hardware/biometrics/fingerprint/NextEnrollment;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/biometrics/fingerprint/NextEnrollment;

    .line 571
    .local v1, "_arg0":Landroid/hardware/biometrics/fingerprint/NextEnrollment;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 572
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setNextEnrollment(Landroid/hardware/biometrics/fingerprint/NextEnrollment;)V

    .line 573
    goto :goto_1ae

    .line 562
    .end local v1    # "_arg0":Landroid/hardware/biometrics/fingerprint/NextEnrollment;
    :pswitch_198
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 563
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 564
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setEnrollmentHit(I)V

    .line 565
    goto :goto_1ae

    .line 554
    .end local v1    # "_arg0":I
    :pswitch_1a3
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 555
    .local v1, "_arg0":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 556
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/fingerprint/IVirtualHal$Stub;->setEnrollments([I)V

    .line 557
    nop

    .line 801
    .end local v1    # "_arg0":[I
    :goto_1ae
    return v2

    nop

    :pswitch_data_1b0
    .packed-switch 0x1
        :pswitch_1a3
        :pswitch_198
        :pswitch_189
        :pswitch_17e
        :pswitch_173
        :pswitch_168
        :pswitch_15d
        :pswitch_152
        :pswitch_147
        :pswitch_138
        :pswitch_12c
        :pswitch_120
        :pswitch_114
        :pswitch_108
        :pswitch_fc
        :pswitch_ec
        :pswitch_e0
        :pswitch_d4
        :pswitch_c8
        :pswitch_bc
        :pswitch_b0
        :pswitch_ab
        :pswitch_9f
        :pswitch_93
        :pswitch_87
        :pswitch_7b
        :pswitch_6b
        :pswitch_5f
        :pswitch_53
        :pswitch_47
        :pswitch_3b
    .end packed-switch
.end method
