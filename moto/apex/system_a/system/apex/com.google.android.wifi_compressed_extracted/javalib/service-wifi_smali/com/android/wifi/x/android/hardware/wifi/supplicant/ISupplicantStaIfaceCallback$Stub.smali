.class public abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback$Stub;
.super Landroid/os/Binder;
.source "ISupplicantStaIfaceCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 485
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 486
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 487
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->DESCRIPTOR:Ljava/lang/String;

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
    .registers 13

    .line 510
    sget-object v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->DESCRIPTOR:Ljava/lang/String;

    const v5, 0xffffff

    const/4 v6, 0x1

    if-lt p1, v6, :cond_d

    if-gt p1, v5, :cond_d

    .line 512
    invoke-virtual {p2, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v7, 0x5f4e5446

    if-ne p1, v7, :cond_16

    .line 515
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v6

    :cond_16
    if-ne p1, v5, :cond_23

    .line 519
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 520
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->getInterfaceVersion()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    return v6

    :cond_23
    const v4, 0xfffffe

    if-ne p1, v4, :cond_33

    .line 524
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 525
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v6

    :cond_33
    packed-switch p1, :pswitch_data_282

    .line 913
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 907
    :pswitch_3b
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;

    .line 908
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onUsdMessageReceived(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;)V

    goto/16 :goto_281

    .line 900
    :pswitch_48
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;

    .line 901
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onUsdServiceDiscovered(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V

    goto/16 :goto_281

    .line 893
    :pswitch_55
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;

    .line 894
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onUsdPublishReplied(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V

    goto/16 :goto_281

    .line 884
    :pswitch_62
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 886
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 887
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onUsdSubscribeTerminated(II)V

    goto/16 :goto_281

    .line 875
    :pswitch_6f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 877
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 878
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onUsdPublishTerminated(II)V

    goto/16 :goto_281

    .line 866
    :pswitch_7c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 868
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 869
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onUsdSubscribeConfigFailed(II)V

    goto/16 :goto_281

    .line 857
    :pswitch_89
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 859
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 860
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onUsdPublishConfigFailed(II)V

    goto/16 :goto_281

    .line 848
    :pswitch_96
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 850
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 851
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onUsdSubscribeStarted(II)V

    goto/16 :goto_281

    .line 839
    :pswitch_a3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 841
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 842
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onUsdPublishStarted(II)V

    goto/16 :goto_281

    .line 832
    :pswitch_b0
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PmkSaCacheData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PmkSaCacheData;

    .line 833
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onPmkSaCacheAdded(Lcom/android/wifi/x/android/hardware/wifi/supplicant/PmkSaCacheData;)V

    goto/16 :goto_281

    .line 825
    :pswitch_bd
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsResponseStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsResponseStatus;

    .line 826
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onQosPolicyResponseForScs([Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsResponseStatus;)V

    goto/16 :goto_281

    .line 818
    :pswitch_ca
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;

    .line 819
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onSupplicantStateChanged(Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;)V

    goto/16 :goto_281

    .line 811
    :pswitch_d7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 812
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onBssFrequencyChanged(I)V

    goto/16 :goto_281

    .line 804
    :pswitch_e0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 805
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onDppConnectionStatusResultSent(I)V

    goto/16 :goto_281

    .line 797
    :pswitch_e9
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;

    .line 798
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onDppConfigReceived(Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;)V

    goto/16 :goto_281

    .line 790
    :pswitch_f6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 791
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onMloLinksInfoChanged(I)V

    goto/16 :goto_281

    .line 781
    :pswitch_ff
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 783
    sget-object v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;

    .line 784
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onQosPolicyRequest(I[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;)V

    goto/16 :goto_281

    .line 775
    :pswitch_110
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onQosPolicyReset()V

    goto/16 :goto_281

    .line 770
    :pswitch_115
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onWpsEventSuccess()V

    goto/16 :goto_281

    .line 765
    :pswitch_11a
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onWpsEventPbcOverlap()V

    goto/16 :goto_281

    .line 755
    :pswitch_11f
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 757
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 759
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 760
    invoke-interface {p0, v1, v3, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onWpsEventFail([BII)V

    goto/16 :goto_281

    .line 740
    :pswitch_130
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 742
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 744
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 746
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 748
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v5

    move-object v0, p0

    .line 749
    invoke-interface/range {v0 .. v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onStateChanged(I[BI[BZ)V

    goto/16 :goto_281

    .line 731
    :pswitch_14a
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 733
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 734
    invoke-interface {p0, v1, v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onPmkCacheAdded(J[B)V

    goto/16 :goto_281

    .line 724
    :pswitch_157
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 725
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onNetworkRemoved(I)V

    goto/16 :goto_281

    .line 717
    :pswitch_160
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 718
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onNetworkNotFound([B)V

    goto/16 :goto_281

    .line 710
    :pswitch_169
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 711
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onNetworkAdded(I)V

    goto/16 :goto_281

    .line 701
    :pswitch_172
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 703
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 704
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onHs20TermsAndConditionsAcceptanceRequestedNotification([BLjava/lang/String;)V

    goto/16 :goto_281

    .line 690
    :pswitch_17f
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 692
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v2

    .line 694
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 695
    invoke-interface {p0, v1, v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onHs20SubscriptionRemediation([BBLjava/lang/String;)V

    goto/16 :goto_281

    .line 679
    :pswitch_190
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 681
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 683
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 684
    invoke-interface {p0, v1, v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onHs20IconQueryDone([BLjava/lang/String;[B)V

    goto/16 :goto_281

    .line 666
    :pswitch_1a1
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 668
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 670
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 672
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 673
    invoke-interface {p0, v1, v2, v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onHs20DeauthImminentNotice([BIILjava/lang/String;)V

    goto/16 :goto_281

    .line 659
    :pswitch_1b6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 660
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onExtRadioWorkTimeout(I)V

    goto/16 :goto_281

    .line 652
    :pswitch_1bf
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 653
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onExtRadioWorkStart(I)V

    goto/16 :goto_281

    .line 643
    :pswitch_1c8
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 645
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 646
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onEapFailure([BI)V

    goto/16 :goto_281

    .line 637
    :pswitch_1d5
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onDppSuccessConfigSent()V

    goto/16 :goto_281

    .line 623
    :pswitch_1da
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 625
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 627
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 629
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 631
    sget-object v7, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v7}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;

    move-object v0, p0

    .line 632
    invoke-interface/range {v0 .. v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onDppSuccessConfigReceived([BLjava/lang/String;[BILcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;)V

    goto/16 :goto_281

    .line 616
    :pswitch_1f8
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 617
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onDppSuccess(I)V

    goto/16 :goto_281

    .line 609
    :pswitch_201
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 610
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onDppProgress(I)V

    goto/16 :goto_281

    .line 596
    :pswitch_20a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 598
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 600
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 602
    invoke-virtual {p2}, Landroid/os/Parcel;->createCharArray()[C

    move-result-object v4

    .line 603
    invoke-interface {p0, v1, v2, v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onDppFailure(ILjava/lang/String;Ljava/lang/String;[C)V

    goto :goto_281

    .line 585
    :pswitch_21e
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 587
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 589
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 590
    invoke-interface {p0, v1, v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onDisconnected([BZI)V

    goto :goto_281

    .line 576
    :pswitch_22e
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v1

    .line 578
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 579
    invoke-interface {p0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onBssidChanged(B[B)V

    goto :goto_281

    .line 569
    :pswitch_23a
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;

    .line 570
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onBssTmHandlingDone(Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;)V

    goto :goto_281

    .line 558
    :pswitch_246
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 560
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 562
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 563
    invoke-interface {p0, v1, v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onAuxiliarySupplicantEvent(I[BLjava/lang/String;)V

    goto :goto_281

    .line 551
    :pswitch_256
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 552
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onAuthenticationTimeout([B)V

    goto :goto_281

    .line 544
    :pswitch_25e
    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;

    .line 545
    invoke-interface {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onAssociationRejected(Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;)V

    goto :goto_281

    .line 533
    :pswitch_26a
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 535
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;

    .line 537
    sget-object v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/Hs20AnqpData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/Hs20AnqpData;

    .line 538
    invoke-interface {p0, v1, v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/Hs20AnqpData;)V

    :goto_281
    return v6

    :pswitch_data_282
    .packed-switch 0x1
        :pswitch_26a
        :pswitch_25e
        :pswitch_256
        :pswitch_246
        :pswitch_23a
        :pswitch_22e
        :pswitch_21e
        :pswitch_20a
        :pswitch_201
        :pswitch_1f8
        :pswitch_1da
        :pswitch_1d5
        :pswitch_1c8
        :pswitch_1bf
        :pswitch_1b6
        :pswitch_1a1
        :pswitch_190
        :pswitch_17f
        :pswitch_172
        :pswitch_169
        :pswitch_160
        :pswitch_157
        :pswitch_14a
        :pswitch_130
        :pswitch_11f
        :pswitch_11a
        :pswitch_115
        :pswitch_110
        :pswitch_ff
        :pswitch_f6
        :pswitch_e9
        :pswitch_e0
        :pswitch_d7
        :pswitch_ca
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
