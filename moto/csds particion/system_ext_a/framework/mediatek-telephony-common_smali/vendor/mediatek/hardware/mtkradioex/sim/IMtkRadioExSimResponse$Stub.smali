.class public abstract Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExSimResponse.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_activateUiccCardRsp:I = 0x2

.field static final blacklist TRANSACTION_deactivateUiccCardRsp:I = 0x3

.field static final blacklist TRANSACTION_deleteUPBEntryResponse:I = 0x4

.field static final blacklist TRANSACTION_editUPBEntryResponse:I = 0x5

.field static final blacklist TRANSACTION_getATRResponse:I = 0x6

.field static final blacklist TRANSACTION_getCurrentUiccCardProvisioningStatusRsp:I = 0x7

.field static final blacklist TRANSACTION_getIccidResponse:I = 0x1

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_getPhoneBookMemStorageResponse:I = 0x8

.field static final blacklist TRANSACTION_getPhoneBookStringsLengthResponse:I = 0x9

.field static final blacklist TRANSACTION_getSimTypeInfoResponse:I = 0x23

.field static final blacklist TRANSACTION_handleStkCallSetupRequestFromSimWithResCodeResponse:I = 0xa

.field static final blacklist TRANSACTION_queryNetworkLockResponse:I = 0xb

.field static final blacklist TRANSACTION_queryPhbStorageInfoResponse:I = 0xd

.field static final blacklist TRANSACTION_queryUPBAvailableResponse:I = 0xe

.field static final blacklist TRANSACTION_queryUPBCapabilityResponse:I = 0xf

.field static final blacklist TRANSACTION_readPhbEntryResponse:I = 0x10

.field static final blacklist TRANSACTION_readPhoneBookEntryExtResponse:I = 0x11

.field static final blacklist TRANSACTION_readUPBAasListResponse:I = 0x12

.field static final blacklist TRANSACTION_readUPBAnrEntryResponse:I = 0x13

.field static final blacklist TRANSACTION_readUPBEmailEntryResponse:I = 0x14

.field static final blacklist TRANSACTION_readUPBGasListResponse:I = 0x15

.field static final blacklist TRANSACTION_readUPBGrpEntryResponse:I = 0x16

.field static final blacklist TRANSACTION_readUPBSneEntryResponse:I = 0x17

.field static final blacklist TRANSACTION_sendRsuRequestResponse:I = 0x18

.field static final blacklist TRANSACTION_setNetworkLockResponse:I = 0xc

.field static final blacklist TRANSACTION_setPhoneBookMemStorageResponse:I = 0x1b

.field static final blacklist TRANSACTION_setPhonebookReadyResponse:I = 0x1c

.field static final blacklist TRANSACTION_setSimPowerResponse:I = 0x1d

.field static final blacklist TRANSACTION_supplyDepersonalizationResponse:I = 0x21

.field static final blacklist TRANSACTION_supplyDeviceNetworkDepersonalizationResponse:I = 0x22

.field static final blacklist TRANSACTION_switchSimTypeResponse:I = 0x24

.field static final blacklist TRANSACTION_vsimNotificationResponse:I = 0x19

.field static final blacklist TRANSACTION_vsimOperationResponse:I = 0x1a

.field static final blacklist TRANSACTION_writePhbEntryResponse:I = 0x1e

.field static final blacklist TRANSACTION_writePhoneBookEntryExtResponse:I = 0x1f

.field static final blacklist TRANSACTION_writeUPBGrpEntryResponse:I = 0x20


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 146
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 147
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->markVintfStability()V

    .line 148
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 149
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 156
    if-nez p0, :cond_4

    .line 157
    const/4 v0, 0x0

    return-object v0

    .line 159
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 160
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;

    if-eqz v1, :cond_14

    .line 161
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;

    return-object v1

    .line 163
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 167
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

    .line 171
    move-object/from16 v9, p0

    move/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    sget-object v13, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 172
    .local v13, "descriptor":Ljava/lang/String;
    const v0, 0xffffff

    const/4 v14, 0x1

    if-lt v10, v14, :cond_15

    if-gt v10, v0, :cond_15

    .line 173
    invoke-virtual {v11, v13}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 175
    :cond_15
    const v1, 0x5f4e5446

    if-ne v10, v1, :cond_1e

    .line 176
    invoke-virtual {v12, v13}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 177
    return v14

    .line 179
    :cond_1e
    if-ne v10, v0, :cond_2b

    .line 180
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 181
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->getInterfaceVersion()I

    move-result v0

    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 182
    return v14

    .line 184
    :cond_2b
    const v0, 0xfffffe

    if-ne v10, v0, :cond_3b

    .line 185
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 186
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 187
    return v14

    .line 189
    :cond_3b
    packed-switch v10, :pswitch_data_324

    .line 541
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 534
    :pswitch_43
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 535
    .local v0, "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 536
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->switchSimTypeResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 537
    goto/16 :goto_322

    .line 524
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_53
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 526
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;

    .line 527
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 528
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->getSimTypeInfoResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;)V

    .line 529
    goto/16 :goto_322

    .line 514
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;
    :pswitch_6b
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 516
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 517
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 518
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->supplyDeviceNetworkDepersonalizationResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 519
    goto/16 :goto_322

    .line 504
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":I
    :pswitch_7f
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 506
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 507
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 508
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->supplyDepersonalizationResponse(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 509
    goto/16 :goto_322

    .line 496
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":I
    :pswitch_93
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 497
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 498
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->writeUPBGrpEntryResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 499
    goto/16 :goto_322

    .line 488
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_a3
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 489
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 490
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->writePhoneBookEntryExtResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 491
    goto/16 :goto_322

    .line 480
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_b3
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 481
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 482
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->writePhbEntryResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 483
    goto/16 :goto_322

    .line 472
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_c3
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 473
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 474
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->setSimPowerResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 475
    goto/16 :goto_322

    .line 464
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_d3
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 465
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 466
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->setPhonebookReadyResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 467
    goto/16 :goto_322

    .line 456
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_e3
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 457
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 458
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->setPhoneBookMemStorageResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 459
    goto/16 :goto_322

    .line 448
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_f3
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 449
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 450
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->vsimOperationResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 451
    goto/16 :goto_322

    .line 438
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_103
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 440
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/VsimEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/sim/VsimEvent;

    .line 441
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/VsimEvent;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 442
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->vsimNotificationResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/sim/VsimEvent;)V

    .line 443
    goto/16 :goto_322

    .line 428
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/VsimEvent;
    :pswitch_11b
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 430
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;

    .line 431
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 432
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->sendRsuRequestResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;)V

    .line 433
    goto/16 :goto_322

    .line 418
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;
    :pswitch_133
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 420
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 421
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 422
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->readUPBSneEntryResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V

    .line 423
    goto/16 :goto_322

    .line 408
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":Ljava/lang/String;
    :pswitch_147
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 410
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 411
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 412
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->readUPBGrpEntryResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 413
    goto/16 :goto_322

    .line 398
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":[I
    :pswitch_15b
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 400
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v1

    .line 401
    .local v1, "_arg1":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 402
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->readUPBGasListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 403
    goto/16 :goto_322

    .line 388
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":[Ljava/lang/String;
    :pswitch_16f
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 390
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 391
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 392
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->readUPBEmailEntryResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V

    .line 393
    goto/16 :goto_322

    .line 378
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":Ljava/lang/String;
    :pswitch_183
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 380
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;

    .line 381
    .local v1, "_arg1":[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 382
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->readUPBAnrEntryResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;)V

    .line 383
    goto/16 :goto_322

    .line 368
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    :pswitch_19b
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 370
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v1

    .line 371
    .local v1, "_arg1":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 372
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->readUPBAasListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 373
    goto/16 :goto_322

    .line 358
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":[Ljava/lang/String;
    :pswitch_1af
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 360
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;

    .line 361
    .local v1, "_arg1":[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 362
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->readPhoneBookEntryExtResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;)V

    .line 363
    goto/16 :goto_322

    .line 348
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    :pswitch_1c7
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 350
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;

    .line 351
    .local v1, "_arg1":[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 352
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->readPhbEntryResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;)V

    .line 353
    goto/16 :goto_322

    .line 338
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    :pswitch_1df
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 340
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 341
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 342
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->queryUPBCapabilityResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 343
    goto/16 :goto_322

    .line 328
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":[I
    :pswitch_1f3
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 330
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 331
    .restart local v1    # "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 332
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->queryUPBAvailableResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 333
    goto/16 :goto_322

    .line 318
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":[I
    :pswitch_207
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 320
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 321
    .restart local v1    # "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 322
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->queryPhbStorageInfoResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 323
    goto/16 :goto_322

    .line 310
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":[I
    :pswitch_21b
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 311
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 312
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->setNetworkLockResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 313
    goto/16 :goto_322

    .line 288
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_22b
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/hardware/radio/RadioResponseInfo;

    .line 290
    .local v15, "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 292
    .local v16, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 294
    .local v17, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 296
    .local v18, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v19

    .line 298
    .local v19, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v20

    .line 300
    .local v20, "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v21

    .line 302
    .local v21, "_arg6":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v22

    .line 303
    .local v22, "_arg7":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 304
    move-object/from16 v0, p0

    move-object v1, v15

    move/from16 v2, v16

    move/from16 v3, v17

    move/from16 v4, v18

    move/from16 v5, v19

    move/from16 v6, v20

    move/from16 v7, v21

    move/from16 v8, v22

    invoke-virtual/range {v0 .. v8}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->queryNetworkLockResponse(Landroid/hardware/radio/RadioResponseInfo;IIIIIII)V

    .line 305
    goto/16 :goto_322

    .line 280
    .end local v15    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v16    # "_arg1":I
    .end local v17    # "_arg2":I
    .end local v18    # "_arg3":I
    .end local v19    # "_arg4":I
    .end local v20    # "_arg5":I
    .end local v21    # "_arg6":I
    .end local v22    # "_arg7":I
    :pswitch_269
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 281
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 282
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->handleStkCallSetupRequestFromSimWithResCodeResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 283
    goto/16 :goto_322

    .line 270
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_279
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 272
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 273
    .restart local v1    # "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 274
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->getPhoneBookStringsLengthResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 275
    goto/16 :goto_322

    .line 260
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":[I
    :pswitch_28d
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 262
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;

    .line 263
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 264
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->getPhoneBookMemStorageResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;)V

    .line 265
    goto/16 :goto_322

    .line 250
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;
    :pswitch_2a5
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 252
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 253
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 254
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->getCurrentUiccCardProvisioningStatusRsp(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 255
    goto :goto_322

    .line 240
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":I
    :pswitch_2b8
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 242
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 243
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 244
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->getATRResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V

    .line 245
    goto :goto_322

    .line 232
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":Ljava/lang/String;
    :pswitch_2cb
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 233
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 234
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->editUPBEntryResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 235
    goto :goto_322

    .line 224
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_2da
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 225
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 226
    invoke-virtual {v9, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->deleteUPBEntryResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 227
    goto :goto_322

    .line 214
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    :pswitch_2e9
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 216
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 217
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 218
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->deactivateUiccCardRsp(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 219
    goto :goto_322

    .line 204
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":I
    :pswitch_2fc
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 206
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 207
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 208
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->activateUiccCardRsp(Landroid/hardware/radio/RadioResponseInfo;I)V

    .line 209
    goto :goto_322

    .line 194
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":I
    :pswitch_30f
    sget-object v0, Landroid/hardware/radio/RadioResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/RadioResponseInfo;

    .line 196
    .restart local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 197
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 198
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->getIccidResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V

    .line 199
    nop

    .line 544
    .end local v0    # "_arg0":Landroid/hardware/radio/RadioResponseInfo;
    .end local v1    # "_arg1":Ljava/lang/String;
    :goto_322
    return v14

    nop

    :pswitch_data_324
    .packed-switch 0x1
        :pswitch_30f
        :pswitch_2fc
        :pswitch_2e9
        :pswitch_2da
        :pswitch_2cb
        :pswitch_2b8
        :pswitch_2a5
        :pswitch_28d
        :pswitch_279
        :pswitch_269
        :pswitch_22b
        :pswitch_21b
        :pswitch_207
        :pswitch_1f3
        :pswitch_1df
        :pswitch_1c7
        :pswitch_1af
        :pswitch_19b
        :pswitch_183
        :pswitch_16f
        :pswitch_15b
        :pswitch_147
        :pswitch_133
        :pswitch_11b
        :pswitch_103
        :pswitch_f3
        :pswitch_e3
        :pswitch_d3
        :pswitch_c3
        :pswitch_b3
        :pswitch_a3
        :pswitch_93
        :pswitch_7f
        :pswitch_6b
        :pswitch_53
        :pswitch_43
    .end packed-switch
.end method
