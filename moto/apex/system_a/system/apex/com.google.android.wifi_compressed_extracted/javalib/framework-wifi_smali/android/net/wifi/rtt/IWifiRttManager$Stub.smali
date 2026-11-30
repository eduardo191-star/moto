.class public abstract Landroid/net/wifi/rtt/IWifiRttManager$Stub;
.super Landroid/os/Binder;
.source "IWifiRttManager.java"

# interfaces
.implements Landroid/net/wifi/rtt/IWifiRttManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/rtt/IWifiRttManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/rtt/IWifiRttManager$Stub$Proxy;
    }
.end annotation


# static fields
.field public static final greylist-max-o DESCRIPTOR:Ljava/lang/String; = "android.net.wifi.rtt.IWifiRttManager"

.field static final greylist-max-o TRANSACTION_cancelRanging:I = 0x3

.field static final blacklist TRANSACTION_getProximityDetectionCharacteristics:I = 0x5

.field static final blacklist TRANSACTION_getProximityDetectionRandomizedMacAddress:I = 0x7

.field static final blacklist TRANSACTION_getRttCharacteristics:I = 0x4

.field static final greylist-max-o TRANSACTION_isAvailable:I = 0x1

.field static final blacklist TRANSACTION_registerProximityDetectionMacAddressCallback:I = 0x8

.field static final blacklist TRANSACTION_setProximityDetectionDeviceName:I = 0x6

.field static final blacklist TRANSACTION_startContinuousRanging:I = 0xa

.field static final greylist-max-o TRANSACTION_startRanging:I = 0x2

.field static final blacklist TRANSACTION_stopContinuousRanging:I = 0xb

.field static final blacklist TRANSACTION_unregisterProximityDetectionMacAddressCallback:I = 0x9


# direct methods
.method public constructor greylist-max-o <init>()V
    .registers 2

    .line 64
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 65
    const-string v0, "android.net.wifi.rtt.IWifiRttManager"

    invoke-virtual {p0, p0, v0}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 66
    return-void
.end method

.method public static greylist-max-o asInterface(Landroid/os/IBinder;)Landroid/net/wifi/rtt/IWifiRttManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 73
    if-nez p0, :cond_4

    .line 74
    const/4 v0, 0x0

    return-object v0

    .line 76
    :cond_4
    const-string v0, "android.net.wifi.rtt.IWifiRttManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 77
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/net/wifi/rtt/IWifiRttManager;

    if-eqz v1, :cond_14

    .line 78
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/rtt/IWifiRttManager;

    return-object v1

    .line 80
    :cond_14
    new-instance v1, Landroid/net/wifi/rtt/IWifiRttManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/net/wifi/rtt/IWifiRttManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 89
    packed-switch p0, :pswitch_data_26

    .line 137
    const/4 v0, 0x0

    return-object v0

    .line 133
    :pswitch_5
    const-string v0, "stopContinuousRanging"

    return-object v0

    .line 129
    :pswitch_8
    const-string v0, "startContinuousRanging"

    return-object v0

    .line 125
    :pswitch_b
    const-string v0, "unregisterProximityDetectionMacAddressCallback"

    return-object v0

    .line 121
    :pswitch_e
    const-string v0, "registerProximityDetectionMacAddressCallback"

    return-object v0

    .line 117
    :pswitch_11
    const-string v0, "getProximityDetectionRandomizedMacAddress"

    return-object v0

    .line 113
    :pswitch_14
    const-string v0, "setProximityDetectionDeviceName"

    return-object v0

    .line 109
    :pswitch_17
    const-string v0, "getProximityDetectionCharacteristics"

    return-object v0

    .line 105
    :pswitch_1a
    const-string v0, "getRttCharacteristics"

    return-object v0

    .line 101
    :pswitch_1d
    const-string v0, "cancelRanging"

    return-object v0

    .line 97
    :pswitch_20
    const-string v0, "startRanging"

    return-object v0

    .line 93
    :pswitch_23
    const-string v0, "isAvailable"

    return-object v0

    :pswitch_data_26
    .packed-switch 0x1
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

    .line 84
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 487
    const/16 v0, 0xa

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 144
    invoke-static {p1}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 16
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 148
    move-object v8, p3

    const-string v9, "android.net.wifi.rtt.IWifiRttManager"

    .line 149
    .local v9, "descriptor":Ljava/lang/String;
    const/4 v10, 0x1

    if-lt p1, v10, :cond_e

    const v1, 0xffffff

    if-gt p1, v1, :cond_e

    .line 150
    invoke-virtual {p2, v9}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 152
    :cond_e
    const v1, 0x5f4e5446

    if-ne p1, v1, :cond_17

    .line 153
    invoke-virtual {p3, v9}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 154
    return v10

    .line 156
    :cond_17
    packed-switch p1, :pswitch_data_f8

    .line 266
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 259
    :pswitch_1f
    sget-object v1, Landroid/os/WorkSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/WorkSource;

    .line 260
    .local v1, "_arg0":Landroid/os/WorkSource;
    invoke-virtual {p0, v1}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->stopContinuousRanging(Landroid/os/WorkSource;)V

    .line 261
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 262
    goto/16 :goto_f6

    .line 241
    .end local v1    # "_arg0":Landroid/os/WorkSource;
    :pswitch_2f
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 243
    .local v1, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 245
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 247
    .local v3, "_arg2":Ljava/lang/String;
    sget-object v4, Landroid/os/WorkSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/WorkSource;

    .line 249
    .local v4, "_arg3":Landroid/os/WorkSource;
    sget-object v5, Landroid/net/wifi/rtt/RangingRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/rtt/RangingRequest;

    .line 251
    .local v5, "_arg4":Landroid/net/wifi/rtt/RangingRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v6

    invoke-static {v6}, Landroid/net/wifi/rtt/IContinuousRangingResultCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/rtt/IContinuousRangingResultCallback;

    move-result-object v6

    .line 252
    .local v6, "_arg5":Landroid/net/wifi/rtt/IContinuousRangingResultCallback;
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->startContinuousRanging(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IContinuousRangingResultCallback;)V

    .line 253
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 254
    goto/16 :goto_f6

    .line 233
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Landroid/os/WorkSource;
    .end local v5    # "_arg4":Landroid/net/wifi/rtt/RangingRequest;
    .end local v6    # "_arg5":Landroid/net/wifi/rtt/IContinuousRangingResultCallback;
    :pswitch_5c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;

    move-result-object v1

    .line 234
    .local v1, "_arg0":Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->unregisterProximityDetectionMacAddressCallback(Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;)V

    .line 235
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 236
    goto/16 :goto_f6

    .line 225
    .end local v1    # "_arg0":Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;
    :pswitch_6c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;

    move-result-object v1

    .line 226
    .restart local v1    # "_arg0":Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->registerProximityDetectionMacAddressCallback(Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;)V

    .line 227
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 228
    goto/16 :goto_f6

    .line 217
    .end local v1    # "_arg0":Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;
    :pswitch_7c
    invoke-virtual {p0}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->getProximityDetectionRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    .line 218
    .local v1, "_result":Landroid/net/MacAddress;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 219
    invoke-virtual {p3, v1, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 220
    goto :goto_f6

    .line 210
    .end local v1    # "_result":Landroid/net/MacAddress;
    :pswitch_87
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 211
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->setProximityDetectionDeviceName(Ljava/lang/String;)V

    .line 212
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 213
    goto :goto_f6

    .line 202
    .end local v1    # "_arg0":Ljava/lang/String;
    :pswitch_92
    invoke-virtual {p0}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->getProximityDetectionCharacteristics()Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;

    move-result-object v1

    .line 203
    .local v1, "_result":Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 204
    invoke-virtual {p3, v1, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 205
    goto :goto_f6

    .line 195
    .end local v1    # "_result":Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;
    :pswitch_9d
    invoke-virtual {p0}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->getRttCharacteristics()Landroid/os/Bundle;

    move-result-object v1

    .line 196
    .local v1, "_result":Landroid/os/Bundle;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 197
    invoke-virtual {p3, v1, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 198
    goto :goto_f6

    .line 188
    .end local v1    # "_result":Landroid/os/Bundle;
    :pswitch_a8
    sget-object v1, Landroid/os/WorkSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/WorkSource;

    .line 189
    .local v1, "_arg0":Landroid/os/WorkSource;
    invoke-virtual {p0, v1}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->cancelRanging(Landroid/os/WorkSource;)V

    .line 190
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 191
    goto :goto_f6

    .line 168
    .end local v1    # "_arg0":Landroid/os/WorkSource;
    :pswitch_b7
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 170
    .local v1, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 172
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 174
    .restart local v3    # "_arg2":Ljava/lang/String;
    sget-object v4, Landroid/os/WorkSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/WorkSource;

    .line 176
    .restart local v4    # "_arg3":Landroid/os/WorkSource;
    sget-object v5, Landroid/net/wifi/rtt/RangingRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/rtt/RangingRequest;

    .line 178
    .restart local v5    # "_arg4":Landroid/net/wifi/rtt/RangingRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v6

    invoke-static {v6}, Landroid/net/wifi/rtt/IRttCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/rtt/IRttCallback;

    move-result-object v6

    .line 180
    .local v6, "_arg5":Landroid/net/wifi/rtt/IRttCallback;
    sget-object v7, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v7}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/Bundle;

    .line 181
    .local v7, "_arg6":Landroid/os/Bundle;
    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->startRanging(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;Landroid/os/Bundle;)V

    .line 182
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 183
    goto :goto_f6

    .line 160
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Landroid/os/WorkSource;
    .end local v5    # "_arg4":Landroid/net/wifi/rtt/RangingRequest;
    .end local v6    # "_arg5":Landroid/net/wifi/rtt/IRttCallback;
    .end local v7    # "_arg6":Landroid/os/Bundle;
    :pswitch_eb
    invoke-virtual {p0}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->isAvailable()Z

    move-result v0

    .line 161
    .local v0, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 162
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 163
    nop

    .line 269
    .end local v0    # "_result":Z
    :goto_f6
    return v10

    nop

    :pswitch_data_f8
    .packed-switch 0x1
        :pswitch_eb
        :pswitch_b7
        :pswitch_a8
        :pswitch_9d
        :pswitch_92
        :pswitch_87
        :pswitch_7c
        :pswitch_6c
        :pswitch_5c
        :pswitch_2f
        :pswitch_1f
    .end packed-switch
.end method
