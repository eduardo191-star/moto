.class public abstract Landroid/nfc/INfcAdapter$Stub;
.super Landroid/os/Binder;
.source "INfcAdapter.java"

# interfaces
.implements Landroid/nfc/INfcAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/nfc/INfcAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/nfc/INfcAdapter$Stub$Proxy;
    }
.end annotation


# static fields
.field public static final greylist-max-o DESCRIPTOR:Ljava/lang/String; = "android.nfc.INfcAdapter"

.field static final greylist-max-o TRANSACTION_addNfcUnlockHandler:I = 0x10

.field static final blacklist TRANSACTION_checkFirmware:I = 0x35

.field static final blacklist TRANSACTION_clearPreference:I = 0x33

.field static final blacklist TRANSACTION_deviceSupportsNfcSecure:I = 0x14

.field static final greylist-max-o TRANSACTION_disable:I = 0x7

.field static final greylist-max-o TRANSACTION_dispatch:I = 0xe

.field static final greylist-max-r TRANSACTION_enable:I = 0x8

.field static final blacklist TRANSACTION_enableReaderOption:I = 0x21

.field static final greylist-max-o TRANSACTION_getNfcAdapterExtrasInterface:I = 0x4

.field static final blacklist TRANSACTION_getNfcAdapterVendorInterface:I = 0x36

.field static final blacklist TRANSACTION_getNfcAntennaInfo:I = 0x16

.field static final greylist-max-o TRANSACTION_getNfcCardEmulationInterface:I = 0x2

.field static final greylist-max-o TRANSACTION_getNfcDtaInterface:I = 0x5

.field static final greylist-max-o TRANSACTION_getNfcFCardEmulationInterface:I = 0x3

.field static final greylist-max-o TRANSACTION_getNfcTagInterface:I = 0x1

.field static final greylist-max-o TRANSACTION_getState:I = 0x6

.field static final blacklist TRANSACTION_getTagIntentAppPreferenceForUser:I = 0x1d

.field static final blacklist TRANSACTION_getWlcListenerDeviceInfo:I = 0x29

.field static final greylist-max-o TRANSACTION_ignore:I = 0xd

.field static final blacklist TRANSACTION_isControllerAlwaysOn:I = 0x18

.field static final blacklist TRANSACTION_isControllerAlwaysOnSupported:I = 0x19

.field static final blacklist TRANSACTION_isNfcSecureEnabled:I = 0x13

.field static final blacklist TRANSACTION_isObserveModeEnabled:I = 0x23

.field static final blacklist TRANSACTION_isObserveModeSupported:I = 0x22

.field static final blacklist TRANSACTION_isReaderOptionEnabled:I = 0x1f

.field static final blacklist TRANSACTION_isReaderOptionSupported:I = 0x20

.field static final blacklist TRANSACTION_isTagIntentAppPreferenceSupported:I = 0x1c

.field static final blacklist TRANSACTION_isWlcEnabled:I = 0x26

.field static final blacklist TRANSACTION_notifyHceDeactivated:I = 0x2c

.field static final blacklist TRANSACTION_notifyPollingLoop:I = 0x2b

.field static final blacklist TRANSACTION_notifyTestHceData:I = 0x2d

.field static final greylist-max-o TRANSACTION_pausePolling:I = 0x9

.field static final blacklist TRANSACTION_registerControllerAlwaysOnListener:I = 0x1a

.field static final blacklist TRANSACTION_registerOemExtensionCallback:I = 0x31

.field static final blacklist TRANSACTION_registerVendorExtensionCallback:I = 0x2f

.field static final blacklist TRANSACTION_registerWlcStateListener:I = 0x27

.field static final greylist-max-o TRANSACTION_removeNfcUnlockHandler:I = 0x11

.field static final greylist-max-o TRANSACTION_resumePolling:I = 0xa

.field static final blacklist TRANSACTION_sendVendorNciMessage:I = 0x2e

.field static final greylist-max-o TRANSACTION_setAppCallback:I = 0xc

.field static final blacklist TRANSACTION_setControllerAlwaysOn:I = 0x17

.field static final greylist-max-o TRANSACTION_setForegroundDispatch:I = 0xb

.field static final blacklist TRANSACTION_setNfcSecure:I = 0x15

.field static final blacklist TRANSACTION_setObserveMode:I = 0x24

.field static final greylist-max-o TRANSACTION_setReaderMode:I = 0xf

.field static final blacklist TRANSACTION_setScreenState:I = 0x34

.field static final blacklist TRANSACTION_setTagIntentAppPreferenceForUser:I = 0x1e

.field static final blacklist TRANSACTION_setWlcEnabled:I = 0x25

.field static final blacklist TRANSACTION_unregisterControllerAlwaysOnListener:I = 0x1b

.field static final blacklist TRANSACTION_unregisterOemExtensionCallback:I = 0x32

.field static final blacklist TRANSACTION_unregisterVendorExtensionCallback:I = 0x30

.field static final blacklist TRANSACTION_unregisterWlcStateListener:I = 0x28

.field static final blacklist TRANSACTION_updateDiscoveryTechnology:I = 0x2a

.field static final greylist-max-o TRANSACTION_verifyNfcPermission:I = 0x12


# direct methods
.method public constructor greylist-max-o <init>()V
    .registers 2

    .line 215
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 216
    const-string v0, "android.nfc.INfcAdapter"

    invoke-virtual {p0, p0, v0}, Landroid/nfc/INfcAdapter$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 217
    return-void
.end method

.method public static greylist-max-o asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcAdapter;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 224
    if-nez p0, :cond_4

    .line 225
    const/4 v0, 0x0

    return-object v0

    .line 227
    :cond_4
    const-string v0, "android.nfc.INfcAdapter"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 228
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/nfc/INfcAdapter;

    if-eqz v1, :cond_14

    .line 229
    move-object v1, v0

    check-cast v1, Landroid/nfc/INfcAdapter;

    return-object v1

    .line 231
    :cond_14
    new-instance v1, Landroid/nfc/INfcAdapter$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/nfc/INfcAdapter$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 240
    packed-switch p0, :pswitch_data_a8

    .line 460
    const/4 v0, 0x0

    return-object v0

    .line 456
    :pswitch_5
    const-string v0, "getNfcAdapterVendorInterface"

    return-object v0

    .line 452
    :pswitch_8
    const-string v0, "checkFirmware"

    return-object v0

    .line 448
    :pswitch_b
    const-string v0, "setScreenState"

    return-object v0

    .line 444
    :pswitch_e
    const-string v0, "clearPreference"

    return-object v0

    .line 440
    :pswitch_11
    const-string v0, "unregisterOemExtensionCallback"

    return-object v0

    .line 436
    :pswitch_14
    const-string v0, "registerOemExtensionCallback"

    return-object v0

    .line 432
    :pswitch_17
    const-string v0, "unregisterVendorExtensionCallback"

    return-object v0

    .line 428
    :pswitch_1a
    const-string v0, "registerVendorExtensionCallback"

    return-object v0

    .line 424
    :pswitch_1d
    const-string v0, "sendVendorNciMessage"

    return-object v0

    .line 420
    :pswitch_20
    const-string v0, "notifyTestHceData"

    return-object v0

    .line 416
    :pswitch_23
    const-string v0, "notifyHceDeactivated"

    return-object v0

    .line 412
    :pswitch_26
    const-string v0, "notifyPollingLoop"

    return-object v0

    .line 408
    :pswitch_29
    const-string v0, "updateDiscoveryTechnology"

    return-object v0

    .line 404
    :pswitch_2c
    const-string v0, "getWlcListenerDeviceInfo"

    return-object v0

    .line 400
    :pswitch_2f
    const-string v0, "unregisterWlcStateListener"

    return-object v0

    .line 396
    :pswitch_32
    const-string v0, "registerWlcStateListener"

    return-object v0

    .line 392
    :pswitch_35
    const-string v0, "isWlcEnabled"

    return-object v0

    .line 388
    :pswitch_38
    const-string v0, "setWlcEnabled"

    return-object v0

    .line 384
    :pswitch_3b
    const-string v0, "setObserveMode"

    return-object v0

    .line 380
    :pswitch_3e
    const-string v0, "isObserveModeEnabled"

    return-object v0

    .line 376
    :pswitch_41
    const-string v0, "isObserveModeSupported"

    return-object v0

    .line 372
    :pswitch_44
    const-string v0, "enableReaderOption"

    return-object v0

    .line 368
    :pswitch_47
    const-string v0, "isReaderOptionSupported"

    return-object v0

    .line 364
    :pswitch_4a
    const-string v0, "isReaderOptionEnabled"

    return-object v0

    .line 360
    :pswitch_4d
    const-string v0, "setTagIntentAppPreferenceForUser"

    return-object v0

    .line 356
    :pswitch_50
    const-string v0, "getTagIntentAppPreferenceForUser"

    return-object v0

    .line 352
    :pswitch_53
    const-string v0, "isTagIntentAppPreferenceSupported"

    return-object v0

    .line 348
    :pswitch_56
    const-string v0, "unregisterControllerAlwaysOnListener"

    return-object v0

    .line 344
    :pswitch_59
    const-string v0, "registerControllerAlwaysOnListener"

    return-object v0

    .line 340
    :pswitch_5c
    const-string v0, "isControllerAlwaysOnSupported"

    return-object v0

    .line 336
    :pswitch_5f
    const-string v0, "isControllerAlwaysOn"

    return-object v0

    .line 332
    :pswitch_62
    const-string v0, "setControllerAlwaysOn"

    return-object v0

    .line 328
    :pswitch_65
    const-string v0, "getNfcAntennaInfo"

    return-object v0

    .line 324
    :pswitch_68
    const-string v0, "setNfcSecure"

    return-object v0

    .line 320
    :pswitch_6b
    const-string v0, "deviceSupportsNfcSecure"

    return-object v0

    .line 316
    :pswitch_6e
    const-string v0, "isNfcSecureEnabled"

    return-object v0

    .line 312
    :pswitch_71
    const-string v0, "verifyNfcPermission"

    return-object v0

    .line 308
    :pswitch_74
    const-string v0, "removeNfcUnlockHandler"

    return-object v0

    .line 304
    :pswitch_77
    const-string v0, "addNfcUnlockHandler"

    return-object v0

    .line 300
    :pswitch_7a
    const-string v0, "setReaderMode"

    return-object v0

    .line 296
    :pswitch_7d
    const-string v0, "dispatch"

    return-object v0

    .line 292
    :pswitch_80
    const-string v0, "ignore"

    return-object v0

    .line 288
    :pswitch_83
    const-string v0, "setAppCallback"

    return-object v0

    .line 284
    :pswitch_86
    const-string v0, "setForegroundDispatch"

    return-object v0

    .line 280
    :pswitch_89
    const-string v0, "resumePolling"

    return-object v0

    .line 276
    :pswitch_8c
    const-string v0, "pausePolling"

    return-object v0

    .line 272
    :pswitch_8f
    const-string v0, "enable"

    return-object v0

    .line 268
    :pswitch_92
    const-string v0, "disable"

    return-object v0

    .line 264
    :pswitch_95
    const-string v0, "getState"

    return-object v0

    .line 260
    :pswitch_98
    const-string v0, "getNfcDtaInterface"

    return-object v0

    .line 256
    :pswitch_9b
    const-string v0, "getNfcAdapterExtrasInterface"

    return-object v0

    .line 252
    :pswitch_9e
    const-string v0, "getNfcFCardEmulationInterface"

    return-object v0

    .line 248
    :pswitch_a1
    const-string v0, "getNfcCardEmulationInterface"

    return-object v0

    .line 244
    :pswitch_a4
    const-string v0, "getNfcTagInterface"

    return-object v0

    nop

    :pswitch_data_a8
    .packed-switch 0x1
        :pswitch_a4
        :pswitch_a1
        :pswitch_9e
        :pswitch_9b
        :pswitch_98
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

    .line 235
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 1946
    const/16 v0, 0x35

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 467
    invoke-static {p1}, Landroid/nfc/INfcAdapter$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 12
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 471
    const-string v0, "android.nfc.INfcAdapter"

    .line 472
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 473
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 475
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 476
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 477
    return v1

    .line 479
    :cond_16
    packed-switch p1, :pswitch_data_3b4

    .line 969
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 960
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 961
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 962
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->getNfcAdapterVendorInterface(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v3

    .line 963
    .local v3, "_result":Landroid/os/IBinder;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 964
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 965
    goto/16 :goto_3b2

    .line 953
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Landroid/os/IBinder;
    :pswitch_31
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->checkFirmware()V

    .line 954
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 955
    goto/16 :goto_3b2

    .line 947
    :pswitch_39
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->setScreenState()V

    .line 948
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 949
    goto/16 :goto_3b2

    .line 941
    :pswitch_41
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->clearPreference()V

    .line 942
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 943
    goto/16 :goto_3b2

    .line 933
    :pswitch_49
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/INfcOemExtensionCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcOemExtensionCallback;

    move-result-object v2

    .line 934
    .local v2, "_arg0":Landroid/nfc/INfcOemExtensionCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 935
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->unregisterOemExtensionCallback(Landroid/nfc/INfcOemExtensionCallback;)V

    .line 936
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 937
    goto/16 :goto_3b2

    .line 924
    .end local v2    # "_arg0":Landroid/nfc/INfcOemExtensionCallback;
    :pswitch_5c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/INfcOemExtensionCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcOemExtensionCallback;

    move-result-object v2

    .line 925
    .restart local v2    # "_arg0":Landroid/nfc/INfcOemExtensionCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 926
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->registerOemExtensionCallback(Landroid/nfc/INfcOemExtensionCallback;)V

    .line 927
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 928
    goto/16 :goto_3b2

    .line 915
    .end local v2    # "_arg0":Landroid/nfc/INfcOemExtensionCallback;
    :pswitch_6f
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/INfcVendorNciCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcVendorNciCallback;

    move-result-object v2

    .line 916
    .local v2, "_arg0":Landroid/nfc/INfcVendorNciCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 917
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->unregisterVendorExtensionCallback(Landroid/nfc/INfcVendorNciCallback;)V

    .line 918
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 919
    goto/16 :goto_3b2

    .line 906
    .end local v2    # "_arg0":Landroid/nfc/INfcVendorNciCallback;
    :pswitch_82
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/INfcVendorNciCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcVendorNciCallback;

    move-result-object v2

    .line 907
    .restart local v2    # "_arg0":Landroid/nfc/INfcVendorNciCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 908
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->registerVendorExtensionCallback(Landroid/nfc/INfcVendorNciCallback;)V

    .line 909
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 910
    goto/16 :goto_3b2

    .line 890
    .end local v2    # "_arg0":Landroid/nfc/INfcVendorNciCallback;
    :pswitch_95
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 892
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 894
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 896
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 897
    .local v5, "_arg3":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 898
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/nfc/INfcAdapter$Stub;->sendVendorNciMessage(III[B)I

    move-result v6

    .line 899
    .local v6, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 900
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 901
    goto/16 :goto_3b2

    .line 879
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    .end local v5    # "_arg3":[B
    .end local v6    # "_result":I
    :pswitch_b4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 881
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 882
    .local v3, "_arg1":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 883
    invoke-virtual {p0, v2, v3}, Landroid/nfc/INfcAdapter$Stub;->notifyTestHceData(I[B)V

    .line 884
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 885
    goto/16 :goto_3b2

    .line 872
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":[B
    :pswitch_c7
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->notifyHceDeactivated()V

    .line 873
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 874
    goto/16 :goto_3b2

    .line 864
    :pswitch_cf
    sget-object v2, Landroid/nfc/cardemulation/PollingFrame;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/nfc/cardemulation/PollingFrame;

    .line 865
    .local v2, "_arg0":Landroid/nfc/cardemulation/PollingFrame;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 866
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->notifyPollingLoop(Landroid/nfc/cardemulation/PollingFrame;)V

    .line 867
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 868
    goto/16 :goto_3b2

    .line 851
    .end local v2    # "_arg0":Landroid/nfc/cardemulation/PollingFrame;
    :pswitch_e2
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 853
    .local v2, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 855
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 856
    .restart local v4    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 857
    invoke-virtual {p0, v2, v3, v4}, Landroid/nfc/INfcAdapter$Stub;->updateDiscoveryTechnology(Landroid/os/IBinder;II)V

    .line 858
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 859
    goto/16 :goto_3b2

    .line 843
    .end local v2    # "_arg0":Landroid/os/IBinder;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    :pswitch_f9
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->getWlcListenerDeviceInfo()Landroid/nfc/WlcListenerDeviceInfo;

    move-result-object v2

    .line 844
    .local v2, "_result":Landroid/nfc/WlcListenerDeviceInfo;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 845
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 846
    goto/16 :goto_3b2

    .line 835
    .end local v2    # "_result":Landroid/nfc/WlcListenerDeviceInfo;
    :pswitch_105
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/INfcWlcStateListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcWlcStateListener;

    move-result-object v2

    .line 836
    .local v2, "_arg0":Landroid/nfc/INfcWlcStateListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 837
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->unregisterWlcStateListener(Landroid/nfc/INfcWlcStateListener;)V

    .line 838
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 839
    goto/16 :goto_3b2

    .line 826
    .end local v2    # "_arg0":Landroid/nfc/INfcWlcStateListener;
    :pswitch_118
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/INfcWlcStateListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcWlcStateListener;

    move-result-object v2

    .line 827
    .restart local v2    # "_arg0":Landroid/nfc/INfcWlcStateListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 828
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->registerWlcStateListener(Landroid/nfc/INfcWlcStateListener;)V

    .line 829
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 830
    goto/16 :goto_3b2

    .line 818
    .end local v2    # "_arg0":Landroid/nfc/INfcWlcStateListener;
    :pswitch_12b
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->isWlcEnabled()Z

    move-result v2

    .line 819
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 820
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 821
    goto/16 :goto_3b2

    .line 809
    .end local v2    # "_result":Z
    :pswitch_137
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 810
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 811
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->setWlcEnabled(Z)Z

    move-result v3

    .line 812
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 813
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 814
    goto/16 :goto_3b2

    .line 797
    .end local v2    # "_arg0":Z
    .end local v3    # "_result":Z
    :pswitch_14a
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 799
    .restart local v2    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 800
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 801
    invoke-virtual {p0, v2, v3}, Landroid/nfc/INfcAdapter$Stub;->setObserveMode(ZLjava/lang/String;)Z

    move-result v4

    .line 802
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 803
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 804
    goto/16 :goto_3b2

    .line 789
    .end local v2    # "_arg0":Z
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_result":Z
    :pswitch_161
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->isObserveModeEnabled()Z

    move-result v2

    .line 790
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 791
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 792
    goto/16 :goto_3b2

    .line 782
    .end local v2    # "_result":Z
    :pswitch_16d
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->isObserveModeSupported()Z

    move-result v2

    .line 783
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 784
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 785
    goto/16 :goto_3b2

    .line 773
    .end local v2    # "_result":Z
    :pswitch_179
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 774
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 775
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->enableReaderOption(Z)Z

    move-result v3

    .line 776
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 777
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 778
    goto/16 :goto_3b2

    .line 765
    .end local v2    # "_arg0":Z
    .end local v3    # "_result":Z
    :pswitch_18c
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->isReaderOptionSupported()Z

    move-result v2

    .line 766
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 767
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 768
    goto/16 :goto_3b2

    .line 758
    .end local v2    # "_result":Z
    :pswitch_198
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->isReaderOptionEnabled()Z

    move-result v2

    .line 759
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 760
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 761
    goto/16 :goto_3b2

    .line 745
    .end local v2    # "_result":Z
    :pswitch_1a4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 747
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 749
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v4

    .line 750
    .local v4, "_arg2":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 751
    invoke-virtual {p0, v2, v3, v4}, Landroid/nfc/INfcAdapter$Stub;->setTagIntentAppPreferenceForUser(ILjava/lang/String;Z)I

    move-result v5

    .line 752
    .local v5, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 753
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 754
    goto/16 :goto_3b2

    .line 735
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Z
    .end local v5    # "_result":I
    :pswitch_1bf
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 736
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 737
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->getTagIntentAppPreferenceForUser(I)Ljava/util/Map;

    move-result-object v3

    .line 738
    .local v3, "_result":Ljava/util/Map;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 739
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 740
    goto/16 :goto_3b2

    .line 727
    .end local v2    # "_arg0":I
    .end local v3    # "_result":Ljava/util/Map;
    :pswitch_1d2
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->isTagIntentAppPreferenceSupported()Z

    move-result v2

    .line 728
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 729
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 730
    goto/16 :goto_3b2

    .line 719
    .end local v2    # "_result":Z
    :pswitch_1de
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/INfcControllerAlwaysOnListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcControllerAlwaysOnListener;

    move-result-object v2

    .line 720
    .local v2, "_arg0":Landroid/nfc/INfcControllerAlwaysOnListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 721
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->unregisterControllerAlwaysOnListener(Landroid/nfc/INfcControllerAlwaysOnListener;)V

    .line 722
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 723
    goto/16 :goto_3b2

    .line 710
    .end local v2    # "_arg0":Landroid/nfc/INfcControllerAlwaysOnListener;
    :pswitch_1f1
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/INfcControllerAlwaysOnListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcControllerAlwaysOnListener;

    move-result-object v2

    .line 711
    .restart local v2    # "_arg0":Landroid/nfc/INfcControllerAlwaysOnListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 712
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->registerControllerAlwaysOnListener(Landroid/nfc/INfcControllerAlwaysOnListener;)V

    .line 713
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 714
    goto/16 :goto_3b2

    .line 702
    .end local v2    # "_arg0":Landroid/nfc/INfcControllerAlwaysOnListener;
    :pswitch_204
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->isControllerAlwaysOnSupported()Z

    move-result v2

    .line 703
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 704
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 705
    goto/16 :goto_3b2

    .line 695
    .end local v2    # "_result":Z
    :pswitch_210
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->isControllerAlwaysOn()Z

    move-result v2

    .line 696
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 697
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 698
    goto/16 :goto_3b2

    .line 686
    .end local v2    # "_result":Z
    :pswitch_21c
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 687
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 688
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->setControllerAlwaysOn(Z)Z

    move-result v3

    .line 689
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 690
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 691
    goto/16 :goto_3b2

    .line 678
    .end local v2    # "_arg0":Z
    .end local v3    # "_result":Z
    :pswitch_22f
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->getNfcAntennaInfo()Landroid/nfc/NfcAntennaInfo;

    move-result-object v2

    .line 679
    .local v2, "_result":Landroid/nfc/NfcAntennaInfo;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 680
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 681
    goto/16 :goto_3b2

    .line 669
    .end local v2    # "_result":Landroid/nfc/NfcAntennaInfo;
    :pswitch_23b
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 670
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 671
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->setNfcSecure(Z)Z

    move-result v3

    .line 672
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 673
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 674
    goto/16 :goto_3b2

    .line 661
    .end local v2    # "_arg0":Z
    .end local v3    # "_result":Z
    :pswitch_24e
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->deviceSupportsNfcSecure()Z

    move-result v2

    .line 662
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 663
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 664
    goto/16 :goto_3b2

    .line 654
    .end local v2    # "_result":Z
    :pswitch_25a
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->isNfcSecureEnabled()Z

    move-result v2

    .line 655
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 656
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 657
    goto/16 :goto_3b2

    .line 648
    .end local v2    # "_result":Z
    :pswitch_266
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->verifyNfcPermission()V

    .line 649
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 650
    goto/16 :goto_3b2

    .line 640
    :pswitch_26e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/INfcUnlockHandler$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcUnlockHandler;

    move-result-object v2

    .line 641
    .local v2, "_arg0":Landroid/nfc/INfcUnlockHandler;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 642
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->removeNfcUnlockHandler(Landroid/nfc/INfcUnlockHandler;)V

    .line 643
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 644
    goto/16 :goto_3b2

    .line 629
    .end local v2    # "_arg0":Landroid/nfc/INfcUnlockHandler;
    :pswitch_281
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/INfcUnlockHandler$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcUnlockHandler;

    move-result-object v2

    .line 631
    .restart local v2    # "_arg0":Landroid/nfc/INfcUnlockHandler;
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 632
    .local v3, "_arg1":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 633
    invoke-virtual {p0, v2, v3}, Landroid/nfc/INfcAdapter$Stub;->addNfcUnlockHandler(Landroid/nfc/INfcUnlockHandler;[I)V

    .line 634
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 635
    goto/16 :goto_3b2

    .line 614
    .end local v2    # "_arg0":Landroid/nfc/INfcUnlockHandler;
    .end local v3    # "_arg1":[I
    :pswitch_298
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 616
    .local v2, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/nfc/IAppCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/IAppCallback;

    move-result-object v3

    .line 618
    .local v3, "_arg1":Landroid/nfc/IAppCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 620
    .local v4, "_arg2":I
    sget-object v5, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Bundle;

    .line 621
    .local v5, "_arg3":Landroid/os/Bundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 622
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/nfc/INfcAdapter$Stub;->setReaderMode(Landroid/os/IBinder;Landroid/nfc/IAppCallback;ILandroid/os/Bundle;)V

    .line 623
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 624
    goto/16 :goto_3b2

    .line 605
    .end local v2    # "_arg0":Landroid/os/IBinder;
    .end local v3    # "_arg1":Landroid/nfc/IAppCallback;
    .end local v4    # "_arg2":I
    .end local v5    # "_arg3":Landroid/os/Bundle;
    :pswitch_2bb
    sget-object v2, Landroid/nfc/Tag;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/nfc/Tag;

    .line 606
    .local v2, "_arg0":Landroid/nfc/Tag;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 607
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->dispatch(Landroid/nfc/Tag;)V

    .line 608
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 609
    goto/16 :goto_3b2

    .line 591
    .end local v2    # "_arg0":Landroid/nfc/Tag;
    :pswitch_2ce
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 593
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 595
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/nfc/ITagRemovedCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/ITagRemovedCallback;

    move-result-object v4

    .line 596
    .local v4, "_arg2":Landroid/nfc/ITagRemovedCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 597
    invoke-virtual {p0, v2, v3, v4}, Landroid/nfc/INfcAdapter$Stub;->ignore(IILandroid/nfc/ITagRemovedCallback;)Z

    move-result v5

    .line 598
    .local v5, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 599
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 600
    goto/16 :goto_3b2

    .line 582
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/nfc/ITagRemovedCallback;
    .end local v5    # "_result":Z
    :pswitch_2ed
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/nfc/IAppCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/IAppCallback;

    move-result-object v2

    .line 583
    .local v2, "_arg0":Landroid/nfc/IAppCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 584
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->setAppCallback(Landroid/nfc/IAppCallback;)V

    .line 585
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 586
    goto/16 :goto_3b2

    .line 569
    .end local v2    # "_arg0":Landroid/nfc/IAppCallback;
    :pswitch_300
    sget-object v2, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/PendingIntent;

    .line 571
    .local v2, "_arg0":Landroid/app/PendingIntent;
    sget-object v3, Landroid/content/IntentFilter;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/content/IntentFilter;

    .line 573
    .local v3, "_arg1":[Landroid/content/IntentFilter;
    sget-object v4, Landroid/nfc/TechListParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/nfc/TechListParcel;

    .line 574
    .local v4, "_arg2":Landroid/nfc/TechListParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 575
    invoke-virtual {p0, v2, v3, v4}, Landroid/nfc/INfcAdapter$Stub;->setForegroundDispatch(Landroid/app/PendingIntent;[Landroid/content/IntentFilter;Landroid/nfc/TechListParcel;)V

    .line 576
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 577
    goto/16 :goto_3b2

    .line 562
    .end local v2    # "_arg0":Landroid/app/PendingIntent;
    .end local v3    # "_arg1":[Landroid/content/IntentFilter;
    .end local v4    # "_arg2":Landroid/nfc/TechListParcel;
    :pswitch_323
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->resumePolling()V

    .line 563
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 564
    goto/16 :goto_3b2

    .line 554
    :pswitch_32b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 555
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 556
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->pausePolling(I)V

    .line 557
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 558
    goto/16 :goto_3b2

    .line 544
    .end local v2    # "_arg0":I
    :pswitch_33a
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 545
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 546
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->enable(Ljava/lang/String;)Z

    move-result v3

    .line 547
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 548
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 549
    goto :goto_3b2

    .line 532
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_34c
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 534
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 535
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 536
    invoke-virtual {p0, v2, v3}, Landroid/nfc/INfcAdapter$Stub;->disable(ZLjava/lang/String;)Z

    move-result v4

    .line 537
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 538
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 539
    goto :goto_3b2

    .line 524
    .end local v2    # "_arg0":Z
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_result":Z
    :pswitch_362
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->getState()I

    move-result v2

    .line 525
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 526
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 527
    goto :goto_3b2

    .line 515
    .end local v2    # "_result":I
    :pswitch_36d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 516
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 517
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->getNfcDtaInterface(Ljava/lang/String;)Landroid/nfc/INfcDta;

    move-result-object v3

    .line 518
    .local v3, "_result":Landroid/nfc/INfcDta;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 519
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 520
    goto :goto_3b2

    .line 505
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Landroid/nfc/INfcDta;
    :pswitch_37f
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 506
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 507
    invoke-virtual {p0, v2}, Landroid/nfc/INfcAdapter$Stub;->getNfcAdapterExtrasInterface(Ljava/lang/String;)Landroid/nfc/INfcAdapterExtras;

    move-result-object v3

    .line 508
    .local v3, "_result":Landroid/nfc/INfcAdapterExtras;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 509
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 510
    goto :goto_3b2

    .line 497
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Landroid/nfc/INfcAdapterExtras;
    :pswitch_391
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->getNfcFCardEmulationInterface()Landroid/nfc/INfcFCardEmulation;

    move-result-object v2

    .line 498
    .local v2, "_result":Landroid/nfc/INfcFCardEmulation;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 499
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 500
    goto :goto_3b2

    .line 490
    .end local v2    # "_result":Landroid/nfc/INfcFCardEmulation;
    :pswitch_39c
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->getNfcCardEmulationInterface()Landroid/nfc/INfcCardEmulation;

    move-result-object v2

    .line 491
    .local v2, "_result":Landroid/nfc/INfcCardEmulation;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 492
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 493
    goto :goto_3b2

    .line 483
    .end local v2    # "_result":Landroid/nfc/INfcCardEmulation;
    :pswitch_3a7
    invoke-virtual {p0}, Landroid/nfc/INfcAdapter$Stub;->getNfcTagInterface()Landroid/nfc/INfcTag;

    move-result-object v2

    .line 484
    .local v2, "_result":Landroid/nfc/INfcTag;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 485
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 486
    nop

    .line 972
    .end local v2    # "_result":Landroid/nfc/INfcTag;
    :goto_3b2
    return v1

    nop

    :pswitch_data_3b4
    .packed-switch 0x1
        :pswitch_3a7
        :pswitch_39c
        :pswitch_391
        :pswitch_37f
        :pswitch_36d
        :pswitch_362
        :pswitch_34c
        :pswitch_33a
        :pswitch_32b
        :pswitch_323
        :pswitch_300
        :pswitch_2ed
        :pswitch_2ce
        :pswitch_2bb
        :pswitch_298
        :pswitch_281
        :pswitch_26e
        :pswitch_266
        :pswitch_25a
        :pswitch_24e
        :pswitch_23b
        :pswitch_22f
        :pswitch_21c
        :pswitch_210
        :pswitch_204
        :pswitch_1f1
        :pswitch_1de
        :pswitch_1d2
        :pswitch_1bf
        :pswitch_1a4
        :pswitch_198
        :pswitch_18c
        :pswitch_179
        :pswitch_16d
        :pswitch_161
        :pswitch_14a
        :pswitch_137
        :pswitch_12b
        :pswitch_118
        :pswitch_105
        :pswitch_f9
        :pswitch_e2
        :pswitch_cf
        :pswitch_c7
        :pswitch_b4
        :pswitch_95
        :pswitch_82
        :pswitch_6f
        :pswitch_5c
        :pswitch_49
        :pswitch_41
        :pswitch_39
        :pswitch_31
        :pswitch_1e
    .end packed-switch
.end method
