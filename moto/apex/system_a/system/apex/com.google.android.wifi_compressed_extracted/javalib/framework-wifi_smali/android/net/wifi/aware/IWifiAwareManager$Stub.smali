.class public abstract Landroid/net/wifi/aware/IWifiAwareManager$Stub;
.super Landroid/os/Binder;
.source "IWifiAwareManager.java"

# interfaces
.implements Landroid/net/wifi/aware/IWifiAwareManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/aware/IWifiAwareManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/aware/IWifiAwareManager$Stub$Proxy;
    }
.end annotation


# static fields
.field public static final greylist-max-o DESCRIPTOR:Ljava/lang/String; = "android.net.wifi.aware.IWifiAwareManager"

.field static final greylist-max-o TRANSACTION_connect:I = 0xe

.field static final greylist-max-o TRANSACTION_disconnect:I = 0xf

.field static final blacklist TRANSACTION_enableInstantCommunicationMode:I = 0x5

.field static final blacklist TRANSACTION_getAvailableAwareResources:I = 0x3

.field static final greylist-max-o TRANSACTION_getCharacteristics:I = 0x2

.field static final blacklist TRANSACTION_getMasterPreference:I = 0x11

.field static final blacklist TRANSACTION_getPairedDevices:I = 0xb

.field static final blacklist TRANSACTION_initiateBootStrappingSetupRequest:I = 0x1a

.field static final blacklist TRANSACTION_initiateNanPairingSetupRequest:I = 0x18

.field static final blacklist TRANSACTION_isDeviceAttached:I = 0x4

.field static final blacklist TRANSACTION_isInstantCommunicationModeEnabled:I = 0x6

.field static final blacklist TRANSACTION_isOpportunisticModeEnabled:I = 0xd

.field static final blacklist TRANSACTION_isSetChannelOnDataPathSupported:I = 0x7

.field static final greylist-max-o TRANSACTION_isUsageEnabled:I = 0x1

.field static final greylist-max-o TRANSACTION_publish:I = 0x12

.field static final blacklist TRANSACTION_releaseDataPath:I = 0x20

.field static final blacklist TRANSACTION_removePairedDevice:I = 0xa

.field static final blacklist TRANSACTION_requestDataPath:I = 0x1e

.field static final greylist-max-o TRANSACTION_requestMacAddresses:I = 0x1d

.field static final blacklist TRANSACTION_resetPairedDevices:I = 0x9

.field static final blacklist TRANSACTION_respondToDataPath:I = 0x1f

.field static final blacklist TRANSACTION_responseNanPairingSetupRequest:I = 0x19

.field static final blacklist TRANSACTION_resume:I = 0x1c

.field static final greylist-max-o TRANSACTION_sendMessage:I = 0x16

.field static final blacklist TRANSACTION_setAwareParams:I = 0x8

.field static final blacklist TRANSACTION_setMasterPreference:I = 0x10

.field static final blacklist TRANSACTION_setOpportunisticModeEnabled:I = 0xc

.field static final greylist-max-o TRANSACTION_subscribe:I = 0x13

.field static final blacklist TRANSACTION_suspend:I = 0x1b

.field static final greylist-max-o TRANSACTION_terminateSession:I = 0x17

.field static final greylist-max-o TRANSACTION_updatePublish:I = 0x14

.field static final greylist-max-o TRANSACTION_updateSubscribe:I = 0x15


# direct methods
.method public constructor greylist-max-o <init>()V
    .registers 2

    .line 137
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 138
    const-string v0, "android.net.wifi.aware.IWifiAwareManager"

    invoke-virtual {p0, p0, v0}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 139
    return-void
.end method

.method public static greylist-max-o asInterface(Landroid/os/IBinder;)Landroid/net/wifi/aware/IWifiAwareManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 146
    if-nez p0, :cond_4

    .line 147
    const/4 v0, 0x0

    return-object v0

    .line 149
    :cond_4
    const-string v0, "android.net.wifi.aware.IWifiAwareManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 150
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/net/wifi/aware/IWifiAwareManager;

    if-eqz v1, :cond_14

    .line 151
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/aware/IWifiAwareManager;

    return-object v1

    .line 153
    :cond_14
    new-instance v1, Landroid/net/wifi/aware/IWifiAwareManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/net/wifi/aware/IWifiAwareManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 162
    packed-switch p0, :pswitch_data_66

    .line 294
    const/4 v0, 0x0

    return-object v0

    .line 290
    :pswitch_5
    const-string v0, "releaseDataPath"

    return-object v0

    .line 286
    :pswitch_8
    const-string v0, "respondToDataPath"

    return-object v0

    .line 282
    :pswitch_b
    const-string v0, "requestDataPath"

    return-object v0

    .line 278
    :pswitch_e
    const-string v0, "requestMacAddresses"

    return-object v0

    .line 274
    :pswitch_11
    const-string v0, "resume"

    return-object v0

    .line 270
    :pswitch_14
    const-string v0, "suspend"

    return-object v0

    .line 266
    :pswitch_17
    const-string v0, "initiateBootStrappingSetupRequest"

    return-object v0

    .line 262
    :pswitch_1a
    const-string v0, "responseNanPairingSetupRequest"

    return-object v0

    .line 258
    :pswitch_1d
    const-string v0, "initiateNanPairingSetupRequest"

    return-object v0

    .line 254
    :pswitch_20
    const-string v0, "terminateSession"

    return-object v0

    .line 250
    :pswitch_23
    const-string v0, "sendMessage"

    return-object v0

    .line 246
    :pswitch_26
    const-string v0, "updateSubscribe"

    return-object v0

    .line 242
    :pswitch_29
    const-string v0, "updatePublish"

    return-object v0

    .line 238
    :pswitch_2c
    const-string v0, "subscribe"

    return-object v0

    .line 234
    :pswitch_2f
    const-string v0, "publish"

    return-object v0

    .line 230
    :pswitch_32
    const-string v0, "getMasterPreference"

    return-object v0

    .line 226
    :pswitch_35
    const-string v0, "setMasterPreference"

    return-object v0

    .line 222
    :pswitch_38
    const-string v0, "disconnect"

    return-object v0

    .line 218
    :pswitch_3b
    const-string v0, "connect"

    return-object v0

    .line 214
    :pswitch_3e
    const-string v0, "isOpportunisticModeEnabled"

    return-object v0

    .line 210
    :pswitch_41
    const-string v0, "setOpportunisticModeEnabled"

    return-object v0

    .line 206
    :pswitch_44
    const-string v0, "getPairedDevices"

    return-object v0

    .line 202
    :pswitch_47
    const-string v0, "removePairedDevice"

    return-object v0

    .line 198
    :pswitch_4a
    const-string v0, "resetPairedDevices"

    return-object v0

    .line 194
    :pswitch_4d
    const-string v0, "setAwareParams"

    return-object v0

    .line 190
    :pswitch_50
    const-string v0, "isSetChannelOnDataPathSupported"

    return-object v0

    .line 186
    :pswitch_53
    const-string v0, "isInstantCommunicationModeEnabled"

    return-object v0

    .line 182
    :pswitch_56
    const-string v0, "enableInstantCommunicationMode"

    return-object v0

    .line 178
    :pswitch_59
    const-string v0, "isDeviceAttached"

    return-object v0

    .line 174
    :pswitch_5c
    const-string v0, "getAvailableAwareResources"

    return-object v0

    .line 170
    :pswitch_5f
    const-string v0, "getCharacteristics"

    return-object v0

    .line 166
    :pswitch_62
    const-string v0, "isUsageEnabled"

    return-object v0

    nop

    :pswitch_data_66
    .packed-switch 0x1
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

    .line 157
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 1319
    const/16 v0, 0x1f

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 301
    invoke-static {p1}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 18
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 305
    move-object v9, p2

    move-object/from16 v10, p3

    const-string v11, "android.net.wifi.aware.IWifiAwareManager"

    .line 306
    .local v11, "descriptor":Ljava/lang/String;
    const/4 v12, 0x1

    if-lt p1, v12, :cond_10

    const v1, 0xffffff

    if-gt p1, v1, :cond_10

    .line 307
    invoke-virtual {p2, v11}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 309
    :cond_10
    const v1, 0x5f4e5446

    if-ne p1, v1, :cond_19

    .line 310
    invoke-virtual {v10, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 311
    return v12

    .line 313
    :cond_19
    packed-switch p1, :pswitch_data_2f2

    .line 699
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 688
    :pswitch_21
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 690
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 692
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 693
    .local v3, "_arg2":I
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->releaseDataPath(III)V

    .line 694
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 695
    goto/16 :goto_2f1

    .line 672
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    :pswitch_35
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 674
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 676
    .restart local v2    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 678
    .restart local v3    # "_arg2":I
    sget-object v4, Landroid/net/wifi/aware/AwareDataPathRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/aware/AwareDataPathRequest;

    .line 680
    .local v4, "_arg3":Landroid/net/wifi/aware/AwareDataPathRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v5

    .line 681
    .local v5, "_arg4":Z
    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->respondToDataPath(IIILandroid/net/wifi/aware/AwareDataPathRequest;Z)V

    .line 682
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 683
    goto/16 :goto_2f1

    .line 658
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":Landroid/net/wifi/aware/AwareDataPathRequest;
    .end local v5    # "_arg4":Z
    :pswitch_56
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 660
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 662
    .restart local v2    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 664
    .restart local v3    # "_arg2":I
    sget-object v4, Landroid/net/wifi/aware/AwareDataPathRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/aware/AwareDataPathRequest;

    .line 665
    .restart local v4    # "_arg3":Landroid/net/wifi/aware/AwareDataPathRequest;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->requestDataPath(IIILandroid/net/wifi/aware/AwareDataPathRequest;)V

    .line 666
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 667
    goto/16 :goto_2f1

    .line 646
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":Landroid/net/wifi/aware/AwareDataPathRequest;
    :pswitch_72
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 648
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 650
    .local v2, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/net/wifi/aware/IWifiAwareMacAddressProvider$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/aware/IWifiAwareMacAddressProvider;

    move-result-object v3

    .line 651
    .local v3, "_arg2":Landroid/net/wifi/aware/IWifiAwareMacAddressProvider;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->requestMacAddresses(I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V

    .line 652
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 653
    goto/16 :goto_2f1

    .line 636
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":[I
    .end local v3    # "_arg2":Landroid/net/wifi/aware/IWifiAwareMacAddressProvider;
    :pswitch_8a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 638
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 639
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->resume(II)V

    .line 640
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 641
    goto/16 :goto_2f1

    .line 626
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_9a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 628
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 629
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->suspend(II)V

    .line 630
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 631
    goto/16 :goto_2f1

    .line 610
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_aa
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 612
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 614
    .restart local v2    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 616
    .local v3, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 618
    .local v4, "_arg3":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 619
    .local v5, "_arg4":[B
    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->initiateBootStrappingSetupRequest(IIII[B)V

    .line 620
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 621
    goto/16 :goto_2f1

    .line 588
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":I
    .end local v5    # "_arg4":[B
    :pswitch_c7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 590
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 592
    .restart local v2    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 594
    .restart local v3    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 596
    .restart local v4    # "_arg3":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 598
    .local v5, "_arg4":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 600
    .local v6, "_arg5":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v7

    .line 602
    .local v7, "_arg6":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 603
    .local v8, "_arg7":I
    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->responseNanPairingSetupRequest(IIIILjava/lang/String;Ljava/lang/String;ZI)V

    .line 604
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 605
    goto/16 :goto_2f1

    .line 570
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":I
    .end local v5    # "_arg4":Ljava/lang/String;
    .end local v6    # "_arg5":Ljava/lang/String;
    .end local v7    # "_arg6":Z
    .end local v8    # "_arg7":I
    :pswitch_f0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 572
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 574
    .restart local v2    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 576
    .restart local v3    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 578
    .local v4, "_arg3":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 580
    .restart local v5    # "_arg4":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 581
    .local v6, "_arg5":I
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->initiateNanPairingSetupRequest(IIILjava/lang/String;Ljava/lang/String;I)V

    .line 582
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 583
    goto/16 :goto_2f1

    .line 560
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_arg4":Ljava/lang/String;
    .end local v6    # "_arg5":I
    :pswitch_111
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 562
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 563
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->terminateSession(II)V

    .line 564
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 565
    goto/16 :goto_2f1

    .line 542
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_121
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 544
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 546
    .restart local v2    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 548
    .restart local v3    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 550
    .local v4, "_arg3":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 552
    .local v5, "_arg4":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 553
    .restart local v6    # "_arg5":I
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->sendMessage(III[BII)V

    .line 554
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 555
    goto/16 :goto_2f1

    .line 530
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":[B
    .end local v5    # "_arg4":I
    .end local v6    # "_arg5":I
    :pswitch_142
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 532
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 534
    .restart local v2    # "_arg1":I
    sget-object v3, Landroid/net/wifi/aware/SubscribeConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/aware/SubscribeConfig;

    .line 535
    .local v3, "_arg2":Landroid/net/wifi/aware/SubscribeConfig;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->updateSubscribe(IILandroid/net/wifi/aware/SubscribeConfig;)V

    .line 536
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 537
    goto/16 :goto_2f1

    .line 518
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Landroid/net/wifi/aware/SubscribeConfig;
    :pswitch_15a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 520
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 522
    .restart local v2    # "_arg1":I
    sget-object v3, Landroid/net/wifi/aware/PublishConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/aware/PublishConfig;

    .line 523
    .local v3, "_arg2":Landroid/net/wifi/aware/PublishConfig;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->updatePublish(IILandroid/net/wifi/aware/PublishConfig;)V

    .line 524
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 525
    goto/16 :goto_2f1

    .line 500
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Landroid/net/wifi/aware/PublishConfig;
    :pswitch_172
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 502
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 504
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 506
    .local v3, "_arg2":I
    sget-object v4, Landroid/net/wifi/aware/SubscribeConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/aware/SubscribeConfig;

    .line 508
    .local v4, "_arg3":Landroid/net/wifi/aware/SubscribeConfig;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    move-result-object v5

    .line 510
    .local v5, "_arg4":Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;
    sget-object v6, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v6}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/Bundle;

    .line 511
    .local v6, "_arg5":Landroid/os/Bundle;
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->subscribe(Ljava/lang/String;Ljava/lang/String;ILandroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;Landroid/os/Bundle;)V

    .line 512
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 513
    goto/16 :goto_2f1

    .line 482
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":Landroid/net/wifi/aware/SubscribeConfig;
    .end local v5    # "_arg4":Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;
    .end local v6    # "_arg5":Landroid/os/Bundle;
    :pswitch_19f
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 484
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 486
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 488
    .restart local v3    # "_arg2":I
    sget-object v0, Landroid/net/wifi/aware/PublishConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/net/wifi/aware/PublishConfig;

    .line 490
    .local v4, "_arg3":Landroid/net/wifi/aware/PublishConfig;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    move-result-object v5

    .line 492
    .restart local v5    # "_arg4":Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/os/Bundle;

    .line 493
    .restart local v6    # "_arg5":Landroid/os/Bundle;
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->publish(Ljava/lang/String;Ljava/lang/String;ILandroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;Landroid/os/Bundle;)V

    .line 494
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 495
    goto/16 :goto_2f1

    .line 470
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":Landroid/net/wifi/aware/PublishConfig;
    .end local v5    # "_arg4":Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;
    .end local v6    # "_arg5":Landroid/os/Bundle;
    :pswitch_1ce
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 472
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 474
    .local v2, "_arg1":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/net/wifi/IIntegerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IIntegerListener;

    move-result-object v3

    .line 475
    .local v3, "_arg2":Landroid/net/wifi/IIntegerListener;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->getMasterPreference(ILandroid/os/IBinder;Landroid/net/wifi/IIntegerListener;)V

    .line 476
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 477
    goto/16 :goto_2f1

    .line 458
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/os/IBinder;
    .end local v3    # "_arg2":Landroid/net/wifi/IIntegerListener;
    :pswitch_1e6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 460
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 462
    .restart local v2    # "_arg1":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 463
    .local v3, "_arg2":I
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->setMasterPreference(ILandroid/os/IBinder;I)V

    .line 464
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 465
    goto/16 :goto_2f1

    .line 448
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/os/IBinder;
    .end local v3    # "_arg2":I
    :pswitch_1fa
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 450
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 451
    .restart local v2    # "_arg1":Landroid/os/IBinder;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->disconnect(ILandroid/os/IBinder;)V

    .line 452
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 453
    goto/16 :goto_2f1

    .line 426
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/os/IBinder;
    :pswitch_20a
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 428
    .local v1, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 430
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 432
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/net/wifi/aware/IWifiAwareEventCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/aware/IWifiAwareEventCallback;

    move-result-object v4

    .line 434
    .local v4, "_arg3":Landroid/net/wifi/aware/IWifiAwareEventCallback;
    sget-object v5, Landroid/net/wifi/aware/ConfigRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/aware/ConfigRequest;

    .line 436
    .local v5, "_arg4":Landroid/net/wifi/aware/ConfigRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v6

    .line 438
    .local v6, "_arg5":Z
    sget-object v7, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v7}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/Bundle;

    .line 440
    .local v7, "_arg6":Landroid/os/Bundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v8

    .line 441
    .local v8, "_arg7":Z
    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->connect(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZLandroid/os/Bundle;Z)V

    .line 442
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 443
    goto/16 :goto_2f1

    .line 416
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Landroid/net/wifi/aware/IWifiAwareEventCallback;
    .end local v5    # "_arg4":Landroid/net/wifi/aware/ConfigRequest;
    .end local v6    # "_arg5":Z
    .end local v7    # "_arg6":Landroid/os/Bundle;
    .end local v8    # "_arg7":Z
    :pswitch_23f
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 418
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/IBooleanListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IBooleanListener;

    move-result-object v2

    .line 419
    .local v2, "_arg1":Landroid/net/wifi/IBooleanListener;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->isOpportunisticModeEnabled(Ljava/lang/String;Landroid/net/wifi/IBooleanListener;)V

    .line 420
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 421
    goto/16 :goto_2f1

    .line 406
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Landroid/net/wifi/IBooleanListener;
    :pswitch_253
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 408
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 409
    .local v2, "_arg1":Z
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->setOpportunisticModeEnabled(Ljava/lang/String;Z)V

    .line 410
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 411
    goto/16 :goto_2f1

    .line 396
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Z
    :pswitch_263
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 398
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/IListListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IListListener;

    move-result-object v2

    .line 399
    .local v2, "_arg1":Landroid/net/wifi/IListListener;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->getPairedDevices(Ljava/lang/String;Landroid/net/wifi/IListListener;)V

    .line 400
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 401
    goto/16 :goto_2f1

    .line 386
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Landroid/net/wifi/IListListener;
    :pswitch_277
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 388
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 389
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->removePairedDevice(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 391
    goto :goto_2f1

    .line 378
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_286
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 379
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->resetPairedDevices(Ljava/lang/String;)V

    .line 380
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 381
    goto :goto_2f1

    .line 370
    .end local v1    # "_arg0":Ljava/lang/String;
    :pswitch_291
    sget-object v1, Landroid/net/wifi/aware/AwareParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/aware/AwareParams;

    .line 371
    .local v1, "_arg0":Landroid/net/wifi/aware/AwareParams;
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->setAwareParams(Landroid/net/wifi/aware/AwareParams;)V

    .line 372
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 373
    goto :goto_2f1

    .line 362
    .end local v1    # "_arg0":Landroid/net/wifi/aware/AwareParams;
    :pswitch_2a0
    invoke-virtual {p0}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->isSetChannelOnDataPathSupported()Z

    move-result v1

    .line 363
    .local v1, "_result":Z
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 364
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 365
    goto :goto_2f1

    .line 355
    .end local v1    # "_result":Z
    :pswitch_2ab
    invoke-virtual {p0}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->isInstantCommunicationModeEnabled()Z

    move-result v1

    .line 356
    .restart local v1    # "_result":Z
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 357
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 358
    goto :goto_2f1

    .line 346
    .end local v1    # "_result":Z
    :pswitch_2b6
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 348
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 349
    .local v2, "_arg1":Z
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->enableInstantCommunicationMode(Ljava/lang/String;Z)V

    .line 350
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 351
    goto :goto_2f1

    .line 338
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Z
    :pswitch_2c5
    invoke-virtual {p0}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->isDeviceAttached()Z

    move-result v1

    .line 339
    .local v1, "_result":Z
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 340
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 341
    goto :goto_2f1

    .line 331
    .end local v1    # "_result":Z
    :pswitch_2d0
    invoke-virtual {p0}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->getAvailableAwareResources()Landroid/net/wifi/aware/AwareResources;

    move-result-object v1

    .line 332
    .local v1, "_result":Landroid/net/wifi/aware/AwareResources;
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 333
    invoke-virtual {v10, v1, v12}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 334
    goto :goto_2f1

    .line 324
    .end local v1    # "_result":Landroid/net/wifi/aware/AwareResources;
    :pswitch_2db
    invoke-virtual {p0}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v1

    .line 325
    .local v1, "_result":Landroid/net/wifi/aware/Characteristics;
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 326
    invoke-virtual {v10, v1, v12}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 327
    goto :goto_2f1

    .line 317
    .end local v1    # "_result":Landroid/net/wifi/aware/Characteristics;
    :pswitch_2e6
    invoke-virtual {p0}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->isUsageEnabled()Z

    move-result v1

    .line 318
    .local v1, "_result":Z
    invoke-virtual {v10}, Landroid/os/Parcel;->writeNoException()V

    .line 319
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 320
    nop

    .line 702
    .end local v1    # "_result":Z
    :goto_2f1
    return v12

    :pswitch_data_2f2
    .packed-switch 0x1
        :pswitch_2e6
        :pswitch_2db
        :pswitch_2d0
        :pswitch_2c5
        :pswitch_2b6
        :pswitch_2ab
        :pswitch_2a0
        :pswitch_291
        :pswitch_286
        :pswitch_277
        :pswitch_263
        :pswitch_253
        :pswitch_23f
        :pswitch_20a
        :pswitch_1fa
        :pswitch_1e6
        :pswitch_1ce
        :pswitch_19f
        :pswitch_172
        :pswitch_15a
        :pswitch_142
        :pswitch_121
        :pswitch_111
        :pswitch_f0
        :pswitch_c7
        :pswitch_aa
        :pswitch_9a
        :pswitch_8a
        :pswitch_72
        :pswitch_56
        :pswitch_35
        :pswitch_21
    .end packed-switch
.end method
