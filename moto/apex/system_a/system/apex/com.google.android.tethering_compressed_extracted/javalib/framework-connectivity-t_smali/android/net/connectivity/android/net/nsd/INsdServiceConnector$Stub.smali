.class public abstract Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;
.super Landroid/os/Binder;
.source "INsdServiceConnector.java"

# interfaces
.implements Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_discoverServices:I = 0x3

.field static final blacklist TRANSACTION_injectOffloadEngineResponse:I = 0xc

.field static final blacklist TRANSACTION_registerOffloadEngine:I = 0xa

.field static final blacklist TRANSACTION_registerService:I = 0x1

.field static final blacklist TRANSACTION_registerServiceInfoCallback:I = 0x8

.field static final blacklist TRANSACTION_resolveService:I = 0x5

.field static final blacklist TRANSACTION_startDaemon:I = 0x6

.field static final blacklist TRANSACTION_stopDiscovery:I = 0x4

.field static final blacklist TRANSACTION_stopResolution:I = 0x7

.field static final blacklist TRANSACTION_unregisterOffloadEngine:I = 0xb

.field static final blacklist TRANSACTION_unregisterService:I = 0x2

.field static final blacklist TRANSACTION_unregisterServiceInfoCallback:I = 0x9


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 67
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 68
    const-string v0, "android.net.connectivity.android.net.nsd.INsdServiceConnector"

    invoke-virtual {p0, p0, v0}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 69
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 76
    if-nez p0, :cond_4

    .line 77
    const/4 v0, 0x0

    return-object v0

    .line 79
    :cond_4
    const-string v0, "android.net.connectivity.android.net.nsd.INsdServiceConnector"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 80
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    if-eqz v1, :cond_14

    .line 81
    move-object v1, v0

    check-cast v1, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    return-object v1

    .line 83
    :cond_14
    new-instance v1, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 92
    packed-switch p0, :pswitch_data_2a

    .line 144
    const/4 v0, 0x0

    return-object v0

    .line 140
    :pswitch_5
    const-string v0, "injectOffloadEngineResponse"

    return-object v0

    .line 136
    :pswitch_8
    const-string v0, "unregisterOffloadEngine"

    return-object v0

    .line 132
    :pswitch_b
    const-string v0, "registerOffloadEngine"

    return-object v0

    .line 128
    :pswitch_e
    const-string v0, "unregisterServiceInfoCallback"

    return-object v0

    .line 124
    :pswitch_11
    const-string v0, "registerServiceInfoCallback"

    return-object v0

    .line 120
    :pswitch_14
    const-string v0, "stopResolution"

    return-object v0

    .line 116
    :pswitch_17
    const-string v0, "startDaemon"

    return-object v0

    .line 112
    :pswitch_1a
    const-string v0, "resolveService"

    return-object v0

    .line 108
    :pswitch_1d
    const-string v0, "stopDiscovery"

    return-object v0

    .line 104
    :pswitch_20
    const-string v0, "discoverServices"

    return-object v0

    .line 100
    :pswitch_23
    const-string v0, "unregisterService"

    return-object v0

    .line 96
    :pswitch_26
    const-string v0, "registerService"

    return-object v0

    nop

    :pswitch_data_2a
    .packed-switch 0x1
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

    .line 87
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 514
    const/16 v0, 0xb

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 151
    invoke-static {p1}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 15
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 155
    const-string v0, "android.net.connectivity.android.net.nsd.INsdServiceConnector"

    .line 156
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 157
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 159
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 160
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 161
    return v1

    .line 163
    :cond_16
    packed-switch p1, :pswitch_data_106

    .line 290
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 278
    :pswitch_1e
    sget-object v2, Landroid/net/nsd/NsdServiceInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/nsd/NsdServiceInfo;

    .line 280
    .local v2, "_arg0":Landroid/net/nsd/NsdServiceInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 282
    .local v3, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 283
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 284
    invoke-virtual {p0, v2, v3, v4}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->injectOffloadEngineResponse(Landroid/net/nsd/NsdServiceInfo;ZLjava/lang/String;)V

    .line 285
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 286
    goto/16 :goto_105

    .line 269
    .end local v2    # "_arg0":Landroid/net/nsd/NsdServiceInfo;
    .end local v3    # "_arg1":Z
    .end local v4    # "_arg2":Ljava/lang/String;
    :pswitch_39
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/android/net/nsd/IOffloadEngine$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/nsd/IOffloadEngine;

    move-result-object v2

    .line 270
    .local v2, "_arg0":Landroid/net/connectivity/android/net/nsd/IOffloadEngine;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 271
    invoke-virtual {p0, v2}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->unregisterOffloadEngine(Landroid/net/connectivity/android/net/nsd/IOffloadEngine;)V

    .line 272
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 273
    goto/16 :goto_105

    .line 254
    .end local v2    # "_arg0":Landroid/net/connectivity/android/net/nsd/IOffloadEngine;
    :pswitch_4c
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 256
    .local v4, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/android/net/nsd/IOffloadEngine$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/nsd/IOffloadEngine;

    move-result-object v5

    .line 258
    .local v5, "_arg1":Landroid/net/connectivity/android/net/nsd/IOffloadEngine;
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v6

    .line 260
    .local v6, "_arg2":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v8

    .line 261
    .local v8, "_arg3":J
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 262
    move-object v3, p0

    invoke-virtual/range {v3 .. v9}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->registerOffloadEngine(Ljava/lang/String;Landroid/net/connectivity/android/net/nsd/IOffloadEngine;JJ)V

    .line 263
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 264
    goto/16 :goto_105

    .line 245
    .end local v4    # "_arg0":Ljava/lang/String;
    .end local v5    # "_arg1":Landroid/net/connectivity/android/net/nsd/IOffloadEngine;
    .end local v6    # "_arg2":J
    .end local v8    # "_arg3":J
    :pswitch_6c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 246
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 247
    invoke-virtual {p0, v2}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->unregisterServiceInfoCallback(I)V

    .line 248
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 249
    goto/16 :goto_105

    .line 234
    .end local v2    # "_arg0":I
    :pswitch_7b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 236
    .restart local v2    # "_arg0":I
    sget-object v3, Landroid/net/nsd/NsdServiceInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/nsd/NsdServiceInfo;

    .line 237
    .local v3, "_arg1":Landroid/net/nsd/NsdServiceInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 238
    invoke-virtual {p0, v2, v3}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->registerServiceInfoCallback(ILandroid/net/nsd/NsdServiceInfo;)V

    .line 239
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 240
    goto/16 :goto_105

    .line 225
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/net/nsd/NsdServiceInfo;
    :pswitch_92
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 226
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 227
    invoke-virtual {p0, v2}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->stopResolution(I)V

    .line 228
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 229
    goto :goto_105

    .line 218
    .end local v2    # "_arg0":I
    :pswitch_a0
    invoke-virtual {p0}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->startDaemon()V

    .line 219
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 220
    goto :goto_105

    .line 208
    :pswitch_a7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 210
    .restart local v2    # "_arg0":I
    sget-object v3, Landroid/net/nsd/NsdServiceInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/nsd/NsdServiceInfo;

    .line 211
    .restart local v3    # "_arg1":Landroid/net/nsd/NsdServiceInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 212
    invoke-virtual {p0, v2, v3}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->resolveService(ILandroid/net/nsd/NsdServiceInfo;)V

    .line 213
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 214
    goto :goto_105

    .line 199
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/net/nsd/NsdServiceInfo;
    :pswitch_bd
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 200
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 201
    invoke-virtual {p0, v2}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->stopDiscovery(I)V

    .line 202
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 203
    goto :goto_105

    .line 188
    .end local v2    # "_arg0":I
    :pswitch_cb
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 190
    .restart local v2    # "_arg0":I
    sget-object v3, Landroid/net/nsd/DiscoveryRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/nsd/DiscoveryRequest;

    .line 191
    .local v3, "_arg1":Landroid/net/nsd/DiscoveryRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 192
    invoke-virtual {p0, v2, v3}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->discoverServices(ILandroid/net/nsd/DiscoveryRequest;)V

    .line 193
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 194
    goto :goto_105

    .line 179
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/net/nsd/DiscoveryRequest;
    :pswitch_e1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 180
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 181
    invoke-virtual {p0, v2}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->unregisterService(I)V

    .line 182
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 183
    goto :goto_105

    .line 168
    .end local v2    # "_arg0":I
    :pswitch_ef
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 170
    .restart local v2    # "_arg0":I
    sget-object v3, Landroid/net/nsd/AdvertisingRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/nsd/AdvertisingRequest;

    .line 171
    .local v3, "_arg1":Landroid/net/nsd/AdvertisingRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 172
    invoke-virtual {p0, v2, v3}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector$Stub;->registerService(ILandroid/net/nsd/AdvertisingRequest;)V

    .line 173
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 174
    nop

    .line 293
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/net/nsd/AdvertisingRequest;
    :goto_105
    return v1

    :pswitch_data_106
    .packed-switch 0x1
        :pswitch_ef
        :pswitch_e1
        :pswitch_cb
        :pswitch_bd
        :pswitch_a7
        :pswitch_a0
        :pswitch_92
        :pswitch_7b
        :pswitch_6c
        :pswitch_4c
        :pswitch_39
        :pswitch_1e
    .end packed-switch
.end method
