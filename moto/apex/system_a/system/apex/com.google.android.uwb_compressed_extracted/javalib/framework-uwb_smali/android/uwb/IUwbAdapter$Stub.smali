.class public abstract Landroid/uwb/IUwbAdapter$Stub;
.super Landroid/os/Binder;
.source "IUwbAdapter.java"

# interfaces
.implements Landroid/uwb/IUwbAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/IUwbAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/IUwbAdapter$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_addControlee:I = 0x11

.field static final blacklist TRANSACTION_addServiceProfile:I = 0x1f

.field static final blacklist TRANSACTION_clearSessions:I = 0x10

.field static final blacklist TRANSACTION_closeLogicalLink:I = 0x2f

.field static final blacklist TRANSACTION_closeRanging:I = 0xf

.field static final blacklist TRANSACTION_createLogicalLink:I = 0x2e

.field static final blacklist TRANSACTION_getAdapterState:I = 0x18

.field static final blacklist TRANSACTION_getAdfCertificateAndInfo:I = 0x23

.field static final blacklist TRANSACTION_getAdfProvisioningAuthorities:I = 0x22

.field static final blacklist TRANSACTION_getAllServiceProfiles:I = 0x21

.field static final blacklist TRANSACTION_getChipIds:I = 0x1d

.field static final blacklist TRANSACTION_getChipInfos:I = 0x1c

.field static final blacklist TRANSACTION_getDefaultChipId:I = 0x1e

.field static final blacklist TRANSACTION_getLogicalLinkCreationParams:I = 0x31

.field static final blacklist TRANSACTION_getSpecificationInfo:I = 0xa

.field static final blacklist TRANSACTION_getTimestampResolutionNanos:I = 0x9

.field static final blacklist TRANSACTION_getUwbActivityEnergyInfoAsync:I = 0x2b

.field static final blacklist TRANSACTION_isHwEnableRequested:I = 0x1b

.field static final blacklist TRANSACTION_isHwIdleTurnOffEnabled:I = 0x19

.field static final blacklist TRANSACTION_openRanging:I = 0xb

.field static final blacklist TRANSACTION_pause:I = 0x13

.field static final blacklist TRANSACTION_provisionProfileAdfByScript:I = 0x24

.field static final blacklist TRANSACTION_queryLogicalLinkMaxDataSizeBytes:I = 0x2d

.field static final blacklist TRANSACTION_queryMaxDataSizeBytes:I = 0x2c

.field static final blacklist TRANSACTION_queryUwbsTimestampMicros:I = 0x30

.field static final blacklist TRANSACTION_reconfigureRanging:I = 0xd

.field static final blacklist TRANSACTION_registerAdapterStateCallbacks:I = 0x1

.field static final blacklist TRANSACTION_registerChannelUsageCallback:I = 0x4

.field static final blacklist TRANSACTION_registerOemExtensionCallback:I = 0x7

.field static final blacklist TRANSACTION_registerVendorExtensionCallback:I = 0x2

.field static final blacklist TRANSACTION_removeControlee:I = 0x12

.field static final blacklist TRANSACTION_removeProfileAdf:I = 0x25

.field static final blacklist TRANSACTION_removeServiceProfile:I = 0x20

.field static final blacklist TRANSACTION_requestHwEnabled:I = 0x1a

.field static final blacklist TRANSACTION_resume:I = 0x14

.field static final blacklist TRANSACTION_sendData:I = 0x15

.field static final blacklist TRANSACTION_sendVendorUciMessage:I = 0x27

.field static final blacklist TRANSACTION_setDataTransferPhaseConfig:I = 0x16

.field static final blacklist TRANSACTION_setEnabled:I = 0x17

.field static final blacklist TRANSACTION_setHybridSessionControleeConfiguration:I = 0x29

.field static final blacklist TRANSACTION_setHybridSessionControllerConfiguration:I = 0x28

.field static final blacklist TRANSACTION_startRanging:I = 0xc

.field static final blacklist TRANSACTION_stopRanging:I = 0xe

.field static final blacklist TRANSACTION_unregisterAdapterStateCallbacks:I = 0x6

.field static final blacklist TRANSACTION_unregisterChannelUsageCallback:I = 0x5

.field static final blacklist TRANSACTION_unregisterOemExtensionCallback:I = 0x8

.field static final blacklist TRANSACTION_unregisterVendorExtensionCallback:I = 0x3

.field static final blacklist TRANSACTION_updatePose:I = 0x26

.field static final blacklist TRANSACTION_updateRangingRoundsDtTag:I = 0x2a


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 571
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 572
    const-string v0, "android.uwb.IUwbAdapter"

    invoke-virtual {p0, p0, v0}, Landroid/uwb/IUwbAdapter$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 573
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/uwb/IUwbAdapter;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 580
    if-nez p0, :cond_4

    .line 581
    const/4 v0, 0x0

    return-object v0

    .line 583
    :cond_4
    const-string v0, "android.uwb.IUwbAdapter"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 584
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/uwb/IUwbAdapter;

    if-eqz v1, :cond_14

    .line 585
    move-object v1, v0

    check-cast v1, Landroid/uwb/IUwbAdapter;

    return-object v1

    .line 587
    :cond_14
    new-instance v1, Landroid/uwb/IUwbAdapter$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/uwb/IUwbAdapter$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 596
    packed-switch p0, :pswitch_data_98

    .line 796
    const/4 v0, 0x0

    return-object v0

    .line 792
    :pswitch_5
    const-string v0, "getLogicalLinkCreationParams"

    return-object v0

    .line 788
    :pswitch_8
    const-string v0, "queryUwbsTimestampMicros"

    return-object v0

    .line 784
    :pswitch_b
    const-string v0, "closeLogicalLink"

    return-object v0

    .line 780
    :pswitch_e
    const-string v0, "createLogicalLink"

    return-object v0

    .line 776
    :pswitch_11
    const-string v0, "queryLogicalLinkMaxDataSizeBytes"

    return-object v0

    .line 772
    :pswitch_14
    const-string v0, "queryMaxDataSizeBytes"

    return-object v0

    .line 768
    :pswitch_17
    const-string v0, "getUwbActivityEnergyInfoAsync"

    return-object v0

    .line 764
    :pswitch_1a
    const-string v0, "updateRangingRoundsDtTag"

    return-object v0

    .line 760
    :pswitch_1d
    const-string v0, "setHybridSessionControleeConfiguration"

    return-object v0

    .line 756
    :pswitch_20
    const-string v0, "setHybridSessionControllerConfiguration"

    return-object v0

    .line 752
    :pswitch_23
    const-string v0, "sendVendorUciMessage"

    return-object v0

    .line 748
    :pswitch_26
    const-string v0, "updatePose"

    return-object v0

    .line 744
    :pswitch_29
    const-string v0, "removeProfileAdf"

    return-object v0

    .line 740
    :pswitch_2c
    const-string v0, "provisionProfileAdfByScript"

    return-object v0

    .line 736
    :pswitch_2f
    const-string v0, "getAdfCertificateAndInfo"

    return-object v0

    .line 732
    :pswitch_32
    const-string v0, "getAdfProvisioningAuthorities"

    return-object v0

    .line 728
    :pswitch_35
    const-string v0, "getAllServiceProfiles"

    return-object v0

    .line 724
    :pswitch_38
    const-string v0, "removeServiceProfile"

    return-object v0

    .line 720
    :pswitch_3b
    const-string v0, "addServiceProfile"

    return-object v0

    .line 716
    :pswitch_3e
    const-string v0, "getDefaultChipId"

    return-object v0

    .line 712
    :pswitch_41
    const-string v0, "getChipIds"

    return-object v0

    .line 708
    :pswitch_44
    const-string v0, "getChipInfos"

    return-object v0

    .line 704
    :pswitch_47
    const-string v0, "isHwEnableRequested"

    return-object v0

    .line 700
    :pswitch_4a
    const-string v0, "requestHwEnabled"

    return-object v0

    .line 696
    :pswitch_4d
    const-string v0, "isHwIdleTurnOffEnabled"

    return-object v0

    .line 692
    :pswitch_50
    const-string v0, "getAdapterState"

    return-object v0

    .line 688
    :pswitch_53
    const-string v0, "setEnabled"

    return-object v0

    .line 684
    :pswitch_56
    const-string v0, "setDataTransferPhaseConfig"

    return-object v0

    .line 680
    :pswitch_59
    const-string v0, "sendData"

    return-object v0

    .line 676
    :pswitch_5c
    const-string v0, "resume"

    return-object v0

    .line 672
    :pswitch_5f
    const-string v0, "pause"

    return-object v0

    .line 668
    :pswitch_62
    const-string v0, "removeControlee"

    return-object v0

    .line 664
    :pswitch_65
    const-string v0, "addControlee"

    return-object v0

    .line 660
    :pswitch_68
    const-string v0, "clearSessions"

    return-object v0

    .line 656
    :pswitch_6b
    const-string v0, "closeRanging"

    return-object v0

    .line 652
    :pswitch_6e
    const-string v0, "stopRanging"

    return-object v0

    .line 648
    :pswitch_71
    const-string v0, "reconfigureRanging"

    return-object v0

    .line 644
    :pswitch_74
    const-string v0, "startRanging"

    return-object v0

    .line 640
    :pswitch_77
    const-string v0, "openRanging"

    return-object v0

    .line 636
    :pswitch_7a
    const-string v0, "getSpecificationInfo"

    return-object v0

    .line 632
    :pswitch_7d
    const-string v0, "getTimestampResolutionNanos"

    return-object v0

    .line 628
    :pswitch_80
    const-string v0, "unregisterOemExtensionCallback"

    return-object v0

    .line 624
    :pswitch_83
    const-string v0, "registerOemExtensionCallback"

    return-object v0

    .line 620
    :pswitch_86
    const-string v0, "unregisterAdapterStateCallbacks"

    return-object v0

    .line 616
    :pswitch_89
    const-string v0, "unregisterChannelUsageCallback"

    return-object v0

    .line 612
    :pswitch_8c
    const-string v0, "registerChannelUsageCallback"

    return-object v0

    .line 608
    :pswitch_8f
    const-string v0, "unregisterVendorExtensionCallback"

    return-object v0

    .line 604
    :pswitch_92
    const-string v0, "registerVendorExtensionCallback"

    return-object v0

    .line 600
    :pswitch_95
    const-string v0, "registerAdapterStateCallbacks"

    return-object v0

    :pswitch_data_98
    .packed-switch 0x1
        :pswitch_95
        :pswitch_92
        :pswitch_8f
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

    .line 591
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 2575
    const/16 v0, 0x30

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 803
    invoke-static {p1}, Landroid/uwb/IUwbAdapter$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 14
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 807
    const-string v0, "android.uwb.IUwbAdapter"

    .line 808
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 809
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 811
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 812
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 813
    return v1

    .line 815
    :cond_16
    packed-switch p1, :pswitch_data_466

    .line 1314
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 1303
    :pswitch_1e
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1305
    .local v2, "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1306
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1307
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->getLogicalLinkCreationParams(Landroid/uwb/SessionHandle;I)Landroid/uwb/LogicalLinkConnectionParams;

    move-result-object v4

    .line 1308
    .local v4, "_result":Landroid/uwb/LogicalLinkConnectionParams;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1309
    invoke-virtual {p3, v4, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1310
    goto/16 :goto_465

    .line 1295
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_result":Landroid/uwb/LogicalLinkConnectionParams;
    :pswitch_39
    invoke-virtual {p0}, Landroid/uwb/IUwbAdapter$Stub;->queryUwbsTimestampMicros()J

    move-result-wide v2

    .line 1296
    .local v2, "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1297
    invoke-virtual {p3, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    .line 1298
    goto/16 :goto_465

    .line 1285
    .end local v2    # "_result":J
    :pswitch_45
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1287
    .local v2, "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1288
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1289
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->closeLogicalLink(Landroid/uwb/SessionHandle;I)V

    .line 1290
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1291
    goto/16 :goto_465

    .line 1274
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    :pswitch_5c
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1276
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/uwb/LogicalLinkCreationParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/LogicalLinkCreationParams;

    .line 1277
    .local v3, "_arg1":Landroid/uwb/LogicalLinkCreationParams;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1278
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->createLogicalLink(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;)V

    .line 1279
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1280
    goto/16 :goto_465

    .line 1262
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/uwb/LogicalLinkCreationParams;
    :pswitch_77
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1264
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1265
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1266
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->queryLogicalLinkMaxDataSizeBytes(Landroid/uwb/SessionHandle;I)I

    move-result v4

    .line 1267
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1268
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1269
    goto/16 :goto_465

    .line 1252
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_result":I
    :pswitch_92
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1253
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1254
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->queryMaxDataSizeBytes(Landroid/uwb/SessionHandle;)I

    move-result v3

    .line 1255
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1256
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1257
    goto/16 :goto_465

    .line 1243
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_result":I
    :pswitch_a9
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/IOnUwbActivityEnergyInfoListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IOnUwbActivityEnergyInfoListener;

    move-result-object v2

    .line 1244
    .local v2, "_arg0":Landroid/uwb/IOnUwbActivityEnergyInfoListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1245
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->getUwbActivityEnergyInfoAsync(Landroid/uwb/IOnUwbActivityEnergyInfoListener;)V

    .line 1246
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1247
    goto/16 :goto_465

    .line 1232
    .end local v2    # "_arg0":Landroid/uwb/IOnUwbActivityEnergyInfoListener;
    :pswitch_bc
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1234
    .local v2, "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 1235
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1236
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->updateRangingRoundsDtTag(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1237
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1238
    goto/16 :goto_465

    .line 1221
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_d7
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1223
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 1224
    .restart local v3    # "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1225
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->setHybridSessionControleeConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1226
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1227
    goto/16 :goto_465

    .line 1210
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_f2
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1212
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 1213
    .restart local v3    # "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1214
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->setHybridSessionControllerConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1215
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1216
    goto/16 :goto_465

    .line 1194
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_10d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1196
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1198
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 1200
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 1201
    .local v5, "_arg3":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1202
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/uwb/IUwbAdapter$Stub;->sendVendorUciMessage(III[B)I

    move-result v6

    .line 1203
    .local v6, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1204
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 1205
    goto/16 :goto_465

    .line 1183
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    .end local v5    # "_arg3":[B
    .end local v6    # "_result":I
    :pswitch_12c
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1185
    .local v2, "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 1186
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1187
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->updatePose(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1188
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1189
    goto/16 :goto_465

    .line 1173
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_147
    sget-object v2, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PersistableBundle;

    .line 1174
    .local v2, "_arg0":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1175
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->removeProfileAdf(Landroid/os/PersistableBundle;)I

    move-result v3

    .line 1176
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1177
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1178
    goto/16 :goto_465

    .line 1162
    .end local v2    # "_arg0":Landroid/os/PersistableBundle;
    .end local v3    # "_result":I
    :pswitch_15e
    sget-object v2, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PersistableBundle;

    .line 1164
    .restart local v2    # "_arg0":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/uwb/IUwbAdfProvisionStateCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IUwbAdfProvisionStateCallbacks;

    move-result-object v3

    .line 1165
    .local v3, "_arg1":Landroid/uwb/IUwbAdfProvisionStateCallbacks;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1166
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->provisionProfileAdfByScript(Landroid/os/PersistableBundle;Landroid/uwb/IUwbAdfProvisionStateCallbacks;)V

    .line 1167
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1168
    goto/16 :goto_465

    .line 1152
    .end local v2    # "_arg0":Landroid/os/PersistableBundle;
    .end local v3    # "_arg1":Landroid/uwb/IUwbAdfProvisionStateCallbacks;
    :pswitch_179
    sget-object v2, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PersistableBundle;

    .line 1153
    .restart local v2    # "_arg0":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1154
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->getAdfCertificateAndInfo(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;

    move-result-object v3

    .line 1155
    .local v3, "_result":Landroid/os/PersistableBundle;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1156
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1157
    goto/16 :goto_465

    .line 1142
    .end local v2    # "_arg0":Landroid/os/PersistableBundle;
    .end local v3    # "_result":Landroid/os/PersistableBundle;
    :pswitch_190
    sget-object v2, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PersistableBundle;

    .line 1143
    .restart local v2    # "_arg0":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1144
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->getAdfProvisioningAuthorities(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;

    move-result-object v3

    .line 1145
    .restart local v3    # "_result":Landroid/os/PersistableBundle;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1146
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1147
    goto/16 :goto_465

    .line 1134
    .end local v2    # "_arg0":Landroid/os/PersistableBundle;
    .end local v3    # "_result":Landroid/os/PersistableBundle;
    :pswitch_1a7
    invoke-virtual {p0}, Landroid/uwb/IUwbAdapter$Stub;->getAllServiceProfiles()Landroid/os/PersistableBundle;

    move-result-object v2

    .line 1135
    .local v2, "_result":Landroid/os/PersistableBundle;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1136
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1137
    goto/16 :goto_465

    .line 1125
    .end local v2    # "_result":Landroid/os/PersistableBundle;
    :pswitch_1b3
    sget-object v2, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PersistableBundle;

    .line 1126
    .local v2, "_arg0":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1127
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->removeServiceProfile(Landroid/os/PersistableBundle;)I

    move-result v3

    .line 1128
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1129
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1130
    goto/16 :goto_465

    .line 1115
    .end local v2    # "_arg0":Landroid/os/PersistableBundle;
    .end local v3    # "_result":I
    :pswitch_1ca
    sget-object v2, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PersistableBundle;

    .line 1116
    .restart local v2    # "_arg0":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1117
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->addServiceProfile(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;

    move-result-object v3

    .line 1118
    .local v3, "_result":Landroid/os/PersistableBundle;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1119
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1120
    goto/16 :goto_465

    .line 1107
    .end local v2    # "_arg0":Landroid/os/PersistableBundle;
    .end local v3    # "_result":Landroid/os/PersistableBundle;
    :pswitch_1e1
    invoke-virtual {p0}, Landroid/uwb/IUwbAdapter$Stub;->getDefaultChipId()Ljava/lang/String;

    move-result-object v2

    .line 1108
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1109
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1110
    goto/16 :goto_465

    .line 1100
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_1ed
    invoke-virtual {p0}, Landroid/uwb/IUwbAdapter$Stub;->getChipIds()Ljava/util/List;

    move-result-object v2

    .line 1101
    .local v2, "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1102
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 1103
    goto/16 :goto_465

    .line 1093
    .end local v2    # "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :pswitch_1f9
    invoke-virtual {p0}, Landroid/uwb/IUwbAdapter$Stub;->getChipInfos()Ljava/util/List;

    move-result-object v2

    .line 1094
    .local v2, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/os/PersistableBundle;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1095
    invoke-static {p3, v2, v1}, Landroid/uwb/IUwbAdapter$_Parcel;->-$$Nest$smwriteTypedList(Landroid/os/Parcel;Ljava/util/List;I)V

    .line 1096
    goto/16 :goto_465

    .line 1084
    .end local v2    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/os/PersistableBundle;>;"
    :pswitch_205
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1085
    .local v2, "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1086
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->isHwEnableRequested(Landroid/content/AttributionSource;)Z

    move-result v3

    .line 1087
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1088
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1089
    goto/16 :goto_465

    .line 1071
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_result":Z
    :pswitch_21c
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1073
    .local v2, "_arg0":Z
    sget-object v3, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/AttributionSource;

    .line 1075
    .local v3, "_arg1":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    .line 1076
    .local v4, "_arg2":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1077
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbAdapter$Stub;->requestHwEnabled(ZLandroid/content/AttributionSource;Landroid/os/IBinder;)V

    .line 1078
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1079
    goto/16 :goto_465

    .line 1063
    .end local v2    # "_arg0":Z
    .end local v3    # "_arg1":Landroid/content/AttributionSource;
    .end local v4    # "_arg2":Landroid/os/IBinder;
    :pswitch_237
    invoke-virtual {p0}, Landroid/uwb/IUwbAdapter$Stub;->isHwIdleTurnOffEnabled()Z

    move-result v2

    .line 1064
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1065
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1066
    goto/16 :goto_465

    .line 1056
    .end local v2    # "_result":Z
    :pswitch_243
    invoke-virtual {p0}, Landroid/uwb/IUwbAdapter$Stub;->getAdapterState()I

    move-result v2

    .line 1057
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1058
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1059
    goto/16 :goto_465

    .line 1048
    .end local v2    # "_result":I
    :pswitch_24f
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1049
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1050
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->setEnabled(Z)V

    .line 1051
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1052
    goto/16 :goto_465

    .line 1037
    .end local v2    # "_arg0":Z
    :pswitch_25e
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1039
    .local v2, "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 1040
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1041
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->setDataTransferPhaseConfig(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1042
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1043
    goto/16 :goto_465

    .line 1022
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_279
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1024
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/uwb/UwbAddress;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/UwbAddress;

    .line 1026
    .local v3, "_arg1":Landroid/uwb/UwbAddress;
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 1028
    .local v4, "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 1029
    .restart local v5    # "_arg3":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1030
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/uwb/IUwbAdapter$Stub;->sendData(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    .line 1031
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1032
    goto/16 :goto_465

    .line 1011
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/uwb/UwbAddress;
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    .end local v5    # "_arg3":[B
    :pswitch_2a0
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1013
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 1014
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1015
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->resume(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1016
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1017
    goto/16 :goto_465

    .line 1000
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_2bb
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1002
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 1003
    .restart local v3    # "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1004
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->pause(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1005
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1006
    goto/16 :goto_465

    .line 989
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_2d6
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 991
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 992
    .restart local v3    # "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 993
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->removeControlee(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 994
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 995
    goto/16 :goto_465

    .line 978
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_2f1
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 980
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 981
    .restart local v3    # "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 982
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->addControlee(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 983
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 984
    goto/16 :goto_465

    .line 969
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_30c
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 970
    .local v2, "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 971
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->clearSessions(Landroid/content/AttributionSource;)V

    .line 972
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 973
    goto/16 :goto_465

    .line 960
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    :pswitch_31f
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 961
    .local v2, "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 962
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->closeRanging(Landroid/uwb/SessionHandle;)V

    .line 963
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 964
    goto/16 :goto_465

    .line 951
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    :pswitch_332
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 952
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 953
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->stopRanging(Landroid/uwb/SessionHandle;)V

    .line 954
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 955
    goto/16 :goto_465

    .line 940
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    :pswitch_345
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 942
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 943
    .restart local v3    # "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 944
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->reconfigureRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 945
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 946
    goto/16 :goto_465

    .line 929
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_360
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 931
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 932
    .restart local v3    # "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 933
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbAdapter$Stub;->startRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 934
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 935
    goto/16 :goto_465

    .line 912
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_37b
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroid/content/AttributionSource;

    .line 914
    .local v4, "_arg0":Landroid/content/AttributionSource;
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/uwb/SessionHandle;

    .line 916
    .local v5, "_arg1":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/IUwbRangingCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v6

    .line 918
    .local v6, "_arg2":Landroid/uwb/IUwbRangingCallbacks;
    sget-object v2, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/os/PersistableBundle;

    .line 920
    .local v7, "_arg3":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    .line 921
    .local v8, "_arg4":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 922
    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Landroid/uwb/IUwbAdapter$Stub;->openRanging(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/PersistableBundle;Ljava/lang/String;)V

    .line 923
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 924
    goto/16 :goto_465

    .line 902
    .end local v4    # "_arg0":Landroid/content/AttributionSource;
    .end local v5    # "_arg1":Landroid/uwb/SessionHandle;
    .end local v6    # "_arg2":Landroid/uwb/IUwbRangingCallbacks;
    .end local v7    # "_arg3":Landroid/os/PersistableBundle;
    .end local v8    # "_arg4":Ljava/lang/String;
    :pswitch_3ae
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 903
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 904
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v3

    .line 905
    .local v3, "_result":Landroid/os/PersistableBundle;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 906
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 907
    goto/16 :goto_465

    .line 892
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Landroid/os/PersistableBundle;
    :pswitch_3c1
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 893
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 894
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->getTimestampResolutionNanos(Ljava/lang/String;)J

    move-result-wide v3

    .line 895
    .local v3, "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 896
    invoke-virtual {p3, v3, v4}, Landroid/os/Parcel;->writeLong(J)V

    .line 897
    goto/16 :goto_465

    .line 883
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":J
    :pswitch_3d4
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/IUwbOemExtensionCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IUwbOemExtensionCallback;

    move-result-object v2

    .line 884
    .local v2, "_arg0":Landroid/uwb/IUwbOemExtensionCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 885
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->unregisterOemExtensionCallback(Landroid/uwb/IUwbOemExtensionCallback;)V

    .line 886
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 887
    goto/16 :goto_465

    .line 874
    .end local v2    # "_arg0":Landroid/uwb/IUwbOemExtensionCallback;
    :pswitch_3e7
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/IUwbOemExtensionCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IUwbOemExtensionCallback;

    move-result-object v2

    .line 875
    .restart local v2    # "_arg0":Landroid/uwb/IUwbOemExtensionCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 876
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->registerOemExtensionCallback(Landroid/uwb/IUwbOemExtensionCallback;)V

    .line 877
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 878
    goto :goto_465

    .line 865
    .end local v2    # "_arg0":Landroid/uwb/IUwbOemExtensionCallback;
    :pswitch_3f9
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/IUwbAdapterStateCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IUwbAdapterStateCallbacks;

    move-result-object v2

    .line 866
    .local v2, "_arg0":Landroid/uwb/IUwbAdapterStateCallbacks;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 867
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->unregisterAdapterStateCallbacks(Landroid/uwb/IUwbAdapterStateCallbacks;)V

    .line 868
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 869
    goto :goto_465

    .line 856
    .end local v2    # "_arg0":Landroid/uwb/IUwbAdapterStateCallbacks;
    :pswitch_40b
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/IChannelUsageCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IChannelUsageCallback;

    move-result-object v2

    .line 857
    .local v2, "_arg0":Landroid/uwb/IChannelUsageCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 858
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->unregisterChannelUsageCallback(Landroid/uwb/IChannelUsageCallback;)V

    .line 859
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 860
    goto :goto_465

    .line 847
    .end local v2    # "_arg0":Landroid/uwb/IChannelUsageCallback;
    :pswitch_41d
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/IChannelUsageCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IChannelUsageCallback;

    move-result-object v2

    .line 848
    .restart local v2    # "_arg0":Landroid/uwb/IChannelUsageCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 849
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->registerChannelUsageCallback(Landroid/uwb/IChannelUsageCallback;)V

    .line 850
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 851
    goto :goto_465

    .line 838
    .end local v2    # "_arg0":Landroid/uwb/IChannelUsageCallback;
    :pswitch_42f
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/IUwbVendorUciCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IUwbVendorUciCallback;

    move-result-object v2

    .line 839
    .local v2, "_arg0":Landroid/uwb/IUwbVendorUciCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 840
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->unregisterVendorExtensionCallback(Landroid/uwb/IUwbVendorUciCallback;)V

    .line 841
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 842
    goto :goto_465

    .line 829
    .end local v2    # "_arg0":Landroid/uwb/IUwbVendorUciCallback;
    :pswitch_441
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/IUwbVendorUciCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IUwbVendorUciCallback;

    move-result-object v2

    .line 830
    .restart local v2    # "_arg0":Landroid/uwb/IUwbVendorUciCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 831
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->registerVendorExtensionCallback(Landroid/uwb/IUwbVendorUciCallback;)V

    .line 832
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 833
    goto :goto_465

    .line 820
    .end local v2    # "_arg0":Landroid/uwb/IUwbVendorUciCallback;
    :pswitch_453
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/IUwbAdapterStateCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/IUwbAdapterStateCallbacks;

    move-result-object v2

    .line 821
    .local v2, "_arg0":Landroid/uwb/IUwbAdapterStateCallbacks;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 822
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbAdapter$Stub;->registerAdapterStateCallbacks(Landroid/uwb/IUwbAdapterStateCallbacks;)V

    .line 823
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 824
    nop

    .line 1317
    .end local v2    # "_arg0":Landroid/uwb/IUwbAdapterStateCallbacks;
    :goto_465
    return v1

    :pswitch_data_466
    .packed-switch 0x1
        :pswitch_453
        :pswitch_441
        :pswitch_42f
        :pswitch_41d
        :pswitch_40b
        :pswitch_3f9
        :pswitch_3e7
        :pswitch_3d4
        :pswitch_3c1
        :pswitch_3ae
        :pswitch_37b
        :pswitch_360
        :pswitch_345
        :pswitch_332
        :pswitch_31f
        :pswitch_30c
        :pswitch_2f1
        :pswitch_2d6
        :pswitch_2bb
        :pswitch_2a0
        :pswitch_279
        :pswitch_25e
        :pswitch_24f
        :pswitch_243
        :pswitch_237
        :pswitch_21c
        :pswitch_205
        :pswitch_1f9
        :pswitch_1ed
        :pswitch_1e1
        :pswitch_1ca
        :pswitch_1b3
        :pswitch_1a7
        :pswitch_190
        :pswitch_179
        :pswitch_15e
        :pswitch_147
        :pswitch_12c
        :pswitch_10d
        :pswitch_f2
        :pswitch_d7
        :pswitch_bc
        :pswitch_a9
        :pswitch_92
        :pswitch_77
        :pswitch_5c
        :pswitch_45
        :pswitch_39
        :pswitch_1e
    .end packed-switch
.end method
