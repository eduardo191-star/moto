.class public abstract Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;
.super Landroid/os/Binder;
.source "IBluetoothMesh.java"

# interfaces
.implements Lcom/mediatek/bt/mesh/IBluetoothMesh;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/bt/mesh/IBluetoothMesh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_accessModelReply:I = 0x21

.field static final blacklist TRANSACTION_addDevKey:I = 0x1d

.field static final blacklist TRANSACTION_addElement:I = 0x8

.field static final blacklist TRANSACTION_addModel:I = 0xa

.field static final blacklist TRANSACTION_bearerAdvSetParams:I = 0x29

.field static final blacklist TRANSACTION_delDevKey:I = 0x1f

.field static final blacklist TRANSACTION_disable:I = 0x6

.field static final blacklist TRANSACTION_disableMeshFilter:I = 0x2e

.field static final blacklist TRANSACTION_enable:I = 0x5

.field static final blacklist TRANSACTION_enableMeshFilter:I = 0x2c

.field static final blacklist TRANSACTION_enableMeshFilterWithNetwork:I = 0x2d

.field static final blacklist TRANSACTION_gattConnect:I = 0x24

.field static final blacklist TRANSACTION_gattDisconnect:I = 0x25

.field static final blacklist TRANSACTION_getDefaultTtl:I = 0x1b

.field static final blacklist TRANSACTION_getDevKey:I = 0x1e

.field static final blacklist TRANSACTION_getElementAddr:I = 0x19

.field static final blacklist TRANSACTION_getMeshRole:I = 0x3

.field static final blacklist TRANSACTION_getMeshState:I = 0x4

.field static final blacklist TRANSACTION_getModelHandle:I = 0x23

.field static final blacklist TRANSACTION_getVersion:I = 0x18

.field static final blacklist TRANSACTION_inviteProvisioning:I = 0xe

.field static final blacklist TRANSACTION_modelAppBind:I = 0x20

.field static final blacklist TRANSACTION_otaGetClientModelHandle:I = 0x27

.field static final blacklist TRANSACTION_otaInitiatorOperation:I = 0x28

.field static final blacklist TRANSACTION_publishModel:I = 0x13

.field static final blacklist TRANSACTION_registerCallback:I = 0x1

.field static final blacklist TRANSACTION_resetData:I = 0x15

.field static final blacklist TRANSACTION_saveData:I = 0x16

.field static final blacklist TRANSACTION_sendConfigMessage:I = 0x11

.field static final blacklist TRANSACTION_sendPacket:I = 0x12

.field static final blacklist TRANSACTION_setAppkey:I = 0xc

.field static final blacklist TRANSACTION_setCompositionDataHeader:I = 0x7

.field static final blacklist TRANSACTION_setData:I = 0x17

.field static final blacklist TRANSACTION_setDefaultTtl:I = 0x1a

.field static final blacklist TRANSACTION_setElementAddr:I = 0x9

.field static final blacklist TRANSACTION_setHeartbeatPeriod:I = 0x26

.field static final blacklist TRANSACTION_setIv:I = 0x1c

.field static final blacklist TRANSACTION_setLogLevel:I = 0x22

.field static final blacklist TRANSACTION_setMeshMode:I = 0x14

.field static final blacklist TRANSACTION_setNetkey:I = 0xb

.field static final blacklist TRANSACTION_setProvisionFactor:I = 0x10

.field static final blacklist TRANSACTION_setScanParams:I = 0x2a

.field static final blacklist TRANSACTION_setSpecialPktParams:I = 0x2b

.field static final blacklist TRANSACTION_startProvisioning:I = 0xf

.field static final blacklist TRANSACTION_unProvisionScan:I = 0xd

.field static final blacklist TRANSACTION_unregisterCallback:I = 0x2


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 205
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 206
    const-string v0, "com.mediatek.bt.mesh.IBluetoothMesh"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 207
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/bt/mesh/IBluetoothMesh;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 214
    if-nez p0, :cond_4

    .line 215
    const/4 v0, 0x0

    return-object v0

    .line 217
    :cond_4
    const-string v0, "com.mediatek.bt.mesh.IBluetoothMesh"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 218
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/bt/mesh/IBluetoothMesh;

    if-eqz v1, :cond_14

    .line 219
    move-object v1, v0

    check-cast v1, Lcom/mediatek/bt/mesh/IBluetoothMesh;

    return-object v1

    .line 221
    :cond_14
    new-instance v1, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 230
    packed-switch p0, :pswitch_data_90

    .line 418
    const/4 v0, 0x0

    return-object v0

    .line 414
    :pswitch_5
    const-string v0, "disableMeshFilter"

    return-object v0

    .line 410
    :pswitch_8
    const-string v0, "enableMeshFilterWithNetwork"

    return-object v0

    .line 406
    :pswitch_b
    const-string v0, "enableMeshFilter"

    return-object v0

    .line 402
    :pswitch_e
    const-string v0, "setSpecialPktParams"

    return-object v0

    .line 398
    :pswitch_11
    const-string v0, "setScanParams"

    return-object v0

    .line 394
    :pswitch_14
    const-string v0, "bearerAdvSetParams"

    return-object v0

    .line 390
    :pswitch_17
    const-string v0, "otaInitiatorOperation"

    return-object v0

    .line 386
    :pswitch_1a
    const-string v0, "otaGetClientModelHandle"

    return-object v0

    .line 382
    :pswitch_1d
    const-string v0, "setHeartbeatPeriod"

    return-object v0

    .line 378
    :pswitch_20
    const-string v0, "gattDisconnect"

    return-object v0

    .line 374
    :pswitch_23
    const-string v0, "gattConnect"

    return-object v0

    .line 370
    :pswitch_26
    const-string v0, "getModelHandle"

    return-object v0

    .line 366
    :pswitch_29
    const-string v0, "setLogLevel"

    return-object v0

    .line 362
    :pswitch_2c
    const-string v0, "accessModelReply"

    return-object v0

    .line 358
    :pswitch_2f
    const-string v0, "modelAppBind"

    return-object v0

    .line 354
    :pswitch_32
    const-string v0, "delDevKey"

    return-object v0

    .line 350
    :pswitch_35
    const-string v0, "getDevKey"

    return-object v0

    .line 346
    :pswitch_38
    const-string v0, "addDevKey"

    return-object v0

    .line 342
    :pswitch_3b
    const-string v0, "setIv"

    return-object v0

    .line 338
    :pswitch_3e
    const-string v0, "getDefaultTtl"

    return-object v0

    .line 334
    :pswitch_41
    const-string v0, "setDefaultTtl"

    return-object v0

    .line 330
    :pswitch_44
    const-string v0, "getElementAddr"

    return-object v0

    .line 326
    :pswitch_47
    const-string v0, "getVersion"

    return-object v0

    .line 322
    :pswitch_4a
    const-string v0, "setData"

    return-object v0

    .line 318
    :pswitch_4d
    const-string v0, "saveData"

    return-object v0

    .line 314
    :pswitch_50
    const-string v0, "resetData"

    return-object v0

    .line 310
    :pswitch_53
    const-string v0, "setMeshMode"

    return-object v0

    .line 306
    :pswitch_56
    const-string v0, "publishModel"

    return-object v0

    .line 302
    :pswitch_59
    const-string v0, "sendPacket"

    return-object v0

    .line 298
    :pswitch_5c
    const-string v0, "sendConfigMessage"

    return-object v0

    .line 294
    :pswitch_5f
    const-string v0, "setProvisionFactor"

    return-object v0

    .line 290
    :pswitch_62
    const-string v0, "startProvisioning"

    return-object v0

    .line 286
    :pswitch_65
    const-string v0, "inviteProvisioning"

    return-object v0

    .line 282
    :pswitch_68
    const-string v0, "unProvisionScan"

    return-object v0

    .line 278
    :pswitch_6b
    const-string v0, "setAppkey"

    return-object v0

    .line 274
    :pswitch_6e
    const-string v0, "setNetkey"

    return-object v0

    .line 270
    :pswitch_71
    const-string v0, "addModel"

    return-object v0

    .line 266
    :pswitch_74
    const-string v0, "setElementAddr"

    return-object v0

    .line 262
    :pswitch_77
    const-string v0, "addElement"

    return-object v0

    .line 258
    :pswitch_7a
    const-string v0, "setCompositionDataHeader"

    return-object v0

    .line 254
    :pswitch_7d
    const-string v0, "disable"

    return-object v0

    .line 250
    :pswitch_80
    const-string v0, "enable"

    return-object v0

    .line 246
    :pswitch_83
    const-string v0, "getMeshState"

    return-object v0

    .line 242
    :pswitch_86
    const-string v0, "getMeshRole"

    return-object v0

    .line 238
    :pswitch_89
    const-string v0, "unregisterCallback"

    return-object v0

    .line 234
    :pswitch_8c
    const-string v0, "registerCallback"

    return-object v0

    nop

    :pswitch_data_90
    .packed-switch 0x1
        :pswitch_8c
        :pswitch_89
        :pswitch_86
        :pswitch_83
        :pswitch_80
        :pswitch_7d
        :pswitch_7a
        :pswitch_77
        :pswitch_74
        :pswitch_71
        :pswitch_6e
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

    .line 225
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 1908
    const/16 v0, 0x2d

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 425
    invoke-static {p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 35
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 429
    move-object/from16 v13, p0

    move/from16 v14, p1

    move-object/from16 v15, p2

    move-object/from16 v12, p3

    const-string v11, "com.mediatek.bt.mesh.IBluetoothMesh"

    .line 430
    .local v11, "descriptor":Ljava/lang/String;
    const/4 v10, 0x1

    if-lt v14, v10, :cond_15

    const v0, 0xffffff

    if-gt v14, v0, :cond_15

    .line 431
    invoke-virtual {v15, v11}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 433
    :cond_15
    const v0, 0x5f4e5446

    if-ne v14, v0, :cond_1e

    .line 434
    invoke-virtual {v12, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 435
    return v10

    .line 437
    :cond_1e
    packed-switch v14, :pswitch_data_560

    .line 980
    move-object v14, v12

    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 973
    :pswitch_27
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->disableMeshFilter()I

    move-result v0

    .line 974
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 975
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 976
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 954
    .end local v0    # "_result":I
    :pswitch_38
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v7

    .line 956
    .local v7, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v8

    .line 958
    .local v8, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v9

    .line 960
    .local v9, "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v16

    .line 962
    .local v16, "_arg3":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v17

    .line 964
    .local v17, "_arg4":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v18

    .line 965
    .local v18, "_arg5":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 966
    move-object/from16 v0, p0

    move v1, v7

    move v2, v8

    move-object v3, v9

    move/from16 v4, v16

    move/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->enableMeshFilterWithNetwork(ZZ[IZZ[I)I

    move-result v0

    .line 967
    .restart local v0    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 968
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 969
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 938
    .end local v0    # "_result":I
    .end local v7    # "_arg0":Z
    .end local v8    # "_arg1":Z
    .end local v9    # "_arg2":[I
    .end local v16    # "_arg3":Z
    .end local v17    # "_arg4":Z
    .end local v18    # "_arg5":[I
    :pswitch_6f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 940
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 942
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 944
    .local v2, "_arg2":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 945
    .local v3, "_arg3":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 946
    invoke-virtual {v13, v0, v1, v2, v3}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->enableMeshFilter(ZZZZ)I

    move-result v4

    .line 947
    .local v4, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 948
    invoke-virtual {v12, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 949
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 922
    .end local v0    # "_arg0":Z
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":Z
    .end local v3    # "_arg3":Z
    .end local v4    # "_result":I
    :pswitch_93
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 924
    .restart local v0    # "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 926
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 928
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 929
    .local v3, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 930
    invoke-virtual {v13, v0, v1, v2, v3}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setSpecialPktParams(ZIII)I

    move-result v4

    .line 931
    .restart local v4    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 932
    invoke-virtual {v12, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 933
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 910
    .end local v0    # "_arg0":Z
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    .end local v4    # "_result":I
    :pswitch_b7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 912
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 913
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 914
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setScanParams(II)I

    move-result v2

    .line 915
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 916
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 917
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 888
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":I
    :pswitch_d3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v16

    .line 890
    .local v16, "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 892
    .local v18, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v19

    .line 894
    .local v19, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v20

    .line 896
    .local v20, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v21

    .line 898
    .local v21, "_arg4":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v23

    .line 900
    .local v23, "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v24

    .line 901
    .local v24, "_arg6":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 902
    move-object/from16 v0, p0

    move-wide/from16 v1, v16

    move/from16 v3, v18

    move/from16 v4, v19

    move/from16 v5, v20

    move-wide/from16 v6, v21

    move/from16 v8, v23

    move/from16 v9, v24

    invoke-virtual/range {v0 .. v9}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->bearerAdvSetParams(JIIIJII)I

    move-result v0

    .line 903
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 904
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 905
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 878
    .end local v0    # "_result":I
    .end local v16    # "_arg0":J
    .end local v18    # "_arg1":I
    .end local v19    # "_arg2":I
    .end local v20    # "_arg3":I
    .end local v21    # "_arg4":J
    .end local v23    # "_arg5":I
    .end local v24    # "_arg6":I
    :pswitch_113
    sget-object v0, Lcom/mediatek/bt/mesh/OtaOperationParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v15, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/bt/mesh/OtaOperationParams;

    .line 879
    .local v0, "_arg0":Lcom/mediatek/bt/mesh/OtaOperationParams;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 880
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->otaInitiatorOperation(Lcom/mediatek/bt/mesh/OtaOperationParams;)I

    move-result v1

    .line 881
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 882
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 883
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 870
    .end local v0    # "_arg0":Lcom/mediatek/bt/mesh/OtaOperationParams;
    .end local v1    # "_result":I
    :pswitch_12f
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->otaGetClientModelHandle()[I

    move-result-object v0

    .line 871
    .local v0, "_result":[I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 872
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 873
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 859
    .end local v0    # "_result":[I
    :pswitch_140
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 861
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 862
    .local v1, "_arg1":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 863
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setHeartbeatPeriod(IJ)I

    move-result v3

    .line 864
    .local v3, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 865
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 866
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 851
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":J
    .end local v3    # "_result":I
    :pswitch_15c
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->gattDisconnect()I

    move-result v0

    .line 852
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 853
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 854
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 838
    .end local v0    # "_result":I
    :pswitch_16d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 840
    .local v0, "_arg0":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 842
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 843
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 844
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->gattConnect(Ljava/lang/String;II)I

    move-result v3

    .line 845
    .restart local v3    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 846
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 847
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 826
    .end local v0    # "_arg0":Ljava/lang/String;
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_result":I
    :pswitch_18d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 828
    .local v0, "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 829
    .local v2, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 830
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->getModelHandle(JI)I

    move-result v3

    .line 831
    .restart local v3    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 832
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 833
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 817
    .end local v0    # "_arg0":J
    .end local v2    # "_arg1":I
    .end local v3    # "_result":I
    :pswitch_1a9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 818
    .restart local v0    # "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 819
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setLogLevel(J)V

    .line 820
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 821
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 803
    .end local v0    # "_arg0":J
    :pswitch_1bd
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 805
    .local v0, "_arg0":I
    sget-object v1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v15, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;

    .line 807
    .local v1, "_arg1":Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;
    sget-object v2, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v15, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;

    .line 808
    .local v2, "_arg2":Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 809
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->accessModelReply(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;)I

    move-result v3

    .line 810
    .restart local v3    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 811
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 812
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 791
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;
    .end local v2    # "_arg2":Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;
    .end local v3    # "_result":I
    :pswitch_1e5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 793
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 794
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 795
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->modelAppBind(II)I

    move-result v2

    .line 796
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 797
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 798
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 781
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":I
    :pswitch_201
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 782
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 783
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->delDevKey(I)I

    move-result v1

    .line 784
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 785
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 786
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 771
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_219
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 772
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 773
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->getDevKey(I)[I

    move-result-object v1

    .line 774
    .local v1, "_result":[I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 775
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 776
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 757
    .end local v0    # "_arg0":I
    .end local v1    # "_result":[I
    :pswitch_231
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 759
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 761
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 762
    .local v2, "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 763
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->addDevKey(I[I[I)I

    move-result v3

    .line 764
    .restart local v3    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 765
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 766
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 745
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_arg2":[I
    .end local v3    # "_result":I
    :pswitch_251
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 747
    .local v0, "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 748
    .local v2, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 749
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setIv(JI)I

    move-result v3

    .line 750
    .restart local v3    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 751
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 752
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 737
    .end local v0    # "_arg0":J
    .end local v2    # "_arg1":I
    .end local v3    # "_result":I
    :pswitch_26d
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->getDefaultTtl()I

    move-result v0

    .line 738
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 739
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 740
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 729
    .end local v0    # "_result":I
    :pswitch_27e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 730
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 731
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setDefaultTtl(I)V

    .line 732
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 733
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 719
    .end local v0    # "_arg0":I
    :pswitch_292
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 720
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 721
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->getElementAddr(I)I

    move-result v1

    .line 722
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 723
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 724
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 711
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_2aa
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->getVersion()Ljava/lang/String;

    move-result-object v0

    .line 712
    .local v0, "_result":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 713
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 714
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 705
    .end local v0    # "_result":Ljava/lang/String;
    :pswitch_2bb
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setData()V

    .line 706
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 707
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 698
    :pswitch_2c8
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->saveData()Z

    move-result v0

    .line 699
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 700
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 701
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 689
    .end local v0    # "_result":Z
    :pswitch_2d9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 690
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 691
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->resetData(I)Z

    move-result v1

    .line 692
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 693
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 694
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 679
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_2f1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 680
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 681
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setMeshMode(I)I

    move-result v1

    .line 682
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 683
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 684
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 663
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_309
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 665
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 667
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 669
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 670
    .local v3, "_arg3":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 671
    invoke-virtual {v13, v0, v1, v2, v3}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->publishModel(III[I)I

    move-result v4

    .line 672
    .restart local v4    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 673
    invoke-virtual {v12, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 674
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 643
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":[I
    .end local v4    # "_result":I
    :pswitch_32d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 645
    .local v7, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 647
    .local v8, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 649
    .local v9, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 651
    .local v16, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 653
    .local v17, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v18

    .line 654
    .local v18, "_arg5":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 655
    move-object/from16 v0, p0

    move v1, v7

    move v2, v8

    move v3, v9

    move/from16 v4, v16

    move/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->sendPacket(IIIII[I)I

    move-result v0

    .line 656
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 657
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 658
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 623
    .end local v0    # "_result":I
    .end local v7    # "_arg0":I
    .end local v8    # "_arg1":I
    .end local v9    # "_arg2":I
    .end local v16    # "_arg3":I
    .end local v17    # "_arg4":I
    .end local v18    # "_arg5":[I
    :pswitch_364
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 625
    .restart local v7    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 627
    .restart local v8    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 629
    .restart local v9    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 631
    .restart local v16    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 633
    .restart local v17    # "_arg4":I
    sget-object v0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v15, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 634
    .local v18, "_arg5":Lcom/mediatek/bt/mesh/ConfigMessageParams;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 635
    move-object/from16 v0, p0

    move v1, v7

    move v2, v8

    move v3, v9

    move/from16 v4, v16

    move/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->sendConfigMessage(IIIIILcom/mediatek/bt/mesh/ConfigMessageParams;)I

    move-result v0

    .line 636
    .restart local v0    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 637
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 638
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 611
    .end local v0    # "_result":I
    .end local v7    # "_arg0":I
    .end local v8    # "_arg1":I
    .end local v9    # "_arg2":I
    .end local v16    # "_arg3":I
    .end local v17    # "_arg4":I
    .end local v18    # "_arg5":Lcom/mediatek/bt/mesh/ConfigMessageParams;
    :pswitch_3a1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 613
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 614
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 615
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setProvisionFactor(I[I)I

    move-result v2

    .line 616
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 617
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 618
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    goto/16 :goto_55f

    .line 581
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_result":I
    :pswitch_3bd
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 583
    .local v16, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 585
    .local v17, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 587
    .local v18, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v19

    .line 589
    .local v19, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v20

    .line 591
    .local v20, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v21

    .line 593
    .local v21, "_arg5":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v22

    .line 595
    .local v22, "_arg6":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v23

    .line 597
    .local v23, "_arg7":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v25

    .line 599
    .local v25, "_arg8":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v26

    .line 601
    .local v26, "_arg9":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v27

    .line 602
    .local v27, "_arg10":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 603
    move-object/from16 v0, p0

    move/from16 v1, v16

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v4, v19

    move/from16 v5, v20

    move-object/from16 v6, v21

    move/from16 v7, v22

    move-wide/from16 v8, v23

    move/from16 v28, v10

    move/from16 v10, v25

    move-object/from16 v29, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .local v29, "descriptor":Ljava/lang/String;
    move/from16 v11, v26

    move-object v14, v12

    move/from16 v12, v27

    invoke-virtual/range {v0 .. v12}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->startProvisioning(IIIII[IIJIII)I

    move-result v0

    .line 604
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 605
    invoke-virtual {v14, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 606
    goto/16 :goto_55f

    .line 569
    .end local v0    # "_result":I
    .end local v16    # "_arg0":I
    .end local v17    # "_arg1":I
    .end local v18    # "_arg2":I
    .end local v19    # "_arg3":I
    .end local v20    # "_arg4":I
    .end local v21    # "_arg5":[I
    .end local v22    # "_arg6":I
    .end local v23    # "_arg7":J
    .end local v25    # "_arg8":I
    .end local v26    # "_arg9":I
    .end local v27    # "_arg10":I
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_415
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 571
    .local v0, "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 572
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 573
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->inviteProvisioning([II)I

    move-result v2

    .line 574
    .restart local v2    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 575
    invoke-virtual {v14, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 576
    goto/16 :goto_55f

    .line 558
    .end local v0    # "_arg0":[I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":I
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_431
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 560
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 561
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 562
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->unProvisionScan(ZI)V

    .line 563
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 564
    goto/16 :goto_55f

    .line 542
    .end local v0    # "_arg0":Z
    .end local v1    # "_arg1":I
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_449
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 544
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 546
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 548
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 549
    .local v3, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 550
    invoke-virtual {v13, v0, v1, v2, v3}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setAppkey(I[III)I

    move-result v4

    .line 551
    .restart local v4    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 552
    invoke-virtual {v14, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 553
    goto/16 :goto_55f

    .line 528
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    .end local v4    # "_result":I
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_46d
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 530
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 532
    .restart local v1    # "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 533
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 534
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setNetkey(I[II)I

    move-result v3

    .line 535
    .local v3, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 536
    invoke-virtual {v14, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 537
    goto/16 :goto_55f

    .line 518
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_arg2":I
    .end local v3    # "_result":I
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_48d
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    sget-object v0, Lcom/mediatek/bt/mesh/MeshModel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v15, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/bt/mesh/MeshModel;

    .line 519
    .local v0, "_arg0":Lcom/mediatek/bt/mesh/MeshModel;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 520
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->addModel(Lcom/mediatek/bt/mesh/MeshModel;)I

    move-result v1

    .line 521
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 522
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 523
    goto/16 :goto_55f

    .line 508
    .end local v0    # "_arg0":Lcom/mediatek/bt/mesh/MeshModel;
    .end local v1    # "_result":I
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_4a9
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 509
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 510
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setElementAddr(I)Z

    move-result v1

    .line 511
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 512
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 513
    goto/16 :goto_55f

    .line 498
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_4c1
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 499
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 500
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->addElement(I)I

    move-result v1

    .line 501
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 502
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 503
    goto/16 :goto_55f

    .line 488
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_4d9
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 489
    .local v0, "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 490
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->setCompositionDataHeader([I)Z

    move-result v1

    .line 491
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 492
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 493
    goto/16 :goto_55f

    .line 480
    .end local v0    # "_arg0":[I
    .end local v1    # "_result":Z
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_4f1
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->disable()I

    move-result v0

    .line 481
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 482
    invoke-virtual {v14, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 483
    goto :goto_55f

    .line 471
    .end local v0    # "_result":I
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_501
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    sget-object v0, Lcom/mediatek/bt/mesh/MeshInitParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v15, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/bt/mesh/MeshInitParams;

    .line 472
    .local v0, "_arg0":Lcom/mediatek/bt/mesh/MeshInitParams;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 473
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->enable(Lcom/mediatek/bt/mesh/MeshInitParams;)I

    move-result v1

    .line 474
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 475
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 476
    goto :goto_55f

    .line 463
    .end local v0    # "_arg0":Lcom/mediatek/bt/mesh/MeshInitParams;
    .end local v1    # "_result":I
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_51c
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->getMeshState()Z

    move-result v0

    .line 464
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 465
    invoke-virtual {v14, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 466
    goto :goto_55f

    .line 456
    .end local v0    # "_result":Z
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_52c
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->getMeshRole()I

    move-result v0

    .line 457
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 458
    invoke-virtual {v14, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 459
    goto :goto_55f

    .line 450
    .end local v0    # "_result":I
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_53c
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->unregisterCallback()V

    .line 451
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 452
    goto :goto_55f

    .line 442
    .end local v29    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_548
    move/from16 v28, v10

    move-object/from16 v29, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v29    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;

    move-result-object v0

    .line 443
    .local v0, "_arg0":Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 444
    invoke-virtual {v13, v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->registerCallback(Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;)V

    .line 445
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 446
    nop

    .line 983
    .end local v0    # "_arg0":Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;
    :goto_55f
    return v28

    :pswitch_data_560
    .packed-switch 0x1
        :pswitch_548
        :pswitch_53c
        :pswitch_52c
        :pswitch_51c
        :pswitch_501
        :pswitch_4f1
        :pswitch_4d9
        :pswitch_4c1
        :pswitch_4a9
        :pswitch_48d
        :pswitch_46d
        :pswitch_449
        :pswitch_431
        :pswitch_415
        :pswitch_3bd
        :pswitch_3a1
        :pswitch_364
        :pswitch_32d
        :pswitch_309
        :pswitch_2f1
        :pswitch_2d9
        :pswitch_2c8
        :pswitch_2bb
        :pswitch_2aa
        :pswitch_292
        :pswitch_27e
        :pswitch_26d
        :pswitch_251
        :pswitch_231
        :pswitch_219
        :pswitch_201
        :pswitch_1e5
        :pswitch_1bd
        :pswitch_1a9
        :pswitch_18d
        :pswitch_16d
        :pswitch_15c
        :pswitch_140
        :pswitch_12f
        :pswitch_113
        :pswitch_d3
        :pswitch_b7
        :pswitch_93
        :pswitch_6f
        :pswitch_38
        :pswitch_27
    .end packed-switch
.end method
