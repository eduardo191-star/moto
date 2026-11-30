.class public abstract Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExSim.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_activateUiccCard:I = 0x2

.field static final blacklist TRANSACTION_deactivateUiccCard:I = 0x3

.field static final blacklist TRANSACTION_deleteUPBEntry:I = 0x4

.field static final blacklist TRANSACTION_doGeneralSimAuthentication:I = 0x5

.field static final blacklist TRANSACTION_editUPBEntry:I = 0x6

.field static final blacklist TRANSACTION_getATR:I = 0x7

.field static final blacklist TRANSACTION_getCurrentUiccCardProvisioningStatus:I = 0x8

.field static final blacklist TRANSACTION_getIccid:I = 0x1

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_getPhoneBookMemStorage:I = 0x9

.field static final blacklist TRANSACTION_getPhoneBookStringsLength:I = 0xa

.field static final blacklist TRANSACTION_getSimTypeInfo:I = 0x28

.field static final blacklist TRANSACTION_handleStkCallSetupRequestFromSimWithResCode:I = 0xb

.field static final blacklist TRANSACTION_queryNetworkLock:I = 0xc

.field static final blacklist TRANSACTION_queryPhbStorageInfo:I = 0xd

.field static final blacklist TRANSACTION_queryUPBAvailable:I = 0xe

.field static final blacklist TRANSACTION_queryUPBCapability:I = 0x21

.field static final blacklist TRANSACTION_readPhbEntry:I = 0xf

.field static final blacklist TRANSACTION_readPhoneBookEntryExt:I = 0x10

.field static final blacklist TRANSACTION_readUPBAasList:I = 0x11

.field static final blacklist TRANSACTION_readUPBAnrEntry:I = 0x12

.field static final blacklist TRANSACTION_readUPBEmailEntry:I = 0x13

.field static final blacklist TRANSACTION_readUPBGasList:I = 0x14

.field static final blacklist TRANSACTION_readUPBGrpEntry:I = 0x15

.field static final blacklist TRANSACTION_readUPBSneEntry:I = 0x16

.field static final blacklist TRANSACTION_responseAcknowledgementMtk:I = 0x24

.field static final blacklist TRANSACTION_sendRsuRequest:I = 0x17

.field static final blacklist TRANSACTION_sendVsimNotification:I = 0x18

.field static final blacklist TRANSACTION_sendVsimOperation:I = 0x19

.field static final blacklist TRANSACTION_setNetworkLock:I = 0x1a

.field static final blacklist TRANSACTION_setPhoneBookMemStorage:I = 0x1b

.field static final blacklist TRANSACTION_setPhonebookReady:I = 0x1c

.field static final blacklist TRANSACTION_setResponseFunctionsMtk:I = 0x25

.field static final blacklist TRANSACTION_setResponseFunctionsRsu:I = 0x26

.field static final blacklist TRANSACTION_setResponseFunctionsSE:I = 0x27

.field static final blacklist TRANSACTION_setSimPower:I = 0x1d

.field static final blacklist TRANSACTION_supplyDepersonalization:I = 0x22

.field static final blacklist TRANSACTION_supplyDeviceNetworkDepersonalization:I = 0x23

.field static final blacklist TRANSACTION_switchSimType:I = 0x29

.field static final blacklist TRANSACTION_writePhbEntry:I = 0x1e

.field static final blacklist TRANSACTION_writePhoneBookEntryExt:I = 0x1f

.field static final blacklist TRANSACTION_writeUPBGrpEntry:I = 0x20


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 161
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 162
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->markVintfStability()V

    .line 163
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 164
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 171
    if-nez p0, :cond_4

    .line 172
    const/4 v0, 0x0

    return-object v0

    .line 174
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 175
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    if-eqz v1, :cond_14

    .line 176
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    return-object v1

    .line 178
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 182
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

    .line 186
    move-object/from16 v9, p0

    move/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    sget-object v13, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 187
    .local v13, "descriptor":Ljava/lang/String;
    const v0, 0xffffff

    const/4 v14, 0x1

    if-lt v10, v14, :cond_15

    if-gt v10, v0, :cond_15

    .line 188
    invoke-virtual {v11, v13}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 190
    :cond_15
    const v1, 0x5f4e5446

    if-ne v10, v1, :cond_1e

    .line 191
    invoke-virtual {v12, v13}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 192
    return v14

    .line 194
    :cond_1e
    if-ne v10, v0, :cond_2b

    .line 195
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 196
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->getInterfaceVersion()I

    move-result v0

    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 197
    return v14

    .line 199
    :cond_2b
    const v0, 0xfffffe

    if-ne v10, v0, :cond_3b

    .line 200
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 201
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 202
    return v14

    .line 204
    :cond_3b
    packed-switch v10, :pswitch_data_3f6

    .line 719
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 708
    :pswitch_43
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 710
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 712
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 713
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 714
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->switchSimType(III)V

    .line 715
    goto/16 :goto_3f5

    .line 698
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_57
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 700
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 701
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 702
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->getSimTypeInfo(II)V

    .line 703
    goto/16 :goto_3f5

    .line 688
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_67
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mtkradioex/se/ISERadioResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/se/ISERadioResponse;

    move-result-object v0

    .line 690
    .local v0, "_arg0":Lvendor/mediatek/hardware/mtkradioex/se/ISERadioResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/se/ISERadioIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/se/ISERadioIndication;

    move-result-object v1

    .line 691
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/se/ISERadioIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 692
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->setResponseFunctionsSE(Lvendor/mediatek/hardware/mtkradioex/se/ISERadioResponse;Lvendor/mediatek/hardware/mtkradioex/se/ISERadioIndication;)V

    .line 693
    goto/16 :goto_3f5

    .line 678
    .end local v0    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/se/ISERadioResponse;
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/se/ISERadioIndication;
    :pswitch_7f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;

    move-result-object v0

    .line 680
    .local v0, "_arg0":Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioIndication;

    move-result-object v1

    .line 681
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 682
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->setResponseFunctionsRsu(Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioIndication;)V

    .line 683
    goto/16 :goto_3f5

    .line 668
    .end local v0    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioIndication;
    :pswitch_97
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;

    move-result-object v0

    .line 670
    .local v0, "_arg0":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;

    move-result-object v1

    .line 671
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 672
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->setResponseFunctionsMtk(Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;)V

    .line 673
    goto/16 :goto_3f5

    .line 662
    .end local v0    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse;
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication;
    :pswitch_af
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->responseAcknowledgementMtk()V

    .line 663
    goto/16 :goto_3f5

    .line 651
    :pswitch_b4
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 653
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 655
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 656
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 657
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->supplyDeviceNetworkDepersonalization(ILjava/lang/String;I)V

    .line 658
    goto/16 :goto_3f5

    .line 637
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_arg2":I
    :pswitch_c8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 639
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 641
    .restart local v1    # "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 643
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 644
    .local v3, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 645
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->supplyDepersonalization(ILjava/lang/String;II)V

    .line 646
    goto/16 :goto_3f5

    .line 627
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_e0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 629
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 630
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 631
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->queryUPBCapability(II)V

    .line 632
    goto/16 :goto_3f5

    .line 613
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_f0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 615
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 617
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 619
    .local v2, "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 620
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 621
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->writeUPBGrpEntry(II[II)V

    .line 622
    goto/16 :goto_3f5

    .line 601
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":[I
    .end local v3    # "_arg3":I
    :pswitch_108
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 603
    .restart local v0    # "_arg0":I
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;

    .line 605
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 606
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 607
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->writePhoneBookEntryExt(ILvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;I)V

    .line 608
    goto/16 :goto_3f5

    .line 589
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    .end local v2    # "_arg2":I
    :pswitch_120
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 591
    .restart local v0    # "_arg0":I
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;

    .line 593
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 594
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 595
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->writePhbEntry(ILvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;I)V

    .line 596
    goto/16 :goto_3f5

    .line 577
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    .end local v2    # "_arg2":I
    :pswitch_138
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 579
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 581
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 582
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 583
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->setSimPower(III)V

    .line 584
    goto/16 :goto_3f5

    .line 565
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_14c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 567
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 569
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 570
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 571
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->setPhonebookReady(III)V

    .line 572
    goto/16 :goto_3f5

    .line 551
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_160
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 553
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 555
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 557
    .local v2, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 558
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 559
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->setPhoneBookMemStorage(ILjava/lang/String;Ljava/lang/String;I)V

    .line 560
    goto/16 :goto_3f5

    .line 529
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_arg2":Ljava/lang/String;
    .end local v3    # "_arg3":I
    :pswitch_178
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 531
    .local v15, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 533
    .local v16, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 535
    .local v17, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v18

    .line 537
    .local v18, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v19

    .line 539
    .local v19, "_arg4":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v20

    .line 541
    .local v20, "_arg5":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v21

    .line 543
    .local v21, "_arg6":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v22

    .line 544
    .local v22, "_arg7":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 545
    move-object/from16 v0, p0

    move v1, v15

    move/from16 v2, v16

    move/from16 v3, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    move-object/from16 v7, v21

    move/from16 v8, v22

    invoke-virtual/range {v0 .. v8}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->setNetworkLock(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 546
    goto/16 :goto_3f5

    .line 509
    .end local v15    # "_arg0":I
    .end local v16    # "_arg1":I
    .end local v17    # "_arg2":I
    .end local v18    # "_arg3":Ljava/lang/String;
    .end local v19    # "_arg4":Ljava/lang/String;
    .end local v20    # "_arg5":Ljava/lang/String;
    .end local v21    # "_arg6":Ljava/lang/String;
    .end local v22    # "_arg7":I
    :pswitch_1b1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 511
    .local v8, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 513
    .local v15, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 515
    .local v16, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 517
    .local v17, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 519
    .local v18, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v19

    .line 521
    .local v19, "_arg5":[B
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v20

    .line 522
    .local v20, "_arg6":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 523
    move-object/from16 v0, p0

    move v1, v8

    move v2, v15

    move/from16 v3, v16

    move/from16 v4, v17

    move/from16 v5, v18

    move-object/from16 v6, v19

    move/from16 v7, v20

    invoke-virtual/range {v0 .. v7}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->sendVsimOperation(IIIII[BI)V

    .line 524
    goto/16 :goto_3f5

    .line 493
    .end local v8    # "_arg0":I
    .end local v15    # "_arg1":I
    .end local v16    # "_arg2":I
    .end local v17    # "_arg3":I
    .end local v18    # "_arg4":I
    .end local v19    # "_arg5":[B
    .end local v20    # "_arg6":I
    :pswitch_1e3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 495
    .local v6, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 497
    .local v7, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 499
    .local v8, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 501
    .local v15, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 502
    .local v16, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 503
    move-object/from16 v0, p0

    move v1, v6

    move v2, v7

    move v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->sendVsimNotification(IIIII)V

    .line 504
    goto/16 :goto_3f5

    .line 481
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":I
    .end local v8    # "_arg2":I
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_207
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 483
    .restart local v0    # "_arg0":I
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;

    .line 485
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 486
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 487
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->sendRsuRequest(ILvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;I)V

    .line 488
    goto/16 :goto_3f5

    .line 467
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;
    .end local v2    # "_arg2":I
    :pswitch_21f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 469
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 471
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 473
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 474
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 475
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->readUPBSneEntry(IIII)V

    .line 476
    goto/16 :goto_3f5

    .line 455
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_237
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 457
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 459
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 460
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 461
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->readUPBGrpEntry(III)V

    .line 462
    goto/16 :goto_3f5

    .line 441
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_24b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 443
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 445
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 447
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 448
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 449
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->readUPBGasList(IIII)V

    .line 450
    goto/16 :goto_3f5

    .line 427
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_263
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 429
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 431
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 433
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 434
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 435
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->readUPBEmailEntry(IIII)V

    .line 436
    goto/16 :goto_3f5

    .line 413
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_27b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 415
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 417
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 419
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 420
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 421
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->readUPBAnrEntry(IIII)V

    .line 422
    goto/16 :goto_3f5

    .line 399
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_293
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 401
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 403
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 405
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 406
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 407
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->readUPBAasList(IIII)V

    .line 408
    goto/16 :goto_3f5

    .line 385
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_2ab
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 387
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 389
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 391
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 392
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 393
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->readPhoneBookEntryExt(IIII)V

    .line 394
    goto/16 :goto_3f5

    .line 369
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_2c3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 371
    .restart local v6    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 373
    .restart local v7    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 375
    .restart local v8    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 377
    .restart local v15    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 378
    .restart local v16    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 379
    move-object/from16 v0, p0

    move v1, v6

    move v2, v7

    move v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->readPhbEntry(IIIII)V

    .line 380
    goto/16 :goto_3f5

    .line 355
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":I
    .end local v8    # "_arg2":I
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_2e7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 357
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 359
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 361
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 362
    .restart local v3    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 363
    invoke-virtual {v9, v0, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->queryUPBAvailable(IIII)V

    .line 364
    goto/16 :goto_3f5

    .line 343
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_2ff
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 345
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 347
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 348
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 349
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->queryPhbStorageInfo(III)V

    .line 350
    goto/16 :goto_3f5

    .line 331
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_313
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 333
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 335
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 336
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 337
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->queryNetworkLock(III)V

    .line 338
    goto/16 :goto_3f5

    .line 319
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_327
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 321
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 323
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 324
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 325
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->handleStkCallSetupRequestFromSimWithResCode(III)V

    .line 326
    goto/16 :goto_3f5

    .line 309
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_33b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 311
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 312
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 313
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->getPhoneBookStringsLength(II)V

    .line 314
    goto/16 :goto_3f5

    .line 299
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_34b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 301
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 302
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 303
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->getPhoneBookMemStorage(II)V

    .line 304
    goto/16 :goto_3f5

    .line 289
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_35b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 291
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 292
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 293
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->getCurrentUiccCardProvisioningStatus(II)V

    .line 294
    goto/16 :goto_3f5

    .line 279
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_36b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 281
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 282
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 283
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->getATR(II)V

    .line 284
    goto/16 :goto_3f5

    .line 267
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_37b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 269
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v1

    .line 271
    .local v1, "_arg1":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 272
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 273
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->editUPBEntry(I[Ljava/lang/String;I)V

    .line 274
    goto :goto_3f5

    .line 255
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[Ljava/lang/String;
    .end local v2    # "_arg2":I
    :pswitch_38e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 257
    .restart local v0    # "_arg0":I
    sget-object v1, Lvendor/mediatek/hardware/mtkradioex/sim/SimAuthStructure;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/sim/SimAuthStructure;

    .line 259
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/SimAuthStructure;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 260
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 261
    invoke-virtual {v9, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->doGeneralSimAuthentication(ILvendor/mediatek/hardware/mtkradioex/sim/SimAuthStructure;I)V

    .line 262
    goto :goto_3f5

    .line 239
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/sim/SimAuthStructure;
    .end local v2    # "_arg2":I
    :pswitch_3a5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 241
    .restart local v6    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 243
    .restart local v7    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 245
    .restart local v8    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 247
    .restart local v15    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 248
    .restart local v16    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 249
    move-object/from16 v0, p0

    move v1, v6

    move v2, v7

    move v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->deleteUPBEntry(IIIII)V

    .line 250
    goto :goto_3f5

    .line 229
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":I
    .end local v8    # "_arg2":I
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_3c8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 231
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 232
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 233
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->deactivateUiccCard(II)V

    .line 234
    goto :goto_3f5

    .line 219
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_3d7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 221
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 222
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 223
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->activateUiccCard(II)V

    .line 224
    goto :goto_3f5

    .line 209
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_3e6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 211
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 212
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 213
    invoke-virtual {v9, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim$Stub;->getIccid(II)V

    .line 214
    nop

    .line 722
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :goto_3f5
    return v14

    :pswitch_data_3f6
    .packed-switch 0x1
        :pswitch_3e6
        :pswitch_3d7
        :pswitch_3c8
        :pswitch_3a5
        :pswitch_38e
        :pswitch_37b
        :pswitch_36b
        :pswitch_35b
        :pswitch_34b
        :pswitch_33b
        :pswitch_327
        :pswitch_313
        :pswitch_2ff
        :pswitch_2e7
        :pswitch_2c3
        :pswitch_2ab
        :pswitch_293
        :pswitch_27b
        :pswitch_263
        :pswitch_24b
        :pswitch_237
        :pswitch_21f
        :pswitch_207
        :pswitch_1e3
        :pswitch_1b1
        :pswitch_178
        :pswitch_160
        :pswitch_14c
        :pswitch_138
        :pswitch_120
        :pswitch_108
        :pswitch_f0
        :pswitch_e0
        :pswitch_c8
        :pswitch_b4
        :pswitch_af
        :pswitch_97
        :pswitch_7f
        :pswitch_67
        :pswitch_57
        :pswitch_43
    .end packed-switch
.end method
