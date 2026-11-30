.class public abstract Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExNetwork.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_abortFemtocellList:I = 0x1

.field static final blacklist TRANSACTION_cancelAvailableNetworks:I = 0x2

.field static final blacklist TRANSACTION_cfgA2offset:I = 0x3

.field static final blacklist TRANSACTION_cfgB1offset:I = 0x4

.field static final blacklist TRANSACTION_clearLteAvailableFile:I = 0x5

.field static final blacklist TRANSACTION_deactivateNrScgCommunication:I = 0x6

.field static final blacklist TRANSACTION_enableCAPlusBandWidthFilter:I = 0x8

.field static final blacklist TRANSACTION_enableSCGfailure:I = 0x9

.field static final blacklist TRANSACTION_get4x4MimoEnabled:I = 0xa

.field static final blacklist TRANSACTION_getAllBandMode:I = 0xb

.field static final blacklist TRANSACTION_getApcInfo:I = 0xc

.field static final blacklist TRANSACTION_getAvailableNetworksWithAct:I = 0xd

.field static final blacklist TRANSACTION_getBandMode:I = 0xe

.field static final blacklist TRANSACTION_getBandPriorityList:I = 0xf

.field static final blacklist TRANSACTION_getCALinkCapabilityList:I = 0x10

.field static final blacklist TRANSACTION_getCALinkEnableStatus:I = 0x11

.field static final blacklist TRANSACTION_getCaBandMode:I = 0x12

.field static final blacklist TRANSACTION_getCampedFemtoCellInfo:I = 0x13

.field static final blacklist TRANSACTION_getCurrentPOLList:I = 0x14

.field static final blacklist TRANSACTION_getDeactivateNrScgCommunication:I = 0x15

.field static final blacklist TRANSACTION_getDisable2G:I = 0x16

.field static final blacklist TRANSACTION_getFemtocellList:I = 0x17

.field static final blacklist TRANSACTION_getIWlanRegistrationState:I = 0x18

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_getLte1xRttCellList:I = 0x19

.field static final blacklist TRANSACTION_getLteBsrTimer:I = 0x1a

.field static final blacklist TRANSACTION_getLteData:I = 0x1b

.field static final blacklist TRANSACTION_getLteRRCState:I = 0x1c

.field static final blacklist TRANSACTION_getLteReleaseVersion:I = 0x1d

.field static final blacklist TRANSACTION_getLteScanDuration:I = 0x1e

.field static final blacklist TRANSACTION_getPOLCapability:I = 0x1f

.field static final blacklist TRANSACTION_getPlmnNameFromSE13Table:I = 0x20

.field static final blacklist TRANSACTION_getQamEnabled:I = 0x21

.field static final blacklist TRANSACTION_getRoamingEnable:I = 0x22

.field static final blacklist TRANSACTION_getSignalStrengthWithWcdmaEcio:I = 0x23

.field static final blacklist TRANSACTION_getSmartRatSwitch:I = 0x24

.field static final blacklist TRANSACTION_getSuggestedPlmnList:I = 0x25

.field static final blacklist TRANSACTION_getTOEInfo:I = 0x26

.field static final blacklist TRANSACTION_getTm9Enabled:I = 0x27

.field static final blacklist TRANSACTION_queryFemtoCellSystemSelectionMode:I = 0x28

.field static final blacklist TRANSACTION_responseAcknowledgementMtk:I = 0x40

.field static final blacklist TRANSACTION_selectFemtocell:I = 0x29

.field static final blacklist TRANSACTION_set4x4MimoEnabled:I = 0x2a

.field static final blacklist TRANSACTION_setApcMode:I = 0x2b

.field static final blacklist TRANSACTION_setBandPriorityList:I = 0x2c

.field static final blacklist TRANSACTION_setBgsrchDeltaSleepTimer:I = 0x2d

.field static final blacklist TRANSACTION_setCALinkEnableStatus:I = 0x2e

.field static final blacklist TRANSACTION_setCarrierAggregationMode:I = 0x7

.field static final blacklist TRANSACTION_setDisable2G:I = 0x2f

.field static final blacklist TRANSACTION_setFemtoCellSystemSelectionMode:I = 0x30

.field static final blacklist TRANSACTION_setLteBandEnableStatus:I = 0x31

.field static final blacklist TRANSACTION_setLteBsrTimer:I = 0x32

.field static final blacklist TRANSACTION_setLteReleaseVersion:I = 0x33

.field static final blacklist TRANSACTION_setLteScanDuration:I = 0x34

.field static final blacklist TRANSACTION_setNROption:I = 0x35

.field static final blacklist TRANSACTION_setNetworkSelectionModeManualWithAct:I = 0x36

.field static final blacklist TRANSACTION_setNrBandMode:I = 0x37

.field static final blacklist TRANSACTION_setPOLEntry:I = 0x38

.field static final blacklist TRANSACTION_setQamEnabled:I = 0x39

.field static final blacklist TRANSACTION_setResponseFunctionsMtk:I = 0x41

.field static final blacklist TRANSACTION_setResponseFunctionsSmartRatSwitch:I = 0x42

.field static final blacklist TRANSACTION_setRoamingEnable:I = 0x3f

.field static final blacklist TRANSACTION_setSearchRat:I = 0x3a

.field static final blacklist TRANSACTION_setSearchStoredFreqInfo:I = 0x3b

.field static final blacklist TRANSACTION_setServiceStateToModem:I = 0x3c

.field static final blacklist TRANSACTION_setTm9Enabled:I = 0x3d

.field static final blacklist TRANSACTION_smartRatSwitch:I = 0x3e


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 236
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 237
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->markVintfStability()V

    .line 238
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 239
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 246
    if-nez p0, :cond_4

    .line 247
    const/4 v0, 0x0

    return-object v0

    .line 249
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 250
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    if-eqz v1, :cond_14

    .line 251
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    return-object v1

    .line 253
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 257
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 28
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 261
    move-object/from16 v9, p0

    move/from16 v10, p1

    move-object/from16 v11, p3

    sget-object v12, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 262
    .local v12, "descriptor":Ljava/lang/String;
    const v0, 0xffffff

    const/4 v13, 0x1

    if-lt v10, v13, :cond_16

    if-gt v10, v0, :cond_16

    .line 263
    move-object/from16 v14, p2

    invoke-virtual {v14, v12}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    goto :goto_18

    .line 262
    :cond_16
    move-object/from16 v14, p2

    .line 265
    :goto_18
    const v1, 0x5f4e5446

    if-ne v10, v1, :cond_21

    .line 266
    invoke-virtual {v11, v12}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 267
    return v13

    .line 269
    :cond_21
    if-ne v10, v0, :cond_2e

    .line 270
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 271
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getInterfaceVersion()I

    move-result v0

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 272
    return v13

    .line 274
    :cond_2e
    const v0, 0xfffffe

    if-ne v10, v0, :cond_3e

    .line 275
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 276
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 277
    return v13

    .line 279
    :cond_3e
    packed-switch v10, :pswitch_data_600

    .line 1090
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 1081
    :pswitch_46
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;

    move-result-object v0

    .line 1083
    .local v0, "_arg0":Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;

    move-result-object v1

    .line 1084
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1085
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setResponseFunctionsSmartRatSwitch(Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;)V

    .line 1086
    goto/16 :goto_5fe

    .line 1071
    .end local v0    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioResponse;
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;
    :pswitch_5e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;

    move-result-object v0

    .line 1073
    .local v0, "_arg0":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;

    move-result-object v1

    .line 1074
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1075
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setResponseFunctionsMtk(Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;)V

    .line 1076
    goto/16 :goto_5fe

    .line 1065
    .end local v0    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse;
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;
    :pswitch_76
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->responseAcknowledgementMtk()V

    .line 1066
    goto/16 :goto_5fe

    .line 1054
    :pswitch_7b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1056
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 1058
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1059
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1060
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setRoamingEnable(I[II)V

    .line 1061
    goto/16 :goto_5fe

    .line 1040
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_arg2":I
    :pswitch_8f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1042
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1044
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1046
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1047
    .local v3, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1048
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->smartRatSwitch(IIII)V

    .line 1049
    goto/16 :goto_5fe

    .line 1026
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_a7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1028
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1030
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1032
    .local v2, "_arg2":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1033
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1034
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setTm9Enabled(IZZI)V

    .line 1035
    goto/16 :goto_5fe

    .line 1004
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":Z
    .end local v3    # "_arg3":I
    :pswitch_bf
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 1006
    .local v15, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 1008
    .local v16, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 1010
    .local v17, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 1012
    .local v18, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v19

    .line 1014
    .local v19, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v20

    .line 1016
    .local v20, "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v21

    .line 1018
    .local v21, "_arg6":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v22

    .line 1019
    .local v22, "_arg7":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1020
    move-object/from16 v0, p0

    move v1, v15

    move/from16 v2, v16

    move/from16 v3, v17

    move/from16 v4, v18

    move/from16 v5, v19

    move/from16 v6, v20

    move/from16 v7, v21

    move/from16 v8, v22

    invoke-virtual/range {v0 .. v8}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setServiceStateToModem(IIIIIIII)V

    .line 1021
    goto/16 :goto_5fe

    .line 986
    .end local v15    # "_arg0":I
    .end local v16    # "_arg1":I
    .end local v17    # "_arg2":I
    .end local v18    # "_arg3":I
    .end local v19    # "_arg4":I
    .end local v20    # "_arg5":I
    .end local v21    # "_arg6":I
    .end local v22    # "_arg7":I
    :pswitch_f8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 988
    .local v7, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 990
    .local v8, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 992
    .local v15, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 994
    .local v16, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v17

    .line 996
    .local v17, "_arg4":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 997
    .local v18, "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 998
    move-object/from16 v0, p0

    move v1, v7

    move v2, v8

    move v3, v15

    move/from16 v4, v16

    move-object/from16 v5, v17

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setSearchStoredFreqInfo(IIII[II)V

    .line 999
    goto/16 :goto_5fe

    .line 974
    .end local v7    # "_arg0":I
    .end local v8    # "_arg1":I
    .end local v15    # "_arg2":I
    .end local v16    # "_arg3":I
    .end local v17    # "_arg4":[I
    .end local v18    # "_arg5":I
    :pswitch_123
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 976
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 978
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 979
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 980
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setSearchRat(I[II)V

    .line 981
    goto/16 :goto_5fe

    .line 960
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_arg2":I
    :pswitch_137
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 962
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 964
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 966
    .local v2, "_arg2":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 967
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 968
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setQamEnabled(IZZI)V

    .line 969
    goto/16 :goto_5fe

    .line 944
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":Z
    .end local v3    # "_arg3":I
    :pswitch_14f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 946
    .local v6, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 948
    .local v7, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    .line 950
    .local v8, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 952
    .local v15, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 953
    .local v16, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 954
    move-object/from16 v0, p0

    move v1, v6

    move v2, v7

    move-object v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setPOLEntry(IILjava/lang/String;II)V

    .line 955
    goto/16 :goto_5fe

    .line 926
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":I
    .end local v8    # "_arg2":Ljava/lang/String;
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_173
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 928
    .local v7, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v8

    .line 930
    .local v8, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v15

    .line 932
    .local v15, "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v16

    .line 934
    .local v16, "_arg3":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v17

    .line 936
    .restart local v17    # "_arg4":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 937
    .restart local v18    # "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 938
    move-object/from16 v0, p0

    move v1, v7

    move-object v2, v8

    move-object v3, v15

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setNrBandMode(I[I[I[I[II)V

    .line 939
    goto/16 :goto_5fe

    .line 910
    .end local v7    # "_arg0":I
    .end local v8    # "_arg1":[I
    .end local v15    # "_arg2":[I
    .end local v16    # "_arg3":[I
    .end local v17    # "_arg4":[I
    .end local v18    # "_arg5":I
    :pswitch_19e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 912
    .restart local v6    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 914
    .local v7, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    .line 916
    .local v8, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v15

    .line 918
    .local v15, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 919
    .local v16, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 920
    move-object/from16 v0, p0

    move v1, v6

    move-object v2, v7

    move-object v3, v8

    move-object v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setNetworkSelectionModeManualWithAct(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 921
    goto/16 :goto_5fe

    .line 898
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":Ljava/lang/String;
    .end local v8    # "_arg2":Ljava/lang/String;
    .end local v15    # "_arg3":Ljava/lang/String;
    .end local v16    # "_arg4":I
    :pswitch_1c2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 900
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 902
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 903
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 904
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setNROption(III)V

    .line 905
    goto/16 :goto_5fe

    .line 886
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_1d6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 888
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 890
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 891
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 892
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setLteScanDuration(III)V

    .line 893
    goto/16 :goto_5fe

    .line 874
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_1ea
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 876
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 878
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 879
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 880
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setLteReleaseVersion(III)V

    .line 881
    goto/16 :goto_5fe

    .line 862
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_1fe
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 864
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 866
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 867
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 868
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setLteBsrTimer(III)V

    .line 869
    goto/16 :goto_5fe

    .line 848
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_212
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 850
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 852
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 854
    .local v2, "_arg2":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 855
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 856
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setLteBandEnableStatus(IIZI)V

    .line 857
    goto/16 :goto_5fe

    .line 836
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":Z
    .end local v3    # "_arg3":I
    :pswitch_22a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 838
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 840
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 841
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 842
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setFemtoCellSystemSelectionMode(III)V

    .line 843
    goto/16 :goto_5fe

    .line 824
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_23e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 826
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 828
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 829
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 830
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setDisable2G(IZI)V

    .line 831
    goto/16 :goto_5fe

    .line 808
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":I
    :pswitch_252
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 810
    .restart local v6    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v7

    .line 812
    .local v7, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    .line 814
    .restart local v8    # "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 816
    .local v15, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 817
    .restart local v16    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 818
    move-object/from16 v0, p0

    move v1, v6

    move v2, v7

    move-object v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setCALinkEnableStatus(IZLjava/lang/String;II)V

    .line 819
    goto/16 :goto_5fe

    .line 796
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":Z
    .end local v8    # "_arg2":Ljava/lang/String;
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_276
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 798
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 800
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 801
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 802
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setBgsrchDeltaSleepTimer(III)V

    .line 803
    goto/16 :goto_5fe

    .line 784
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_28a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 786
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 788
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 789
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 790
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setBandPriorityList(I[II)V

    .line 791
    goto/16 :goto_5fe

    .line 768
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_arg2":I
    :pswitch_29e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 770
    .restart local v6    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 772
    .local v7, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 774
    .local v8, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 776
    .restart local v15    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 777
    .restart local v16    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 778
    move-object/from16 v0, p0

    move v1, v6

    move v2, v7

    move v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setApcMode(IIIII)V

    .line 779
    goto/16 :goto_5fe

    .line 756
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":I
    .end local v8    # "_arg2":I
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_2c2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 758
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 760
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 761
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 762
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->set4x4MimoEnabled(III)V

    .line 763
    goto/16 :goto_5fe

    .line 740
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_2d6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 742
    .restart local v6    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 744
    .local v7, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    .line 746
    .local v8, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v15

    .line 748
    .local v15, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 749
    .restart local v16    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 750
    move-object/from16 v0, p0

    move v1, v6

    move-object v2, v7

    move-object v3, v8

    move-object v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->selectFemtocell(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 751
    goto/16 :goto_5fe

    .line 730
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":Ljava/lang/String;
    .end local v8    # "_arg2":Ljava/lang/String;
    .end local v15    # "_arg3":Ljava/lang/String;
    .end local v16    # "_arg4":I
    :pswitch_2fa
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 732
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 733
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 734
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->queryFemtoCellSystemSelectionMode(II)V

    .line 735
    goto/16 :goto_5fe

    .line 718
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_30a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 720
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 722
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 723
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 724
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getTm9Enabled(IZI)V

    .line 725
    goto/16 :goto_5fe

    .line 708
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":I
    :pswitch_31e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 710
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 711
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 712
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getTOEInfo(II)V

    .line 713
    goto/16 :goto_5fe

    .line 692
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_32e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 694
    .restart local v6    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 696
    .local v7, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 698
    .local v8, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 700
    .local v15, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 701
    .restart local v16    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 702
    move-object/from16 v0, p0

    move v1, v6

    move v2, v7

    move v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getSuggestedPlmnList(IIIII)V

    .line 703
    goto/16 :goto_5fe

    .line 680
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":I
    .end local v8    # "_arg2":I
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_352
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 682
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 684
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 685
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 686
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getSmartRatSwitch(III)V

    .line 687
    goto/16 :goto_5fe

    .line 670
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_366
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 672
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 673
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 674
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getSignalStrengthWithWcdmaEcio(II)V

    .line 675
    goto/16 :goto_5fe

    .line 658
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_376
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 660
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 662
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 663
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 664
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getRoamingEnable(III)V

    .line 665
    goto/16 :goto_5fe

    .line 646
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_38a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 648
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 650
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 651
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 652
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getQamEnabled(IZI)V

    .line 653
    goto/16 :goto_5fe

    .line 632
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":I
    :pswitch_39e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 634
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 636
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 638
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 639
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 640
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getPlmnNameFromSE13Table(IIII)V

    .line 641
    goto/16 :goto_5fe

    .line 622
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_3b6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 624
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 625
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 626
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getPOLCapability(II)V

    .line 627
    goto/16 :goto_5fe

    .line 612
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_3c6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 614
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 615
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 616
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getLteScanDuration(II)V

    .line 617
    goto/16 :goto_5fe

    .line 602
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_3d6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 604
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 605
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 606
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getLteReleaseVersion(II)V

    .line 607
    goto/16 :goto_5fe

    .line 592
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_3e6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 594
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 595
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 596
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getLteRRCState(II)V

    .line 597
    goto/16 :goto_5fe

    .line 582
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_3f6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 584
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 585
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 586
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getLteData(II)V

    .line 587
    goto/16 :goto_5fe

    .line 572
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_406
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 574
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 575
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 576
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getLteBsrTimer(II)V

    .line 577
    goto/16 :goto_5fe

    .line 560
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_416
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 562
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 564
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 565
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 566
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getLte1xRttCellList(IZI)V

    .line 567
    goto/16 :goto_5fe

    .line 550
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":I
    :pswitch_42a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 552
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 553
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 554
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getIWlanRegistrationState(II)V

    .line 555
    goto/16 :goto_5fe

    .line 540
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_43a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 542
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 543
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 544
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getFemtocellList(II)V

    .line 545
    goto/16 :goto_5fe

    .line 530
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_44a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 532
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 533
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 534
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getDisable2G(II)V

    .line 535
    goto/16 :goto_5fe

    .line 520
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_45a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 522
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 523
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 524
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getDeactivateNrScgCommunication(II)V

    .line 525
    goto/16 :goto_5fe

    .line 510
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_46a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 512
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 513
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 514
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getCurrentPOLList(II)V

    .line 515
    goto/16 :goto_5fe

    .line 500
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_47a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 502
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 503
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 504
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getCampedFemtoCellInfo(II)V

    .line 505
    goto/16 :goto_5fe

    .line 488
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_48a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 490
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 492
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 493
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 494
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getCaBandMode(III)V

    .line 495
    goto/16 :goto_5fe

    .line 474
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_49e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 476
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 478
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 480
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 481
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 482
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getCALinkEnableStatus(ILjava/lang/String;II)V

    .line 483
    goto/16 :goto_5fe

    .line 462
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_4b6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 464
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 466
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 467
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 468
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getCALinkCapabilityList(III)V

    .line 469
    goto/16 :goto_5fe

    .line 452
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_4ca
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 454
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 455
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 456
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getBandPriorityList(II)V

    .line 457
    goto/16 :goto_5fe

    .line 442
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_4da
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 444
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 445
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 446
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getBandMode(II)V

    .line 447
    goto/16 :goto_5fe

    .line 432
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_4ea
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 434
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 435
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 436
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getAvailableNetworksWithAct(II)V

    .line 437
    goto/16 :goto_5fe

    .line 422
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_4fa
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 424
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 425
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 426
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getApcInfo(II)V

    .line 427
    goto/16 :goto_5fe

    .line 412
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_50a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 414
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 415
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 416
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->getAllBandMode(II)V

    .line 417
    goto/16 :goto_5fe

    .line 402
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_51a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 404
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 405
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 406
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->get4x4MimoEnabled(II)V

    .line 407
    goto/16 :goto_5fe

    .line 384
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_52a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 386
    .local v7, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v8

    .line 388
    .local v8, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 390
    .local v15, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 392
    .local v16, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 394
    .local v17, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 395
    .restart local v18    # "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 396
    move-object/from16 v0, p0

    move v1, v7

    move v2, v8

    move v3, v15

    move/from16 v4, v16

    move/from16 v5, v17

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->enableSCGfailure(IZIIII)V

    .line 397
    goto/16 :goto_5fe

    .line 372
    .end local v7    # "_arg0":I
    .end local v8    # "_arg1":Z
    .end local v15    # "_arg2":I
    .end local v16    # "_arg3":I
    .end local v17    # "_arg4":I
    .end local v18    # "_arg5":I
    :pswitch_555
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 374
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 376
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 377
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 378
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->enableCAPlusBandWidthFilter(IZI)V

    .line 379
    goto/16 :goto_5fe

    .line 356
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":I
    :pswitch_569
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 358
    .restart local v6    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 360
    .local v7, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 362
    .local v8, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 364
    .local v15, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 365
    .local v16, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 366
    move-object/from16 v0, p0

    move v1, v6

    move v2, v7

    move v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->setCarrierAggregationMode(IIIII)V

    .line 367
    goto :goto_5fe

    .line 342
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":I
    .end local v8    # "_arg2":I
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_58c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 344
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 346
    .restart local v1    # "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 348
    .local v2, "_arg2":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 349
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 350
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->deactivateNrScgCommunication(IZZI)V

    .line 351
    goto :goto_5fe

    .line 332
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":Z
    .end local v3    # "_arg3":I
    :pswitch_5a3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 334
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 335
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 336
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->clearLteAvailableFile(II)V

    .line 337
    goto :goto_5fe

    .line 318
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_5b2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 320
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 322
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 324
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 325
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 326
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->cfgB1offset(IIII)V

    .line 327
    goto :goto_5fe

    .line 304
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_5c9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 306
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 308
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 310
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 311
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 312
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->cfgA2offset(IIII)V

    .line 313
    goto :goto_5fe

    .line 294
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_5e0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 296
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 297
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 298
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->cancelAvailableNetworks(II)V

    .line 299
    goto :goto_5fe

    .line 284
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_5ef
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 286
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 287
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 288
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork$Stub;->abortFemtocellList(II)V

    .line 289
    nop

    .line 1093
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :goto_5fe
    return v13

    nop

    :pswitch_data_600
    .packed-switch 0x1
        :pswitch_5ef
        :pswitch_5e0
        :pswitch_5c9
        :pswitch_5b2
        :pswitch_5a3
        :pswitch_58c
        :pswitch_569
        :pswitch_555
        :pswitch_52a
        :pswitch_51a
        :pswitch_50a
        :pswitch_4fa
        :pswitch_4ea
        :pswitch_4da
        :pswitch_4ca
        :pswitch_4b6
        :pswitch_49e
        :pswitch_48a
        :pswitch_47a
        :pswitch_46a
        :pswitch_45a
        :pswitch_44a
        :pswitch_43a
        :pswitch_42a
        :pswitch_416
        :pswitch_406
        :pswitch_3f6
        :pswitch_3e6
        :pswitch_3d6
        :pswitch_3c6
        :pswitch_3b6
        :pswitch_39e
        :pswitch_38a
        :pswitch_376
        :pswitch_366
        :pswitch_352
        :pswitch_32e
        :pswitch_31e
        :pswitch_30a
        :pswitch_2fa
        :pswitch_2d6
        :pswitch_2c2
        :pswitch_29e
        :pswitch_28a
        :pswitch_276
        :pswitch_252
        :pswitch_23e
        :pswitch_22a
        :pswitch_212
        :pswitch_1fe
        :pswitch_1ea
        :pswitch_1d6
        :pswitch_1c2
        :pswitch_19e
        :pswitch_173
        :pswitch_14f
        :pswitch_137
        :pswitch_123
        :pswitch_f8
        :pswitch_bf
        :pswitch_a7
        :pswitch_8f
        :pswitch_7b
        :pswitch_76
        :pswitch_5e
        :pswitch_46
    .end packed-switch
.end method
