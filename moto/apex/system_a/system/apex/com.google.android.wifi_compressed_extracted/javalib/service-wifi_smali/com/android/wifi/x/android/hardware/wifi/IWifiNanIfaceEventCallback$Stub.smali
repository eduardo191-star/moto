.class public abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback$Stub;
.super Landroid/os/Binder;
.source "IWifiNanIfaceEventCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 521
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 522
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 523
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->DESCRIPTOR:Ljava/lang/String;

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
    .registers 9

    .line 546
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->DESCRIPTOR:Ljava/lang/String;

    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 548
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 551
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_16
    if-ne p1, v1, :cond_23

    .line 555
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 556
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->getInterfaceVersion()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_23
    const v0, 0xfffffe

    if-ne p1, v0, :cond_33

    .line 560
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 561
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->getInterfaceHash()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_33
    packed-switch p1, :pswitch_data_2be

    .line 905
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 897
    :pswitch_3b
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/wifi/x/android/hardware/wifi/RttResult;

    .line 899
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result p2

    .line 900
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyRangingResults([Lcom/android/wifi/x/android/hardware/wifi/RttResult;B)V

    goto/16 :goto_2bd

    .line 888
    :pswitch_4c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 890
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 891
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyTerminatePairingResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 879
    :pswitch_5e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 881
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 882
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyRespondToBootstrappingIndicationResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 868
    :pswitch_70
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 870
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 872
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 873
    invoke-interface {p0, p1, p3, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyInitiateBootstrappingResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;I)V

    goto/16 :goto_2bd

    .line 861
    :pswitch_86
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingConfirmInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingConfirmInd;

    .line 862
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventBootstrappingConfirm(Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingConfirmInd;)V

    goto/16 :goto_2bd

    .line 854
    :pswitch_93
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;

    .line 855
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventBootstrappingRequest(Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;)V

    goto/16 :goto_2bd

    .line 845
    :pswitch_a0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 847
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 848
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyRespondToPairingIndicationResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 834
    :pswitch_b2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 836
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 838
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 839
    invoke-interface {p0, p1, p3, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyInitiatePairingResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;I)V

    goto/16 :goto_2bd

    .line 827
    :pswitch_c8
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;

    .line 828
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventPairingConfirm(Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;)V

    goto/16 :goto_2bd

    .line 820
    :pswitch_d5
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;

    .line 821
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventPairingRequest(Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;)V

    goto/16 :goto_2bd

    .line 811
    :pswitch_e2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 813
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 814
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyTransmitFollowupResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 802
    :pswitch_f4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 804
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 805
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyResumeResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 793
    :pswitch_106
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 795
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 796
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifySuspendResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 784
    :pswitch_118
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 786
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 787
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyTerminateDataPathResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 775
    :pswitch_12a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 777
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 778
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyStopSubscribeResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 766
    :pswitch_13c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 768
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 769
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyStopPublishResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 755
    :pswitch_14e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 757
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 759
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result p2

    .line 760
    invoke-interface {p0, p1, p3, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyStartSubscribeResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;B)V

    goto/16 :goto_2bd

    .line 744
    :pswitch_164
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 746
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 748
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result p2

    .line 749
    invoke-interface {p0, p1, p3, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyStartPublishResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;B)V

    goto/16 :goto_2bd

    .line 735
    :pswitch_17a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 737
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 738
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyRespondToDataPathIndicationResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 724
    :pswitch_18c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 726
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 728
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 729
    invoke-interface {p0, p1, p3, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyInitiateDataPathResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;I)V

    goto/16 :goto_2bd

    .line 715
    :pswitch_1a2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 717
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 718
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyEnableResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 706
    :pswitch_1b4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 708
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 709
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyDisableResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 697
    :pswitch_1c6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 699
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 700
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyDeleteDataInterfaceResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 688
    :pswitch_1d8
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 690
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 691
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyCreateDataInterfaceResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 679
    :pswitch_1ea
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 681
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 682
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyConfigResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 668
    :pswitch_1fc
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 670
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 672
    sget-object p4, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;

    .line 673
    invoke-interface {p0, p1, p3, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->notifyCapabilitiesResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;)V

    goto/16 :goto_2bd

    .line 661
    :pswitch_216
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanSuspensionModeChangeInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanSuspensionModeChangeInd;

    .line 662
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventSuspensionModeChanged(Lcom/android/wifi/x/android/hardware/wifi/NanSuspensionModeChangeInd;)V

    goto/16 :goto_2bd

    .line 652
    :pswitch_223
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char p1, p1

    .line 654
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 655
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventTransmitFollowup(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 643
    :pswitch_235
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result p1

    .line 645
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 646
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventSubscribeTerminated(BLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto/16 :goto_2bd

    .line 634
    :pswitch_246
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result p1

    .line 636
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 637
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventPublishTerminated(BLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto :goto_2bd

    .line 625
    :pswitch_256
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result p1

    .line 627
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 628
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventMatchExpired(BI)V

    goto :goto_2bd

    .line 618
    :pswitch_262
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;

    .line 619
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventMatch(Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;)V

    goto :goto_2bd

    .line 611
    :pswitch_26e
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;

    .line 612
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventFollowupReceived(Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;)V

    goto :goto_2bd

    .line 604
    :pswitch_27a
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 605
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventDisabled(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)V

    goto :goto_2bd

    .line 597
    :pswitch_286
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 598
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventDataPathTerminated(I)V

    goto :goto_2bd

    .line 590
    :pswitch_28e
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;

    .line 591
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventDataPathScheduleUpdate(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;)V

    goto :goto_2bd

    .line 583
    :pswitch_29a
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;

    .line 584
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventDataPathRequest(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;)V

    goto :goto_2bd

    .line 576
    :pswitch_2a6
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;

    .line 577
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventDataPathConfirm(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;)V

    goto :goto_2bd

    .line 569
    :pswitch_2b2
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/NanClusterEventInd;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/NanClusterEventInd;

    .line 570
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->eventClusterEvent(Lcom/android/wifi/x/android/hardware/wifi/NanClusterEventInd;)V

    :goto_2bd
    return v2

    :pswitch_data_2be
    .packed-switch 0x1
        :pswitch_2b2
        :pswitch_2a6
        :pswitch_29a
        :pswitch_28e
        :pswitch_286
        :pswitch_27a
        :pswitch_26e
        :pswitch_262
        :pswitch_256
        :pswitch_246
        :pswitch_235
        :pswitch_223
        :pswitch_216
        :pswitch_1fc
        :pswitch_1ea
        :pswitch_1d8
        :pswitch_1c6
        :pswitch_1b4
        :pswitch_1a2
        :pswitch_18c
        :pswitch_17a
        :pswitch_164
        :pswitch_14e
        :pswitch_13c
        :pswitch_12a
        :pswitch_118
        :pswitch_106
        :pswitch_f4
        :pswitch_e2
        :pswitch_d5
        :pswitch_c8
        :pswitch_b2
        :pswitch_a0
        :pswitch_93
        :pswitch_86
        :pswitch_70
        :pswitch_5e
        :pswitch_4c
        :pswitch_3b
    .end packed-switch
.end method
