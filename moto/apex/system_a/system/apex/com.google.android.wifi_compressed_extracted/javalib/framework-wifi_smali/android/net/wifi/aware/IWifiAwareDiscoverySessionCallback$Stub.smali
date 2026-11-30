.class public abstract Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;
.super Landroid/os/Binder;
.source "IWifiAwareDiscoverySessionCallback.java"

# interfaces
.implements Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field public static final greylist-max-o DESCRIPTOR:Ljava/lang/String; = "android.net.wifi.aware.IWifiAwareDiscoverySessionCallback"

.field static final blacklist TRANSACTION_onBootstrappingVerificationConfirmed:I = 0x12

.field static final blacklist TRANSACTION_onDataPathDisconnected:I = 0x16

.field static final blacklist TRANSACTION_onDataPathRequestFailure:I = 0x15

.field static final blacklist TRANSACTION_onDataPathRequestReceived:I = 0x17

.field static final blacklist TRANSACTION_onDatapathConnected:I = 0x14

.field static final greylist-max-o TRANSACTION_onMatch:I = 0x9

.field static final blacklist TRANSACTION_onMatchExpired:I = 0xe

.field static final greylist-max-o TRANSACTION_onMatchWithDistance:I = 0xa

.field static final greylist-max-o TRANSACTION_onMessageReceived:I = 0xd

.field static final greylist-max-o TRANSACTION_onMessageSendFail:I = 0xc

.field static final greylist-max-o TRANSACTION_onMessageSendSuccess:I = 0xb

.field static final blacklist TRANSACTION_onPairingSetupConfirmed:I = 0x10

.field static final blacklist TRANSACTION_onPairingSetupRequestReceived:I = 0xf

.field static final blacklist TRANSACTION_onPairingVerificationConfirmed:I = 0x11

.field static final blacklist TRANSACTION_onRangingResultsReceived:I = 0x13

.field static final greylist-max-o TRANSACTION_onSessionConfigFail:I = 0x3

.field static final greylist-max-o TRANSACTION_onSessionConfigSuccess:I = 0x2

.field static final blacklist TRANSACTION_onSessionResumeFail:I = 0x8

.field static final blacklist TRANSACTION_onSessionResumeSucceeded:I = 0x7

.field static final greylist-max-o TRANSACTION_onSessionStarted:I = 0x1

.field static final blacklist TRANSACTION_onSessionSuspendFail:I = 0x6

.field static final blacklist TRANSACTION_onSessionSuspendSucceeded:I = 0x5

.field static final greylist-max-o TRANSACTION_onSessionTerminated:I = 0x4


# direct methods
.method public constructor greylist-max-o <init>()V
    .registers 2

    .line 100
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 101
    const-string v0, "android.net.wifi.aware.IWifiAwareDiscoverySessionCallback"

    invoke-virtual {p0, p0, v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 102
    return-void
.end method

.method public static greylist-max-o asInterface(Landroid/os/IBinder;)Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 109
    if-nez p0, :cond_4

    .line 110
    const/4 v0, 0x0

    return-object v0

    .line 112
    :cond_4
    const-string v0, "android.net.wifi.aware.IWifiAwareDiscoverySessionCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 113
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    if-eqz v1, :cond_14

    .line 114
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    return-object v1

    .line 116
    :cond_14
    new-instance v1, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 125
    packed-switch p0, :pswitch_data_4a

    .line 221
    const/4 v0, 0x0

    return-object v0

    .line 217
    :pswitch_5
    const-string v0, "onDataPathRequestReceived"

    return-object v0

    .line 213
    :pswitch_8
    const-string v0, "onDataPathDisconnected"

    return-object v0

    .line 209
    :pswitch_b
    const-string v0, "onDataPathRequestFailure"

    return-object v0

    .line 205
    :pswitch_e
    const-string v0, "onDatapathConnected"

    return-object v0

    .line 201
    :pswitch_11
    const-string v0, "onRangingResultsReceived"

    return-object v0

    .line 197
    :pswitch_14
    const-string v0, "onBootstrappingVerificationConfirmed"

    return-object v0

    .line 193
    :pswitch_17
    const-string v0, "onPairingVerificationConfirmed"

    return-object v0

    .line 189
    :pswitch_1a
    const-string v0, "onPairingSetupConfirmed"

    return-object v0

    .line 185
    :pswitch_1d
    const-string v0, "onPairingSetupRequestReceived"

    return-object v0

    .line 181
    :pswitch_20
    const-string v0, "onMatchExpired"

    return-object v0

    .line 177
    :pswitch_23
    const-string v0, "onMessageReceived"

    return-object v0

    .line 173
    :pswitch_26
    const-string v0, "onMessageSendFail"

    return-object v0

    .line 169
    :pswitch_29
    const-string v0, "onMessageSendSuccess"

    return-object v0

    .line 165
    :pswitch_2c
    const-string v0, "onMatchWithDistance"

    return-object v0

    .line 161
    :pswitch_2f
    const-string v0, "onMatch"

    return-object v0

    .line 157
    :pswitch_32
    const-string v0, "onSessionResumeFail"

    return-object v0

    .line 153
    :pswitch_35
    const-string v0, "onSessionResumeSucceeded"

    return-object v0

    .line 149
    :pswitch_38
    const-string v0, "onSessionSuspendFail"

    return-object v0

    .line 145
    :pswitch_3b
    const-string v0, "onSessionSuspendSucceeded"

    return-object v0

    .line 141
    :pswitch_3e
    const-string v0, "onSessionTerminated"

    return-object v0

    .line 137
    :pswitch_41
    const-string v0, "onSessionConfigFail"

    return-object v0

    .line 133
    :pswitch_44
    const-string v0, "onSessionConfigSuccess"

    return-object v0

    .line 129
    :pswitch_47
    const-string v0, "onSessionStarted"

    return-object v0

    :pswitch_data_4a
    .packed-switch 0x1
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

    .line 120
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 802
    const/16 v0, 0x16

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 228
    invoke-static {p1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 20
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 232
    move/from16 v10, p1

    move-object/from16 v11, p2

    const-string v12, "android.net.wifi.aware.IWifiAwareDiscoverySessionCallback"

    .line 233
    .local v12, "descriptor":Ljava/lang/String;
    const/4 v13, 0x1

    if-lt v10, v13, :cond_11

    const v1, 0xffffff

    if-gt v10, v1, :cond_11

    .line 234
    invoke-virtual {v11, v12}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 236
    :cond_11
    const v1, 0x5f4e5446

    if-ne v10, v1, :cond_1c

    .line 237
    move-object/from16 v14, p3

    invoke-virtual {v14, v12}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 238
    return v13

    .line 240
    :cond_1c
    move-object/from16 v14, p3

    packed-switch v10, :pswitch_data_166

    .line 453
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 447
    :pswitch_26
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 448
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onDataPathRequestReceived(I)V

    .line 449
    goto/16 :goto_165

    .line 440
    .end local v1    # "_arg0":I
    :pswitch_2f
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 441
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onDataPathDisconnected(I)V

    .line 442
    goto/16 :goto_165

    .line 431
    .end local v1    # "_arg0":I
    :pswitch_38
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 433
    .restart local v1    # "_arg0":I
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 434
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onDataPathRequestFailure(II)V

    .line 435
    goto/16 :goto_165

    .line 422
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_45
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 424
    .restart local v1    # "_arg0":I
    sget-object v2, Landroid/net/wifi/aware/WifiAwareNetworkInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/aware/WifiAwareNetworkInfo;

    .line 425
    .local v2, "_arg1":Landroid/net/wifi/aware/WifiAwareNetworkInfo;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onDatapathConnected(ILandroid/net/wifi/aware/WifiAwareNetworkInfo;)V

    .line 426
    goto/16 :goto_165

    .line 415
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/net/wifi/aware/WifiAwareNetworkInfo;
    :pswitch_56
    sget-object v1, Landroid/net/wifi/rtt/RangingResult;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1

    .line 416
    .local v1, "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/rtt/RangingResult;>;"
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onRangingResultsReceived(Ljava/util/List;)V

    .line 417
    goto/16 :goto_165

    .line 402
    .end local v1    # "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/rtt/RangingResult;>;"
    :pswitch_61
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 404
    .local v1, "_arg0":I
    invoke-virtual {v11}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 406
    .local v2, "_arg1":Z
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 408
    .local v3, "_arg2":I
    invoke-virtual {v11}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 409
    .local v4, "_arg3":[B
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onBootstrappingVerificationConfirmed(IZI[B)V

    .line 410
    goto/16 :goto_165

    .line 391
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":[B
    :pswitch_76
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 393
    .restart local v1    # "_arg0":I
    invoke-virtual {v11}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 395
    .restart local v2    # "_arg1":Z
    invoke-virtual {v11}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 396
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onPairingVerificationConfirmed(IZLjava/lang/String;)V

    .line 397
    goto/16 :goto_165

    .line 380
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_87
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 382
    .restart local v1    # "_arg0":I
    invoke-virtual {v11}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 384
    .restart local v2    # "_arg1":Z
    invoke-virtual {v11}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 385
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onPairingSetupConfirmed(IZLjava/lang/String;)V

    .line 386
    goto/16 :goto_165

    .line 371
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_98
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 373
    .restart local v1    # "_arg0":I
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 374
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onPairingSetupRequestReceived(II)V

    .line 375
    goto/16 :goto_165

    .line 364
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_a5
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 365
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onMatchExpired(I)V

    .line 366
    goto/16 :goto_165

    .line 355
    .end local v1    # "_arg0":I
    :pswitch_ae
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 357
    .restart local v1    # "_arg0":I
    invoke-virtual {v11}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 358
    .local v2, "_arg1":[B
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onMessageReceived(I[B)V

    .line 359
    goto/16 :goto_165

    .line 346
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":[B
    :pswitch_bb
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 348
    .restart local v1    # "_arg0":I
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 349
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onMessageSendFail(II)V

    .line 350
    goto/16 :goto_165

    .line 339
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_c8
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 340
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onMessageSendSuccess(I)V

    .line 341
    goto/16 :goto_165

    .line 316
    .end local v1    # "_arg0":I
    :pswitch_d1
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 318
    .restart local v1    # "_arg0":I
    invoke-virtual {v11}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 320
    .local v2, "_arg1":[B
    invoke-virtual {v11}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 322
    .local v3, "_arg2":[B
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 324
    .local v4, "_arg3":I
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 326
    .local v5, "_arg4":I
    invoke-virtual {v11}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v6

    .line 328
    .local v6, "_arg5":[B
    invoke-virtual {v11}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 330
    .local v7, "_arg6":Ljava/lang/String;
    sget-object v8, Landroid/net/wifi/aware/AwarePairingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v8}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/wifi/aware/AwarePairingConfig;

    .line 332
    .local v8, "_arg7":Landroid/net/wifi/aware/AwarePairingConfig;
    sget-object v9, Landroid/net/wifi/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v9}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Landroid/net/wifi/OuiKeyedData;

    .line 333
    .local v9, "_arg8":[Landroid/net/wifi/OuiKeyedData;
    move-object v0, p0

    invoke-virtual/range {v0 .. v9}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onMatchWithDistance(I[B[BII[BLjava/lang/String;Landroid/net/wifi/aware/AwarePairingConfig;[Landroid/net/wifi/OuiKeyedData;)V

    .line 334
    goto :goto_165

    .line 295
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":[B
    .end local v3    # "_arg2":[B
    .end local v4    # "_arg3":I
    .end local v5    # "_arg4":I
    .end local v6    # "_arg5":[B
    .end local v7    # "_arg6":Ljava/lang/String;
    .end local v8    # "_arg7":Landroid/net/wifi/aware/AwarePairingConfig;
    .end local v9    # "_arg8":[Landroid/net/wifi/OuiKeyedData;
    :pswitch_102
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 297
    .restart local v1    # "_arg0":I
    invoke-virtual {v11}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 299
    .restart local v2    # "_arg1":[B
    invoke-virtual {v11}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 301
    .restart local v3    # "_arg2":[B
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 303
    .restart local v4    # "_arg3":I
    invoke-virtual {v11}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 305
    .local v5, "_arg4":[B
    invoke-virtual {v11}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 307
    .local v6, "_arg5":Ljava/lang/String;
    sget-object v0, Landroid/net/wifi/aware/AwarePairingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/net/wifi/aware/AwarePairingConfig;

    .line 309
    .local v7, "_arg6":Landroid/net/wifi/aware/AwarePairingConfig;
    sget-object v0, Landroid/net/wifi/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, [Landroid/net/wifi/OuiKeyedData;

    .line 310
    .local v8, "_arg7":[Landroid/net/wifi/OuiKeyedData;
    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onMatch(I[B[BI[BLjava/lang/String;Landroid/net/wifi/aware/AwarePairingConfig;[Landroid/net/wifi/OuiKeyedData;)V

    .line 311
    goto :goto_165

    .line 288
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":[B
    .end local v3    # "_arg2":[B
    .end local v4    # "_arg3":I
    .end local v5    # "_arg4":[B
    .end local v6    # "_arg5":Ljava/lang/String;
    .end local v7    # "_arg6":Landroid/net/wifi/aware/AwarePairingConfig;
    .end local v8    # "_arg7":[Landroid/net/wifi/OuiKeyedData;
    :pswitch_131
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 289
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onSessionResumeFail(I)V

    .line 290
    goto :goto_165

    .line 282
    .end local v1    # "_arg0":I
    :pswitch_139
    invoke-virtual {p0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onSessionResumeSucceeded()V

    .line 283
    goto :goto_165

    .line 276
    :pswitch_13d
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 277
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onSessionSuspendFail(I)V

    .line 278
    goto :goto_165

    .line 270
    .end local v1    # "_arg0":I
    :pswitch_145
    invoke-virtual {p0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onSessionSuspendSucceeded()V

    .line 271
    goto :goto_165

    .line 264
    :pswitch_149
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 265
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onSessionTerminated(I)V

    .line 266
    goto :goto_165

    .line 257
    .end local v1    # "_arg0":I
    :pswitch_151
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 258
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onSessionConfigFail(I)V

    .line 259
    goto :goto_165

    .line 251
    .end local v1    # "_arg0":I
    :pswitch_159
    invoke-virtual {p0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onSessionConfigSuccess()V

    .line 252
    goto :goto_165

    .line 245
    :pswitch_15d
    invoke-virtual {v11}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 246
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback$Stub;->onSessionStarted(I)V

    .line 247
    nop

    .line 456
    .end local v1    # "_arg0":I
    :goto_165
    return v13

    :pswitch_data_166
    .packed-switch 0x1
        :pswitch_15d
        :pswitch_159
        :pswitch_151
        :pswitch_149
        :pswitch_145
        :pswitch_13d
        :pswitch_139
        :pswitch_131
        :pswitch_102
        :pswitch_d1
        :pswitch_c8
        :pswitch_bb
        :pswitch_ae
        :pswitch_a5
        :pswitch_98
        :pswitch_87
        :pswitch_76
        :pswitch_61
        :pswitch_56
        :pswitch_45
        :pswitch_38
        :pswitch_2f
        :pswitch_26
    .end packed-switch
.end method
