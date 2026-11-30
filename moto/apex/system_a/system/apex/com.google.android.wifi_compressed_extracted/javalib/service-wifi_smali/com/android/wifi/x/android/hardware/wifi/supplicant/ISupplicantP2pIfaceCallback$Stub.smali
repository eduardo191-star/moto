.class public abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback$Stub;
.super Landroid/os/Binder;
.source "ISupplicantP2pIfaceCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 371
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 372
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 373
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 17

    .line 396
    sget-object v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->DESCRIPTOR:Ljava/lang/String;

    const v5, 0xffffff

    const/4 v11, 0x1

    if-lt p1, v11, :cond_d

    if-gt p1, v5, :cond_d

    .line 398
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v6, 0x5f4e5446

    if-ne p1, v6, :cond_16

    .line 401
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v11

    :cond_16
    if-ne p1, v5, :cond_23

    .line 405
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 406
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->getInterfaceVersion()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    return v11

    :cond_23
    const v4, 0xfffffe

    if-ne p1, v4, :cond_33

    .line 410
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 411
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v11

    :cond_33
    packed-switch p1, :pswitch_data_212

    .line 708
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 700
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 702
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 703
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onUsdBasedServiceAdvertisementTerminated(II)V

    goto/16 :goto_210

    .line 691
    :pswitch_48
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 693
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 694
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onUsdBasedServiceDiscoveryTerminated(II)V

    goto/16 :goto_210

    .line 684
    :pswitch_55
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;

    .line 685
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onUsdBasedServiceDiscoveryResult(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;)V

    goto/16 :goto_210

    .line 677
    :pswitch_62
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;

    .line 678
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onInvitationReceivedWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;)V

    goto/16 :goto_210

    .line 670
    :pswitch_6f
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGoNegotiationReqEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGoNegotiationReqEventParams;

    .line 671
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onGoNegotiationRequestWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGoNegotiationReqEventParams;)V

    goto/16 :goto_210

    .line 663
    :pswitch_7c
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;

    .line 664
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onDeviceFoundWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;)V

    goto/16 :goto_210

    .line 656
    :pswitch_89
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;

    .line 657
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onProvisionDiscoveryCompletedEvent(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;)V

    goto/16 :goto_210

    .line 649
    :pswitch_96
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;

    .line 650
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onPeerClientDisconnected(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;)V

    goto/16 :goto_210

    .line 642
    :pswitch_a3
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;

    .line 643
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onPeerClientJoined(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;)V

    goto/16 :goto_210

    .line 635
    :pswitch_b0
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;

    .line 636
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onGroupStartedWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;)V

    goto/16 :goto_210

    .line 610
    :pswitch_bd
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 612
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 614
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 616
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 618
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 620
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v6

    .line 622
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 624
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v8

    .line 626
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v9

    .line 628
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v10

    move-object v0, p0

    .line 629
    invoke-interface/range {v0 .. v10}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onDeviceFoundWithVendorElements([B[B[BLjava/lang/String;IBI[B[B[B)V

    goto/16 :goto_210

    .line 601
    :pswitch_eb
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 603
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 604
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onGroupFrequencyChanged(Ljava/lang/String;I)V

    goto/16 :goto_210

    .line 592
    :pswitch_f8
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 594
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 595
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onStaDeauthorized([B[B)V

    goto/16 :goto_210

    .line 583
    :pswitch_105
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 585
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 586
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onStaAuthorized([B[B)V

    goto/16 :goto_210

    .line 572
    :pswitch_112
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 574
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    .line 576
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 577
    invoke-interface {p0, v1, v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onServiceDiscoveryResponse([BC[B)V

    goto/16 :goto_210

    .line 549
    :pswitch_124
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 551
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 553
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 555
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 557
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 559
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v6

    .line 561
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 563
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v8

    .line 565
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v9

    move-object v0, p0

    .line 566
    invoke-interface/range {v0 .. v9}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onR2DeviceFound([B[B[BLjava/lang/String;IBI[B[B)V

    goto/16 :goto_210

    .line 534
    :pswitch_14e
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 536
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 538
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v3

    .line 540
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 542
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    .line 543
    invoke-interface/range {v0 .. v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onProvisionDiscoveryCompleted([BZBILjava/lang/String;)V

    goto/16 :goto_210

    .line 525
    :pswitch_168
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 527
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 528
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onInvitationResult([BI)V

    goto/16 :goto_210

    .line 510
    :pswitch_175
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 512
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 514
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 516
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 518
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    move-object v0, p0

    .line 519
    invoke-interface/range {v0 .. v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onInvitationReceived([B[B[BII)V

    goto/16 :goto_210

    .line 489
    :pswitch_18f
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 491
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 493
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 495
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 497
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 499
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 501
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v7

    .line 503
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v8

    move-object v0, p0

    .line 504
    invoke-interface/range {v0 .. v8}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onGroupStarted(Ljava/lang/String;Z[BI[BLjava/lang/String;[BZ)V

    goto :goto_210

    .line 480
    :pswitch_1b4
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 482
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 483
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onGroupRemoved(Ljava/lang/String;Z)V

    goto :goto_210

    .line 474
    :pswitch_1c0
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onGroupFormationSuccess()V

    goto :goto_210

    .line 468
    :pswitch_1c4
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 469
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onGroupFormationFailure(Ljava/lang/String;)V

    goto :goto_210

    .line 459
    :pswitch_1cc
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 461
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 462
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onGoNegotiationRequest([BI)V

    goto :goto_210

    .line 452
    :pswitch_1d8
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 453
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onGoNegotiationCompleted(I)V

    goto :goto_210

    .line 446
    :pswitch_1e0
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onFindStopped()V

    goto :goto_210

    .line 440
    :pswitch_1e4
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 441
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onDeviceLost([B)V

    goto :goto_210

    .line 419
    :pswitch_1ec
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 421
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 423
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 425
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 427
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 429
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v6

    .line 431
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 433
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v8

    move-object v0, p0

    .line 434
    invoke-interface/range {v0 .. v8}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->onDeviceFound([B[B[BLjava/lang/String;IBI[B)V

    :goto_210
    return v11

    nop

    :pswitch_data_212
    .packed-switch 0x1
        :pswitch_1ec
        :pswitch_1e4
        :pswitch_1e0
        :pswitch_1d8
        :pswitch_1cc
        :pswitch_1c4
        :pswitch_1c0
        :pswitch_1b4
        :pswitch_18f
        :pswitch_175
        :pswitch_168
        :pswitch_14e
        :pswitch_124
        :pswitch_112
        :pswitch_105
        :pswitch_f8
        :pswitch_eb
        :pswitch_bd
        :pswitch_b0
        :pswitch_a3
        :pswitch_96
        :pswitch_89
        :pswitch_7c
        :pswitch_6f
        :pswitch_62
        :pswitch_55
        :pswitch_48
        :pswitch_3b
    .end packed-switch
.end method
