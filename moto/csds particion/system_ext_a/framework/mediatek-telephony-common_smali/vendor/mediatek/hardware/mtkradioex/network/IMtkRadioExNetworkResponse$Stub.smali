.class public abstract Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExNetworkResponse.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_abortFemtocellListResponse:I = 0x1

.field static final blacklist TRANSACTION_cancelAvailableNetworksResponse:I = 0x2

.field static final blacklist TRANSACTION_cfgA2offsetResponse:I = 0x3

.field static final blacklist TRANSACTION_cfgB1offsetResponse:I = 0x4

.field static final blacklist TRANSACTION_clearLteAvailableFileResponse:I = 0x5

.field static final blacklist TRANSACTION_deactivateNrScgCommunicationResponse:I = 0x6

.field static final blacklist TRANSACTION_enableCAPlusBandWidthFilterResponse:I = 0x8

.field static final blacklist TRANSACTION_enableSCGfailureResponse:I = 0x9

.field static final blacklist TRANSACTION_get4x4MimoEnabledResponse:I = 0xa

.field static final blacklist TRANSACTION_getAllBandModeResponse:I = 0xb

.field static final blacklist TRANSACTION_getApcInfoResponse:I = 0xc

.field static final blacklist TRANSACTION_getAvailableNetworksWithActResponse:I = 0xd

.field static final blacklist TRANSACTION_getBandModeResponse:I = 0xe

.field static final blacklist TRANSACTION_getBandPriorityListResponse:I = 0xf

.field static final blacklist TRANSACTION_getCALinkCapabilityListResponse:I = 0x10

.field static final blacklist TRANSACTION_getCALinkEnableStatusResponse:I = 0x11

.field static final blacklist TRANSACTION_getCaBandModeResponse:I = 0x12

.field static final blacklist TRANSACTION_getCampedFemtoCellInfoResponse:I = 0x13

.field static final blacklist TRANSACTION_getCurrentPOLListResponse:I = 0x14

.field static final blacklist TRANSACTION_getDeactivateNrScgCommunicationResponse:I = 0x15

.field static final blacklist TRANSACTION_getDisable2GResponse:I = 0x16

.field static final blacklist TRANSACTION_getFemtocellListResponse:I = 0x17

.field static final blacklist TRANSACTION_getIWlanRegistrationStateResponse:I = 0x18

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_getLte1xRttCellListResponse:I = 0x19

.field static final blacklist TRANSACTION_getLteBsrTimerResponse:I = 0x1a

.field static final blacklist TRANSACTION_getLteDataResponse:I = 0x1b

.field static final blacklist TRANSACTION_getLteRRCStateResponse:I = 0x1c

.field static final blacklist TRANSACTION_getLteReleaseVersionResponse:I = 0x1d

.field static final blacklist TRANSACTION_getLteScanDurationResponse:I = 0x1e

.field static final blacklist TRANSACTION_getPOLCapabilityResponse:I = 0x1f

.field static final blacklist TRANSACTION_getPlmnNameFromSE13TableResponse:I = 0x20

.field static final blacklist TRANSACTION_getQamEnabledResponse:I = 0x21

.field static final blacklist TRANSACTION_getRoamingEnableResponse:I = 0x22

.field static final blacklist TRANSACTION_getSignalStrengthWithWcdmaEcioResponse:I = 0x23

.field static final blacklist TRANSACTION_getSuggestedPlmnListResponse:I = 0x24

.field static final blacklist TRANSACTION_getTOEInfoResponse:I = 0x25

.field static final blacklist TRANSACTION_getTm9EnabledResponse:I = 0x26

.field static final blacklist TRANSACTION_queryFemtoCellSystemSelectionModeResponse:I = 0x27

.field static final blacklist TRANSACTION_selectFemtocellResponse:I = 0x28

.field static final blacklist TRANSACTION_set4x4MimoEnabledResponse:I = 0x29

.field static final blacklist TRANSACTION_setApcModeResponse:I = 0x2a

.field static final blacklist TRANSACTION_setBandPriorityListResponse:I = 0x2b

.field static final blacklist TRANSACTION_setBgsrchDeltaSleepTimerResponse:I = 0x2c

.field static final blacklist TRANSACTION_setCALinkEnableStatusResponse:I = 0x2d

.field static final blacklist TRANSACTION_setCarrierAggregationModeResponse:I = 0x7

.field static final blacklist TRANSACTION_setDisable2GResponse:I = 0x2e

.field static final blacklist TRANSACTION_setFemtoCellSystemSelectionModeResponse:I = 0x2f

.field static final blacklist TRANSACTION_setLteBandEnableStatusResponse:I = 0x30

.field static final blacklist TRANSACTION_setLteBsrTimerResponse:I = 0x31

.field static final blacklist TRANSACTION_setLteReleaseVersionResponse:I = 0x32

.field static final blacklist TRANSACTION_setLteScanDurationResponse:I = 0x33

.field static final blacklist TRANSACTION_setNROptionResponse:I = 0x34

.field static final blacklist TRANSACTION_setNetworkSelectionModeManualWithActResponse:I = 0x35

.field static final blacklist TRANSACTION_setNrBandModeResponse:I = 0x36

.field static final blacklist TRANSACTION_setPOLEntryResponse:I = 0x37

.field static final blacklist TRANSACTION_setQamEnabledResponse:I = 0x38

.field static final blacklist TRANSACTION_setRoamingEnableResponse:I = 0x3d

.field static final blacklist TRANSACTION_setSearchRatResponse:I = 0x39

.field static final blacklist TRANSACTION_setSearchStoredFreqInfoResponse:I = 0x3a

.field static final blacklist TRANSACTION_setServiceStateToModemResponse:I = 0x3b

.field static final blacklist TRANSACTION_setTm9EnabledResponse:I = 0x3c


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 221
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 222
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->markVintfStability()V

    .line 223
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 224
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 231
    if-nez p0, :cond_4

    .line 232
    const/4 v0, 0x0

    return-object v0

    .line 234
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 235
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;

    if-eqz v1, :cond_14

    .line 236
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;

    return-object v1

    .line 238
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 242
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 11
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 246
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 247
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 248
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 250
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 251
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 252
    return v2

    .line 254
    :cond_16
    if-ne p1, v1, :cond_23

    .line 255
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 256
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 257
    return v2

    .line 259
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 260
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 261
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 262
    return v2

    .line 264
    :cond_33
    packed-switch p1, :pswitch_data_4a4

    .line 826
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 819
    :pswitch_3b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 820
    .local v1, "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 821
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setRoamingEnableResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 822
    goto/16 :goto_4a3

    .line 811
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_4b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 812
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 813
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setTm9EnabledResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 814
    goto/16 :goto_4a3

    .line 803
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_5b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 804
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 805
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setServiceStateToModemResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 806
    goto/16 :goto_4a3

    .line 795
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_6b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 796
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 797
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setSearchStoredFreqInfoResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 798
    goto/16 :goto_4a3

    .line 787
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_7b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 788
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 789
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setSearchRatResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 790
    goto/16 :goto_4a3

    .line 779
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_8b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 780
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 781
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setQamEnabledResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 782
    goto/16 :goto_4a3

    .line 771
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_9b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 772
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 773
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setPOLEntryResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 774
    goto/16 :goto_4a3

    .line 763
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_ab
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 764
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 765
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setNrBandModeResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 766
    goto/16 :goto_4a3

    .line 755
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_bb
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 756
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 757
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setNetworkSelectionModeManualWithActResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 758
    goto/16 :goto_4a3

    .line 747
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_cb
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 748
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 749
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setNROptionResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 750
    goto/16 :goto_4a3

    .line 739
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_db
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 740
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 741
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setLteScanDurationResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 742
    goto/16 :goto_4a3

    .line 731
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_eb
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 732
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 733
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setLteReleaseVersionResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 734
    goto/16 :goto_4a3

    .line 723
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_fb
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 724
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 725
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setLteBsrTimerResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 726
    goto/16 :goto_4a3

    .line 715
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_10b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 716
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 717
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setLteBandEnableStatusResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 718
    goto/16 :goto_4a3

    .line 707
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_11b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 708
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 709
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setFemtoCellSystemSelectionModeResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 710
    goto/16 :goto_4a3

    .line 699
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_12b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 700
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 701
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setDisable2GResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 702
    goto/16 :goto_4a3

    .line 691
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_13b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 692
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 693
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setCALinkEnableStatusResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 694
    goto/16 :goto_4a3

    .line 683
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_14b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 684
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 685
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setBgsrchDeltaSleepTimerResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 686
    goto/16 :goto_4a3

    .line 675
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_15b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 676
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 677
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setBandPriorityListResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 678
    goto/16 :goto_4a3

    .line 667
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_16b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 668
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 669
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setApcModeResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 670
    goto/16 :goto_4a3

    .line 659
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_17b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 660
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 661
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->set4x4MimoEnabledResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 662
    goto/16 :goto_4a3

    .line 651
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_18b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 652
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 653
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->selectFemtocellResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 654
    goto/16 :goto_4a3

    .line 641
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_19b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 643
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 644
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 645
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->queryFemtoCellSystemSelectionModeResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 646
    goto/16 :goto_4a3

    .line 629
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :pswitch_1af
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 631
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 633
    .local v3, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v4

    .line 634
    .local v4, "_arg2":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 635
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getTm9EnabledResponse(Landroid/hardware/radio/RadioResponseInfo;ZZ)V

    .line 636
    goto/16 :goto_4a3

    .line 615
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Z
    .end local v4    # "_arg2":Z
    :pswitch_1c7
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 617
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 619
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 621
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 622
    .local v5, "_arg3":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 623
    invoke-virtual {p0, v1, v3, v4, v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getTOEInfoResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 624
    goto/16 :goto_4a3

    .line 605
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Ljava/lang/String;
    .end local v5    # "_arg3":Ljava/lang/String;
    :pswitch_1e3
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 607
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v3

    .line 608
    .local v3, "_arg1":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 609
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getSuggestedPlmnListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 610
    goto/16 :goto_4a3

    .line 595
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[Ljava/lang/String;
    :pswitch_1f7
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 597
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;

    .line 598
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 599
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getSignalStrengthWithWcdmaEcioResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;)V

    .line 600
    goto/16 :goto_4a3

    .line 585
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;
    :pswitch_20f
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 587
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 588
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 589
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getRoamingEnableResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 590
    goto/16 :goto_4a3

    .line 573
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[I
    :pswitch_223
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 575
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 577
    .local v3, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v4

    .line 578
    .local v4, "_arg2":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 579
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getQamEnabledResponse(Landroid/hardware/radio/RadioResponseInfo;ZZ)V

    .line 580
    goto/16 :goto_4a3

    .line 563
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Z
    .end local v4    # "_arg2":Z
    :pswitch_23b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 565
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 566
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 567
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getPlmnNameFromSE13TableResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V

    .line 568
    goto/16 :goto_4a3

    .line 553
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_24f
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 555
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 556
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 557
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getPOLCapabilityResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 558
    goto/16 :goto_4a3

    .line 543
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[I
    :pswitch_263
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 545
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 546
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 547
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getLteScanDurationResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 548
    goto/16 :goto_4a3

    .line 533
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :pswitch_277
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 535
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 536
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 537
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getLteReleaseVersionResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 538
    goto/16 :goto_4a3

    .line 523
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :pswitch_28b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 525
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 526
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 527
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getLteRRCStateResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 528
    goto/16 :goto_4a3

    .line 513
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :pswitch_29f
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 515
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/network/LteData;

    .line 516
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/network/LteData;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 517
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getLteDataResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/network/LteData;)V

    .line 518
    goto/16 :goto_4a3

    .line 503
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/network/LteData;
    :pswitch_2b7
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 505
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 506
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 507
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getLteBsrTimerResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 508
    goto/16 :goto_4a3

    .line 493
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :pswitch_2cb
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 495
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/network/Lte1xRttCellInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lvendor/mediatek/hardware/mtkradioex/network/Lte1xRttCellInfo;

    .line 496
    .local v3, "_arg1":[Lvendor/mediatek/hardware/mtkradioex/network/Lte1xRttCellInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 497
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getLte1xRttCellListResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/network/Lte1xRttCellInfo;)V

    .line 498
    goto/16 :goto_4a3

    .line 483
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[Lvendor/mediatek/hardware/mtkradioex/network/Lte1xRttCellInfo;
    :pswitch_2e3
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 485
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 486
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 487
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getIWlanRegistrationStateResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 488
    goto/16 :goto_4a3

    .line 473
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :pswitch_2f7
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 475
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v3

    .line 476
    .local v3, "_arg1":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 477
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getFemtocellListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 478
    goto/16 :goto_4a3

    .line 463
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[Ljava/lang/String;
    :pswitch_30b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 465
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 466
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 467
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getDisable2GResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 468
    goto/16 :goto_4a3

    .line 451
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :pswitch_31f
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 453
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 455
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 456
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 457
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getDeactivateNrScgCommunicationResponse(Landroid/hardware/radio/RadioResponseInfo;II)V

    .line 458
    goto/16 :goto_4a3

    .line 441
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    :pswitch_337
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 443
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v3

    .line 444
    .local v3, "_arg1":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 445
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getCurrentPOLListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 446
    goto/16 :goto_4a3

    .line 431
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[Ljava/lang/String;
    :pswitch_34b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 433
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v3

    .line 434
    .restart local v3    # "_arg1":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 435
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getCampedFemtoCellInfoResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 436
    goto/16 :goto_4a3

    .line 421
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[Ljava/lang/String;
    :pswitch_35f
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 423
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 424
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 425
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getCaBandModeResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 426
    goto/16 :goto_4a3

    .line 411
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[I
    :pswitch_373
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 413
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 414
    .local v3, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 415
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getCALinkEnableStatusResponse(Landroid/hardware/radio/RadioResponseInfo;Z)V

    .line 416
    goto/16 :goto_4a3

    .line 401
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Z
    :pswitch_387
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 403
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v3

    .line 404
    .local v3, "_arg1":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 405
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getCALinkCapabilityListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 406
    goto/16 :goto_4a3

    .line 391
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[Ljava/lang/String;
    :pswitch_39b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 393
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 394
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 395
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getBandPriorityListResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 396
    goto/16 :goto_4a3

    .line 381
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[I
    :pswitch_3af
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 383
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 384
    .restart local v3    # "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 385
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getBandModeResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 386
    goto/16 :goto_4a3

    .line 371
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[I
    :pswitch_3c3
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 373
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;

    .line 374
    .local v3, "_arg1":[Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 375
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getAvailableNetworksWithActResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;)V

    .line 376
    goto/16 :goto_4a3

    .line 361
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;
    :pswitch_3db
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 363
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 364
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 365
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getApcInfoResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 366
    goto/16 :goto_4a3

    .line 351
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":[I
    :pswitch_3ef
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 353
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v3, Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;

    .line 354
    .local v3, "_arg1":Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 355
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->getAllBandModeResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;)V

    .line 356
    goto/16 :goto_4a3

    .line 341
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;
    :pswitch_407
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 343
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 344
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 345
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->get4x4MimoEnabledResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 346
    goto/16 :goto_4a3

    .line 333
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v3    # "_arg1":I
    :pswitch_41b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 334
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 335
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->enableSCGfailureResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 336
    goto/16 :goto_4a3

    .line 325
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_42b
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 326
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 327
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->enableCAPlusBandWidthFilterResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 328
    goto :goto_4a3

    .line 317
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_43a
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 318
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 319
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->setCarrierAggregationModeResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 320
    goto :goto_4a3

    .line 309
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_449
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 310
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 311
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->deactivateNrScgCommunicationResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 312
    goto :goto_4a3

    .line 301
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_458
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 302
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 303
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->clearLteAvailableFileResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 304
    goto :goto_4a3

    .line 293
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_467
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 294
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 295
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->cfgB1offsetResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 296
    goto :goto_4a3

    .line 285
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_476
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 286
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 287
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->cfgA2offsetResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 288
    goto :goto_4a3

    .line 277
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_485
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 278
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 279
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->cancelAvailableNetworksResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 280
    goto :goto_4a3

    .line 269
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_494
    sget-object v1, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioResponseInfo;

    .line 270
    .restart local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 271
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->abortFemtocellListResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 272
    nop

    .line 829
    .end local v1    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :goto_4a3
    return v2

    :pswitch_data_4a4
    .packed-switch 0x1
        :pswitch_494
        :pswitch_485
        :pswitch_476
        :pswitch_467
        :pswitch_458
        :pswitch_449
        :pswitch_43a
        :pswitch_42b
        :pswitch_41b
        :pswitch_407
        :pswitch_3ef
        :pswitch_3db
        :pswitch_3c3
        :pswitch_3af
        :pswitch_39b
        :pswitch_387
        :pswitch_373
        :pswitch_35f
        :pswitch_34b
        :pswitch_337
        :pswitch_31f
        :pswitch_30b
        :pswitch_2f7
        :pswitch_2e3
        :pswitch_2cb
        :pswitch_2b7
        :pswitch_29f
        :pswitch_28b
        :pswitch_277
        :pswitch_263
        :pswitch_24f
        :pswitch_23b
        :pswitch_223
        :pswitch_20f
        :pswitch_1f7
        :pswitch_1e3
        :pswitch_1c7
        :pswitch_1af
        :pswitch_19b
        :pswitch_18b
        :pswitch_17b
        :pswitch_16b
        :pswitch_15b
        :pswitch_14b
        :pswitch_13b
        :pswitch_12b
        :pswitch_11b
        :pswitch_10b
        :pswitch_fb
        :pswitch_eb
        :pswitch_db
        :pswitch_cb
        :pswitch_bb
        :pswitch_ab
        :pswitch_9b
        :pswitch_8b
        :pswitch_7b
        :pswitch_6b
        :pswitch_5b
        :pswitch_4b
        :pswitch_3b
    .end packed-switch
.end method
